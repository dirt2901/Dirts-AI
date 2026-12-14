#!/usr/bin/env bash
# ===========================================================================
#  ollama-clean-models.sh
#
#  Linux launcher for ollama-clean-models.py. Runs the script from this folder
#  with a Python 3 interpreter; flags after the file name are forwarded.
#
#  The script copies catalogs/ollama-models.csv to
#  catalogs/ollama-clean-models.csv, leaving out the MLX models and the
#  models that cannot chat.
#  Anything listed in ollama-400-errors.txt or omit-models.txt is left out
#  as well.
#
#  Examples:
#    ./ollama-clean-models.sh
#    ./ollama-clean-models.sh --dry-run
#    ./ollama-clean-models.sh --keep-unknown
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f ollama-clean-models.py ]; then
  printf 'Missing script: %s\n' "$here/ollama-clean-models.py" >&2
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

"$python" ollama-clean-models.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
