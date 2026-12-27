#include "scheme.h"
#include "cpp2c.h"

SCM MakeSubr0(char *name,int type,scm_fcn0 fn)
{
  return make_subr(name,type,fn);
}
SCM MakeSubr1(char *name,int type,scm_fcn1 fn)
{
  return make_subr(name,type,fn);
}
SCM MakeSubr2(char *name,int type,scm_fcn2 fn)
{
  return make_subr(name,type,fn);
}
SCM MakeSubr3(char *name,int type,scm_fcn3 fn)
{
  return make_subr(name,type,fn);
}
SCM MakeSubr4(char *name,int type,scm_fcn4 fn)
{
  return make_subr(name,type,fn);
}
