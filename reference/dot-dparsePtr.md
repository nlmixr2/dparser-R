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
#> <pointer: 0x7f7c015a1830>
#> 
#> $dparse_dparse_sexp
#> <pointer: 0x7f7c015a18b0>
#> 
#> $dparse_set_d_file_name
#> <pointer: 0x7f7c0158b550>
#> 
#> $dparse_get_d_debug_level
#> <pointer: 0x7f7c0158b540>
#> 
#> $dparse_get_d_verbose_level
#> <pointer: 0x7f7c0158b520>
#> 
#> $dparse_get_d_use_file_name
#> <pointer: 0x7f7c0158b500>
#> 
#> $dparse_get_d_rdebug_grammar_level
#> <pointer: 0x7f7c0158b4e0>
#> 
#> $dparse_get_d_use_r_headers
#> <pointer: 0x7f7c0158b4c0>
#> 
#> $dparse_set_d_debug_level
#> <pointer: 0x7f7c0158b530>
#> 
#> $dparse_set_d_verbose_level
#> <pointer: 0x7f7c0158b510>
#> 
#> $dparse_set_d_use_file_name
#> <pointer: 0x7f7c0158b4f0>
#> 
#> $dparse_set_d_rdebug_grammar_level
#> <pointer: 0x7f7c0158b4d0>
#> 
#> $dparse_set_d_use_r_headers
#> <pointer: 0x7f7c0158b4b0>
#> 
#> $dparse_write_binary_tables_to_string
#> <pointer: 0x7f7c015ac6f0>
#> 
#> $dparse_write_binary_tables_to_file
#> <pointer: 0x7f7c015ac6b0>
#> 
#> $dparse_write_binary_tables
#> <pointer: 0x7f7c015ac670>
#> 
#> $dparse_write_c_tables
#> <pointer: 0x7f7c015ac630>
#> 
#> $dparse_escape_string_single_quote
#> <pointer: 0x7f7c015a37e0>
#> 
#> $dparse_escape_string
#> <pointer: 0x7f7c015a37d0>
#> 
#> $dparse_int_list_dup
#> <pointer: 0x7f7c015a3750>
#> 
#> $dparse_int_list_intersect
#> <pointer: 0x7f7c015a36e0>
#> 
#> $dparse_int_list_diff
#> <pointer: 0x7f7c015a3650>
#> 
#> $dparse_d_free
#> <pointer: 0x7f7c015a37f0>
#> 
#> $dparse_strhashl
#> <pointer: 0x7f7c015a2a80>
#> 
#> $dparse_dup_str
#> <pointer: 0x7f7c015a29c0>
#> 
#> $dparse_sbuf_read
#> <pointer: 0x7f7c015a2c50>
#> 
#> $dparse_buf_read
#> <pointer: 0x7f7c015a2b00>
#> 
#> $dparse_set_to_vec
#> <pointer: 0x7f7c015a3590>
#> 
#> $dparse_set_union_fn
#> <pointer: 0x7f7c015a3370>
#> 
#> $dparse_set_union
#> <pointer: 0x7f7c015a31a0>
#> 
#> $dparse_set_add
#> <pointer: 0x7f7c015a3210>
#> 
#> $dparse_set_find
#> <pointer: 0x7f7c015a3150>
#> 
#> $dparse_vec_eq
#> <pointer: 0x7f7c015a3050>
#> 
#> $dparse_vec_add_internal
#> <pointer: 0x7f7c015a2f10>
#> 
#> $dparse_scan_buffer
#> <pointer: 0x7f7c015a1f40>
#> 
#> $dparse_free_BinaryTables
#> <pointer: 0x7f7c015a1f20>
#> 
#> $dparse_read_binary_tables_from_string
#> <pointer: 0x7f7c015a1f00>
#> 
#> $dparse_read_binary_tables_from_file
#> <pointer: 0x7f7c015a1ee0>
#> 
#> $dparse_read_binary_tables
#> <pointer: 0x7f7c015a1e80>
#> 
#> $dparse_ambiguity_count_fn
#> <pointer: 0x7f7c015a0ae0>
#> 
#> $dparse_mkdparse_from_string
#> <pointer: 0x7f7c0159a5b0>
#> 
#> $dparse_mkdparse
#> <pointer: 0x7f7c0159a5a0>
#> 
#> $dparse_free_Action
#> <pointer: 0x7f7c015995a0>
#> 
#> $dparse_goto_State
#> <pointer: 0x7f7c01599610>
#> 
#> $dparse_elem_symbol
#> <pointer: 0x7f7c01599580>
#> 
#> $dparse_sort_VecAction
#> <pointer: 0x7f7c015995e0>
#> 
#> $dparse_build_LR_tables
#> <pointer: 0x7f7c01599670>
#> 
#> $dparse_build_scanners
#> <pointer: 0x7f7c015976c0>
#> 
#> $dparse_state_for_declaration
#> <pointer: 0x7f7c015928a0>
#> 
#> $dparse_initialize_productions
#> <pointer: 0x7f7c01591ed0>
#> 
#> $dparse_rep_EBNF
#> <pointer: 0x7f7c01591cf0>
#> 
#> $dparse_plus_EBNF
#> <pointer: 0x7f7c01591810>
#> 
#> $dparse_star_EBNF
#> <pointer: 0x7f7c015913c0>
#> 
#> $dparse_conditional_EBNF
#> <pointer: 0x7f7c01591190>
#> 
#> $dparse_find_pass
#> <pointer: 0x7f7c01590a60>
#> 
#> $dparse_add_pass_code
#> <pointer: 0x7f7c01590c50>
#> 
#> $dparse_add_pass
#> <pointer: 0x7f7c01590b30>
#> 
#> $dparse_add_declaration
#> <pointer: 0x7f7c01590930>
#> 
#> $dparse_dup_elem
#> <pointer: 0x7f7c01590730>
#> 
#> $dparse_new_internal_production
#> <pointer: 0x7f7c01590ff0>
#> 
#> $dparse_add_global_code
#> <pointer: 0x7f7c015907b0>
#> 
#> $dparse_new_code
#> <pointer: 0x7f7c01590710>
#> 
#> $dparse_new_token
#> <pointer: 0x7f7c01590650>
#> 
#> $dparse_new_ident
#> <pointer: 0x7f7c01590580>
#> 
#> $dparse_new_utf8_char
#> <pointer: 0x7f7c01590360>
#> 
#> $dparse_new_string
#> <pointer: 0x7f7c0158ffd0>
#> 
#> $dparse_new_production
#> <pointer: 0x7f7c01590f20>
#> 
#> $dparse_new_declaration
#> <pointer: 0x7f7c01590890>
#> 
#> $dparse_new_elem_nterm
#> <pointer: 0x7f7c0158f840>
#> 
#> $dparse_new_rule
#> <pointer: 0x7f7c0158f7e0>
#> 
#> $dparse_lookup_production
#> <pointer: 0x7f7c01590eb0>
#> 
#> $dparse_print_term
#> <pointer: 0x7f7c01591f10>
#> 
#> $dparse_print_rule
#> <pointer: 0x7f7c01592180>
#> 
#> $dparse_print_states
#> <pointer: 0x7f7c015924f0>
#> 
#> $dparse_print_rdebug_grammar
#> <pointer: 0x7f7c01594740>
#> 
#> $dparse_print_grammar
#> <pointer: 0x7f7c01592210>
#> 
#> $dparse_parse_grammar
#> <pointer: 0x7f7c015936a0>
#> 
#> $dparse_build_grammar
#> <pointer: 0x7f7c01593820>
#> 
#> $dparse_free_D_Grammar
#> <pointer: 0x7f7c01592ef0>
#> 
#> $dparse_new_D_Grammar
#> <pointer: 0x7f7c01592ea0>
#> 
#> $dparse_print_scope
#> <pointer: 0x7f7c0158f370>
#> 
#> $dparse_next_D_Sym_in_Scope
#> <pointer: 0x7f7c0158f160>
#> 
#> $dparse_find_D_Sym_in_Scope
#> <pointer: 0x7f7c0158f0e0>
#> 
#> $dparse_current_D_Sym
#> <pointer: 0x7f7c0158ee50>
#> 
#> $dparse_update_additional_D_Sym
#> <pointer: 0x7f7c0158f220>
#> 
#> $dparse_update_D_Sym
#> <pointer: 0x7f7c0158f2a0>
#> 
#> $dparse_find_global_D_Sym
#> <pointer: 0x7f7c0158f060>
#> 
#> $dparse_find_D_Sym
#> <pointer: 0x7f7c0158f000>
#> 
#> $dparse_new_D_Sym
#> <pointer: 0x7f7c0158ed80>
#> 
#> $dparse_free_D_Scope
#> <pointer: 0x7f7c0158ec50>
#> 
#> $dparse_scope_D_Scope
#> <pointer: 0x7f7c0158ebf0>
#> 
#> $dparse_global_D_Scope
#> <pointer: 0x7f7c0158ebd0>
#> 
#> $dparse_equiv_D_Scope
#> <pointer: 0x7f7c0158eae0>
#> 
#> $dparse_commit_D_Scope
#> <pointer: 0x7f7c0158eea0>
#> 
#> $dparse_enter_D_Scope
#> <pointer: 0x7f7c0158eb70>
#> 
#> $dparse_new_D_Scope
#> <pointer: 0x7f7c0158ea20>
#> 
#> $dparse_parse_whitespace
#> <pointer: 0x7f7c015a0960>
#> 
#> $dparse_d_dup_pathname_str
#> <pointer: 0x7f7c015a2a10>
#> 
#> $dparse_resolve_amb_greedy
#> <pointer: 0x7f7c015a09f0>
#> 
#> $dparse_d_pass
#> <pointer: 0x7f7c015a0b00>
#> 
#> $dparse_d_ws_after
#> <pointer: 0x7f7c0159dd30>
#> 
#> $dparse_d_ws_before
#> <pointer: 0x7f7c0159dd10>
#> 
#> $dparse_d_find_in_tree
#> <pointer: 0x7f7c0159dcb0>
#> 
#> $dparse_d_get_child
#> <pointer: 0x7f7c0159dc50>
#> 
#> $dparse_d_get_number_of_children
#> <pointer: 0x7f7c0159dc90>
#> 
#> $dparse_free_D_ParseTreeBelow
#> <pointer: 0x7f7c015a0ac0>
#> 
#> $dparse_free_D_ParseNode
#> <pointer: 0x7f7c015a0de0>
#> 
#> $dparse_dparse
#> <pointer: 0x7f7c015a12d0>
#> 
#> $dparse_free_D_Parser
#> <pointer: 0x7f7c015a0ca0>
#> 
#> $dparse_new_D_Parser
#> <pointer: 0x7f7c015a0bd0>
#> 
```
