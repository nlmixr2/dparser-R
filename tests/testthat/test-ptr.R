# The pointer table is read by position from every package that includes
# dparserPtr.h, so it only grows: a released slot never moves or changes.

test_that("the pointer table keeps its released order and only appends", {
  .released <- c(
    "dparse___freeP", "dparse_dparse_sexp",
    "dparse_set_d_file_name", "dparse_get_d_debug_level",
    "dparse_get_d_verbose_level", "dparse_get_d_use_file_name",
    "dparse_get_d_rdebug_grammar_level", "dparse_get_d_use_r_headers",
    "dparse_set_d_debug_level", "dparse_set_d_verbose_level",
    "dparse_set_d_use_file_name", "dparse_set_d_rdebug_grammar_level",
    "dparse_set_d_use_r_headers", "dparse_write_binary_tables_to_string",
    "dparse_write_binary_tables_to_file", "dparse_write_binary_tables",
    "dparse_write_c_tables", "dparse_escape_string_single_quote",
    "dparse_escape_string", "dparse_int_list_dup",
    "dparse_int_list_intersect", "dparse_int_list_diff",
    "dparse_d_free", "dparse_strhashl",
    "dparse_dup_str", "dparse_sbuf_read",
    "dparse_buf_read", "dparse_set_to_vec",
    "dparse_set_union_fn", "dparse_set_union",
    "dparse_set_add", "dparse_set_find",
    "dparse_vec_eq", "dparse_vec_add_internal",
    "dparse_scan_buffer", "dparse_free_BinaryTables",
    "dparse_read_binary_tables_from_string", "dparse_read_binary_tables_from_file",
    "dparse_read_binary_tables", "dparse_ambiguity_count_fn",
    "dparse_mkdparse_from_string", "dparse_mkdparse",
    "dparse_free_Action", "dparse_goto_State",
    "dparse_elem_symbol", "dparse_sort_VecAction",
    "dparse_build_LR_tables", "dparse_build_scanners",
    "dparse_state_for_declaration", "dparse_initialize_productions",
    "dparse_rep_EBNF", "dparse_plus_EBNF",
    "dparse_star_EBNF", "dparse_conditional_EBNF",
    "dparse_find_pass", "dparse_add_pass_code",
    "dparse_add_pass", "dparse_add_declaration",
    "dparse_dup_elem", "dparse_new_internal_production",
    "dparse_add_global_code", "dparse_new_code",
    "dparse_new_token", "dparse_new_ident",
    "dparse_new_utf8_char", "dparse_new_string",
    "dparse_new_production", "dparse_new_declaration",
    "dparse_new_elem_nterm", "dparse_new_rule",
    "dparse_lookup_production", "dparse_print_term",
    "dparse_print_rule", "dparse_print_states",
    "dparse_print_rdebug_grammar", "dparse_print_grammar",
    "dparse_parse_grammar", "dparse_build_grammar",
    "dparse_free_D_Grammar", "dparse_new_D_Grammar",
    "dparse_print_scope", "dparse_next_D_Sym_in_Scope",
    "dparse_find_D_Sym_in_Scope", "dparse_current_D_Sym",
    "dparse_update_additional_D_Sym", "dparse_update_D_Sym",
    "dparse_find_global_D_Sym", "dparse_find_D_Sym",
    "dparse_new_D_Sym", "dparse_free_D_Scope",
    "dparse_scope_D_Scope", "dparse_global_D_Scope",
    "dparse_equiv_D_Scope", "dparse_commit_D_Scope",
    "dparse_enter_D_Scope", "dparse_new_D_Scope",
    "dparse_parse_whitespace", "dparse_d_dup_pathname_str",
    "dparse_resolve_amb_greedy", "dparse_d_pass",
    "dparse_d_ws_after", "dparse_d_ws_before",
    "dparse_d_find_in_tree", "dparse_d_get_child",
    "dparse_d_get_number_of_children", "dparse_free_D_ParseTreeBelow",
    "dparse_free_D_ParseNode", "dparse_dparse",
    "dparse_free_D_Parser", "dparse_new_D_Parser"
  )
  .appended <- c("dparse_d_last_node_before_error", "dparse_udparse")
  .p <- .dparsePtr()
  expect_identical(names(.p), c(.released, .appended))
  expect_true(all(vapply(.p, typeof, character(1)) == "externalptr"))
})

test_that("the installed header reads every slot of the table by its own name", {
  .hdr <- file.path(dpIncludeDir(), "dparserPtr.h")
  expect_true(file.exists(.hdr))
  .txt <- readLines(.hdr, warn = FALSE)
  # `d_get_child = (d_get_child_type)(R_ExternalPtrAddrFn(VECTOR_ELT(p, 103)));`,
  # possibly behind a guard on the table's length
  .pattern <- paste0(
    "^[^/]*[[:space:]](\\w+) = \\(\\w+\\)",
    "\\(R_ExternalPtrAddrFn\\(VECTOR_ELT\\(p, ([0-9]+)\\)\\)\\);"
  )
  .reads <- regmatches(.txt, regexec(.pattern, .txt))
  .reads <- .reads[lengths(.reads) == 3L]
  .fn <- vapply(.reads, `[`, character(1), 2L)
  .slot <- as.integer(vapply(.reads, `[`, character(1), 3L))
  .nm <- names(.dparsePtr())
  expect_identical(.nm[.slot + 1L], paste0("dparse_", .fn))
  # slots 0 and 1 are not read: __freeP and dparse_sexp are for dparser itself
  expect_identical(sort(.slot), seq_along(.nm)[-(1:2)] - 1L)
})

# Runs `R CMD SHLIB` on `lines` in a fresh directory.  Returns the path of the
# shared object if one was built (else NULL), what SHLIB printed, and the
# directory, which the caller removes.  The working directory is restored
# before this returns.
.shlibBuild <- function(name, lines, makevars = character()) {
  wd <- tempfile("dparser-shlib")
  dir.create(wd)
  writeLines(lines, file.path(wd, paste0(name, ".c")))
  if (length(makevars) > 0L) {
    writeLines(makevars, file.path(wd, "Makevars"))
  }
  so <- file.path(wd, paste0(name, .Platform$dynlib.ext))
  owd <- setwd(wd)
  on.exit(setwd(owd), add = TRUE)
  out <- suppressWarnings(system2(
    file.path(R.home("bin"), "R"),
    c("CMD", "SHLIB", "-o", basename(so), paste0(name, ".c")),
    stdout = TRUE,
    stderr = TRUE
  ))
  list(so = if (file.exists(so)) so else NULL, log = paste(out, collapse = "\n"), wd = wd)
}

test_that("a package that defines the pointers with dparserPtrIni gets every pointer the header declares", {
  skip_on_cran()
  # a trivial file: if SHLIB cannot build even that, there is no C toolchain
  # (Windows without Rtools, say) and the test has nothing to say
  probe <- .shlibBuild("probe", "void dparser_toolchain_probe(void) {}")
  on.exit(unlink(probe$wd, recursive = TRUE), add = TRUE)
  skip_if(is.null(probe$so), "no C toolchain: R CMD SHLIB cannot build a trivial file")
  .hdr <- file.path(dpIncludeDir(), "dparserPtr.h")
  .txt <- readLines(.hdr, warn = FALSE)
  .ext <- regmatches(.txt, regexec("^[[:space:]]*extern[[:space:]]+[[:alnum:]_]+[[:space:]]+([[:alnum:]_]+);", .txt))
  .declared <- vapply(.ext[lengths(.ext) == 2L], `[`, character(1), 2L)
  expect_gte(length(.declared), 100L)
  expect_false(anyDuplicated(.declared) > 0L)
  # one pointer per slot but the two the header does not read (__freeP and
  # dparse_sexp, for dparser itself)
  expect_length(.declared, length(.dparsePtr()) - 2L)
  consumer <- .shlibBuild(
    "consumer",
    c(
      "#define iniDparserPtr consumer_ini",
      "#include <dparserPtr.h>",
      "dparserPtrIni",
      "SEXP consumer_bound(void) {",
      sprintf("  SEXP ret = PROTECT(Rf_allocVector(LGLSXP, %d));", length(.declared)),
      sprintf("  LOGICAL(ret)[%d] = (void *) %s != NULL;", seq_along(.declared) - 1L, .declared),
      "  UNPROTECT(1);",
      "  return ret;",
      "}"
    ),
    sprintf("PKG_CPPFLAGS=-I\"%s\"", dpIncludeDir())
  )
  on.exit(unlink(consumer$wd, recursive = TRUE), add = TRUE)
  # the toolchain works, so a file that does not build is the header's fault
  if (is.null(consumer$so)) {
    fail(paste("the consumer of dparserPtr.h did not build:", consumer$log, sep = "\n"))
    return(invisible())
  }
  # a pointer the macro does not define is an undefined symbol here
  dll <- dyn.load(consumer$so)
  on.exit(dyn.unload(consumer$so), add = TRUE, after = FALSE)
  .Call(getNativeSymbolInfo("consumer_ini", dll), .dparsePtr())
  .bound <- .Call(getNativeSymbolInfo("consumer_bound", dll))
  expect_identical(.declared[!.bound], character(0))
})
