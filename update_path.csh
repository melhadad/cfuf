#!/bin/csh -f

setenv CFUF_PATH $HOME/work/cfuf/scm/
setenv CFUF_COMMON_PATH `(cd ${CFUF_PATH}../common;pwd)`/

setenv CFUF_TOPLEVEL_PATH ${CFUF_PATH}toplevel/
setenv CFUF_TESTSUIT_PATH ${CFUF_PATH}testsuit/

setenv SURGE_PATH ${CFUF_PATH}surge/
setenv SURGE_CODE_PATH ${SURGE_PATH}code/
setenv SURGE_INPUTS_PATH ${SURGE_PATH}inputs/
setenv SURGE_LINEARIZER_PATH ${SURGE_PATH}linearizer/

setenv HUGG_PATH ${CFUF_PATH}hugg/
setenv HUGG_CODE_PATH ${HUGG_PATH}code/
setenv HUGG_INPUTS_PATH ${HUGG_PATH}inputs/
setenv HUGG_LINEARIZER_PATH ${HUGG_PATH}linearizer/

setenv SCM_INIT_PATH ${CFUF_TOPLEVEL_PATH}Init.scm
setenv SCHEME_LIBRARY_PATH ${CFUF_PATH}slib/
