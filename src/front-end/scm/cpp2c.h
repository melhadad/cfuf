#ifndef __SCM_CPP2C__
#define __SCM_CPP2C__

typedef SCM (*scm_fcn0)(void);
typedef SCM (*scm_fcn1)(SCM);
typedef SCM (*scm_fcn2)(SCM,SCM);
typedef SCM (*scm_fcn3)(SCM,SCM,SCM);
typedef SCM (*scm_fcn4)(SCM,SCM,SCM,SCM);

#ifdef __cplusplus
extern "C" {
#endif
  SCM MakeSubr0(char *name,int type,scm_fcn0);
  SCM MakeSubr1(char *name,int type,scm_fcn1);
  SCM MakeSubr2(char *name,int type,scm_fcn2);
  SCM MakeSubr3(char *name,int type,scm_fcn3);
  SCM MakeSubr4(char *name,int type,scm_fcn4);
#ifdef __cplusplus
}
#endif

#endif
