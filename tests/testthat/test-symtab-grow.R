test_that("global scope symbols survive a symbol table resize (#49)", {
  skip_on_cran()
  wd <- tempfile("dparser-symtab")
  dir.create(wd)
  on.exit(unlink(wd, recursive = TRUE), add = TRUE)
  expect_true(file.copy(test_path("symtab_grow.c"), wd))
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
    stop(paste(c("could not build symtab_grow:", out), collapse = "\n"))
  }
  dll <- dyn.load(so)
  on.exit(dyn.unload(so), add = TRUE, after = FALSE)
  # below, at, and well past the first (6275) and second (12551) resize
  for (n in c(100L, 6275L, 6276L, 7000L, 20000L)) {
    expect_equal(.Call(dll$symtab_grow, n), n, info = paste("n =", n))
  }
})
