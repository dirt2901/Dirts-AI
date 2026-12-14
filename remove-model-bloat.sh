#!/usr/bin/env bash
# ===========================================================================
#  remove-model-bloat.sh  <boundary>
#
#  Linux launcher for remove-model-bloat.py. Runs the script from this folder
#  with a Python 3 interpreter; flags after the file name are forwarded.
#
#  The script asks for a parameter boundary (7b = 7 billion, 500m = million),
#  lists the installed models larger than it, and removes them after you
#  confirm. Size comes from Ollama, then from catalogs/ollama-models.csv; a
#  model whose size is unknown is kept.
#
#  Examples:
#    ./remove-model-bloat.sh
#    ./remove-model-bloat.sh 7b
#    ./remove-model-bloat.sh 7b --dry-run
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f remove-model-bloat.py ]; then
  printf 'Missing script: %s\n' "$here/remove-model-bloat.py" >&2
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

"$python" remove-model-bloat.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
