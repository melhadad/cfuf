#ifndef _TRACER_BASE_
#define _TRACER_BASE_

struct Formatter{
  static void rewind();
  static void indent(int depth) { m_indent = m_incr * depth; }
  static void prompt(char fill,char *prompt,int margin=0);
private:
  static const int m_incr;
  static int m_indent;
};

#endif
