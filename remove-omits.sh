#!/usr/bin/env bash
# ===========================================================================
#  remove-omits.sh
#
#  Linux launcher for remove-low-scoring-models.py. Runs the script from this
#  folder with a Python 3 interpreter; flags after the file name are forwarded.
#
#  The script reads grading.txt, lists every model scoring below 70 into
#  omit-models.txt, then asks what to remove:
#      [Enter]  nothing - write the list only
#      low      - uninstall everything below 70 (asks y/N)
#      all      - that plus every model with no usable answer (asks y/N)
#
#  Examples:
#    ./remove-omits.sh                          (interactive; Enter removes nothing)
#    ./remove-omits.sh --threshold 60
#    ./remove-omits.sh --remove                 (asks y/N before deleting)
#    ./remove-omits.sh --remove --yes
#    ./remove-omits.sh --include-ungraded --remove
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f remove-low-scoring-models.py ]; then
  printf 'Missing script: %s\n' "$here/remove-low-scoring-models.py" >&2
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

"$python" remove-low-scoring-models.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
