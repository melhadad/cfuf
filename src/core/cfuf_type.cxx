#include "stdcfuf.h"
#include "cfuf.hxx"
#include "cfuf_type.hxx"
#include "ctrlc.hxx"

#include "p_objects.hxx"

////////////////////////////////////////////////////////////////////////////////
// CFUFType methods
//
ret::utype_t CFUFType::Parse(CInputStream& inputStream)
{
  g_pTheLexer->reset();
  g_pTheInput = &inputStream;
    
  try{
    CDisableCtrlC disable_ctrlc;
    return hCType(BaseParser::parse_type());
  }catch(Fail *e){
    return e;
  }
}
