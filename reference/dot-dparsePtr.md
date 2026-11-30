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
#> <pointer: 0x7280f12e48b0>
#> 
#> $dparse_dparse_sexp
#> <pointer: 0x7280f12e4930>
#> 
#> $dparse_set_d_file_name
#> <pointer: 0x7280f12ce550>
#> 
#> $dparse_get_d_debug_level
#> <pointer: 0x7280f12ce540>
#> 
#> $dparse_get_d_verbose_level
#> <pointer: 0x7280f12ce520>
#> 
#> $dparse_get_d_use_file_name
#> <pointer: 0x7280f12ce500>
#> 
#> $dparse_get_d_rdebug_grammar_level
#> <pointer: 0x7280f12ce4e0>
#> 
#> $dparse_get_d_use_r_headers
#> <pointer: 0x7280f12ce4c0>
#> 
#> $dparse_set_d_debug_level
#> <pointer: 0x7280f12ce530>
#> 
#> $dparse_set_d_verbose_level
#> <pointer: 0x7280f12ce510>
#> 
#> $dparse_set_d_use_file_name
#> <pointer: 0x7280f12ce4f0>
#> 
#> $dparse_set_d_rdebug_grammar_level
#> <pointer: 0x7280f12ce4d0>
#> 
#> $dparse_set_d_use_r_headers
#> <pointer: 0x7280f12ce4b0>
#> 
#> $dparse_write_binary_tables_to_string
#> <pointer: 0x7280f12ef770>
#> 
#> $dparse_write_binary_tables_to_file
#> <pointer: 0x7280f12ef730>
#> 
#> $dparse_write_binary_tables
#> <pointer: 0x7280f12ef6f0>
#> 
#> $dparse_write_c_tables
#> <pointer: 0x7280f12ef6b0>
#> 
#> $dparse_escape_string_single_quote
#> <pointer: 0x7280f12e6860>
#> 
#> $dparse_escape_string
#> <pointer: 0x7280f12e6850>
#> 
#> $dparse_int_list_dup
#> <pointer: 0x7280f12e67d0>
#> 
#> $dparse_int_list_intersect
#> <pointer: 0x7280f12e6760>
#> 
#> $dparse_int_list_diff
#> <pointer: 0x7280f12e66d0>
#> 
#> $dparse_d_free
#> <pointer: 0x7280f12e6870>
#> 
#> $dparse_strhashl
#> <pointer: 0x7280f12e5b00>
#> 
#> $dparse_dup_str
#> <pointer: 0x7280f12e5a40>
#> 
#> $dparse_sbuf_read
#> <pointer: 0x7280f12e5cd0>
#> 
#> $dparse_buf_read
#> <pointer: 0x7280f12e5b80>
#> 
#> $dparse_set_to_vec
#> <pointer: 0x7280f12e6610>
#> 
#> $dparse_set_union_fn
#> <pointer: 0x7280f12e63f0>
#> 
#> $dparse_set_union
#> <pointer: 0x7280f12e6220>
#> 
#> $dparse_set_add
#> <pointer: 0x7280f12e6290>
#> 
#> $dparse_set_find
#> <pointer: 0x7280f12e61d0>
#> 
#> $dparse_vec_eq
#> <pointer: 0x7280f12e60d0>
#> 
#> $dparse_vec_add_internal
#> <pointer: 0x7280f12e5f90>
#> 
#> $dparse_scan_buffer
#> <pointer: 0x7280f12e4fc0>
#> 
#> $dparse_free_BinaryTables
#> <pointer: 0x7280f12e4fa0>
#> 
#> $dparse_read_binary_tables_from_string
#> <pointer: 0x7280f12e4f80>
#> 
#> $dparse_read_binary_tables_from_file
#> <pointer: 0x7280f12e4f60>
#> 
#> $dparse_read_binary_tables
#> <pointer: 0x7280f12e4f00>
#> 
#> $dparse_ambiguity_count_fn
#> <pointer: 0x7280f12e3b60>
#> 
#> $dparse_mkdparse_from_string
#> <pointer: 0x7280f12dd630>
#> 
#> $dparse_mkdparse
#> <pointer: 0x7280f12dd620>
#> 
#> $dparse_free_Action
#> <pointer: 0x7280f12dc620>
#> 
#> $dparse_goto_State
#> <pointer: 0x7280f12dc690>
#> 
#> $dparse_elem_symbol
#> <pointer: 0x7280f12dc600>
#> 
#> $dparse_sort_VecAction
#> <pointer: 0x7280f12dc660>
#> 
#> $dparse_build_LR_tables
#> <pointer: 0x7280f12dc6f0>
#> 
#> $dparse_build_scanners
#> <pointer: 0x7280f12da740>
#> 
#> $dparse_state_for_declaration
#> <pointer: 0x7280f12d5920>
#> 
#> $dparse_initialize_productions
#> <pointer: 0x7280f12d4f50>
#> 
#> $dparse_rep_EBNF
#> <pointer: 0x7280f12d4d70>
#> 
#> $dparse_plus_EBNF
#> <pointer: 0x7280f12d4890>
#> 
#> $dparse_star_EBNF
#> <pointer: 0x7280f12d4440>
#> 
#> $dparse_conditional_EBNF
#> <pointer: 0x7280f12d4210>
#> 
#> $dparse_find_pass
#> <pointer: 0x7280f12d3ae0>
#> 
#> $dparse_add_pass_code
#> <pointer: 0x7280f12d3cd0>
#> 
#> $dparse_add_pass
#> <pointer: 0x7280f12d3bb0>
#> 
#> $dparse_add_declaration
#> <pointer: 0x7280f12d39b0>
#> 
#> $dparse_dup_elem
#> <pointer: 0x7280f12d37b0>
#> 
#> $dparse_new_internal_production
#> <pointer: 0x7280f12d4070>
#> 
#> $dparse_add_global_code
#> <pointer: 0x7280f12d3830>
#> 
#> $dparse_new_code
#> <pointer: 0x7280f12d3790>
#> 
#> $dparse_new_token
#> <pointer: 0x7280f12d36d0>
#> 
#> $dparse_new_ident
#> <pointer: 0x7280f12d3600>
#> 
#> $dparse_new_utf8_char
#> <pointer: 0x7280f12d33e0>
#> 
#> $dparse_new_string
#> <pointer: 0x7280f12d3050>
#> 
#> $dparse_new_production
#> <pointer: 0x7280f12d3fa0>
#> 
#> $dparse_new_declaration
#> <pointer: 0x7280f12d3910>
#> 
#> $dparse_new_elem_nterm
#> <pointer: 0x7280f12d28c0>
#> 
#> $dparse_new_rule
#> <pointer: 0x7280f12d2860>
#> 
#> $dparse_lookup_production
#> <pointer: 0x7280f12d3f30>
#> 
#> $dparse_print_term
#> <pointer: 0x7280f12d4f90>
#> 
#> $dparse_print_rule
#> <pointer: 0x7280f12d5200>
#> 
#> $dparse_print_states
#> <pointer: 0x7280f12d5570>
#> 
#> $dparse_print_rdebug_grammar
#> <pointer: 0x7280f12d77c0>
#> 
#> $dparse_print_grammar
#> <pointer: 0x7280f12d5290>
#> 
#> $dparse_parse_grammar
#> <pointer: 0x7280f12d6720>
#> 
#> $dparse_build_grammar
#> <pointer: 0x7280f12d68a0>
#> 
#> $dparse_free_D_Grammar
#> <pointer: 0x7280f12d5f70>
#> 
#> $dparse_new_D_Grammar
#> <pointer: 0x7280f12d5f20>
#> 
#> $dparse_print_scope
#> <pointer: 0x7280f12d23f0>
#> 
#> $dparse_next_D_Sym_in_Scope
#> <pointer: 0x7280f12d21e0>
#> 
#> $dparse_find_D_Sym_in_Scope
#> <pointer: 0x7280f12d2160>
#> 
#> $dparse_current_D_Sym
#> <pointer: 0x7280f12d1ed0>
#> 
#> $dparse_update_additional_D_Sym
#> <pointer: 0x7280f12d22a0>
#> 
#> $dparse_update_D_Sym
#> <pointer: 0x7280f12d2320>
#> 
#> $dparse_find_global_D_Sym
#> <pointer: 0x7280f12d20e0>
#> 
#> $dparse_find_D_Sym
#> <pointer: 0x7280f12d2080>
#> 
#> $dparse_new_D_Sym
#> <pointer: 0x7280f12d1e00>
#> 
#> $dparse_free_D_Scope
#> <pointer: 0x7280f12d1cd0>
#> 
#> $dparse_scope_D_Scope
#> <pointer: 0x7280f12d1c70>
#> 
#> $dparse_global_D_Scope
#> <pointer: 0x7280f12d1c50>
#> 
#> $dparse_equiv_D_Scope
#> <pointer: 0x7280f12d1b60>
#> 
#> $dparse_commit_D_Scope
#> <pointer: 0x7280f12d1f20>
#> 
#> $dparse_enter_D_Scope
#> <pointer: 0x7280f12d1bf0>
#> 
#> $dparse_new_D_Scope
#> <pointer: 0x7280f12d1aa0>
#> 
#> $dparse_parse_whitespace
#> <pointer: 0x7280f12e39e0>
#> 
#> $dparse_d_dup_pathname_str
#> <pointer: 0x7280f12e5a90>
#> 
#> $dparse_resolve_amb_greedy
#> <pointer: 0x7280f12e3a70>
#> 
#> $dparse_d_pass
#> <pointer: 0x7280f12e3b80>
#> 
#> $dparse_d_ws_after
#> <pointer: 0x7280f12e0db0>
#> 
#> $dparse_d_ws_before
#> <pointer: 0x7280f12e0d90>
#> 
#> $dparse_d_find_in_tree
#> <pointer: 0x7280f12e0d30>
#> 
#> $dparse_d_get_child
#> <pointer: 0x7280f12e0cd0>
#> 
#> $dparse_d_get_number_of_children
#> <pointer: 0x7280f12e0d10>
#> 
#> $dparse_free_D_ParseTreeBelow
#> <pointer: 0x7280f12e3b40>
#> 
#> $dparse_free_D_ParseNode
#> <pointer: 0x7280f12e3e60>
#> 
#> $dparse_dparse
#> <pointer: 0x7280f12e4350>
#> 
#> $dparse_free_D_Parser
#> <pointer: 0x7280f12e3d20>
#> 
#> $dparse_new_D_Parser
#> <pointer: 0x7280f12e3c50>
#> 
```
