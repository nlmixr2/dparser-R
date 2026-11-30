test_that("updating a symbol keeps the caller's extra user data (#51)", {
  skip_on_cran()
  wd <- tempfile("dparser-dsymtab")
  dir.create(wd)
  on.exit(unlink(wd, recursive = TRUE), add = TRUE)
  expect_true(file.copy(testthat::test_path("dsymtab_update.c"), wd))
  writeLines(
    sprintf("PKG_CPPFLAGS=-I\"%s\"", dpIncludeDir()),
    file.path(wd, "Makevars")
  )
  so <- file.path(wd, paste0("dsymtab_update", .Platform$dynlib.ext))
  owd <- setwd(wd)
  out <- system2(
    file.path(R.home("bin"), "R"),
    c("CMD", "SHLIB", "-o", basename(so), "dsymtab_update.c"),
    stdout = TRUE,
    stderr = TRUE
  )
  setwd(owd)
  if (!file.exists(so)) {
    stop(paste(c("could not build the test library:", out), collapse = "\n"))
  }
  dll <- dyn.load(so)
  on.exit(dyn.unload(so), add = TRUE, after = FALSE)
  expect_equal(.Call(dll$dsymtab_update_keeps_user_data), c(TRUE, TRUE))
})
