#ifndef _PARSER_EXTERNAL_
#define _PARSER_EXTERNAL_

#include "p_objects.hxx"

class CExternalType:public CType{
  token_t m_tknExternalName;
public:
  CExternalType(token_t tknExternalName):m_tknExternalName(tknExternalName){}
  bool is_equal(CType *) const    { return false; }
  token_t GetExternalName() const { return TOK2STR(m_tknExternalName); }
  string toString() const;
};

inline CExternalType *obj2external(CMyObject *obj){ return cast<CExternalType>(obj); }

#endif
