#ifndef _COMPILER_EXTGR_
#define _COMPILER_EXTGR_

#include "c_baregr.hxx"
#include "b_extfwd.hxx"

class CExtGr:public CBareGr{
public:
  Fail *AddSpecial(token_t,const hCPattern& pattern);
  Fail *AddSpecial(token_t,const hCCset& cset);
  Fail *AddSpecial(token_t,const hCFset& fset);
  Fail *AddSpecial(token_t,const hCControl& fset);
};

#endif
