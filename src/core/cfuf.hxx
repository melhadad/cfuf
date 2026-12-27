#ifndef __CFUF__
#define __CFUF__

#include "b_objects.hxx"

class CFUFGrammar;
class CFUFFD;
typedef CFUFGrammar *grammar_t;
typedef CFUFFD *fd_t;
typedef RetVal<grammar_t> ugrammar_t;
typedef RetVal<fd_t> ufd_t;

struct CFUF{
  static void Initialize(CInterp *pInterp = 0,
                         bool bAutoDelInterp = false);
  static void Shutdown();
  static bool s_bAutoDelInterp;
};

#endif
