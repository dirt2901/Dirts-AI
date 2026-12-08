#!/usr/bin/env bash
# ===========================================================================
#  prune-model-lists.sh
#
#  Linux launcher for prune-model-lists.py. Runs the script from this folder
#  with a Python 3 interpreter; flags after the file name are forwarded.
#
#  The script removes models that do not load from models-large.txt,
#  models-small.txt and models-tiny.txt.
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f prune-model-lists.py ]; then
  printf 'Missing script: %s\n' "$here/prune-model-lists.py" >&2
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

"$python" prune-model-lists.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
