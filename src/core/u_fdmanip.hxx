#ifndef _UNIFY_FDMANIP_
#define _UNIFY_FDMANIP_

class CFDNode;
class CFD;
class Fail;

struct FDManip{
  static CFD *copy_subfd(CFDNode *node);
  static void delete_subfd(CFDNode *node);
  static Fail *paste_subfd(CFDNode *dst_node,const EdgeList& dst_elist,CFDNode *src_node);
};

#endif
