#include "stdcfuf.h"
#include "t_base.hxx"

const int Formatter::m_incr(1);
int Formatter::m_indent = -Formatter::m_incr;
/////////////////////////////////////////////////////////////////////////////////
// Formatter methods
//
void Formatter::rewind()
{
  (*g_pTheOutput) << ENDL;
  m_indent = -m_incr;
}
void Formatter::prompt(char fill,char *prompt,int margin)
{
  int i;
  for (i=0;i<m_indent;++i) (*g_pTheOutput) << fill;
  if (*prompt) (*g_pTheOutput) << '[' << prompt << "]:";
  for (i=0;i<margin;++i) (*g_pTheOutput) << ' ';
  g_pTheOutput->flush();
}
