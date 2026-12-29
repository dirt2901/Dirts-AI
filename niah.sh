#!/usr/bin/env bash
# ===========================================================================
#  niah.sh - Linux launcher for niah.py
#
#  Scans this computer, reports problems and recommendations, and offers
#  fixes. Every automatic fix is first rehearsed in a temp folder named
#  "niah" before anything is changed. Flags after the file name are forwarded.
#
#  Examples:
#    ./niah.sh
#    ./niah.sh --dry-run
#    ./niah.sh --report report.txt
#    ./niah.sh --apply clean-temp
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f niah.py ]; then
  printf 'Missing script: %s\n' "$here/niah.py" >&2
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

"$python" niah.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
