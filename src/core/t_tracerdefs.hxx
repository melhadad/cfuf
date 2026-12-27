#ifndef _TRACER_TRACERDEFS_
#define _TRACER_TRACERDEFS_

enum TRACE_LEVEL{
  TRACE_NONE,               // no tracing
  TRACE_CONSTITUENTS,       // trace only constituents
  TRACE_BRANCHES,           // trace constituents and branches
  TRACE_COMMANDS,           // trace constituents, branches and commands
  TRACE_ALL
};

#endif
