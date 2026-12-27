#ifndef _BASE_FSET_
#define _BASE_FSET_

#include "b_objects.hxx"
#include <hash_set.h>

class CFset:public CMyObject,public hash_set<token_t,hashtoken,eqtokens>{
  typedef hash_set<token_t,hashtoken,eqtokens> BaseClass;
public:
  explicit CFset(int n=0):BaseClass(n){}
  string toString() const;
  static token_t feature(){ return Predefined::fset; }
};

#ifndef _BASE_EXTFWD_
class CFsetType;
typedef Handle<CFset> hCFset;
typedef Handle<CFsetType> hCFsetType;
#endif

#endif
