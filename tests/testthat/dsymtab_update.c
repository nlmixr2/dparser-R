/*
  update_additional_D_Sym() / update_D_Sym() with a caller symbol larger than
  D_Sym (#51, jplevyak/dparser@2b19d1a): the updated copy must keep the
  caller's extra data, not only the first sizeof(D_Sym) bytes.
*/
#include <R.h>
#include <Rinternals.h>
#include <string.h>
#include <dparser.h>

typedef struct {
  D_Sym sym;
  int extra[8];
} BigSym;

static int check_extra(BigSym *b) {
  for (int i = 0; i < 8; i++) {
    if (b->extra[i] != 1000 + i) return 0;
  }
  return 1;
}

SEXP dsymtab_update_keeps_user_data(void) {
  char name[] = "x";
  D_Scope *st = new_D_Scope(NULL);
  BigSym *b = (BigSym *)new_D_Sym(st, name, name + 1, (int)sizeof(BigSym));
  for (int i = 0; i < 8; i++) b->extra[i] = 1000 + i;
  b->sym.user = 42;

  BigSym *u1 = (BigSym *)update_additional_D_Sym(st, &b->sym, (int)sizeof(BigSym));
  int ok1 = u1 != b && check_extra(u1) && u1->sym.user == 42 &&
    u1->sym.update_of == &b->sym && u1->sym.len == 1;

  D_Scope *st2 = st;
  BigSym *u2 = (BigSym *)update_D_Sym(&u1->sym, &st2, (int)sizeof(BigSym));
  int ok2 = check_extra(u2) && u2->sym.user == 42 &&
    u2->sym.update_of == &b->sym;

  free_D_Scope(st, 1);
  SEXP ret = PROTECT(Rf_allocVector(LGLSXP, 2));
  LOGICAL(ret)[0] = ok1;
  LOGICAL(ret)[1] = ok2;
  UNPROTECT(1);
  return ret;
}
