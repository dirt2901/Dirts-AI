#!/usr/bin/env bash
# ===========================================================================
#  update-model-lists.sh
#
#  Linux launcher for update-model-lists.py. Runs the script from this folder
#  with a Python 3 interpreter; flags after the file name are forwarded.
#
#  The script appends the models in new-models-loaded.txt to
#  models-large.txt (all of them), models-small.txt (under 17B) and
#  models-tiny.txt (under 10B), then prunes all three lists against the
#  models installed in Ollama (removing any not installed).
#
#  Examples:
#    ./update-model-lists.sh
#    ./update-model-lists.sh --dry-run
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f update-model-lists.py ]; then
  printf 'Missing script: %s\n' "$here/update-model-lists.py" >&2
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

"$python" update-model-lists.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
