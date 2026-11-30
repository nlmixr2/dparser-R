## LR(0) state construction (src/lr.c build_LR_sets()) -- issue #50.
##
## The number of LR states and symbols a grammar generates does not
## depend on the order the states are found in, so these counts must stay
## the same when the state construction is changed or sped up. The parse
## results themselves are checked by test-dparser.R (ansic, python, ...)
## and test-arbitrary.R (tran.g).

lrTableCounts <- function(file, ...) {
  out <- tempfile(fileext = ".c")
  on.exit(unlink(c(out, sub("\\.c$", ".h", out))))
  mkdparse(file, out, verbose = FALSE, ...)
  lines <- readLines(out)
  i <- grep("^D_ParserTables parser_tables_", lines)
  expect_length(i, 1L)
  f <- strsplit(lines[i + 1L], ",\\s*")[[1]]
  c(states = as.integer(f[1]), symbols = as.integer(f[5]))
}

test_that("LR state and symbol counts are unchanged", {
  expect_equal(lrTableCounts("ansic.test.g"), c(states = 410L, symbols = 316L))
  expect_equal(lrTableCounts("tran.g"), c(states = 283L, symbols = 241L))
  expect_equal(lrTableCounts("sample.test.g"), c(states = 157L, symbols = 134L))
  expect_equal(lrTableCounts("g43.test.g"), c(states = 28L, symbols = 27L))
  ## states_for_all_nterms builds a start state for every production
  expect_equal(
    lrTableCounts("g38.test.g", states_for_all_nterms = TRUE),
    c(states = 12L, symbols = 6L)
  )
})
