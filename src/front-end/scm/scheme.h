#ifndef __SCM_SCHEME__
#define __SCM_SCHEME__

#ifdef __cplusplus
extern "C" {
#endif
#define USE_ANSI_PROTOTYPES
#include "scm.h"                        // slightly modified original scm.h (to resolve name clashes)
sizet iflo2str(SCM flt,char *str);
sizet iint2str(long num,int rad,char *p);
#ifdef __cplusplus
}
#endif

#endif
