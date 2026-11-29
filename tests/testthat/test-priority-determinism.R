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
# source is installed once into a temporary library.  NA if that fails.
.priority_state <- new.env(parent = emptyenv())

.priority_lib <- function() {
  path <- getNamespaceInfo("dparser", "path")
  if (dir.exists(file.path(path, "Meta"))) {
    return(character(0))
  }
  if (is.null(.priority_state$lib)) {
    lib <- tempfile("dparser-lib")
    dir.create(lib)
    status <- system2(
      file.path(R.home("bin"), "R"),
      c("CMD", "INSTALL", "--no-docs", "--no-multiarch", "--no-byte-compile",
        "-l", shQuote(lib), shQuote(path)),
      stdout = FALSE,
      stderr = FALSE
    )
    .priority_state$lib <- if (status == 0) lib else NA_character_
  }
  .priority_state$lib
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
  lib <- .priority_lib()
  if (anyNA(lib)) {
    skip("could not install the dparser under test for the fresh sessions")
  }
  ref <- .priority_trees("priority-ite.g", ite_text, "ProcExpr", n = 1)[[1]]
  ref_rx <- .priority_trees("priority-rx.g", rx_text, "expr", n = 1)[[1]]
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
