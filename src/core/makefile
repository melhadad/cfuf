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

C=gcc
CC=g++
OBJDIR=$(OBJ_ROOT)core/$(CFG)/
BINDIR=$(PRODUCT_ROOT)$(CFG)/
CXX_SRC=$(wildcard *.cxx)
C_SRC=$(wildcard *.c)
SRC=$(CXX_SRC) $(C_SRC)
OBJ=$(CXX_SRC:%.cxx=$(OBJDIR)%.o) $(C_SRC:%.c=$(OBJDIR)%.o)
COMPILE_CXX=$(CC) $(CXXFLAGS) -c $(INC) $(DEFINES)
COMPILE_C=$(C) $(CFLAGS) -c $(INC) $(DEFINES)
TARGET=$(BINDIR)libcfuf.a
DEP_FILE=$(OBJDIR)Dependencies

.PHONY: clean dirs

ifeq ($(shell test -f $(DEP_FILE) ; echo $$?),0)

all: dirs $(TARGET)

_%: %.cxx
	$(COMPILE_CXX) $< -o /dev/null

_%: %.c
	$(COMPILE_C) $< -o /dev/null

$(OBJDIR)%.o: %.cxx
	$(COMPILE_CXX) $< -o $@

$(OBJDIR)%.o: %.c
	$(COMPILE_C) $< -o $@

$(TARGET): $(OBJ)
	rm -f $@
	ar crv $@ $^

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
