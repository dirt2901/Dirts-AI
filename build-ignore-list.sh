#!/usr/bin/env bash
# ===========================================================================
#  build-ignore-list.sh
#
#  Linux launcher for build-ignore-list.py. Runs the script from this folder
#  with a Python 3 interpreter; flags after the file name are forwarded.
#
#  The script writes ignore-models.txt from the models Ollama already has
#  (installed plus loaded) and the weeded models that cannot chat, so
#  update-ollama-models.py stops reporting them as missing.
#
#  Examples:
#    ./build-ignore-list.sh
#    ./build-ignore-list.sh --dry-run
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f build-ignore-list.py ]; then
  printf 'Missing script: %s\n' "$here/build-ignore-list.py" >&2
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

"$python" build-ignore-list.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
