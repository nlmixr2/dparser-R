{
#include "stdio.h"
#include "string.h"
#include "stdlib.h"
/* "%.*s" arguments for the text [s, e); prints it without a copy */
#define XSTR(s, e) (int)((e) - (s)), (s)
}
top: A ( B C { Rprintf("%.*s\n", XSTR($n.start_loc.s, $n.end)); } ) D;
A: 'A';
B: 'B';
C: 'C';
D: 'D';
whitespace: "[\t\n ]";
