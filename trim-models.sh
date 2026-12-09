#!/usr/bin/env bash
# ===========================================================================
#  trim-models.sh  <limit>
#
#  Linux launcher for trim-models.py. Runs the script from this folder with a
#  Python 3 interpreter; flags after the file name are forwarded.
#
#  The script uninstalls installed models whose parameter count is above the
#  limit (8 or 8b = 8 billion, 500m = 500 million). Run it with no limit and it
#  asks for one; it lists the models and asks before removing anything.
#
#  Examples:
#    ./trim-models.sh
#    ./trim-models.sh 8 --dry-run
#    ./trim-models.sh 8b --yes
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f trim-models.py ]; then
  printf 'Missing script: %s\n' "$here/trim-models.py" >&2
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

"$python" trim-models.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
