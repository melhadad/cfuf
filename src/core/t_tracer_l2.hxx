#ifndef NO_RUNTIME_TRACE
#include "t_tracerdefs.hxx"
#include "t_branch.hxx"
#define DBG_TRACE2(cmd) if (g_pTheEnv->m_nTraceLevel >= TRACE_BRANCHES) cmd
#elif defined(DBG_TRACE2_ON) || defined(DBG_TRACE3_ON)
#define DBG_TRACE2(cmd) cmd
#include "t_branch.hxx"
#else
#define DBG_TRACE2(cmd)
#endif
