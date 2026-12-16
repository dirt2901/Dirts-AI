#!/usr/bin/env bash
# ===========================================================================
#  make-tests.sh - Linux launcher for make-tests.py
#
#  Reads tested-matrix.csv, finds every installed model with a blank cell for
#  an active prompt, and writes run-new-tests.py (+ its launchers) containing
#  exactly those missing tests.
#
#  Examples:
#    ./make-tests.sh
#    ./make-tests.sh --dry-run
# ===========================================================================
set -u
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1
if [ ! -f make-tests.py ]; then
  printf 'Missing script: %s\n' "$here/make-tests.py" >&2
  printf '\nExit code: 1\n'
  exit 1
fi
python=""
for candidate in python3 python; do
  if command -v "$candidate" >/dev/null 2>&1 &&
     "$candidate" -c 'import sys; raise SystemExit(0 if sys.version_info.major == 3 else 1)' >/dev/null 2>&1; then
    python=$candidate
    break
  fi
done
if [ -z "$python" ]; then
  printf 'Python 3 not found on PATH. Install it and try again.\n' >&2
  printf '\nExit code: 1\n'
  exit 1
fi
"$python" make-tests.py "$@"
code=$?
printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"