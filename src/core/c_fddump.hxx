#ifndef _COMPILER_FDDUMP_
#define _COMPILER_FDDUMP_

class CFDNode;

struct FDDump{
  static void fd2tkdot(ostream& os,CFDNode *root,bool bDoingAll);
  static void fd2dot(ostream& os,CFDNode *root,bool bDoingAll);
};

#endif
