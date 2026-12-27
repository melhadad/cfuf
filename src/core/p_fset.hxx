#ifndef _PARSER_FSET_
#define _PARSER_FSET_

#include "b_fset.hxx"
#include "p_objects.hxx"

class FsetParser:public BaseParser::ListElemParser{
public:
  CFset *parse_special() throw (Fail *);
private:
  auto_ptr<CFset> m_fset;
private:
  Fail *parse_list_elem(token_t);
};

#endif
