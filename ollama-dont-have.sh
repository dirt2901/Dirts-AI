#!/usr/bin/env bash
# ===========================================================================
#  ollama-dont-have.sh
#
#  Linux launcher for ollama-dont-have.py. Runs the script from this folder
#  with a Python 3 interpreter; flags after the file name are forwarded.
#
#  The script copies catalogs/ollama-clean-models.csv to
#  catalogs/ollama-dont-have.csv, removing every model Ollama already has
#  (installed or currently loaded).
#
#  Examples:
#    ./ollama-dont-have.sh
#    ./ollama-dont-have.sh --dry-run
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f ollama-dont-have.py ]; then
  printf 'Missing script: %s\n' "$here/ollama-dont-have.py" >&2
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

"$python" ollama-dont-have.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
