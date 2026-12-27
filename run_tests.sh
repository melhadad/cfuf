#!/bin/sh
# Regression tests: 12 sample grammars, SURGE (English), HUGG (Hebrew).
# Compares each suite's pass/fail list with tests/expected; use --update to re-record.
cd "$(dirname "$0")" || exit 1
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
for i in 0 1 2 3 4 5 6 7 8 9 10 11; do (cat tests/grammar.scm; echo "(run $i) (quit)") > "$T/gr$i.scm"; done
cp tests/surge.scm tests/hugg.scm "$T"
# build the library catalogue once, before the parallel runs
echo "(quit)" > "$T/warm.scm"; ./run_cfuf.sh -f "$T/warm.scm" </dev/null >/dev/null 2>&1; rm "$T/warm.scm"
ls "$T" | sed 's/\.scm$//' | xargs -P 4 -I{} sh -c './run_cfuf.sh -f "$0/{}.scm" </dev/null >"$0/{}.log" 2>&1' "$T"
rc=0
for n in gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 surge hugg; do
  grep -a 'tests* run -\|tests are incorrect' "$T/$n.log" > "$T/$n.out"
  [ "$1" = --update ] && cp "$T/$n.out" tests/expected/$n
  if [ -s "$T/$n.out" ] && cmp -s "$T/$n.out" tests/expected/$n; then s=ok; else s=CHANGED; rc=1; fi
  printf '%-6s %-8s %s\n' $n $s "$(head -1 "$T/$n.out")"
done
exit $rc
