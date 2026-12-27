#ifndef NO_RUNTIME_TRACE
#include "t_tracerdefs.hxx"
#include "t_cmd.hxx"
#define DBG_TRACE3(cmd) if (g_pTheEnv->m_nTraceLevel >= TRACE_COMMANDS) cmd
#elif defined(DBG_TRACE3_ON)
#define DBG_TRACE3(cmd) cmd
#include "t_cmd.hxx"
#else
#define DBG_TRACE3(cmd)
#endif
