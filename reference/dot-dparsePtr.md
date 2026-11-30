# Return the dparser function pointers

Return the dparser function pointers

## Usage

``` r
.dparsePtr()
```

## Value

dparser function pointers

## Author

Matthew L. Fidler

## Examples

``` r
.dparsePtr()
#> $dparse___freeP
#> <pointer: 0x7b270148e470>
#> 
#> $dparse_dparse_sexp
#> <pointer: 0x7b270148e4f0>
#> 
#> $dparse_set_d_file_name
#> <pointer: 0x7b2701478550>
#> 
#> $dparse_get_d_debug_level
#> <pointer: 0x7b2701478540>
#> 
#> $dparse_get_d_verbose_level
#> <pointer: 0x7b2701478520>
#> 
#> $dparse_get_d_use_file_name
#> <pointer: 0x7b2701478500>
#> 
#> $dparse_get_d_rdebug_grammar_level
#> <pointer: 0x7b27014784e0>
#> 
#> $dparse_get_d_use_r_headers
#> <pointer: 0x7b27014784c0>
#> 
#> $dparse_set_d_debug_level
#> <pointer: 0x7b2701478530>
#> 
#> $dparse_set_d_verbose_level
#> <pointer: 0x7b2701478510>
#> 
#> $dparse_set_d_use_file_name
#> <pointer: 0x7b27014784f0>
#> 
#> $dparse_set_d_rdebug_grammar_level
#> <pointer: 0x7b27014784d0>
#> 
#> $dparse_set_d_use_r_headers
#> <pointer: 0x7b27014784b0>
#> 
#> $dparse_write_binary_tables_to_string
#> <pointer: 0x7b2701499330>
#> 
#> $dparse_write_binary_tables_to_file
#> <pointer: 0x7b27014992f0>
#> 
#> $dparse_write_binary_tables
#> <pointer: 0x7b27014992b0>
#> 
#> $dparse_write_c_tables
#> <pointer: 0x7b2701499270>
#> 
#> $dparse_escape_string_single_quote
#> <pointer: 0x7b2701490420>
#> 
#> $dparse_escape_string
#> <pointer: 0x7b2701490410>
#> 
#> $dparse_int_list_dup
#> <pointer: 0x7b2701490390>
#> 
#> $dparse_int_list_intersect
#> <pointer: 0x7b2701490320>
#> 
#> $dparse_int_list_diff
#> <pointer: 0x7b2701490290>
#> 
#> $dparse_d_free
#> <pointer: 0x7b2701490430>
#> 
#> $dparse_strhashl
#> <pointer: 0x7b270148f6c0>
#> 
#> $dparse_dup_str
#> <pointer: 0x7b270148f600>
#> 
#> $dparse_sbuf_read
#> <pointer: 0x7b270148f890>
#> 
#> $dparse_buf_read
#> <pointer: 0x7b270148f740>
#> 
#> $dparse_set_to_vec
#> <pointer: 0x7b27014901d0>
#> 
#> $dparse_set_union_fn
#> <pointer: 0x7b270148ffb0>
#> 
#> $dparse_set_union
#> <pointer: 0x7b270148fde0>
#> 
#> $dparse_set_add
#> <pointer: 0x7b270148fe50>
#> 
#> $dparse_set_find
#> <pointer: 0x7b270148fd90>
#> 
#> $dparse_vec_eq
#> <pointer: 0x7b270148fc90>
#> 
#> $dparse_vec_add_internal
#> <pointer: 0x7b270148fb50>
#> 
#> $dparse_scan_buffer
#> <pointer: 0x7b270148eb80>
#> 
#> $dparse_free_BinaryTables
#> <pointer: 0x7b270148eb60>
#> 
#> $dparse_read_binary_tables_from_string
#> <pointer: 0x7b270148eb40>
#> 
#> $dparse_read_binary_tables_from_file
#> <pointer: 0x7b270148eb20>
#> 
#> $dparse_read_binary_tables
#> <pointer: 0x7b270148eac0>
#> 
#> $dparse_ambiguity_count_fn
#> <pointer: 0x7b270148d720>
#> 
#> $dparse_mkdparse_from_string
#> <pointer: 0x7b2701487270>
#> 
#> $dparse_mkdparse
#> <pointer: 0x7b2701487260>
#> 
#> $dparse_free_Action
#> <pointer: 0x7b27014866c0>
#> 
#> $dparse_goto_State
#> <pointer: 0x7b2701486730>
#> 
#> $dparse_elem_symbol
#> <pointer: 0x7b27014866a0>
#> 
#> $dparse_sort_VecAction
#> <pointer: 0x7b2701486700>
#> 
#> $dparse_build_LR_tables
#> <pointer: 0x7b2701486790>
#> 
#> $dparse_build_scanners
#> <pointer: 0x7b2701484620>
#> 
#> $dparse_state_for_declaration
#> <pointer: 0x7b270147f820>
#> 
#> $dparse_initialize_productions
#> <pointer: 0x7b270147ee50>
#> 
#> $dparse_rep_EBNF
#> <pointer: 0x7b270147ec70>
#> 
#> $dparse_plus_EBNF
#> <pointer: 0x7b270147e790>
#> 
#> $dparse_star_EBNF
#> <pointer: 0x7b270147e340>
#> 
#> $dparse_conditional_EBNF
#> <pointer: 0x7b270147e110>
#> 
#> $dparse_find_pass
#> <pointer: 0x7b270147d9e0>
#> 
#> $dparse_add_pass_code
#> <pointer: 0x7b270147dbd0>
#> 
#> $dparse_add_pass
#> <pointer: 0x7b270147dab0>
#> 
#> $dparse_add_declaration
#> <pointer: 0x7b270147d8b0>
#> 
#> $dparse_dup_elem
#> <pointer: 0x7b270147d6b0>
#> 
#> $dparse_new_internal_production
#> <pointer: 0x7b270147df70>
#> 
#> $dparse_add_global_code
#> <pointer: 0x7b270147d730>
#> 
#> $dparse_new_code
#> <pointer: 0x7b270147d690>
#> 
#> $dparse_new_token
#> <pointer: 0x7b270147d5d0>
#> 
#> $dparse_new_ident
#> <pointer: 0x7b270147d500>
#> 
#> $dparse_new_utf8_char
#> <pointer: 0x7b270147d2e0>
#> 
#> $dparse_new_string
#> <pointer: 0x7b270147cf50>
#> 
#> $dparse_new_production
#> <pointer: 0x7b270147dea0>
#> 
#> $dparse_new_declaration
#> <pointer: 0x7b270147d810>
#> 
#> $dparse_new_elem_nterm
#> <pointer: 0x7b270147c7c0>
#> 
#> $dparse_new_rule
#> <pointer: 0x7b270147c760>
#> 
#> $dparse_lookup_production
#> <pointer: 0x7b270147de30>
#> 
#> $dparse_print_term
#> <pointer: 0x7b270147ee90>
#> 
#> $dparse_print_rule
#> <pointer: 0x7b270147f100>
#> 
#> $dparse_print_states
#> <pointer: 0x7b270147f470>
#> 
#> $dparse_print_rdebug_grammar
#> <pointer: 0x7b27014816c0>
#> 
#> $dparse_print_grammar
#> <pointer: 0x7b270147f190>
#> 
#> $dparse_parse_grammar
#> <pointer: 0x7b2701480620>
#> 
#> $dparse_build_grammar
#> <pointer: 0x7b27014807a0>
#> 
#> $dparse_free_D_Grammar
#> <pointer: 0x7b270147fe70>
#> 
#> $dparse_new_D_Grammar
#> <pointer: 0x7b270147fe20>
#> 
#> $dparse_print_scope
#> <pointer: 0x7b270147c2f0>
#> 
#> $dparse_next_D_Sym_in_Scope
#> <pointer: 0x7b270147c110>
#> 
#> $dparse_find_D_Sym_in_Scope
#> <pointer: 0x7b270147c090>
#> 
#> $dparse_current_D_Sym
#> <pointer: 0x7b270147be10>
#> 
#> $dparse_update_additional_D_Sym
#> <pointer: 0x7b270147c1d0>
#> 
#> $dparse_update_D_Sym
#> <pointer: 0x7b270147c230>
#> 
#> $dparse_find_global_D_Sym
#> <pointer: 0x7b270147c010>
#> 
#> $dparse_find_D_Sym
#> <pointer: 0x7b270147bfb0>
#> 
#> $dparse_new_D_Sym
#> <pointer: 0x7b270147bd40>
#> 
#> $dparse_free_D_Scope
#> <pointer: 0x7b270147bc10>
#> 
#> $dparse_scope_D_Scope
#> <pointer: 0x7b270147bbb0>
#> 
#> $dparse_global_D_Scope
#> <pointer: 0x7b270147bb90>
#> 
#> $dparse_equiv_D_Scope
#> <pointer: 0x7b270147ba90>
#> 
#> $dparse_commit_D_Scope
#> <pointer: 0x7b270147be50>
#> 
#> $dparse_enter_D_Scope
#> <pointer: 0x7b270147bb30>
#> 
#> $dparse_new_D_Scope
#> <pointer: 0x7b270147b9d0>
#> 
#> $dparse_parse_whitespace
#> <pointer: 0x7b270148d5a0>
#> 
#> $dparse_d_dup_pathname_str
#> <pointer: 0x7b270148f650>
#> 
#> $dparse_resolve_amb_greedy
#> <pointer: 0x7b270148d630>
#> 
#> $dparse_d_pass
#> <pointer: 0x7b270148d740>
#> 
#> $dparse_d_ws_after
#> <pointer: 0x7b270148a950>
#> 
#> $dparse_d_ws_before
#> <pointer: 0x7b270148a930>
#> 
#> $dparse_d_find_in_tree
#> <pointer: 0x7b270148a8d0>
#> 
#> $dparse_d_get_child
#> <pointer: 0x7b270148a870>
#> 
#> $dparse_d_get_number_of_children
#> <pointer: 0x7b270148a8b0>
#> 
#> $dparse_free_D_ParseTreeBelow
#> <pointer: 0x7b270148d700>
#> 
#> $dparse_free_D_ParseNode
#> <pointer: 0x7b270148da20>
#> 
#> $dparse_dparse
#> <pointer: 0x7b270148df10>
#> 
#> $dparse_free_D_Parser
#> <pointer: 0x7b270148d8e0>
#> 
#> $dparse_new_D_Parser
#> <pointer: 0x7b270148d810>
#> 
```
