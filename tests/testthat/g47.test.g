{
#include "stdio.h"
#include "string.h"
#include "stdlib.h"
/* "%.*s" arguments for the text [s, e); prints it without a copy */
#define XSTR(s, e) (int)((e) - (s)), (s)
}
top: ( block explicit_space? )+;
explicit_space : "[ \n]+";
block : para { Rprintf("BLOCK(%.*s)\n", XSTR($n.start_loc.s, $n.end)); }
      | list { Rprintf("BLOCK(%.*s)\n", XSTR($n.start_loc.s, $n.end)); };
list : list_item+ { Rprintf("LIST(%.*s)\n", XSTR($n.start_loc.s, $n.end)); };
list_item : "%?---" para_within_list+ { Rprintf("ITEM(%.*s)\n", XSTR($n.start_loc.s, $n.end)); };
para_within_list : "[a-zA-Z0-9 ,]+\." { Rprintf("PARA(%.*s)\n", XSTR($n.start_loc.s, $n.end)); };
para : '%' para_within_list { Rprintf("BARE\n"); };
whitespace: "[\t\n]";
