#!/bin/sh
# ===========================================================================
#  install.sh - Linux, GhostBSD/FreeBSD, and macOS installer for Finder
#
#  Checks required prerequisites (Python 3.9+ and Fossil 2.26+), asks
#  permission before installing missing/outdated prerequisites with the OS
#  package manager (or Homebrew on macOS), finds an existing Finder install
#  or asks for a folder to create, downloads the GitHub branch archive, and
#  copies all repository files into the Finder folder.
#
#  A marker file, install.json, records the managed files and prerequisite
#  paths. Unrelated user files are preserved and managed files are updated
#  only after the archive has been validated.
#
#  Usage:
#    sh install.sh
#    sh install.sh --dir "$HOME/.local/opt/finder"
#    sh install.sh --branch finder --repo https://github.com/dirt2901/Dirts-AI
#    sh install.sh --python /usr/local/bin/python3 --fossil /usr/local/bin/fossil
# ===========================================================================
set -u

REPO='https://github.com/dirt2901/Dirts-AI'
BRANCH='finder'
INSTALL_DIR=''
PYTHON_ARG=''
FOSSIL_ARG=''
ASSUME_YES=0
MIN_PYTHON_MAJOR=3
MIN_PYTHON_MINOR=9
MIN_FOSSIL_MAJOR=2
MIN_FOSSIL_MINOR=26
MARKER_NAME='install.json'
ORIGINAL_PWD=$(pwd)

usage() {
    cat <<'EOF'
Finder installer (Linux, GhostBSD/FreeBSD, and macOS; POSIX sh)

Usage:
  sh install.sh [--dir <folder>] [--branch <name>] [--repo <url>]
                [--python <python3>] [--fossil <fossil>] [--yes]

Behavior:
  - Checks every required prerequisite (currently Python 3.9+ and Fossil
    2.26+) before installing Finder. Add future prerequisites alongside these
    checks in install.sh.
  - If a prerequisite is missing or too old, asks permission before installing
    it with the detected OS package manager (or Homebrew on macOS). --yes
    accepts the default-yes answer for those prerequisite prompts.
  - Reports optional archive-listener tools (bsdtar, 7z/7zz, unrar).
  - Finds an existing Finder install (recorded location or default folder)
    and uses it; otherwise asks for a folder to create/install into.
  - Downloads all files from the GitHub branch archive into that folder.
  - Creates install.json to track managed files and prerequisite paths;
    unrelated user files in an existing installation are preserved.

No Git is required; GitHub's branch .tar.gz archive is downloaded.
EOF
}

usage_error() {
    printf 'ERROR: %s\n' "$1" >&2
    usage >&2
    exit 2
}

while [ "$#" -gt 0 ]; do
    case "$1" in
        --dir)
            [ "$#" -ge 2 ] || usage_error '--dir requires a folder'
            INSTALL_DIR=$2
            shift 2
            ;;
        --dir=*)
            INSTALL_DIR=${1#*=}
            shift
            ;;
        --repo)
            [ "$#" -ge 2 ] || usage_error '--repo requires a URL'
            REPO=$2
            shift 2
            ;;
        --repo=*)
            REPO=${1#*=}
            shift
            ;;
        --branch)
            [ "$#" -ge 2 ] || usage_error '--branch requires a name'
            BRANCH=$2
            shift 2
            ;;
        --branch=*)
            BRANCH=${1#*=}
            shift
            ;;
        --python)
            [ "$#" -ge 2 ] || usage_error '--python requires an executable path'
            PYTHON_ARG=$2
            shift 2
            ;;
        --python=*)
            PYTHON_ARG=${1#*=}
            shift
            ;;
        --fossil)
            [ "$#" -ge 2 ] || usage_error '--fossil requires an executable path'
            FOSSIL_ARG=$2
            shift 2
            ;;
        --fossil=*)
            FOSSIL_ARG=${1#*=}
            shift
            ;;
        --yes)
            ASSUME_YES=1
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            usage_error "unknown option: $1"
            ;;
    esac
done

# Prefer Homebrew on macOS and include standard locations on all platforms.
if [ "$(uname -s 2>/dev/null || true)" = 'Darwin' ]; then
    PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
fi
PATH="$PATH:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin:/opt/local/bin:/opt/pkg/bin"
export PATH

ask_yes_no() {
    ask_question=$1
    ask_default=$2
    if [ "$ask_default" = 'y' ]; then
        ask_suffix='[Y/n]'
    else
        ask_suffix='[y/N]'
    fi
    if [ "$ASSUME_YES" -eq 1 ]; then
        if [ "$ask_default" = 'y' ]; then
            return 0
        fi
        return 1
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

run_privileged() {
    if [ "$(id -u)" -eq 0 ]; then
        "$@"
    elif command -v sudo >/dev/null 2>&1; then
        sudo "$@"
    elif command -v doas >/dev/null 2>&1; then
        doas "$@"
    else
        printf 'Root privileges are required for: %s\n' "$*" >&2
        printf 'Run the installer as root or install the package manually.\n' >&2
        return 1
    fi
}

# ---------------------------------------------------------------------------
# OS detection
# ---------------------------------------------------------------------------
RAW_OS=$(uname -s 2>/dev/null || printf 'unknown')
RAW_ARCH=$(uname -m 2>/dev/null || printf 'unknown')
OS=''
OS_LABEL=''

case "$RAW_OS" in
    Linux*)
        OS='linux'
        OS_LABEL='Linux'
        if [ -r /etc/os-release ]; then
            os_pretty=$(sed -n 's/^PRETTY_NAME=//p' /etc/os-release | sed -n '1p' | tr -d '"')
            if [ -n "$os_pretty" ]; then
                OS_LABEL=$os_pretty
            fi
        fi
        ;;
    FreeBSD*)
        OS='bsd'
        if [ -e /etc/ghostbsd-release ] || { [ -r /etc/os-release ] && grep -qi 'ghostbsd' /etc/os-release 2>/dev/null; }; then
            OS_LABEL='GhostBSD'
        else
            OS_LABEL='FreeBSD'
        fi
        ;;
    Darwin*)
        OS='macos'
        OS_LABEL="macOS $(sw_vers -productVersion 2>/dev/null || printf 'unknown')"
        ;;
    MINGW*|MSYS*|CYGWIN*)
        printf 'Windows detected. Use install.cmd, install.bat, or install.ps1 instead.\n' >&2
        exit 1
        ;;
    *)
        printf 'Unsupported operating system: %s\n' "$RAW_OS" >&2
        exit 1
        ;;
esac

PM=''
BREW=''

find_brew() {
    BREW=''
    if [ "$OS" != 'macos' ]; then
        return 1
    fi
    brew_cmd=$(command -v brew 2>/dev/null || true)
    for brew_candidate in "$brew_cmd" /opt/homebrew/bin/brew /usr/local/bin/brew; do
        if [ -n "$brew_candidate" ] && [ -x "$brew_candidate" ]; then
            BREW=$brew_candidate
            return 0
        fi
    done
    return 1
}

detect_package_manager() {
    PM=''
    if [ "$OS" = 'bsd' ]; then
        if command -v pkg >/dev/null 2>&1; then
            PM='pkg'
        fi
    elif [ "$OS" = 'macos' ]; then
        if find_brew; then
            PM='brew'
        fi
    else
        for pm_candidate in apt-get dnf yum pacman zypper apk; do
            if command -v "$pm_candidate" >/dev/null 2>&1; then
                PM=$pm_candidate
                break
            fi
        done
    fi
}

# ---------------------------------------------------------------------------
# Python 3.9+ detection and install
# ---------------------------------------------------------------------------
PYTHON_FOUND_PATH=''
PYTHON_FOUND_VERSION=''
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
    if version_at_least "$pp_major" "$pp_minor" "$MIN_PYTHON_MAJOR" "$MIN_PYTHON_MINOR"; then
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
        PYTHON_FOUND_PATH=$PROBE_PY_PATH
        PYTHON_FOUND_VERSION=$PROBE_PY_VERSION
        return 0
    fi
    if [ -z "$PYTHON_OLD_PATH" ]; then
        PYTHON_OLD_PATH=$PROBE_PY_PATH
        PYTHON_OLD_VERSION=$PROBE_PY_VERSION
    fi
    return 1
}

find_python() {
    PYTHON_FOUND_PATH=''
    PYTHON_FOUND_VERSION=''
    PYTHON_OLD_PATH=''
    PYTHON_OLD_VERSION=''
    if [ -n "$PYTHON_ARG" ]; then
        try_python_exe "$PYTHON_ARG" || true
        return 0
    fi
    if [ -n "${FINDER_PYTHON:-}" ]; then
        try_python_exe "$FINDER_PYTHON" || true
        if [ -n "$PYTHON_FOUND_PATH" ]; then
            return 0
        fi
    fi
    for py_name in python3 python3.14 python3.13 python3.12 python3.11 python3.10 python3.9 python; do
        py_path=$(command -v "$py_name" 2>/dev/null || true)
        if [ -n "$py_path" ]; then
            try_python_exe "$py_path" || true
            if [ -n "$PYTHON_FOUND_PATH" ]; then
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
            if [ -n "$PYTHON_FOUND_PATH" ]; then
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
            if [ -n "$PYTHON_FOUND_PATH" ]; then
                return 0
            fi
        fi
    done
    return 0
}

install_python_pkg() {
    if [ "$OS" = 'macos' ]; then
        if ! find_brew; then
            return 1
        fi
        if "$BREW" install python@3.12; then
            return 0
        fi
        "$BREW" install python
        return $?
    fi
    if [ -z "$PM" ]; then
        return 1
    fi
    case "$PM" in
        apt-get)
            if run_privileged apt-get install -y python3; then
                return 0
            fi
            run_privileged apt-get update && run_privileged apt-get install -y python3
            ;;
        dnf) run_privileged dnf install -y python3 ;;
        yum) run_privileged yum install -y python3 ;;
        pacman) run_privileged pacman -Sy --noconfirm python ;;
        zypper) run_privileged zypper --non-interactive install python3 ;;
        apk) run_privileged apk add python3 ;;
        pkg)
            for pkg_name in python3 python311 python312 python313; do
                if run_privileged pkg install -y "$pkg_name"; then
                    return 0
                fi
            done
            return 1
            ;;
        *) return 1 ;;
    esac
}

# ---------------------------------------------------------------------------
# Fossil 2.26+ detection and install
# ---------------------------------------------------------------------------
FOSSIL_FOUND_PATH=''
FOSSIL_FOUND_VERSION=''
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
    if version_at_least "$pf_major" "$pf_minor" "$MIN_FOSSIL_MAJOR" "$MIN_FOSSIL_MINOR"; then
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
        FOSSIL_FOUND_PATH=$PROBE_FOSSIL_PATH
        FOSSIL_FOUND_VERSION=$PROBE_FOSSIL_VERSION
        return 0
    fi
    if [ -z "$FOSSIL_OLD_PATH" ]; then
        FOSSIL_OLD_PATH=$PROBE_FOSSIL_PATH
        FOSSIL_OLD_VERSION=$PROBE_FOSSIL_VERSION
    fi
    return 1
}

find_fossil() {
    FOSSIL_FOUND_PATH=''
    FOSSIL_FOUND_VERSION=''
    FOSSIL_OLD_PATH=''
    FOSSIL_OLD_VERSION=''
    if [ -n "$FOSSIL_ARG" ]; then
        try_fossil_exe "$FOSSIL_ARG" || true
        return 0
    fi
    if [ -n "${FINDER_FOSSIL:-}" ]; then
        try_fossil_exe "$FINDER_FOSSIL" || true
        if [ -n "$FOSSIL_FOUND_PATH" ]; then
            return 0
        fi
    fi
    fossil_cmd=$(command -v fossil 2>/dev/null || true)
    if [ -n "$fossil_cmd" ]; then
        try_fossil_exe "$fossil_cmd" || true
        if [ -n "$FOSSIL_FOUND_PATH" ]; then
            return 0
        fi
    fi
    for fossil_candidate in \
        /usr/local/bin/fossil \
        /opt/homebrew/bin/fossil \
        /usr/local/bin/fossil \
        /usr/bin/fossil \
        /opt/local/bin/fossil \
        "$HOME"/.local/bin/fossil
    do
        if [ -x "$fossil_candidate" ]; then
            try_fossil_exe "$fossil_candidate" || true
            if [ -n "$FOSSIL_FOUND_PATH" ]; then
                return 0
            fi
        fi
    done
    return 0
}

install_fossil_pkg() {
    if [ "$OS" = 'macos' ]; then
        if ! find_brew; then
            return 1
        fi
        "$BREW" install fossil
        return $?
    fi
    if [ -z "$PM" ]; then
        return 1
    fi
    case "$PM" in
        apt-get)
            if run_privileged apt-get install -y fossil; then
                return 0
            fi
            run_privileged apt-get update && run_privileged apt-get install -y fossil
            ;;
        dnf) run_privileged dnf install -y fossil ;;
        yum) run_privileged yum install -y fossil ;;
        pacman) run_privileged pacman -Sy --noconfirm fossil ;;
        zypper) run_privileged zypper --non-interactive install fossil ;;
        apk) run_privileged apk add fossil ;;
        pkg) run_privileged pkg install -y fossil ;;
        *) return 1 ;;
    esac
}

# ---------------------------------------------------------------------------
# Banner and prerequisite checks
# ---------------------------------------------------------------------------
printf '\n=== Finder installer ===\n'
printf 'Platform : %s (%s %s)\n' "$OS_LABEL" "$RAW_OS" "$RAW_ARCH"
printf 'Source   : %s (branch %s)\n' "$REPO" "$BRANCH"
detect_package_manager
printf 'Checking prerequisites...\n'

find_python
if [ -n "$PYTHON_ARG" ] && [ -z "$PYTHON_FOUND_PATH" ]; then
    if [ -n "$PYTHON_OLD_PATH" ]; then
        printf 'ERROR: Python at %s is version %s, but Finder requires 3.9+. Omit --python to let the installer find or install a supported Python.\n' "$PYTHON_ARG" "$PYTHON_OLD_VERSION" >&2
    else
        printf 'ERROR: Python could not be run at the specified path: %s\n' "$PYTHON_ARG" >&2
    fi
    exit 1
fi
if [ -z "$PYTHON_FOUND_PATH" ]; then
    if [ -n "$PYTHON_OLD_PATH" ]; then
        printf 'Python %s was found at %s, but Finder requires 3.9+.\n' "$PYTHON_OLD_VERSION" "$PYTHON_OLD_PATH"
        python_question='Install/upgrade Python to 3.9+ now?'
    else
        printf 'Python is not installed.\n'
        python_question='Install Python now?'
    fi
    if [ "$OS" = 'macos' ]; then
        printf 'Python 3.9+ is required by Finder. It can be installed with Homebrew.\n'
    else
        printf 'Python 3.9+ is required by Finder. It can be installed with the system package manager.\n'
    fi
    if ! ask_yes_no "$python_question" y; then
        printf 'Python is required; nothing was installed.\n' >&2
        printf 'Install Python 3.9+ manually from https://www.python.org/downloads/ and re-run this installer.\n' >&2
        exit 1
    fi
    if ! install_python_pkg; then
        printf 'ERROR: Python installation failed.\n' >&2
        printf 'Install Python 3.9+ manually from https://www.python.org/downloads/ and re-run this installer.\n' >&2
        exit 1
    fi
    hash -r 2>/dev/null || true
    find_python
    if [ -z "$PYTHON_FOUND_PATH" ]; then
        printf 'ERROR: Python installation did not provide a supported version (3.9+).\n' >&2
        printf 'Install Python 3.9+ manually from https://www.python.org/downloads/ and re-run this installer.\n' >&2
        exit 1
    fi
fi
printf 'Python   : %s (%s)\n' "$PYTHON_FOUND_VERSION" "$PYTHON_FOUND_PATH"

find_fossil
if [ -n "$FOSSIL_ARG" ] && [ -z "$FOSSIL_FOUND_PATH" ]; then
    if [ -n "$FOSSIL_OLD_PATH" ]; then
        printf 'ERROR: Fossil at %s is version %s, but Finder requires 2.26+. Omit --fossil to let the installer find or install a supported Fossil.\n' "$FOSSIL_ARG" "$FOSSIL_OLD_VERSION" >&2
    else
        printf 'ERROR: Fossil could not be run at the specified path: %s\n' "$FOSSIL_ARG" >&2
    fi
    exit 1
fi
if [ -z "$FOSSIL_FOUND_PATH" ]; then
    if [ -n "$FOSSIL_OLD_PATH" ]; then
        printf 'Fossil %s was found at %s, but Finder requires 2.26+.\n' "$FOSSIL_OLD_VERSION" "$FOSSIL_OLD_PATH"
        fossil_question='Install/upgrade Fossil to 2.26+ now?'
    else
        printf 'Fossil is not installed.\n'
        fossil_question='Install Fossil now?'
    fi
    if [ "$OS" = 'macos' ]; then
        printf 'Fossil 2.26+ is required by Finder. It can be installed with Homebrew.\n'
    else
        printf 'Fossil 2.26+ is required by Finder. It can be installed with the system package manager.\n'
    fi
    if ! ask_yes_no "$fossil_question" y; then
        printf 'Fossil is required; nothing was installed.\n' >&2
        printf 'Install Fossil 2.26+ manually from https://fossil-scm.org/home/uv/download.html and re-run this installer.\n' >&2
        exit 1
    fi
    if ! install_fossil_pkg; then
        printf 'ERROR: Fossil installation failed.\n' >&2
        printf 'Install Fossil 2.26+ manually from https://fossil-scm.org/home/uv/download.html and re-run this installer.\n' >&2
        exit 1
    fi
    hash -r 2>/dev/null || true
    find_fossil
    if [ -z "$FOSSIL_FOUND_PATH" ]; then
        printf 'ERROR: Fossil installation did not provide a supported version (2.26+).\n' >&2
        printf 'Install Fossil 2.26+ manually from https://fossil-scm.org/home/uv/download.html and re-run this installer.\n' >&2
        exit 1
    fi
fi
printf 'Fossil   : %s (%s)\n' "$FOSSIL_FOUND_VERSION" "$FOSSIL_FOUND_PATH"

BSDTAR_PATH=$(command -v bsdtar 2>/dev/null || true)
SEVENZIP_PATH=$(command -v 7z 2>/dev/null || true)
SEVENZIP2_PATH=$(command -v 7zz 2>/dev/null || true)
UNRAR_PATH=$(command -v unrar 2>/dev/null || true)
lister_state() {
    if [ -n "$1" ]; then
        printf 'yes'
    else
        printf 'no'
    fi
}
LISTER_SUMMARY=$(printf 'bsdtar=%s, 7z=%s, 7zz=%s, unrar=%s' \
    "$(lister_state "$BSDTAR_PATH")" \
    "$(lister_state "$SEVENZIP_PATH")" \
    "$(lister_state "$SEVENZIP2_PATH")" \
    "$(lister_state "$UNRAR_PATH")")
printf 'Optional : %s (archive listers are not required)\n' "$LISTER_SUMMARY"

# ---------------------------------------------------------------------------
# Locate an existing install, or ask for a folder to create
# ---------------------------------------------------------------------------
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/finder"
POINTER_FILE="$CONFIG_DIR/install.path"

normalize_path() {
    "$PYTHON_FOUND_PATH" -c 'import os, sys
p = sys.argv[1].strip()
if len(p) >= 2 and p[0] == "\"" and p[-1] == "\"":
    p = p[1:-1].strip()
if not p:
    raise SystemExit(1)
p = os.path.expandvars(os.path.expanduser(p))
print(os.path.abspath(p))' "$1"
}

marker_valid() {
    [ -n "$1" ] || return 1
    [ -f "$1/$MARKER_NAME" ] || return 1
    "$PYTHON_FOUND_PATH" -c 'import json, sys
try:
    with open(sys.argv[1], "r", encoding="utf-8") as fh:
        data = json.load(fh)
except Exception:
    raise SystemExit(1)
raise SystemExit(0 if isinstance(data, dict) and data.get("product") == "Finder" else 1)' "$1/$MARKER_NAME" >/dev/null 2>&1
}

if [ "$OS" = 'linux' ]; then
    DEFAULT_DIR="$HOME/.local/opt/finder"
else
    DEFAULT_DIR="$HOME/Applications/Finder"
fi

EXISTING_TARGET=''
TARGET_DIR=''
if [ -n "$INSTALL_DIR" ]; then
    TARGET_DIR=$(normalize_path "$INSTALL_DIR" 2>/dev/null || true)
    if [ -z "$TARGET_DIR" ]; then
        printf 'ERROR: invalid install folder: %s\n' "$INSTALL_DIR" >&2
        exit 1
    fi
    if [ -e "$TARGET_DIR" ] && [ ! -d "$TARGET_DIR" ]; then
        printf 'ERROR: install path is a file, not a folder: %s\n' "$TARGET_DIR" >&2
        exit 1
    fi
    if [ -d "$TARGET_DIR" ] && [ -n "$(ls -A "$TARGET_DIR" 2>/dev/null || true)" ]; then
        if marker_valid "$TARGET_DIR"; then
            EXISTING_TARGET=$TARGET_DIR
        else
            printf 'ERROR: folder is not empty and is not a Finder installation: %s\n' "$TARGET_DIR" >&2
            printf 'Choose a new/empty folder, or remove/move the unrelated files first.\n' >&2
            exit 1
        fi
    fi
else
    if [ -f "$POINTER_FILE" ]; then
        pointer_target=$(sed -n '1p' "$POINTER_FILE" 2>/dev/null | tr -d '\r')
        if [ -n "$pointer_target" ] && [ -d "$pointer_target" ] && marker_valid "$pointer_target"; then
            EXISTING_TARGET=$pointer_target
        fi
    fi
    if [ -z "$EXISTING_TARGET" ] && [ -d "$DEFAULT_DIR" ] && marker_valid "$DEFAULT_DIR"; then
        EXISTING_TARGET=$DEFAULT_DIR
    fi
    if [ -z "$EXISTING_TARGET" ]; then
        finder_cmd=$(command -v finder 2>/dev/null || true)
        if [ -n "$finder_cmd" ]; then
            case "$finder_cmd" in
                */*)
                    finder_cmd_dir=$(CDPATH= cd -- "$(dirname -- "$finder_cmd")" 2>/dev/null && pwd || true)
                    if [ -n "$finder_cmd_dir" ] && marker_valid "$finder_cmd_dir"; then
                        EXISTING_TARGET=$finder_cmd_dir
                    fi
                    ;;
            esac
        fi
    fi
    if [ -n "$EXISTING_TARGET" ]; then
        TARGET_DIR=$EXISTING_TARGET
    fi
fi

CREATED_DIR=0
if [ -n "$EXISTING_TARGET" ]; then
    printf 'Found existing Finder installation: %s\n' "$TARGET_DIR"
else
    if [ -z "$TARGET_DIR" ]; then
        printf 'Finder is not installed yet.\n'
        while :; do
            printf 'Folder to create/install Finder into [%s]: ' "$DEFAULT_DIR"
            if IFS= read -r folder_answer; then
                :
            else
                printf '\n'
                printf 'ERROR: No install folder was provided.\n' >&2
                exit 1
            fi
            if [ -z "$folder_answer" ]; then
                folder_candidate=$DEFAULT_DIR
            else
                folder_candidate=$folder_answer
            fi
            folder_candidate=$(normalize_path "$folder_candidate" 2>/dev/null || true)
            if [ -z "$folder_candidate" ]; then
                printf 'Invalid folder path: %s\n' "$folder_answer"
                continue
            fi
            if [ -e "$folder_candidate" ] && [ ! -d "$folder_candidate" ]; then
                printf 'That path is a file, not a folder: %s\n' "$folder_candidate"
                continue
            fi
            if [ -d "$folder_candidate" ] && [ -n "$(ls -A "$folder_candidate" 2>/dev/null || true)" ]; then
                printf 'That folder is not empty and is not a Finder installation: %s\n' "$folder_candidate"
                printf 'Choose a new or empty folder.\n'
                continue
            fi
            TARGET_DIR=$folder_candidate
            break
        done
    else
        printf 'Finder is not installed there yet; creating: %s\n' "$TARGET_DIR"
    fi
    if [ ! -d "$TARGET_DIR" ]; then
        if ! mkdir -p "$TARGET_DIR"; then
            printf 'ERROR: could not create install folder: %s\n' "$TARGET_DIR" >&2
            exit 1
        fi
        CREATED_DIR=1
    fi
fi

if ! cd "$TARGET_DIR"; then
    printf 'ERROR: could not enter install folder: %s\n' "$TARGET_DIR" >&2
    exit 1
fi
printf 'Install folder: %s\n' "$TARGET_DIR"

# ---------------------------------------------------------------------------
# Download the GitHub archive and install/update files
# ---------------------------------------------------------------------------
TMP_DIR=$(mktemp -d "${TMPDIR:-/tmp}/finder-install.XXXXXX" 2>/dev/null || mktemp -d 2>/dev/null || true)
if [ -z "$TMP_DIR" ] || [ ! -d "$TMP_DIR" ]; then
    printf 'ERROR: could not create a temporary folder.\n' >&2
    exit 1
fi
cleanup() {
    if [ -n "${TMP_DIR:-}" ] && [ -d "$TMP_DIR" ]; then
        rm -rf -- "$TMP_DIR" 2>/dev/null || true
    fi
}
trap cleanup EXIT HUP INT TERM

download_file() {
    dl_url=$1
    dl_output=$2
    if command -v curl >/dev/null 2>&1; then
        curl -fL --retry 2 --connect-timeout 20 -o "$dl_output" "$dl_url"
    elif command -v wget >/dev/null 2>&1; then
        wget -O "$dl_output" "$dl_url"
    else
        printf 'ERROR: curl or wget is required to download Finder.\n' >&2
        return 1
    fi
}

ARCHIVE="$TMP_DIR/finder.tar.gz"
URL="${REPO%/}/archive/refs/heads/${BRANCH}.tar.gz"
printf 'Downloading %s\n' "$URL"
if ! download_file "$URL" "$ARCHIVE" || [ ! -s "$ARCHIVE" ]; then
    printf 'ERROR: download failed.\n' >&2
    cd "$ORIGINAL_PWD" 2>/dev/null || true
    if [ "$CREATED_DIR" -eq 1 ] && [ -d "$TARGET_DIR" ]; then
        rm -rf -- "$TARGET_DIR" 2>/dev/null || true
    fi
    exit 1
fi

installed_count=$("$PYTHON_FOUND_PATH" - "$ARCHIVE" "$TARGET_DIR" "$TMP_DIR" "$REPO" "$BRANCH" "$URL" \
    "$PYTHON_FOUND_PATH" "$PYTHON_FOUND_VERSION" "$FOSSIL_FOUND_PATH" "$FOSSIL_FOUND_VERSION" \
    "$BSDTAR_PATH" "$SEVENZIP_PATH" "$SEVENZIP2_PATH" "$UNRAR_PATH" <<'PY'
import datetime
import hashlib
import json
import os
import pathlib
import shutil
import sys
import tarfile
import tempfile


def main():
    (
        archive,
        install_dir,
        tmp_dir,
        repo,
        branch,
        source_url,
        py_path,
        py_version,
        fossil_path,
        fossil_version,
        bsdtar,
        sevenz,
        sevenz2,
        unrar,
    ) = sys.argv[1:15]

    install_path = pathlib.Path(install_dir)
    tmp_path = pathlib.Path(tmp_dir)
    marker_path = install_path / "install.json"
    extract_root = tmp_path / "extract"
    extract_root.mkdir(parents=True, exist_ok=False)

    files = []
    seen = set()
    root_name = None
    try:
        with tarfile.open(archive, "r:gz") as tf:
            for member in tf.getmembers():
                name = member.name.replace("\\", "/")
                if not name or name == ".":
                    continue
                pure = pathlib.PurePosixPath(name)
                parts = pure.parts
                if pure.is_absolute() or any(p in ("", ".", "..") for p in parts):
                    raise RuntimeError("unsafe path in downloaded archive: %s" % member.name)
                if root_name is None:
                    root_name = parts[0]
                elif parts[0] != root_name:
                    raise RuntimeError("unexpected archive layout: %s" % member.name)
                if len(parts) == 1 and member.isdir():
                    continue
                if not member.isfile() and not member.isdir():
                    raise RuntimeError("unexpected special entry in downloaded archive: %s" % member.name)
                if member.isdir():
                    continue
                if any(not p or p in (".", "..") for p in parts[1:]):
                    raise RuntimeError("unsafe path in downloaded archive: %s" % member.name)
                rel = "/".join(parts[1:])
                if not rel:
                    raise RuntimeError("unexpected archive file at root: %s" % member.name)
                if rel.lower() in seen:
                    raise RuntimeError("duplicate path in downloaded archive: %s" % rel)
                seen.add(rel.lower())
                dest = extract_root.joinpath(*parts[1:])
                dest.parent.mkdir(parents=True, exist_ok=True)
                src = tf.extractfile(member)
                if src is None:
                    raise RuntimeError("could not read archive member: %s" % member.name)
                with src, open(dest, "wb") as out:
                    shutil.copyfileobj(src, out)
                try:
                    os.chmod(dest, member.mode & 0o777)
                except OSError:
                    pass
                files.append((rel, dest))
    except tarfile.TarError as exc:
        raise RuntimeError("could not read downloaded archive: %s" % exc)

    if not files:
        raise RuntimeError("downloaded archive contains no files")

    new_files = [(rel, src) for rel, src in files if rel.lower() != "install.json"]
    if not new_files:
        raise RuntimeError("downloaded archive contains no installable files")

    old_marker_bytes = None
    old_marker = {}
    if marker_path.is_file():
        old_marker_bytes = marker_path.read_bytes()
        try:
            old_marker = json.loads(old_marker_bytes.decode("utf-8"))
        except Exception:
            raise RuntimeError("existing install.json is not valid JSON")
        if not isinstance(old_marker, dict) or old_marker.get("product") != "Finder":
            raise RuntimeError("existing install.json is not a Finder marker")

    old_files = []
    if isinstance(old_marker.get("files"), list):
        old_files = [str(item) for item in old_marker["files"] if isinstance(item, str)]
    old_set = {item.lower() for item in old_files}
    new_set = {rel.lower() for rel, _ in new_files}
    base_abs = os.path.normcase(os.path.abspath(str(install_path))).rstrip(os.sep) + os.sep

    def target_for(rel):
        parts = rel.split("/")
        if any((not p) or p in (".", "..") for p in parts):
            raise RuntimeError("unsafe relative path in install data: %s" % rel)
        abs_target = os.path.abspath(str(install_path.joinpath(*parts)))
        if not os.path.normcase(abs_target).startswith(base_abs):
            raise RuntimeError("path escapes install folder: %s" % rel)
        return pathlib.Path(abs_target)

    for rel, _ in new_files:
        target = target_for(rel)
        if target.exists() or target.is_symlink():
            if target.is_dir():
                raise RuntimeError("cannot install file over an existing folder: %s" % target)
            if rel.lower() not in old_set:
                raise RuntimeError("refusing to overwrite an unrelated file: %s" % target)

    old_targets = []
    for rel in old_files:
        if rel.lower() == "install.json":
            continue
        old_targets.append((rel, target_for(rel)))

    backup_root = tmp_path / "backup"
    backup_root.mkdir(parents=True, exist_ok=False)
    for rel, target in old_targets:
        if target.is_file():
            backup = backup_root.joinpath(*rel.split("/"))
            backup.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(target, backup)

    copied = []
    tmp_marker = None
    try:
        for rel, src in new_files:
            target = target_for(rel)
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(src, target)
            copied.append(target)
        for rel, target in old_targets:
            if rel.lower() in new_set:
                continue
            if target.is_file() or target.is_symlink():
                target.unlink()
        now = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
        installed_at = str(old_marker.get("installed_at") or now)
        digest = hashlib.sha256()
        with open(archive, "rb") as fh:
            for chunk in iter(lambda: fh.read(1024 * 1024), b""):
                digest.update(chunk)
        marker = {
            "schema": 1,
            "product": "Finder",
            "repo": repo,
            "branch": branch,
            "source_url": source_url,
            "source_sha256": digest.hexdigest(),
            "installed_at": installed_at,
            "updated_at": now,
            "python_path": py_path,
            "python_version": py_version,
            "fossil_path": fossil_path,
            "fossil_version": fossil_version,
            "optional_listers": {
                "bsdtar": bsdtar or None,
                "7z": sevenz or None,
                "7zz": sevenz2 or None,
                "unrar": unrar or None,
            },
            "files": sorted(rel for rel, _ in new_files),
        }
        fd, tmp_name = tempfile.mkstemp(prefix=".install.json.", suffix=".tmp", dir=str(install_path))
        tmp_marker = pathlib.Path(tmp_name)
        with os.fdopen(fd, "w", encoding="utf-8", newline="\n") as fh:
            json.dump(marker, fh, indent=2)
            fh.write("\n")
        os.replace(str(tmp_marker), str(marker_path))
        tmp_marker = None
    except Exception:
        if tmp_marker is not None:
            try:
                tmp_marker.unlink()
            except OSError:
                pass
        for target in copied:
            try:
                if target.is_file() or target.is_symlink():
                    target.unlink()
            except OSError:
                pass
        for rel, target in old_targets:
            backup = backup_root.joinpath(*rel.split("/"))
            if backup.is_file():
                target.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(backup, target)
        if old_marker_bytes is not None:
            marker_path.write_bytes(old_marker_bytes)
        else:
            try:
                if marker_path.exists():
                    marker_path.unlink()
            except OSError:
                pass
        raise

    print(len(new_files))


try:
    main()
except Exception as exc:
    print("ERROR: %s" % exc, file=sys.stderr)
    sys.exit(1)
PY
)
install_status=$?
if [ "$install_status" -ne 0 ]; then
    printf 'ERROR: could not install Finder files from the downloaded archive.\n' >&2
    cd "$ORIGINAL_PWD" 2>/dev/null || true
    if [ "$CREATED_DIR" -eq 1 ] && [ -d "$TARGET_DIR" ]; then
        rm -rf -- "$TARGET_DIR" 2>/dev/null || true
    fi
    exit 1
fi

if mkdir -p "$CONFIG_DIR" 2>/dev/null && printf '%s\n' "$TARGET_DIR" > "$POINTER_FILE" 2>/dev/null; then
    :
else
    printf 'Warning: could not record the install folder in %s\n' "$POINTER_FILE" >&2
    printf 'Use --dir "%s" on future runs if the installer cannot find it automatically.\n' "$TARGET_DIR" >&2
fi

printf '\n'
if [ -n "$EXISTING_TARGET" ]; then
    printf 'Updated Finder in: %s\n' "$TARGET_DIR"
else
    printf 'Installed Finder into: %s\n' "$TARGET_DIR"
fi
printf 'Files installed        : %s\n' "$installed_count"
printf 'Python                 : %s (%s)\n' "$PYTHON_FOUND_VERSION" "$PYTHON_FOUND_PATH"
printf 'Fossil                 : %s (%s)\n' "$FOSSIL_FOUND_VERSION" "$FOSSIL_FOUND_PATH"
printf 'Optional archive tools : %s\n' "$LISTER_SUMMARY"
if [ ! -f "$TARGET_DIR/finder.py" ]; then
    printf 'Note: finder.py was not present in the downloaded branch yet; only the files currently on GitHub were installed.\n'
fi
printf '\nNext steps:\n'
printf '  cd "%s"\n' "$TARGET_DIR"
printf '  Read README.md\n'
exit 0
