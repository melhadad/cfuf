#ifndef _COMPILER_FDNODE2PATH_
#define _COMPILER_FDNODE2PATH_

class CPath;
class CFDNode;

// Emulate namespace Node2Path (gcc 2.8.1 does not support the keyword namespace)
struct Node2Path{
  static CPath *get_abs_path(CFDNode *node);
  static CPath *get_rel_path(CFDNode *src,CFDNode *dst,bool fix);
};

#endif
