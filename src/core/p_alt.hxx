#ifndef _PARSER_ALT_
#define _PARSER_ALT_

#include "p_parser.hxx"

class AltParser:public FeatureParser,public BaseParser::ListElemParser{
public:
  Fail *parse_feature(token_t);
private:
  Fail *parse_list_elem(token_t);
};

class RaltParser:public AltParser{
public:
  Fail *parse_feature(token_t);
};

class OptParser:public FeatureParser{
  Fail *parse_feature(token_t);
};

#endif
