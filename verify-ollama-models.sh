#!/usr/bin/env bash
# ===========================================================================
#  verify-ollama-models.sh
#
#  Linux launcher for verify-ollama-models.py. Runs the script from this
#  folder with a Python 3 interpreter; flags after the file name are forwarded.
#
#  The script load-tests every installed Ollama model and writes the ones
#  that do not load to models-that-dont-load.txt. Failed models are retried
#  (--retries) because a busy system can make a healthy model look broken.

#  Models that answer HTTP 400 (e.g. cannot generate) are uninstalled by
#  default; pass --keep-400 to leave them installed.
#
#  Examples:
#    ./verify-ollama-models.sh
#    ./verify-ollama-models.sh --retries 2 --retry-delay 10
#    ./verify-ollama-models.sh --dry-run
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f verify-ollama-models.py ]; then
  printf 'Missing script: %s\n' "$here/verify-ollama-models.py" >&2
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

"$python" verify-ollama-models.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
