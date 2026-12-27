#ifndef __CFUF_TYPEHIER__
#define __CFUF_TYPEHIER__

struct CFUFTypehier{
  static Fail *Define(token_t parent,const TokenList& lstChildren);
  static void Reset(uint nMaxTypes = 0);
  static void Realize();
  static void Clear();
  static uint GetCount();
  static uint GetCapacity();
  static ret::utoken_t GetGLB(token_t token1,token_t token2);
};

#endif
