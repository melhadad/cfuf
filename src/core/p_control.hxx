#ifndef _PARSER_CONROL_
#define _PARSER_CONROL_

#include "b_control.hxx"
#include "p_objects.hxx"

class ControlParser{
  auto_ptr<CControl> m_control;
public:
  CControl *parse_special() throw (Fail *);
private:
  void add_string(string *str);
  void add_addr(CAddr *addr);
};

#endif
