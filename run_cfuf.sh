#!/bin/sh
# Start the CFUF read-eval-print loop (arguments are passed to SCM).
CFUF_ROOT=$(cd "$(dirname "$0")" && pwd); . "$CFUF_ROOT/env.sh"
# SCM caches absolute library paths in slibcat; drop the cache if this tree has moved.
C=$CFUF_ROOT/scm/toplevel/slibcat
if [ -f "$C" ] && ! grep -qF "\"$SCHEME_LIBRARY_PATH" "$C"; then rm -f "$C"; fi
exec "${CFUF_BIN:-$CFUF_ROOT/scm/bin/cfuf}" "$@"
