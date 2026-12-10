# Compiles `grammar` (lines of a .g file) together with error_node_parser.c into
# a throwaway shared library and loads it.  The caller removes it with
# unload_error_node_parser().
build_error_node_parser <- function(grammar) {
  wd <- tempfile("dparser-error-node")
  dir.create(wd)
  if (!file.copy(testthat::test_path("error_node_parser.c"), wd)) {
    stop("could not copy error_node_parser.c")
  }
  writeLines(grammar, file.path(wd, "gram.g"))
  mkdparse(file.path(wd, "gram.g"), wd, use_r_header = TRUE, verbose = FALSE)
  writeLines(
    sprintf("PKG_CPPFLAGS=-I\"%s\"", dpIncludeDir()),
    file.path(wd, "Makevars")
  )
  so <- file.path(wd, paste0("error_node_parser", .Platform$dynlib.ext))
  out <- local({
    owd <- setwd(wd)
    on.exit(setwd(owd), add = TRUE)
    system2(
      file.path(R.home("bin"), "R"),
      c(
        "CMD",
        "SHLIB",
        "-o",
        basename(so),
        "error_node_parser.c",
        "gram.g.d_parser.c"
      ),
      stdout = TRUE,
      stderr = TRUE
    )
  })
  if (!file.exists(so)) {
    stop(paste(c("could not build the test parser:", out), collapse = "\n"))
  }
  dll <- dyn.load(so)
  attr(dll, "wd") <- wd
  dll
}

unload_error_node_parser <- function(dll) {
  wd <- attr(dll, "wd")
  dyn.unload(file.path(wd, paste0("error_node_parser", .Platform$dynlib.ext)))
  unlink(wd, recursive = TRUE)
}
