## A '-' at the start or end of a regex bracket class is a literal, not a
## range (#48, upstream jplevyak/dparser 8a27e39).

hyphen_parser <- function(regex) {
  g <- tempfile(fileext = ".g")
  on.exit(unlink(g))
  writeLines(c("s : t ;", sprintf("t : \"%s\" ;", regex)), g)
  dparse(g)
}

## TRUE when the whole input parses as the start symbol, FALSE on a
## syntax error.
hyphen_parses <- function(f, x) {
  tryCatch(
    {
      utils::capture.output(f(x, function(name, value, pos, depth) NULL))
      TRUE
    },
    error = function(e) FALSE
  )
}

test_that("a trailing '-' in a bracket class is a literal (#48)", {
  skip_on_cran()
  skip_on_os("solaris")
  ## "[a-]" used to take ']' as the range end (marking 'a'..']', which is
  ## empty) and then read the rest of the regex as part of the class
  f <- hyphen_parser("[a-]+")
  expect_true(hyphen_parses(f, "a"))
  expect_true(hyphen_parses(f, "-"))
  expect_true(hyphen_parses(f, "a-a-"))
  expect_false(hyphen_parses(f, "b"))

  f <- hyphen_parser("[a-c-]+")
  expect_true(hyphen_parses(f, "abc-"))
  expect_true(hyphen_parses(f, "-b-"))
  expect_false(hyphen_parses(f, "d"))

  f <- hyphen_parser("[A-Za-z0-9_-]+")
  expect_true(hyphen_parses(f, "my-ident_01"))
  expect_false(hyphen_parses(f, "a.b"))
})

test_that("text after a class ending in '-' is not consumed by it (#48)", {
  skip_on_cran()
  skip_on_os("solaris")
  f <- hyphen_parser("[a-]x")
  expect_true(hyphen_parses(f, "ax"))
  expect_true(hyphen_parses(f, "-x"))
  expect_false(hyphen_parses(f, "a"))
  expect_false(hyphen_parses(f, "x"))
  expect_false(hyphen_parses(f, "xx"))
})

test_that("a leading '-' in a bracket class is a literal (#48)", {
  skip_on_cran()
  skip_on_os("solaris")
  f <- hyphen_parser("[-a]+")
  expect_true(hyphen_parses(f, "-"))
  expect_true(hyphen_parses(f, "a-a"))
  expect_false(hyphen_parses(f, "b"))

  ## leading '-' in a negated class
  f <- hyphen_parser("[^-a]")
  expect_true(hyphen_parses(f, "b"))
  expect_false(hyphen_parses(f, "-"))
  expect_false(hyphen_parses(f, "a"))
})

test_that("ranges inside a class still work (#48)", {
  skip_on_cran()
  skip_on_os("solaris")
  f <- hyphen_parser("[b-d]+")
  expect_true(hyphen_parses(f, "bcd"))
  expect_false(hyphen_parses(f, "a"))
  expect_false(hyphen_parses(f, "-"))
})
