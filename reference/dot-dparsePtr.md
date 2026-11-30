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
#> <pointer: 0x7679344244f0>
#> 
#> $dparse_dparse_sexp
#> <pointer: 0x767934424570>
#> 
#> $dparse_set_d_file_name
#> <pointer: 0x76793440e550>
#> 
#> $dparse_get_d_debug_level
#> <pointer: 0x76793440e540>
#> 
#> $dparse_get_d_verbose_level
#> <pointer: 0x76793440e520>
#> 
#> $dparse_get_d_use_file_name
#> <pointer: 0x76793440e500>
#> 
#> $dparse_get_d_rdebug_grammar_level
#> <pointer: 0x76793440e4e0>
#> 
#> $dparse_get_d_use_r_headers
#> <pointer: 0x76793440e4c0>
#> 
#> $dparse_set_d_debug_level
#> <pointer: 0x76793440e530>
#> 
#> $dparse_set_d_verbose_level
#> <pointer: 0x76793440e510>
#> 
#> $dparse_set_d_use_file_name
#> <pointer: 0x76793440e4f0>
#> 
#> $dparse_set_d_rdebug_grammar_level
#> <pointer: 0x76793440e4d0>
#> 
#> $dparse_set_d_use_r_headers
#> <pointer: 0x76793440e4b0>
#> 
#> $dparse_write_binary_tables_to_string
#> <pointer: 0x76793442f3b0>
#> 
#> $dparse_write_binary_tables_to_file
#> <pointer: 0x76793442f370>
#> 
#> $dparse_write_binary_tables
#> <pointer: 0x76793442f330>
#> 
#> $dparse_write_c_tables
#> <pointer: 0x76793442f2f0>
#> 
#> $dparse_escape_string_single_quote
#> <pointer: 0x7679344264a0>
#> 
#> $dparse_escape_string
#> <pointer: 0x767934426490>
#> 
#> $dparse_int_list_dup
#> <pointer: 0x767934426410>
#> 
#> $dparse_int_list_intersect
#> <pointer: 0x7679344263a0>
#> 
#> $dparse_int_list_diff
#> <pointer: 0x767934426310>
#> 
#> $dparse_d_free
#> <pointer: 0x7679344264b0>
#> 
#> $dparse_strhashl
#> <pointer: 0x767934425740>
#> 
#> $dparse_dup_str
#> <pointer: 0x767934425680>
#> 
#> $dparse_sbuf_read
#> <pointer: 0x767934425910>
#> 
#> $dparse_buf_read
#> <pointer: 0x7679344257c0>
#> 
#> $dparse_set_to_vec
#> <pointer: 0x767934426250>
#> 
#> $dparse_set_union_fn
#> <pointer: 0x767934426030>
#> 
#> $dparse_set_union
#> <pointer: 0x767934425e60>
#> 
#> $dparse_set_add
#> <pointer: 0x767934425ed0>
#> 
#> $dparse_set_find
#> <pointer: 0x767934425e10>
#> 
#> $dparse_vec_eq
#> <pointer: 0x767934425d10>
#> 
#> $dparse_vec_add_internal
#> <pointer: 0x767934425bd0>
#> 
#> $dparse_scan_buffer
#> <pointer: 0x767934424c00>
#> 
#> $dparse_free_BinaryTables
#> <pointer: 0x767934424be0>
#> 
#> $dparse_read_binary_tables_from_string
#> <pointer: 0x767934424bc0>
#> 
#> $dparse_read_binary_tables_from_file
#> <pointer: 0x767934424ba0>
#> 
#> $dparse_read_binary_tables
#> <pointer: 0x767934424b40>
#> 
#> $dparse_ambiguity_count_fn
#> <pointer: 0x7679344237a0>
#> 
#> $dparse_mkdparse_from_string
#> <pointer: 0x76793441d270>
#> 
#> $dparse_mkdparse
#> <pointer: 0x76793441d260>
#> 
#> $dparse_free_Action
#> <pointer: 0x76793441c6c0>
#> 
#> $dparse_goto_State
#> <pointer: 0x76793441c730>
#> 
#> $dparse_elem_symbol
#> <pointer: 0x76793441c6a0>
#> 
#> $dparse_sort_VecAction
#> <pointer: 0x76793441c700>
#> 
#> $dparse_build_LR_tables
#> <pointer: 0x76793441c790>
#> 
#> $dparse_build_scanners
#> <pointer: 0x76793441a620>
#> 
#> $dparse_state_for_declaration
#> <pointer: 0x767934415820>
#> 
#> $dparse_initialize_productions
#> <pointer: 0x767934414e50>
#> 
#> $dparse_rep_EBNF
#> <pointer: 0x767934414c70>
#> 
#> $dparse_plus_EBNF
#> <pointer: 0x767934414790>
#> 
#> $dparse_star_EBNF
#> <pointer: 0x767934414340>
#> 
#> $dparse_conditional_EBNF
#> <pointer: 0x767934414110>
#> 
#> $dparse_find_pass
#> <pointer: 0x7679344139e0>
#> 
#> $dparse_add_pass_code
#> <pointer: 0x767934413bd0>
#> 
#> $dparse_add_pass
#> <pointer: 0x767934413ab0>
#> 
#> $dparse_add_declaration
#> <pointer: 0x7679344138b0>
#> 
#> $dparse_dup_elem
#> <pointer: 0x7679344136b0>
#> 
#> $dparse_new_internal_production
#> <pointer: 0x767934413f70>
#> 
#> $dparse_add_global_code
#> <pointer: 0x767934413730>
#> 
#> $dparse_new_code
#> <pointer: 0x767934413690>
#> 
#> $dparse_new_token
#> <pointer: 0x7679344135d0>
#> 
#> $dparse_new_ident
#> <pointer: 0x767934413500>
#> 
#> $dparse_new_utf8_char
#> <pointer: 0x7679344132e0>
#> 
#> $dparse_new_string
#> <pointer: 0x767934412f50>
#> 
#> $dparse_new_production
#> <pointer: 0x767934413ea0>
#> 
#> $dparse_new_declaration
#> <pointer: 0x767934413810>
#> 
#> $dparse_new_elem_nterm
#> <pointer: 0x7679344127c0>
#> 
#> $dparse_new_rule
#> <pointer: 0x767934412760>
#> 
#> $dparse_lookup_production
#> <pointer: 0x767934413e30>
#> 
#> $dparse_print_term
#> <pointer: 0x767934414e90>
#> 
#> $dparse_print_rule
#> <pointer: 0x767934415100>
#> 
#> $dparse_print_states
#> <pointer: 0x767934415470>
#> 
#> $dparse_print_rdebug_grammar
#> <pointer: 0x7679344176c0>
#> 
#> $dparse_print_grammar
#> <pointer: 0x767934415190>
#> 
#> $dparse_parse_grammar
#> <pointer: 0x767934416620>
#> 
#> $dparse_build_grammar
#> <pointer: 0x7679344167a0>
#> 
#> $dparse_free_D_Grammar
#> <pointer: 0x767934415e70>
#> 
#> $dparse_new_D_Grammar
#> <pointer: 0x767934415e20>
#> 
#> $dparse_print_scope
#> <pointer: 0x7679344122f0>
#> 
#> $dparse_next_D_Sym_in_Scope
#> <pointer: 0x767934412110>
#> 
#> $dparse_find_D_Sym_in_Scope
#> <pointer: 0x767934412090>
#> 
#> $dparse_current_D_Sym
#> <pointer: 0x767934411e10>
#> 
#> $dparse_update_additional_D_Sym
#> <pointer: 0x7679344121d0>
#> 
#> $dparse_update_D_Sym
#> <pointer: 0x767934412230>
#> 
#> $dparse_find_global_D_Sym
#> <pointer: 0x767934412010>
#> 
#> $dparse_find_D_Sym
#> <pointer: 0x767934411fb0>
#> 
#> $dparse_new_D_Sym
#> <pointer: 0x767934411d40>
#> 
#> $dparse_free_D_Scope
#> <pointer: 0x767934411c10>
#> 
#> $dparse_scope_D_Scope
#> <pointer: 0x767934411bb0>
#> 
#> $dparse_global_D_Scope
#> <pointer: 0x767934411b90>
#> 
#> $dparse_equiv_D_Scope
#> <pointer: 0x767934411a90>
#> 
#> $dparse_commit_D_Scope
#> <pointer: 0x767934411e50>
#> 
#> $dparse_enter_D_Scope
#> <pointer: 0x767934411b30>
#> 
#> $dparse_new_D_Scope
#> <pointer: 0x7679344119d0>
#> 
#> $dparse_parse_whitespace
#> <pointer: 0x767934423620>
#> 
#> $dparse_d_dup_pathname_str
#> <pointer: 0x7679344256d0>
#> 
#> $dparse_resolve_amb_greedy
#> <pointer: 0x7679344236b0>
#> 
#> $dparse_d_pass
#> <pointer: 0x7679344237c0>
#> 
#> $dparse_d_ws_after
#> <pointer: 0x7679344209f0>
#> 
#> $dparse_d_ws_before
#> <pointer: 0x7679344209d0>
#> 
#> $dparse_d_find_in_tree
#> <pointer: 0x767934420970>
#> 
#> $dparse_d_get_child
#> <pointer: 0x767934420910>
#> 
#> $dparse_d_get_number_of_children
#> <pointer: 0x767934420950>
#> 
#> $dparse_free_D_ParseTreeBelow
#> <pointer: 0x767934423780>
#> 
#> $dparse_free_D_ParseNode
#> <pointer: 0x767934423aa0>
#> 
#> $dparse_dparse
#> <pointer: 0x767934423f90>
#> 
#> $dparse_free_D_Parser
#> <pointer: 0x767934423960>
#> 
#> $dparse_new_D_Parser
#> <pointer: 0x767934423890>
#> 
```
