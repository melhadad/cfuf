#ifndef _COMPILER_FDCMP_
#define _COMPILER_FDCMP_

struct FDCompare{
  static bool IsEqual(CFDNode *pRootMaster,const EdgeList& pathMaster,
                      CFDNode *pRootSlave,const EdgeList& pathSlave);
  static CFDNode *s_pFailNode[2];
  static EdgeList s_failPath[2];
private:
  static void InitPath(EdgeList& rDstPath,const EdgeList& srcPath);
};

#endif
