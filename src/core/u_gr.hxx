#ifndef _UNIFY_GR_
#define _UNIFY_GR_

#include "c_extgr.hxx"

class CPatBranchNode;
class CGrammar:public CExtGr{
public:
  CGrammar():m_first_time(true){}
  void cleanup();
private:
  vector<CPatBranchNode *> m_cached;
  bool m_first_time;
};

#endif
