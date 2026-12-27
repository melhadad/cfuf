INC=-I$(SRCDIR) -I$(SRCDIR)/api -I$(SRCDIR)/base/include -I$(SRCDIR)/compile/include -I$(SRCDIR)/unify
include $(OBJDIR)/config.in
GCCLIB=/usr/local/lib/gcc-lib/i586-pc-linux-gnulibc1/egcs-2.90.29/libgcc.a
STDCPPLIB=/usr/local/lib/libstdc++.a
LIBS=-l$(PKG) $(GCCLIB) $(STDCPPLIB)
TARGET=$Orunfuf.so

.SILENT: dep
.SUFFIXES:

ifneq ($(LIBTYPE),shared)

dep:
	echo "The package must be build as a shared library"
	exit 1

else

ifeq ($(shell test -f $ODependencies ; echo $$?),0)

runfuf all: $(TARGET)
obj: $(OBJ)

$(TARGET): $(OBJ) $(CFUFLIB)
	ld  -shared $(LIBDIR:%=-L%) $(OBJ) $(LIBS) -o $@

%: $O%.o
	@DUMMY_BODY=

%.o: $O%.o
	@DUMMY_BODY=

_%: %.cxx
	$(CC) -Wall -c $(INC) $(DEFINES) $< -o /dev/null

_%: %.c
	$(C) -Wall -c $(INC) $(DEFINES) $< -o /dev/null

$O%.o: %.cxx
	$(CC) $(CXXFLAGS) $(OFLAGS) -c $(INC) $(DEFINES) $< -o $@

$O%.o: %.c
	$(C) $(CFLAGS) $(OFLAGS) -c $(INC) $(DEFINES) $< -o $@

include $ODependencies

else

all obj runfuf:
	@echo 'Run "make dep"'
	@exit 1

endif

dep:
	makedepend -w128 -p'$$O' -Y $(INC) $(DEFINES) $(SRC) -f- 1> $ODependencies 2> /dev/null

endif
