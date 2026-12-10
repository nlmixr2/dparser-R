/*
  Parses a text with a syntax error and compares d_last_node_before_error()
  with the walk a caller had to make over dparser's own Parser, SNode, ZNode and
  PNode structs before it existed (rxode2's syntax-error report).
*/
#include <R.h>
#include <Rinternals.h>
#include <string.h>
#include <dparser.h>

extern D_ParserTables parser_tables_gram;

/* the walk over the internal structs, copied from rxode2's rxSyntaxErrorAfter() */
static D_ParseNode *enWalk(D_Parser *ap, int *stepped) {
  Parser *p = (Parser *) ap;
  *stepped = 0;
  if (p->snode_hash.last_all == NULL || p->snode_hash.last_all->zns.v == NULL) return NULL;
  ZNode *z = p->snode_hash.last_all->zns.v[0];
  D_ParseNode *pn = NULL;
  while (z && z->pn) {
    pn = &z->pn->parse_node;
    if (pn->start_loc.s != pn->end) break;
    pn = NULL;
    *stepped = 1;
    z = (z->sns.v && z->sns.v[0]->zns.v) ? z->sns.v[0]->zns.v[0] : 0;
  }
  return pn;
}

static int enCalls, enAllSame, enHasFirst, enStepped;
static char enFirst[256];

/* error recovery calls it once per error: compare the nodes at every call and
   keep the text of the accessor's node at the first */
static void enSyntaxError(D_Parser *p) {
  D_ParseNode *viaAccessor = d_last_node_before_error(p);
  int stepped;
  D_ParseNode *viaWalk = enWalk(p, &stepped);
  if (stepped) enStepped = 1;
  if (viaAccessor != viaWalk) enAllSame = 0;
  if (enCalls == 0 && viaAccessor != NULL) {
    size_t n = (size_t) (viaAccessor->end - viaAccessor->start_loc.s);
    if (n >= sizeof(enFirst)) n = sizeof(enFirst) - 1;
    memcpy(enFirst, viaAccessor->start_loc.s, n);
    enFirst[n] = '\0';
    enHasFirst = 1;
  }
  enCalls++;
}

/* list(calls, whether the nodes agreed at every call, text of the first call's node or NA,
   whether the walk had to step past an empty node) */
SEXP error_node_probe(SEXP txtS) {
  const char *txt = CHAR(STRING_ELT(txtS, 0));
  D_Parser *p = new_D_Parser(&parser_tables_gram, 100);
  D_ParseNode *pn;
  if (p == NULL) Rf_error("could not create the parser");
  p->save_parse_tree = 1;
  p->error_recovery = 1;
  p->syntax_error_fn = enSyntaxError;
  enCalls = 0;
  enAllSame = 1;
  enHasFirst = 0;
  enStepped = 0;
  pn = dparse(p, (char *) txt, (int) strlen(txt));
  if (pn != NULL) free_D_ParseNode(p, pn);
  free_D_Parser(p);
  /* everything the parse left is in statics, so R allocates after the parser is gone */
  SEXP ret = PROTECT(Rf_allocVector(VECSXP, 4));
  SEXP text = PROTECT(Rf_allocVector(STRSXP, 1));
  SET_STRING_ELT(text, 0, enHasFirst ? Rf_mkChar(enFirst) : NA_STRING);
  SET_VECTOR_ELT(ret, 0, Rf_ScalarInteger(enCalls));
  SET_VECTOR_ELT(ret, 1, Rf_ScalarLogical(enAllSame));
  SET_VECTOR_ELT(ret, 2, text);
  SET_VECTOR_ELT(ret, 3, Rf_ScalarLogical(enStepped));
  UNPROTECT(2);
  return ret;
}
