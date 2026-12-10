#!/usr/bin/env bash
# ===========================================================================
#  pull-ollama-models.sh
#
#  Linux launcher for pull-ollama-models.py. Runs the script from this folder
#  with a Python 3 interpreter; flags after the file name are forwarded.
#
#  The script asks for a download size in gigabytes (default 1G), then pulls
#  the smallest models from results/ollama-sorted.csv that fit the budget
#  and loads each one to check it works.
#
#  Examples:
#    ./pull-ollama-models.sh
#    ./pull-ollama-models.sh 10
#    ./pull-ollama-models.sh --dry-run
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f pull-ollama-models.py ]; then
  printf 'Missing script: %s\n' "$here/pull-ollama-models.py" >&2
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

"$python" pull-ollama-models.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
