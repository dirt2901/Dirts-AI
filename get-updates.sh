#!/usr/bin/env bash
# ===========================================================================
#  get-updates.sh  <size in GB>
#
#  Linux launcher for get-updates.py. Runs the script from this
#  folder with a Python 3 interpreter; flags after the file name are forwarded.
#
#  The script runs today's model scripts in order: update the missing-models
#  spreadsheet, rank it by size, pick what fits your budget, then pull and
#  pre-load them.
#
#  Example:
#    bash get-updates.sh 100 --dry-run
#    bash get-updates.sh 50 --yes
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f get-updates.py ]; then
  printf 'Missing script: %s\n' "$here/get-updates.py" >&2
  printf '\nExit code: 1\n'
  exit 1
fi

python=""
find_python() {
  python=""
  for candidate in python3 python; do
    if command -v "$candidate" >/dev/null 2>&1 &&
       "$candidate" -c 'import sys; raise SystemExit(0 if sys.version_info.major == 3 else 1)' >/dev/null 2>&1; then
      python=$candidate
      return 0
    fi
  done
  return 1
}
find_python
if [ -z "$python" ]; then
  printf 'Python 3 is required but was not found on PATH.\n' >&2
  installer=""
  install_args=""
  if command -v apt-get >/dev/null 2>&1; then installer=apt-get; install_args="install -y python3"
  elif command -v dnf >/dev/null 2>&1; then installer=dnf; install_args="install -y python3"
  elif command -v yum >/dev/null 2>&1; then installer=yum; install_args="install -y python3"
  elif command -v pacman >/dev/null 2>&1; then installer=pacman; install_args="-S --noconfirm python"
  elif command -v zypper >/dev/null 2>&1; then installer=zypper; install_args="install -y python3"
  elif command -v apk >/dev/null 2>&1; then installer=apk; install_args="add python3"
  fi
  if [ -n "$installer" ] && [ -t 0 ]; then
    printf 'Install it now with %s %s? [y/N] ' "$installer" "$install_args"
    read -r answer
    case "$answer" in
      y|Y|yes|YES)
        if [ "$(id -u)" -eq 0 ]; then
          $installer $install_args
        else
          sudo $installer $install_args
        fi
        find_python
        ;;
      *) : ;;
    esac
  fi
  if [ -z "$python" ]; then
    printf 'Not installed. Get Python 3 from your package manager or https://python.org\n' >&2
    printf '\nExit code: 1\n'
    exit 1
  fi
fi

"$python" get-updates.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
