# d_last_node_before_error() replaces the walk over Parser, SNode, ZNode and
# PNode that rxode2's syntax-error report made itself; error_node_parser.c runs
# both at the syntax error of each text and compares the nodes they return.
test_that("d_last_node_before_error() returns the node the walk over the internal structs returned", {
  skip_on_cran()
  dll <- build_error_node_parser(c(
    "statements: statement*;",
    "statement: identifier '=' expr ';';",
    "expr: expr '+' expr $left 1",
    "  | expr '*' expr $left 2",
    "  | '(' expr ')'",
    "  | identifier",
    "  | number;",
    "identifier: \"[a-zA-Z_][a-zA-Z0-9_]*\";",
    "number: \"[0-9]+\";"
  ))
  on.exit(unload_error_node_parser(dll), add = TRUE)
  probe <- function(txt) .Call(dll$error_node_probe, txt)
  texts <- c(
    "a = b + ;",
    "a = (b + c;",
    "a = b c;",
    "a = b * (c + d)) ;",
    "a b;",
    "= 3;",
    "a = 1;\nb = 2 +;\nc = 3;",
    "a = 1\nb = 2;",
    "a = ;"
  )
  for (txt in texts) {
    res <- probe(txt)
    expect_gte(res[[1L]], 1L, label = paste("syntax errors in", txt))
    expect_true(res[[2L]], info = txt)
  }
})

test_that("d_last_node_before_error() gives the text just before the error, or NA when nothing was parsed", {
  skip_on_cran()
  dll <- build_error_node_parser(c(
    "statements: statement*;",
    "statement: identifier '=' expr ';';",
    "expr: expr '+' expr $left 1",
    "  | identifier",
    "  | number;",
    "identifier: \"[a-zA-Z_][a-zA-Z0-9_]*\";",
    "number: \"[0-9]+\";"
  ))
  on.exit(unload_error_node_parser(dll), add = TRUE)
  probe <- function(txt) .Call(dll$error_node_probe, txt)
  expected <- c(
    "a = b + ;" = "+",
    "a = b c;" = "b",
    "a = 1;\nb = 2 +;\nc = 3;" = "+"
  )
  for (txt in names(expected)) {
    expect_identical(probe(txt)[[3L]], unname(expected[[txt]]), info = txt)
  }
  # an error at the first token has no node before it: the walk starts at an
  # empty node, steps past it and ends without one
  res <- probe("= 3;")
  expect_identical(res[[3L]], NA_character_)
  expect_true(res[[4L]])
  expect_true(res[[2L]])
})

test_that("d_last_node_before_error() skips nothing when the last node has text, and the optional parts are empty nodes", {
  skip_on_cran()
  dll <- build_error_node_parser(c(
    "s: 'a' opt1 opt2 'b';",
    "opt1: 'x'?;",
    "opt2: 'y'?;"
  ))
  on.exit(unload_error_node_parser(dll), add = TRUE)
  probe <- function(txt) .Call(dll$error_node_probe, txt)
  expected <- c("a c" = "a", "a x c" = "x", "a y c" = "y", "a x y c" = "y", "a x" = "x", "a" = "a")
  for (txt in names(expected)) {
    res <- probe(txt)
    expect_identical(res[[3L]], unname(expected[[txt]]), info = txt)
    expect_true(res[[2L]], info = txt)
  }
  expect_identical(probe("c")[[3L]], NA_character_)
})
