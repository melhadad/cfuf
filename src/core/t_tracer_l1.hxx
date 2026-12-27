#ifndef NO_RUNTIME_TRACE
#include "t_tracerdefs.hxx"
#include "t_constituent.hxx"
#define DBG_TRACE1(cmd) if (g_pTheEnv->m_nTraceLevel >= TRACE_CONSTITUENTS) cmd
#elif defined(DBG_TRACE1_ON) || defined(DBG_TRACE2_ON) || defined(DBG_TRACE3_ON)
#define DBG_TRACE1(cmd) cmd
#include "t_constituent.hxx"
#else
#define DBG_TRACE1(cmd)
#endif
