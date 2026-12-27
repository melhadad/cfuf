#ifndef _COMPILER_GRDUMP_
#define _COMPILER_GRDUMP_

class CGrNode;

struct GrammarDump{
  static void grdump(ostream& os,CGrNode *root);
  static void gr2tkdot(ostream& os,CGrNode *root);
  static void gr2dot(ostream& os,CGrNode *root);
};
  
#endif
