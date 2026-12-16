#!/usr/bin/env bash
# ===========================================================================
#  update-grades.sh - Linux launcher for update-grades.py
#
#  Recomputes the ranking in grading.txt from every eval-grades.csv and appends
#  an UPDATE LOG entry for each run not seen before.
#
#  Examples:
#    ./update-grades.sh
#    ./update-grades.sh --dry-run
# ===========================================================================
set -u
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1
if [ ! -f update-grades.py ]; then
  printf 'Missing script: %s\n' "$here/update-grades.py" >&2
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
  printf 'Python 3 not found on PATH.\n' >&2
  exit 1
fi
"$python" update-grades.py "$@"