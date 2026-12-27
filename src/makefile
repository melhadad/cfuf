CONFIG=config.$(shell uname)
CFG_LIST=$(shell ls $(CONFIG))

.PHONY: $(CFG_LIST) clean $(CFG_LIST:%=clean_%)

.DEFAULT all:
	@echo Valid configurations are: $(CFG_LIST)
	@echo To add more configurations create a configuration file in the config directory having the name 
	@echo of the respective configuration.
	@echo Below is an example of a debug configuration file for MacOS X:
	@echo "> cat $(CONFIG)/debug"
	@echo CFG=debug
	@echo INC=
	@echo OBJ_ROOT=/tmp/$(USER)/obj/
	@echo PRODUCT_ROOT=$(HOME)/work/cfuf/src/bin/
	@echo DEFINES=-Dunix -Dfreebsd
	@echo CFLAGS=-g
	@echo CXXFLAGS=-g -Wno-deprecated
	@echo LDFLAGS=-lgcc_s.1

$(CFG_LIST):
	(cd core;export CFUF_CONFIG=$@;make -f makefile.scm dep;make -f makefile.scm all)
	(cd core;export CFUF_CONFIG=$@;make dep; make all)
	(cd front-end/scm;export CFUF_CONFIG=$@;make dep;make all)

$(CFG_LIST:%=clean_%): CFUF_CONFIG=$(shell echo $@ | cut -d_ -f2)
$(CFG_LIST:%=clean_%):
	(cd core;make -f makefile.scm clean)
	(cd core;make clean)
	(cd front-end/scm;make clean)
