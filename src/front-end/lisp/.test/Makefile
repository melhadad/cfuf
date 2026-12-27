GCCLIB=/usr/local/lib/gcc-lib/i586-pc-linux-gnulibc1/egcs-2.90.29/libgcc.a
STDCPPLIB=/usr/local/lib/libstdc++.a

%.so: %.cxx FORCE
	g++ $(CFLAGS) -shared $< $(STDCPPLIB) $(GCCLIB) -o $@

%: %.cxx
	g++ -DEXE $(CFLAGS) $(INC) $< -o $@

FORCE:
