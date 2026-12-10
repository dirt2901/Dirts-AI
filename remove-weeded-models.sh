#!/usr/bin/env bash
# ===========================================================================
#  remove-weeded-models.sh
#
#  Linux launcher for remove-weeded-models.py. Runs the script from this
#  folder with a Python 3 interpreter; flags after the file name are forwarded.
#
#  The script uninstalls the models recorded in weeded-models.txt (models
#  load-ollama-new-models.py skipped because they cannot chat), after Ollama
#  confirms each one still cannot chat. It lists them and asks before removing
#  anything.
#
#  Examples:
#    ./remove-weeded-models.sh
#    ./remove-weeded-models.sh --dry-run
#    ./remove-weeded-models.sh --yes
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f remove-weeded-models.py ]; then
  printf 'Missing script: %s\n' "$here/remove-weeded-models.py" >&2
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

"$python" remove-weeded-models.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
