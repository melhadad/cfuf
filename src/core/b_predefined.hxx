#ifndef _BASE_PREDEFINED_
#define _BASE_PREDEFINED_

struct Predefined{
  static token_t nil;
  static token_t any;
  static token_t given;
  static token_t none;
  static token_t alt;
  static token_t ralt;
  static token_t opt;
  static token_t cat;
  static token_t anonymous;
  static token_t index;
  static token_t bkclass;
  static token_t demo;
  static token_t wait;
  static token_t cset;
  static token_t fset;
  static token_t pattern;
  static token_t tpattern;
  static token_t control;
  static token_t null;
  static token_t lex_shortcut;
  static token_t lex;
  static token_t dots;
  static token_t under;
  static token_t sunder;
  static token_t lt;
  static token_t le;
  static token_t plus;
  static token_t minus;
  static token_t assign;
  static token_t equal;
  static token_t car;
  static token_t cdr;
  static token_t external;
  static token_t internal;
  static void init();
};

#endif
