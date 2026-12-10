#!/usr/bin/env bash
# ===========================================================================
#  get-updates.sh
#
#  Linux launcher for get-updates.py. Runs the script from this
#  folder with a Python 3 interpreter; flags after the file name are forwarded.
#
#  The script asks for a download size in gigabytes (default 1G), runs the
#  monthly catalog pull when last-ollama-pull.txt says it is due, then runs
#  ollama-clean-models, ollama-dont-have, ollama-sorted,
#  pull-ollama-models (with the size you entered), update-model-lists and
#  verify-ollama-models.
#
#  Examples:
#    ./get-updates.sh
#    ./get-updates.sh 10
#    ./get-updates.sh --force
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f get-updates.py ]; then
  printf 'Missing script: %s\n' "$here/get-updates.py" >&2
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

"$python" get-updates.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
