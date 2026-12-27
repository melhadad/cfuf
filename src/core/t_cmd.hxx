#ifndef _TRACER_CMD_
#define _TRACER_CMD_

#include <deque.h>
class CGrNode;
class CFDNode;

////////////////////////////////////////////////////////////////////////
// Responsible for tracing of FDC commands
struct Tracer_l3{
  static void new_node(const hCType& type,CFDNode *node);
  static void update_node(const hCType& prev,const hCType& type,CFDNode *node);
  static void merge_nodes(CFDNode *node1,CFDNode *node2);
  static void special_unify(CType *type,CMyObject *obj);
};

#endif
