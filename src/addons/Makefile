ifndef CFUF_CONFIG
CFUF_CONFIG=debug
endif
CFG_FILE=../config.$(shell uname)/$(CFUF_CONFIG)

ifneq ($(shell test -f $(CFG_FILE) ; echo $$?),0)

.DEFAULT:
	@echo "The config file $(CFG_FILE) is not found!"
	@exit 1

else

include $(CFG_FILE)

CC=g++
OBJDIR=$(OBJ_ROOT)addons/$(CFG)/
BINDIR=$(PRODUCT_ROOT)$(CFG)/
LDFLAGS:=$(LDFLAGS) -L$(BINDIR)
INC:=$(INC) -I../core -Icommon
LIBS=-laddons_common -lcfuf
SRC=$(wildcard *.cxx)
OBJ=$(SRC:%.cxx=$(OBJDIR)%.o)
MAIN_SRC=runfdmanip.cxx \
runfdparse.cxx \
rungrcompile.cxx \
rungrparse.cxx \
runparams.cxx \
runspecial.cxx \
runtokhier.cxx \
rununify.cxx \
runvalue.cxx
TARGETS=$(MAIN_SRC:%.cxx=$(BINDIR)%)
DEP_FILE=$(OBJDIR)Dependencies

.PHONY: clean cleanall common dirs

ifeq ($(shell test -f $(DEP_FILE) ; echo $$?),0)

all: common $(OBJ) $(TARGETS)

fdmanip fdparse grcompile grparse tokhier unify: common
	make $(BINDIR)run$@

parse: common
	make $(BINDIR)runparams $(BINDIR)runspecial $(BINDIR)runvalue

$(BINDIR)%: $(OBJDIR)%.o ../core/bin/$(CFG)/libcfuf.a $(BINDIR)libaddons_common.a
	$(CC) $(LDFLAGS) $< $(LIBS) -o $@

$(OBJDIR)%.o: %.cxx
	$(CC) $(CXXFLAGS) -c $(INC) $(DEFINES) $< -o $@

../core/bin/$(CFG)/libcfuf.a:
	(cd ../core;make dep;make all)

$(BINDIR)libaddons_common.a:
	(cd common;make dep;make all)

include $(DEP_FILE)

else

.DEFAULT:
	@echo 'Run "make dep"'
	@exit 1

endif

dep: dirs
	makedepend -w128 -p'$$(OBJDIR)' -Y $(INC) $(DEFINES) $(SRC) -f- 1> $(DEP_FILE) 2> /dev/null
	(cd common; make dep)

clean:
	rm -rf $(OBJDIR) $(TARGETS)

dirs:
	mkdir -p $(OBJDIR) $(BINDIR)

common:
	(cd common; make)

endif
