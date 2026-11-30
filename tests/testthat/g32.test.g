{
#include <string.h>
#include <stdio.h>
#include <stdlib.h>

/* "%.*s" arguments for the text [s, e); prints it without a copy */
#define XSTR(s, e) (int)((e) - (s)), (s)
}

translation_unit: statement*;
 
statement 
  : expression ';' 
  { Rprintf("(%.*s)expression ;(%.*s)", 
           XSTR(d_ws_before(${parser}, &$n), $n.start_loc.s),
           XSTR($n.end, d_ws_after(${parser}, &$n)));
  }
  ;

expression 
  : identifier '=' expression $right 1
  { Rprintf("(%.*s)= in expression(%.*s)", 
           XSTR(d_ws_before(${parser}, &$n1), $n1.start_loc.s),
           XSTR($n1.end, d_ws_after(${parser}, &$n1))); 
  }
  | integer 
  { Rprintf("(%.*s)expression: integer(%.*s)", 
           XSTR(d_ws_before(${parser}, &$n0), $n0.start_loc.s),
           XSTR($n0.end, d_ws_after(${parser}, &$n0))); 
  }
  | expression '+' expression $right 2
  { Rprintf("(%.*s)+ in expression(%.*s)", 
           XSTR(d_ws_before(${parser}, &$n1), $n1.start_loc.s),
           XSTR($n1.end, d_ws_after(${parser}, &$n1))); 
  }
  ;

integer: "-?([0-9]|0(x|X))[0-9]*(u|U|b|B|w|W|L|l)*" $term -1;
identifier: "[a-zA-Z_][a-zA-Z_0-9]*"
  { Rprintf("(%.*s)identifier(%.*s)", 
           XSTR(d_ws_before(${parser}, &$n0), $n0.start_loc.s),
           XSTR($n0.end, d_ws_after(${parser}, &$n0))); 
  }
  ;
