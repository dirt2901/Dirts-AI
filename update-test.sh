#!/usr/bin/env bash
# ===========================================================================
#  update-test.sh - Linux launcher for update-test.py
#
#  Scans every graded run folder under ai-results and rewrites
#  catalogs/tested-matrix.csv: one row per model, one column per prompt.
#
#  Cell values: a number = average score on that prompt; "tested" = ran but no
#  scored answer (ungradable or not graded); blank = never tested.
#
#  Examples:
#    ./update-test.sh
#    ./update-test.sh --dry-run
#    ./update-test.sh --out /some/where/matrix.csv
# ===========================================================================
set -u
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1
if [ ! -f update-test.py ]; then
  printf 'Missing script: %s\n' "$here/update-test.py" >&2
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
"$python" update-test.py "$@"
code=$?
printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"