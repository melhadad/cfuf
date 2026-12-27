# Portable build for CFUF (replaces the makedepend-based makefiles).
#   make -f build.mk -j8        -> scm/bin/cfuf
ROOT := $(patsubst %/,%,$(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
BIN ?= $(ROOT)/scm/bin/cfuf
B ?= $(ROOT)/build
OPT ?= -O2
CC = cc
CXX = c++
DEFS = -Dunix $(if $(filter Darwin,$(shell uname)),-Dfreebsd,-D_GNU_SOURCE -DSTDC_HEADERS -DSVR4)
CFLAGS = -g $(OPT) -std=gnu89 -w -fsigned-char -Werror=implicit-function-declaration -Wno-incompatible-function-pointer-types -fno-strict-aliasing $(DEFS) -I$(ROOT)/src/scm5b3 -include unistd.h -include string.h -include stdlib.h
CXXFLAGS = -g $(OPT) -std=gnu++98 -w -fsigned-char -fno-strict-aliasing $(DEFS) -include $(ROOT)/src/compat/prelude.h -I$(ROOT)/src/compat -I$(ROOT)/src/core -I$(ROOT)/src/front-end/scm -I$(ROOT)/src/scm5b3
SCM_C = scm continue crs ecrt0 edline eval findexec gsubr ioext posix ramap record repl rope sc2 scl script socket subr sys time unif unix
CORE = $(notdir $(basename $(wildcard $(ROOT)/src/core/*.cxx)))
FRONT = $(notdir $(basename $(wildcard $(ROOT)/src/front-end/scm/*.c*)))
OBJ = $(FRONT:%=$(B)/front/%.o) $(SCM_C:%=$(B)/scm/%.o) $(CORE:%=$(B)/core/%.o)
INITS = init_ramap();init_gsubr();init_crs();init_socket();init_posix();init_unix();init_sc2();init_record();init_ioext();init_cfuf()

$(BIN): $(OBJ)
	@mkdir -p $(@D)
	$(CXX) -g $(OPT) $(OBJ) -lcurses -lreadline -o $@

$(B)/scm/scm.o: CFLAGS += -DINITS='$(INITS)' -DCOMPILED_INITS='init_edline()'
$(B)/scm/%.o: $(ROOT)/src/scm5b3/%.c $(ROOT)/src/scm5b3/scmflags.h
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -MMD -c $< -o $@
$(B)/core/%.o: $(ROOT)/src/core/%.cxx $(ROOT)/src/scm5b3/scmflags.h
	@mkdir -p $(@D)
	$(CXX) $(CXXFLAGS) -MMD -c $< -o $@

$(B)/front/%.o: $(ROOT)/src/front-end/scm/%.cxx $(ROOT)/src/scm5b3/scmflags.h
	@mkdir -p $(@D)
	$(CXX) $(CXXFLAGS) -MMD -c $< -o $@
$(B)/front/%.o: $(ROOT)/src/front-end/scm/%.c $(ROOT)/src/scm5b3/scmflags.h
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -I$(ROOT)/src/front-end/scm -MMD -c $< -o $@

$(ROOT)/src/scm5b3/scmflags.h:
	@{ echo '#define IMPLINIT "$(ROOT)/scm/toplevel/Init.scm"'; \
	for d in CAUTIOUS BIGNUMS ARRAYS FLOATS ENGNOT CCLO MACRO TICKS; do echo "#define $$d"; done; } > $@

clean:
	rm -rf $(B) $(ROOT)/scm/bin/cfuf $(ROOT)/src/scm5b3/scmflags.h
.PHONY: clean
-include $(OBJ:.o=.d)
