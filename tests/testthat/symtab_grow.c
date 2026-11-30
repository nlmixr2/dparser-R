/*
  Adds n distinct symbols to a new global D_Scope, so that its hash table
  has to grow (the first resize is after 6275 symbols), then looks each one
  up again.  Returns the number of symbols that were found and point to the
  D_Sym that new_D_Sym() returned.  Before the fix of #49 the resize in
  symhash_add() read past the end of its temporary vector and dropped the
  symbols from the table.
*/
#include <R.h>
#include <Rinternals.h>
#include <stdio.h>
#include <dparser.h>

SEXP symtab_grow(SEXP nSEXP) {
  int n = Rf_asInteger(nSEXP), i, found = 0;
  char *names;
  D_Sym **syms;
  D_Scope *st;
  if (n == NA_INTEGER || n < 0 || n > 1000000) Rf_error("n must be between 0 and 1e6");
  names = (char *) R_alloc((size_t) n + 1, 16);
  syms = (D_Sym **) R_alloc((size_t) n + 1, sizeof(D_Sym *));
  st = new_D_Scope(NULL);
  for (i = 0; i < n; i++) {
    char *nm = names + (size_t) i * 16;
    snprintf(nm, 16, "sym%d", i);
    syms[i] = new_D_Sym(st, nm, NULL, sizeof(D_Sym));
  }
  for (i = 0; i < n; i++) {
    char *nm = names + (size_t) i * 16;
    if (find_D_Sym(st, nm, NULL) == syms[i]) found++;
  }
  free_D_Scope(st, 1);
  return Rf_ScalarInteger(found);
}

/*
  A failed lookup gives a NULL D_Sym.  current_D_Sym(), update_D_Sym() and
  update_additional_D_Sym() must return NULL for it instead of
  dereferencing it, and update_D_Sym() must not enter a new scope.
*/
SEXP symtab_null(void) {
  D_Scope *st = new_D_Scope(NULL), *st0 = st;
  D_Sym *missing = find_D_Sym(st, "missing", NULL);
  SEXP ret = PROTECT(Rf_allocVector(LGLSXP, 5));
  LOGICAL(ret)[0] = missing == NULL;
  LOGICAL(ret)[1] = current_D_Sym(st, missing) == NULL;
  LOGICAL(ret)[2] = update_additional_D_Sym(st, missing, sizeof(D_Sym)) == NULL;
  LOGICAL(ret)[3] = update_D_Sym(missing, &st, sizeof(D_Sym)) == NULL;
  LOGICAL(ret)[4] = st == st0;
  free_D_Scope(st0, 1);
  UNPROTECT(1);
  return ret;
}
