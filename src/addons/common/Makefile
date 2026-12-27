ifndef CFUF_CONFIG
CFUF_CONFIG=debug
endif
CFG_FILE=../../config.$(shell uname)/$(CFUF_CONFIG)

ifneq ($(shell test -f $(CFG_FILE) ; echo $$?),0)

.DEFAULT:
	@echo "The config file $(CFG_FILE) is not found!"
	@exit 1

else

include $(CFG_FILE)

CC=g++
OBJDIR=$(OBJ_ROOT)addons/common/$(CFG)/
BINDIR=$(PRODUCT_ROOT)$(CFG)/
COREDIR=../../core/
INC:=$(INC) -I$(COREDIR)
SRC=$(wildcard *.cxx)
OBJ=$(SRC:%.cxx=$(OBJDIR)%.o)
TARGET=$(BINDIR)libaddons_common.a
DEP_FILE=$(OBJDIR)Dependencies

.PHONY: clean dirs

ifeq ($(shell test -f $(DEP_FILE) ; echo $$?),0)

all: dirs $(TARGET)

$(OBJDIR)%.o: %.cxx
	$(CC) $(CXXFLAGS) -c $(INC) $(DEFINES) $< -o $@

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

clean:
	rm -f $(OBJDIR) $(TARGET)

dirs:
	mkdir -p $(OBJDIR) $(BINDIR)

endif
