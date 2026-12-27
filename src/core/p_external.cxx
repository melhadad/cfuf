#include "stdcfuf.h"
#include "p_external.hxx"

/////////////////////////////////////////////////////////////////////////////////
// CExternalType methods
//
string CExternalType::toString() const
{
  string str;
  return str << "#(external " << m_tknExternalName << ')';
}
