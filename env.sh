# source me (sh/bash/zsh) with CFUF_ROOT set, or via run_cfuf.sh
R=${CFUF_ROOT:?}
export CFUF_PATH=$R/scm/ CFUF_COMMON_PATH=$R/common/ CFUF_TOPLEVEL_PATH=$R/scm/toplevel/ CFUF_TESTSUIT_PATH=$R/scm/testsuit/
export SURGE_PATH=$R/scm/surge/ SURGE_CODE_PATH=$R/scm/surge/code/ SURGE_INPUTS_PATH=$R/scm/surge/inputs/ SURGE_LINEARIZER_PATH=$R/scm/surge/linearizer/
export HUGG_PATH=$R/scm/hugg/ HUGG_CODE_PATH=$R/scm/hugg/code/ HUGG_INPUTS_PATH=$R/scm/hugg/inputs/ HUGG_LINEARIZER_PATH=$R/scm/hugg/linearizer/
export SCM_INIT_PATH=$R/scm/toplevel/Init.scm SCHEME_LIBRARY_PATH=$R/scm/slib/
