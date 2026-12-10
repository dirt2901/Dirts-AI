#!/usr/bin/env bash
# ===========================================================================
#  get-ollama-models.sh
#
#  Linux launcher for get-ollama-models.py. Runs the script from this folder
#  with a Python 3 interpreter; flags after the file name are forwarded.
#
#  The script lists every Ollama library model with its size and parameter
#  size and tests each distinct model for MLX support and chat capability.
#  It is meant to be run about once a month; a full run records the date in
#  last-ollama-pull.txt.
#
#  Examples:
#    ./get-ollama-models.sh
#    ./get-ollama-models.sh --limit 5
#    ./get-ollama-models.sh --workers 4
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f get-ollama-models.py ]; then
  printf 'Missing script: %s\n' "$here/get-ollama-models.py" >&2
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

"$python" get-ollama-models.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
