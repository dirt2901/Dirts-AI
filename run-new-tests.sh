#!/usr/bin/env bash
# ===========================================================================
#  run-new-tests.sh - Linux launcher for run-new-tests.py
#  Runs only the model/prompt tests that have not been tested yet.
#  Examples:
#    ./run-new-tests.sh --dry-run
#    ./run-new-tests.sh
#    ./run-new-tests.sh --yes
#    ./run-new-tests.sh --only 17+25
# ===========================================================================
set -u
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1
if [ ! -f run-new-tests.py ]; then
  printf 'Missing script: %s\n' "$here/run-new-tests.py" >&2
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
"$python" run-new-tests.py "$@"
