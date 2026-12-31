#!/bin/sh
# ===========================================================================
#  finder.sh - POSIX Finder launcher for Linux, GhostBSD/FreeBSD, and macOS
#
#  Checks required file prerequisites (Python 3.9+, Fossil 2.26+, and
#  finder.py), prompts to run the installer when something is missing or
#  outdated, tests that finder.py is operational, then runs finder.py with
#  the original arguments.
# ===========================================================================
set -u

ESC_CHAR=$(printf '\033')
TTY_SAVE=''
restore_tty() {
    if [ -n "$TTY_SAVE" ]; then
        stty "$TTY_SAVE" 2>/dev/null || true
        TTY_SAVE=''
    fi
}
trap 'restore_tty' 0
trap 'restore_tty; exit 130' 2
trap 'restore_tty; exit 129' 1
trap 'restore_tty; exit 143' 15

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || {
    printf 'ERROR: could not determine the Finder script folder.\n' >&2
    exit 1
}
MARKER="$SCRIPT_DIR/install.json"
FINDER_PY="$SCRIPT_DIR/finder.py"
INSTALLER="$SCRIPT_DIR/install.sh"

# Prefer Homebrew on macOS and include standard locations on all platforms.
if [ "$(uname -s 2>/dev/null || true)" = 'Darwin' ]; then
    PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
fi
PATH="$PATH:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin:/opt/local/bin:/opt/pkg/bin"
export PATH

RAW_OS=$(uname -s 2>/dev/null || printf 'unknown')
case "$RAW_OS" in
    Linux*) OS='linux' ;;
    FreeBSD*|GhostBSD*) OS='bsd' ;;
    Darwin*) OS='macos' ;;
    MINGW*|MSYS*|CYGWIN*)
        printf 'Windows detected. Use finder.cmd, finder.bat, or finder.ps1 instead.\n' >&2
        exit 1
        ;;
    *)
        printf 'ERROR: unsupported operating system: %s\n' "$RAW_OS" >&2
        exit 1
        ;;
esac

read_marker_value() {
    [ -f "$MARKER" ] || return 0
    sed -n "s/^[[:space:]]*\"$1\"[[:space:]]*:[[:space:]]*\"\\([^\"]*\\)\".*$/\\1/p" "$MARKER" | sed -n '1p'
}

ask_yes_no() {
    ask_question=$1
    ask_default=$2
    if [ "$ask_default" = 'y' ]; then
        ask_suffix='[Y/n]'
    else
        ask_suffix='[y/N]'
    fi
    while :; do
        printf '%s %s ' "$ask_question" "$ask_suffix"
        if IFS= read -r ask_answer; then
            :
        else
            printf '\n'
            return 1
        fi
        ask_answer=$(printf '%s' "$ask_answer" | tr '[:upper:]' '[:lower:]' | tr -d '[:space:]')
        if [ -z "$ask_answer" ]; then
            ask_answer=$ask_default
        fi
        case "$ask_answer" in
            y|yes) return 0 ;;
            n|no) return 1 ;;
            *) printf 'Please answer y or n.\n' ;;
        esac
    done
}

version_at_least() {
    va_major=$1
    va_minor=$2
    va_min_major=$3
    va_min_minor=$4
    if [ "$va_major" -gt "$va_min_major" ]; then
        return 0
    fi
    if [ "$va_major" -eq "$va_min_major" ] && [ "$va_minor" -ge "$va_min_minor" ]; then
        return 0
    fi
    return 1
}

# ---------------------------------------------------------------------------
# Python 3.9+ detection
# ---------------------------------------------------------------------------
PYTHON_PATH=''
PYTHON_VERSION=''
PYTHON_OLD_PATH=''
PYTHON_OLD_VERSION=''
PROBE_PY_PATH=''
PROBE_PY_VERSION=''
PROBE_PY_SUPPORTED=0

probe_python_exe() {
    pp_exe=$1
    PROBE_PY_PATH=''
    PROBE_PY_VERSION=''
    PROBE_PY_SUPPORTED=0
    if [ -z "$pp_exe" ] || [ ! -x "$pp_exe" ]; then
        return 1
    fi
    if [ "$OS" = 'macos' ] && [ "$pp_exe" = '/usr/bin/python3' ]; then
        if ! xcode-select -p >/dev/null 2>&1; then
            return 1
        fi
    fi
    pp_out=$("$pp_exe" -c 'import sys, argparse, json, hashlib, zipfile, tarfile; print(sys.executable); print(sys.version_info[0], sys.version_info[1], sys.version_info[2])' 2>/dev/null) || return 1
    pp_reported=$(printf '%s\n' "$pp_out" | sed -n '1p')
    pp_verline=$(printf '%s\n' "$pp_out" | sed -n '2p')
    pp_major=$(printf '%s\n' "$pp_verline" | awk '{print $1}')
    pp_minor=$(printf '%s\n' "$pp_verline" | awk '{print $2}')
    pp_patch=$(printf '%s\n' "$pp_verline" | awk '{print $3}')
    if [ -z "$pp_major" ] || [ -z "$pp_minor" ] || [ -z "$pp_patch" ]; then
        return 1
    fi
    case "$pp_major$pp_minor$pp_patch" in
        *[!0-9]*) return 1 ;;
    esac
    if [ -n "$pp_reported" ] && [ -x "$pp_reported" ]; then
        PROBE_PY_PATH=$pp_reported
    else
        PROBE_PY_PATH=$pp_exe
    fi
    PROBE_PY_VERSION="$pp_major.$pp_minor.$pp_patch"
    if version_at_least "$pp_major" "$pp_minor" 3 9; then
        PROBE_PY_SUPPORTED=1
    else
        PROBE_PY_SUPPORTED=0
    fi
    return 0
}

try_python_exe() {
    tp_exe=$1
    if [ -z "$tp_exe" ]; then
        return 1
    fi
    probe_python_exe "$tp_exe" || return 1
    if [ "$PROBE_PY_SUPPORTED" -eq 1 ]; then
        PYTHON_PATH=$PROBE_PY_PATH
        PYTHON_VERSION=$PROBE_PY_VERSION
        return 0
    fi
    if [ -z "$PYTHON_OLD_PATH" ]; then
        PYTHON_OLD_PATH=$PROBE_PY_PATH
        PYTHON_OLD_VERSION=$PROBE_PY_VERSION
    fi
    return 1
}

find_python() {
    PYTHON_PATH=''
    PYTHON_VERSION=''
    PYTHON_OLD_PATH=''
    PYTHON_OLD_VERSION=''
    marker_python=$(read_marker_value 'python_path')
    if [ -n "$marker_python" ]; then
        try_python_exe "$marker_python" || true
        if [ -n "$PYTHON_PATH" ]; then
            return 0
        fi
    fi
    if [ -n "${FINDER_PYTHON:-}" ]; then
        try_python_exe "$FINDER_PYTHON" || true
        if [ -n "$PYTHON_PATH" ]; then
            return 0
        fi
    fi
    for py_name in python3 python3.14 python3.13 python3.12 python3.11 python3.10 python3.9 python; do
        py_path=$(command -v "$py_name" 2>/dev/null || true)
        if [ -n "$py_path" ]; then
            try_python_exe "$py_path" || true
            if [ -n "$PYTHON_PATH" ]; then
                return 0
            fi
        fi
    done
    for py_path in \
        /opt/homebrew/bin/python3 \
        /usr/local/bin/python3 \
        /opt/homebrew/opt/python@3.12/bin/python3.12 \
        /opt/homebrew/opt/python@3.13/bin/python3.13 \
        /usr/local/opt/python@3.12/bin/python3.12 \
        /usr/local/opt/python@3.13/bin/python3.13 \
        /Library/Frameworks/Python.framework/Versions/3.9/bin/python3 \
        /Library/Frameworks/Python.framework/Versions/3.10/bin/python3 \
        /Library/Frameworks/Python.framework/Versions/3.11/bin/python3 \
        /Library/Frameworks/Python.framework/Versions/3.12/bin/python3 \
        /Library/Frameworks/Python.framework/Versions/3.13/bin/python3 \
        /Library/Frameworks/Python.framework/Versions/3.14/bin/python3
    do
        if [ -x "$py_path" ]; then
            try_python_exe "$py_path" || true
            if [ -n "$PYTHON_PATH" ]; then
                return 0
            fi
        fi
    done
    for py_path in \
        /opt/homebrew/opt/python@3.*/bin/python3.* \
        /usr/local/opt/python@3.*/bin/python3.* \
        /Library/Frameworks/Python.framework/Versions/3.*/bin/python3 \
        /usr/local/bin/python3.[0-9]* \
        "$HOME"/.local/bin/python3 \
        "$HOME"/.local/bin/python3.[0-9]*
    do
        if [ -x "$py_path" ]; then
            try_python_exe "$py_path" || true
            if [ -n "$PYTHON_PATH" ]; then
                return 0
            fi
        fi
    done
    return 0
}

# ---------------------------------------------------------------------------
# Fossil 2.26+ detection
# ---------------------------------------------------------------------------
FOSSIL_PATH=''
FOSSIL_VERSION=''
FOSSIL_OLD_PATH=''
FOSSIL_OLD_VERSION=''
PROBE_FOSSIL_PATH=''
PROBE_FOSSIL_VERSION=''
PROBE_FOSSIL_SUPPORTED=0

probe_fossil_exe() {
    pf_exe=$1
    PROBE_FOSSIL_PATH=''
    PROBE_FOSSIL_VERSION=''
    PROBE_FOSSIL_SUPPORTED=0
    if [ -z "$pf_exe" ] || [ ! -x "$pf_exe" ]; then
        return 1
    fi
    pf_out=$("$pf_exe" version 2>/dev/null) || return 1
    pf_line=$(printf '%s\n' "$pf_out" | sed -n '1p')
    pf_major=$(printf '%s\n' "$pf_line" | sed -n 's/.*[Vv]ersion \([0-9][0-9]*\)\.\([0-9][0-9]*\).*/\1/p')
    pf_minor=$(printf '%s\n' "$pf_line" | sed -n 's/.*[Vv]ersion \([0-9][0-9]*\)\.\([0-9][0-9]*\).*/\2/p')
    if [ -z "$pf_major" ] || [ -z "$pf_minor" ]; then
        return 1
    fi
    case "$pf_major$pf_minor" in
        *[!0-9]*) return 1 ;;
    esac
    PROBE_FOSSIL_PATH=$pf_exe
    PROBE_FOSSIL_VERSION="$pf_major.$pf_minor"
    if version_at_least "$pf_major" "$pf_minor" 2 26; then
        PROBE_FOSSIL_SUPPORTED=1
    else
        PROBE_FOSSIL_SUPPORTED=0
    fi
    return 0
}

try_fossil_exe() {
    tf_exe=$1
    if [ -z "$tf_exe" ]; then
        return 1
    fi
    probe_fossil_exe "$tf_exe" || return 1
    if [ "$PROBE_FOSSIL_SUPPORTED" -eq 1 ]; then
        FOSSIL_PATH=$PROBE_FOSSIL_PATH
        FOSSIL_VERSION=$PROBE_FOSSIL_VERSION
        return 0
    fi
    if [ -z "$FOSSIL_OLD_PATH" ]; then
        FOSSIL_OLD_PATH=$PROBE_FOSSIL_PATH
        FOSSIL_OLD_VERSION=$PROBE_FOSSIL_VERSION
    fi
    return 1
}

find_fossil() {
    FOSSIL_PATH=''
    FOSSIL_VERSION=''
    FOSSIL_OLD_PATH=''
    FOSSIL_OLD_VERSION=''
    marker_fossil=$(read_marker_value 'fossil_path')
    if [ -n "$marker_fossil" ]; then
        try_fossil_exe "$marker_fossil" || true
        if [ -n "$FOSSIL_PATH" ]; then
            return 0
        fi
    fi
    if [ -n "${FINDER_FOSSIL:-}" ]; then
        try_fossil_exe "$FINDER_FOSSIL" || true
        if [ -n "$FOSSIL_PATH" ]; then
            return 0
        fi
    fi
    fossil_cmd=$(command -v fossil 2>/dev/null || true)
    if [ -n "$fossil_cmd" ]; then
        try_fossil_exe "$fossil_cmd" || true
        if [ -n "$FOSSIL_PATH" ]; then
            return 0
        fi
    fi
    for fossil_candidate in \
        /usr/local/bin/fossil \
        /opt/homebrew/bin/fossil \
        /usr/bin/fossil \
        /opt/local/bin/fossil \
        "$HOME"/.local/bin/fossil
    do
        if [ -x "$fossil_candidate" ]; then
            try_fossil_exe "$fossil_candidate" || true
            if [ -n "$FOSSIL_PATH" ]; then
                return 0
            fi
        fi
    done
    return 0
}

# ---------------------------------------------------------------------------
# Startup checks: prerequisites + Finder operational test
# ---------------------------------------------------------------------------
PROBLEMS=''

add_problem() {
    if [ -z "$PROBLEMS" ]; then
        PROBLEMS=$1
    else
        PROBLEMS="$PROBLEMS
$1"
    fi
}

run_checks() {
    PROBLEMS=''
    find_python
    if [ -z "$PYTHON_PATH" ]; then
        if [ -n "$PYTHON_OLD_PATH" ]; then
            add_problem "Python $PYTHON_OLD_VERSION at $PYTHON_OLD_PATH is older than 3.9 (upgrade needed)"
        else
            add_problem 'Python 3.9+ was not found'
        fi
    fi
    find_fossil
    if [ -z "$FOSSIL_PATH" ]; then
        if [ -n "$FOSSIL_OLD_PATH" ]; then
            add_problem "Fossil $FOSSIL_OLD_VERSION at $FOSSIL_OLD_PATH is older than 2.26 (upgrade needed)"
        else
            add_problem 'Fossil 2.26+ was not found'
        fi
    fi
    if [ ! -f "$FINDER_PY" ]; then
        add_problem "Finder application file finder.py is missing ($FINDER_PY)"
    elif [ -n "$PYTHON_PATH" ]; then
        op_output=$("$PYTHON_PATH" "$FINDER_PY" --version 2>&1)
        op_status=$?
        if [ "$op_status" -ne 0 ]; then
            op_first=$(printf '%s\n' "$op_output" | sed -n '1p')
            if [ -n "$op_first" ]; then
                add_problem "Finder operational test failed (finder.py --version): $op_first"
            else
                add_problem 'Finder operational test failed (finder.py --version)'
            fi
        fi
    fi
}

ATTEMPT=0
while :; do
    ATTEMPT=$((ATTEMPT + 1))
    run_checks
    if [ -z "$PROBLEMS" ]; then
        break
    fi

    printf 'Finder cannot start because prerequisite checks failed:\n' >&2
    printf '%s\n' "$PROBLEMS" | sed 's/^/  - /' >&2
    if [ "$ATTEMPT" -ge 2 ]; then
        printf 'The installer did not resolve the problems. Run it again and review its output:\n' >&2
        printf '  sh "%s"\n' "$INSTALLER" >&2
        exit 1
    fi
    if ! ask_yes_no 'Run the Finder installer now?' y; then
        printf 'Run the installer when ready:\n' >&2
        printf '  sh "%s"\n' "$INSTALLER" >&2
        exit 1
    fi
    if [ ! -f "$INSTALLER" ]; then
        printf 'ERROR: installer not found next to this launcher: %s\n' "$INSTALLER" >&2
        printf 'Place install.sh beside finder.sh, or reinstall Finder from the GitHub branch.\n' >&2
        exit 1
    fi
    printf 'Running Finder installer: %s\n' "$INSTALLER"
    if [ -f "$MARKER" ]; then
        if ! /bin/sh "$INSTALLER" --dir "$SCRIPT_DIR"; then
            printf 'ERROR: Finder installer failed; Finder was not started.\n' >&2
            exit 1
        fi
    elif ! /bin/sh "$INSTALLER"; then
        printf 'ERROR: Finder installer failed; Finder was not started.\n' >&2
        exit 1
    fi
done

# ---------------------------------------------------------------------------
# Interactive menu (no command-line arguments)
# ---------------------------------------------------------------------------
MENU_KEY=''
read_menu_key() {
    MENU_KEY=''
    if [ -t 0 ]; then
        TTY_SAVE=$(stty -g 2>/dev/null || true)
        if [ -n "$TTY_SAVE" ]; then
            stty -echo -icanon min 1 time 0 2>/dev/null || true
            MENU_KEY=$(dd bs=1 count=1 2>/dev/null) || MENU_KEY=''
            restore_tty
        fi
    else
        rm_line=''
        if IFS= read -r rm_line; then
            if [ "$rm_line" = "$ESC_CHAR" ] || [ "$rm_line" = 'q' ] || [ "$rm_line" = 'Q' ] || [ "$rm_line" = 'quit' ]; then
                MENU_KEY=$ESC_CHAR
            else
                MENU_KEY=$(printf '%s' "$rm_line" | cut -c1)
            fi
        fi
    fi
}

show_menu() {
    printf '\n=== Finder ===\n'
    printf '  1) Open Finder web page        (open)\n'
    printf '  2) Check for changes / rescan  (scan)\n'
    printf '  3) Find files                  (find)\n'
    printf '  4) Show latest changes         (changes)\n'
    printf '  5) Find duplicates             (duplicates)\n'
    printf '  6) Show status                 (status)\n'
    printf '  7) Add a folder                (add)\n'
    printf '  8) Remove a folder             (remove)\n'
    printf '  9) Run doctor                  (doctor)\n'
    printf '  h) Show history                (history)\n'
    printf '  ?) Show all Finder commands    (--help)\n'
    printf ' Esc) Exit\n'
}

run_menu_command() {
    "$PYTHON_PATH" "$FINDER_PY" "$@"
    rm_status=$?
    if [ "$rm_status" -ne 0 ]; then
        printf 'Command exited with status %s.\n' "$rm_status"
    fi
}

read_menu_line() {
    MENU_VALUE=''
    printf '%s' "$1"
    if IFS= read -r MENU_VALUE; then
        printf '\n'
        case "$MENU_VALUE" in
            "$ESC_CHAR"|q|Q|quit)
                MENU_VALUE=''
                return 1
                ;;
            *)
                return 0
                ;;
        esac
    fi
    printf '\n'
    return 1
}

run_menu() {
    while :; do
        show_menu
        printf 'Select 1-9, h, ?, or Esc: '
        read_menu_key
        menu_key=$MENU_KEY
        printf '\n'
        case "$menu_key" in
            "$ESC_CHAR"|q|Q|quit)
                printf 'Exiting.\n'
                return 0
                ;;
            '')
                ;;
            1|o|O)
                run_menu_command open
                ;;
            2|s|S)
                run_menu_command scan
                ;;
            3|f|F)
                if read_menu_line 'Search query (blank cancels): ' && [ -n "$MENU_VALUE" ]; then
                    run_menu_command find "$MENU_VALUE"
                else
                    printf 'Cancelled.\n'
                fi
                ;;
            4|c|C)
                run_menu_command changes
                ;;
            5|d|D)
                run_menu_command duplicates
                ;;
            6|t|T)
                run_menu_command status
                ;;
            7|a|A)
                if read_menu_line 'Folder path to add: ' && [ -n "$MENU_VALUE" ]; then
                    run_menu_command add "$MENU_VALUE"
                else
                    printf 'Cancelled.\n'
                fi
                ;;
            8|r|R)
                if read_menu_line 'Folder path or root id to remove: ' && [ -n "$MENU_VALUE" ]; then
                    run_menu_command remove "$MENU_VALUE"
                else
                    printf 'Cancelled.\n'
                fi
                ;;
            9)
                run_menu_command doctor
                ;;
            h|H)
                run_menu_command history
                ;;
            '?')
                run_menu_command --help
                ;;
            *)
                printf 'Unknown option: %s\n' "$menu_key"
                ;;
        esac
    done
}

if [ "$#" -gt 0 ]; then
    exec "$PYTHON_PATH" "$FINDER_PY" "$@"
fi

printf 'Finder operational check: OK\n'
run_menu
exit 0
