# CFUF, 2026 port

CFUF by Mark Kharitonov (M.Sc. thesis, Ben-Gurion University, 1999), from `cfuf.zip` (March 2008).
Builds with current clang and gcc on 64-bit macOS and Linux.

    make -f build.mk -j8     # needs a C/C++ compiler, readline and curses
    ./run_tests.sh           # 14 suites, compared with tests/expected
    ./run_cfuf.sh            # interactive Scheme prompt with CFUF loaded

Tested on macOS (Apple silicon, Apple clang 21) and Debian 12 and 13 (arm64, gcc 12 and 14).
Not tested on x86-64 or Windows. The old makefiles are untouched.

## Changes to the original sources
- `core/b_objects.cxx`: failure-object pool cells enlarged on 64-bit (failure objects no longer fitted, so every
  failure fell back to malloc and printed a warning); pool bounds compared as full pointers.
- `core/b_handle.hxx`, `core/b_symbols.hxx`: pointer print cast; explicit hash namespace.
- `core/timer.hxx`, `scm5b3/time.c`: real clock tick rate instead of a hard-coded 60 Hz.
- `scm5b3/scmfig.h`: SCM's 64-bit settings (SHORT_INT, CDR_DOUBLES) enabled on all LP64 systems;
  standard headers used with glibc.
- `scm5b3/crs.c`, `posix.c`, `repl.c`: opaque curses WINDOW, a null argument, a missing declaration.
- `front-end/scm/runfuf.cxx`: optional `CFUF_SEED` environment variable for reproducible `ralt` choices.
- New: `src/compat/` (stand-ins for pre-standard C++ headers), `build.mk`, `env.sh`, `run_cfuf.sh`,
  `run_tests.sh`, `tests/`, `benchmark/`.

## Reading the test results
`tests/expected` records behaviour, not perfection: some inputs are meant to fail, and others are
known mismatches (see the page). `run_tests.sh` reports a suite as CHANGED if its list differs.
