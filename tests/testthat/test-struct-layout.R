# parse.h is installed for LinkingTo packages, and its TRACK_PNODES switch
# changes the layout of PNode and Parser.  A package compiles the header with
# its own flags, so the header has to carry the switches the library is built
# with; when only src/Makevars set them, rxode2 read PNode fields 16 bytes off
# (nlmixr2/rxode2#1903).

# Compiles a probe that includes the installed headers with no -D flags, as a
# LinkingTo package would, and returns the path of its shared library.
build_layout_probe <- function() {
  wd <- tempfile("dparser-layout")
  dir.create(wd)
  writeLines(c(
    "#include <stddef.h>",
    "#include \"d.h\"",
    "SEXP consumerLayout(void) {",
    "  SEXP ret = PROTECT(Rf_allocVector(INTSXP, 3));",
    "  INTEGER(ret)[0] = (int) offsetof(PNode, parse_node);",
    "  INTEGER(ret)[1] = (int) sizeof(PNode);",
    "  INTEGER(ret)[2] = (int) sizeof(Parser);",
    "  UNPROTECT(1);",
    "  return ret;",
    "}"
  ), file.path(wd, "layout.c"))
  writeLines(sprintf("PKG_CPPFLAGS=-I\"%s\"", dpIncludeDir()), file.path(wd, "Makevars"))
  so <- file.path(wd, paste0("layout", .Platform$dynlib.ext))
  owd <- setwd(wd)
  on.exit(setwd(owd), add = TRUE)
  out <- system2(file.path(R.home("bin"), "R"),
                 c("CMD", "SHLIB", "-o", basename(so), "layout.c"),
                 stdout = TRUE, stderr = TRUE)
  if (!file.exists(so)) stop(paste(c("could not build the layout probe:", out), collapse = "\n"))
  so
}

test_that("a LinkingTo package sees the library's PNode and Parser layout", {
  skip_on_cran()
  so <- build_layout_probe()
  on.exit(unlink(dirname(so), recursive = TRUE), add = TRUE)
  dll <- dyn.load(so)
  on.exit(dyn.unload(so), add = TRUE, after = FALSE)
  expect_identical(
    .Call(getNativeSymbolInfo("consumerLayout", dll)),
    .Call(`_dparser_structLayout`)
  )
})
