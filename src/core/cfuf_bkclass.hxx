#ifndef __CFUF_BKCLASS__
#define __CFUF_BKCLASS__

struct CFUFBKClass{
  static token_t Define(token_t feature,const TokenList& lstBKClasses);
  static void Clear();
  static uint GetCount();
  static uint GetCapacity();
};

#endif
