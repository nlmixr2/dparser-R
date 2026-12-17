# Regression tests for nlmixr2/dparser-R#39 (upstream jplevyak/dparser#31):
# get_unshared_priorities() broke ties between equal-height subtrees by
# comparing PNode heap addresses, so ambiguous unary/binary priority parses
# could pick a different tree from one parse (or R session) to the next.

.priority_tree <- function(f, text, keep) {
  acc <- character(0)
  f(text, function(name, value, pos, depth) {
    if (name %in% keep) {
      acc <<- c(acc, sprintf("%s%s", strrep(" ", depth), value))
    }
  })
  acc
}

.priority_trees <- function(grammar, text, keep, n = 25, ...) {
  f <- dparse(testthat::test_path(grammar), children_first = FALSE, ...)
  unique(lapply(seq_len(n), function(i) .priority_tree(f, text, keep)))
}

# The library the fresh sessions must put first to load the dparser under
# test.  Under R CMD check that is the installed package, which .libPaths()
# already finds, so none is needed.  Under devtools::load_all() it is a source
# tree, and library(dparser) would load whatever copy is installed, so the
# source is installed once into a temporary library.
.priority_state <- new.env(parent = emptyenv())

.priority_lib <- function() {
  if (!isNamespaceLoaded("dparser")) {
    return(character(0))
  }
  path <- getNamespaceInfo("dparser", "path")
  if (dir.exists(file.path(path, "Meta"))) {
    return(character(0))
  }
  if (is.null(.priority_state$lib)) {
    .priority_state$lib <- .priority_install(path)
  }
  .priority_state$lib
}

# Installs a copy of the source tree at `path`, built from clean (--preclean),
# so the build neither reuses the objects in the tree nor touches the DLL the
# load_all() session holds.  Errors with the log's last lines if it fails.
.priority_install <- function(path) {
  src <- tempfile("dparser-src")
  dir.create(src)
  top <- setdiff(list.files(path, all.files = TRUE, no.. = TRUE),
                 c(".git", "tests"))
  stopifnot(all(file.copy(file.path(path, top), src, recursive = TRUE)))
  lib <- tempfile("dparser-lib")
  dir.create(lib)
  log <- tempfile("dparser-install", fileext = ".log")
  out <- suppressWarnings(system2(
    file.path(R.home("bin"), "R"),
    c("CMD", "INSTALL", "--preclean", "--no-docs", "--no-multiarch",
      "--no-byte-compile", "-l", shQuote(lib), shQuote(src)),
    stdout = TRUE,
    stderr = TRUE
  ))
  writeLines(out, log)
  status <- attr(out, "status")
  if (!is.null(status) && status != 0) {
    stop("installing the dparser under test for the fresh sessions failed",
         " (status ", status, "); log: ", log, "\n",
         paste(tail(out, 15), collapse = "\n"), call. = FALSE)
  }
  lib
}

# Parse `text` with `grammar` in a fresh R session that puts `lib` first and
# return the tree, so heap layout (and ASLR) differs between the compared
# parses.
.priority_tree_fresh <- function(grammar, text, keep, lib) {
  out <- tempfile(fileext = ".rds")
  script <- tempfile(fileext = ".R")
  on.exit(unlink(c(out, script)))
  .d <- function(x) paste(deparse(x), collapse = "")
  writeLines(
    c(
      sprintf(".libPaths(%s)", .d(c(lib, .libPaths()))),
      "suppressMessages(library(dparser))",
      sprintf(
        "f <- dparse(%s, children_first = FALSE)",
        .d(normalizePath(testthat::test_path(grammar)))
      ),
      "acc <- character(0)",
      sprintf("txt <- %s", .d(text)),
      "f(txt, function(name, value, pos, depth) {",
      sprintf("  if (name %%in%% %s) {", .d(keep)),
      "    acc <<- c(acc, sprintf(\"%s%s\", strrep(\" \", depth), value))",
      "  }",
      "})",
      sprintf("saveRDS(acc, %s)", .d(out))
    ),
    script
  )
  rscript <- file.path(R.home("bin"), "Rscript")
  status <- suppressWarnings(
    system2(
      rscript,
      c("--vanilla", shQuote(script)),
      stdout = FALSE,
      stderr = FALSE
    )
  )
  if (status != 0 || !file.exists(out)) {
    return(NULL)
  }
  readRDS(out)
}

ite_text <- "proc P = true -> tau.true -> (tau.P) <> P;"

test_that("unary-priority if-then-else parses deterministically", {
  skip_on_cran() # dparse() compiles a DLL
  skip_on_os("solaris")
  trees <- .priority_trees("priority-ite.g", ite_text, "ProcExpr")
  expect_length(trees, 1L)
  # Expected: true -> (tau . (true -> (tau.P) <> P)); this matches the
  # upstream jplevyak/dparser mcrl2_syntax test baseline.
  expect_equal(
    trees[[1]][1:3],
    c(
      " true -> tau.true -> (tau.P) <> P",
      " true ->",
      " tau.true -> (tau.P) <> P"
    )
  )
})

rx_text <- "y = a ? -b^2 : c ? !d : -e*f + g ? h : -(i) ^ 2;"

# Only the default disambiguation settings are checked: with both
# greediness and height disabled these inputs end in an unresolved ambiguity,
# which the R binding settles with ambiguity_count_fn() (first candidate).
test_that("rxode2-style ternary/unary expression is deterministic", {
  skip_on_cran() # dparse() compiles a DLL
  skip_on_os("solaris")
  trees <- .priority_trees("priority-rx.g", rx_text, "expr")
  expect_length(trees, 1L)
})

test_that("priority parses agree across fresh R sessions", {
  skip_on_cran() # dparse() compiles a DLL
  skip_on_os("solaris")
  ref <- .priority_trees("priority-ite.g", ite_text, "ProcExpr", n = 1)[[1]]
  ref_rx <- .priority_trees("priority-rx.g", rx_text, "expr", n = 1)[[1]]
  # dparse() has compiled parsers by now, so the toolchain is there and a
  # failed install is a real failure
  lib <- .priority_lib()
  for (i in 1:3) {
    fresh <- .priority_tree_fresh("priority-ite.g", ite_text, "ProcExpr", lib)
    if (is.null(fresh)) {
      skip("could not run a fresh R session")
    }
    expect_equal(fresh, ref)
    expect_equal(
      .priority_tree_fresh("priority-rx.g", rx_text, "expr", lib),
      ref_rx
    )
  }
})

# check_child() looked up N-ary children ($left/$right N) in the binary row
# of child_table, so if-then / if-then-else written as N-ary productions
# rejected valid input (upstream jplevyak/dparser@5542d84).
test_that("N-ary if-then-else productions parse, deterministically", {
  skip_on_cran() # dparse() compiles a DLL
  skip_on_os("solaris")
  for (ng in c(FALSE, TRUE)) {
    trees <- .priority_trees(
      "priority-nary.g",
      ite_text,
      "ProcExpr",
      nogreedy = ng,
      noheight = ng
    )
    expect_length(trees, 1L)
    expect_equal(trees[[1]][1], " true -> tau.true -> (tau.P) <> P")
  }
})

# Ambiguous unary/binary operator parses with priority ties between
# subtrees that start at the same place now prefer the longest extent
# (upstream jplevyak/dparser@ae30c16, nlmixr2/dparser-R#47).  The chosen
# tree must follow the declared priorities and be the same on every parse.
assoc_cases <- list(
  list(text = "-a + b * c", has = c(" -a", " b * c")),
  list(text = "-a ^ b", has = " a ^ b"),
  list(text = "a ^ b ^ c", has = " b ^ c"),
  list(text = "a + b + c", has = " a + b"),
  list(text = "-a! * b", has = c(" -a!", "  a!"))
)

test_that("unary/binary priority ties pick a stable tree", {
  skip_on_cran() # dparse() compiles a DLL
  skip_on_os("solaris")
  for (case in assoc_cases) {
    trees <- .priority_trees("priority-assoc.g", case$text, "E", n = 10)
    expect_length(trees, 1L)
    for (h in case$has) {
      expect_true(h %in% trees[[1]], info = paste(case$text, "->", h))
    }
  }
})

# greedycmp() fell back to qsort()'s unspecified order for ties and ZNode
# sets were hashed by PNode address, so a tie could resolve differently from
# one R session to the next.  PNodes now carry a creation serial that breaks
# those ties (upstream jplevyak/dparser@ef9b0d3, nlmixr2/dparser-R#47).
test_that("ambiguous unary/binary parses agree across fresh R sessions", {
  skip_on_cran() # dparse() compiles a DLL
  skip_on_os("solaris")
  txt <- "-a! * b + a ^ b ^ c + -a * b + c! ^ (a + b * c) * -b!"
  ref <- .priority_trees("priority-assoc.g", txt, "E", n = 10)
  expect_length(ref, 1L)
  # dparse() has compiled parsers by now, so the toolchain is there and a
  # failed install is a real failure
  lib <- .priority_lib()
  for (i in 1:3) {
    fresh <- .priority_tree_fresh("priority-assoc.g", txt, "E", lib)
    if (is.null(fresh)) {
      skip("could not run a fresh R session")
    }
    expect_equal(fresh, ref[[1]])
  }
})
