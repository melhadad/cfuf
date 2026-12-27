#!/bin/sh
# Compare CFUF with Lisp FUF on SBCL.  Usage: FUF_ROOT=/path/to/fuf benchmark/run.sh [reps]
# Needs sbcl and a checkout of https://github.com/melhadad/fuf. Results go to benchmark/out.
cd "$(dirname "$0")/.." || exit 1
: "${FUF_ROOT:?set FUF_ROOT to a checkout of github.com/melhadad/fuf}"
CFUF_ROOT=$PWD; export CFUF_ROOT FUF_ROOT; mkdir -p benchmark/out
tr -d '\r' < lisp/surge/surge-no-wait.l > benchmark/out/surge-no-wait.l
for m in surge99 surge22 hugg; do sbcl --non-interactive --no-userinit --load benchmark/fuf.lisp $m "${1:-8}" > benchmark/out/sbcl-$m.txt 2>&1; done
for m in surge hugg; do ./run_cfuf.sh -f benchmark/cfuf-$m.scm > benchmark/out/cfuf-$m.txt 2>&1; done
for f in sbcl-surge99 sbcl-surge22 cfuf-surge sbcl-hugg cfuf-hugg; do
  awk -v f=$f '/^R /{n++; ok+=$3; if ($3) s+=$4} END{printf "%-14s %d inputs, %d unified, %.2f ms on average\n", f, n, ok, ok ? s/ok : 0}' benchmark/out/$f.txt; done
