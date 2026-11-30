# Compiles symtab_grow.c against the installed dparser headers and loads it.
# The caller unloads it with unload_symtab_grow().
build_symtab_grow <- function() {
  wd <- tempfile("dparser-symtab")
  dir.create(wd)
  if (!file.copy(testthat::test_path("symtab_grow.c"), wd)) {
    stop("could not copy symtab_grow.c")
  }
  writeLines(
    sprintf("PKG_CPPFLAGS=-I\"%s\"", dpIncludeDir()),
    file.path(wd, "Makevars")
  )
  so <- file.path(wd, paste0("symtab_grow", .Platform$dynlib.ext))
  owd <- setwd(wd)
  out <- system2(
    file.path(R.home("bin"), "R"),
    c("CMD", "SHLIB", "-o", basename(so), "symtab_grow.c"),
    stdout = TRUE,
    stderr = TRUE
  )
  setwd(owd)
  if (!file.exists(so)) {
    unlink(wd, recursive = TRUE)
    stop(paste(c("could not build symtab_grow:", out), collapse = "\n"))
  }
  dll <- dyn.load(so)
  attr(dll, "so") <- so
  attr(dll, "wd") <- wd
  dll
}

unload_symtab_grow <- function(dll) {
  dyn.unload(attr(dll, "so"))
  unlink(attr(dll, "wd"), recursive = TRUE)
}

test_that("global scope symbols survive a symbol table resize (#49)", {
  skip_on_cran()
  dll <- build_symtab_grow()
  on.exit(unload_symtab_grow(dll), add = TRUE)
  # below, at, and well past the first (6275) and second (12551) resize
  for (n in c(100L, 6275L, 6276L, 7000L, 20000L)) {
    expect_equal(.Call(dll$symtab_grow, n), n, info = paste("n =", n))
  }
})

test_that("symbol updates of a failed lookup return NULL (#49)", {
  skip_on_cran()
  dll <- build_symtab_grow()
  on.exit(unload_symtab_grow(dll), add = TRUE)
  expect_equal(.Call(dll$symtab_null), rep(TRUE, 5))
})
