#ifndef _COMPILER_FDUNIFY_
#define _COMPILER_FDUNIFY_

#include "b_objects.hxx"

// Emulate namespace StaticUnify (gcc 2.8.1 does not support the keyword namespace)
struct StaticUnify{
  static ret::utype_t unify_i_f(CFDNode *,const hCType&);
  static ret::utype_t unify_i_g(CFDNode *);
  static ret::unode_t unify_nodes(CFDNode *,CFDNode *);
};

#endif
