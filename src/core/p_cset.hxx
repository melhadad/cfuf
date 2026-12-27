#ifndef _PARSER_CSET_
#define _PARSER_CSET_

#include "b_cset.hxx"
#include "p_objects.hxx"

class CsetParser:public BaseParser::ListElemParser{
public:
  CCset *parse_special() throw (Fail *);
private:
  CCsetComponent *m_component;
  auto_ptr<CCset> m_cset;
private:
  Fail *parse_list_elem(token_t);
};

#endif
