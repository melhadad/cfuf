#ifndef _LCB_MACROS_
#define _LCB_MACROS_

#define DECLARE_LCB(Name,Args) \
typedef LispVal (*Name##Func)Args; \
static Name##Func Name
#define DEFINE_LCB(Name) LCB::Name##Func LCB::Name
#define SET_LCB(Name) LCB::Name = reinterpret_cast<LCB::Name##Func>(lisp_call_address(idx##Name))

#endif
