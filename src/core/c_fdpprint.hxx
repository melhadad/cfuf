#ifndef _COMPILER_FDPPRINT_
#define _COMPILER_FDPPRINT_

#include "c_fdwalk.hxx"
class CFDNode;

class CPrettyPrintFD{
public:
  CPrettyPrintFD(CFDNode *root);
  void ignore(token_t feature){ m_walker.ignore(feature); }
  void display(bool bDoingAll,ostream& os,int indent,bool newline);
private:
  CFDWalk m_walker;
};

#endif
