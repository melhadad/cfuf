ifndef CFUF_CONFIG
CFUF_CONFIG=debug
endif
CONFIG=config.$(shell uname)
LOCAL_CFG_FILE=$(CONFIG)/$(CFUF_CONFIG)
GLOBAL_CFG_FILE=../../$(CONFIG)/$(CFUF_CONFIG)

ifneq ($(shell test -f $(GLOBAL_CFG_FILE) ; echo $$?),0)

.DEFAULT:
	@echo "The config file $(GLOBAL_CFG_FILE) is not found!"
	@exit 1

else

include $(GLOBAL_CFG_FILE)

C=gcc
CC=g++
OBJDIR=$(OBJ_ROOT)front-end/scm/$(CFG)/
BINDIR=$(PRODUCT_ROOT)$(CFG)/
SCMDIR=../../scm5b3/
COREDIR=../../core/

LDFLAGS:=$(LDFLAGS) -L$(BINDIR)
INC:=$(INC) -I$(SCMDIR) -I$(COREDIR)
CXX_SRC=$(wildcard *.cxx)
C_SRC=$(wildcard *.c)
SRC=$(CXX_SRC) $(C_SRC)
OBJ=$(CXX_SRC:%.cxx=$(OBJDIR)%.o) $(C_SRC:%.c=$(OBJDIR)%.o)
COMPILE_CXX=$(CC) $(CXXFLAGS) -c $(INC) $(DEFINES)
COMPILE_C=$(C) $(CFLAGS) -c $(INC) $(DEFINES)
LIBS=-lcfuf -lscm -lcurses -lreadline -lstdc++
TARGET=$(BINDIR)cfuf
DEP_FILE=$(OBJDIR)Dependencies

ifeq ($(shell test -f $(LOCAL_CFG_FILE) ; echo $$?),0)
include $(LOCAL_CFG_FILE)
endif

.PHONY: clean dirs

ifeq ($(shell test -f $(DEP_FILE) ; echo $$?),0)

all: dirs $(TARGET)

$(TARGET): $(OBJ) $(BINDIR)libcfuf.a $(BINDIR)libscm.a
	$(CC) $(LDFLAGS) $(OBJ) $(LIBS) -o $@

_%: %.cxx
	$(COMPILE_CXX) $< -o /dev/null

_%: %.c
	$(COMPILE_C) $< -o /dev/null

$(OBJDIR)%.o: %.cxx
	$(COMPILE_CXX) $< -o $@

$(OBJDIR)%.o: %.c
	$(COMPILE_C) $< -o $@

include $(DEP_FILE)

else

.DEFAULT:
	@echo 'Run "make dep"'
	@exit 1

endif

dep: dirs
	makedepend -w128 -p'$$(OBJDIR)' -Y $(INC) $(DEFINES) $(SRC) -f- 1> $(DEP_FILE) 2> /dev/null

dirs:
	mkdir -p $(OBJDIR) $(BINDIR)

clean:
	rm -rf $(OBJDIR) $(TARGET)

endif
