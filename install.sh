#!/usr/bin/env bash
# ===========================================================================
#  install.sh - Linux/macOS installer for the ai-tester branch of Dirts-AI
#
#  Checks Python 3.7+ and Ollama, asks permission before installing any
#  missing dependency, downloads the ai-tester branch archive from GitHub,
#  and copies it into the chosen folder. No Git is required.
#
#  Usage:
#    bash install.sh
#    bash install.sh --dir "$HOME/ai-tester"
#    bash install.sh --branch ai-tester --repo https://github.com/dirt2901/Dirts-AI
# ===========================================================================
set -u

REPO="https://github.com/dirt2901/Dirts-AI"
BRANCH="ai-tester"
INSTALL_DIR=""
PYTHON=""
OLLAMA=""

usage() {
    cat <<'EOF'
ai-tester installer (Linux / macOS, bash)

Usage:
  bash install.sh [--dir <folder>] [--branch <name>] [--repo <url>]

The installer checks Python 3.7+ and Ollama, asks permission before installing
any missing dependency (package manager, Homebrew, or the official Ollama
script), asks before downloading the GitHub archive, and asks before updating a
non-empty folder. Same-name files are replaced; other files in the folder are
kept. Git is not required.
EOF
}

ask_yes_no() {
    # $1 = question, $2 = default (y or n)
    question="$1"
    default="${2:-n}"
    if [ "$default" = "y" ]; then
        suffix="[Y/n]"
    else
        suffix="[y/N]"
    fi
    while true; do
        printf '%s %s ' "$question" "$suffix"
        if ! IFS= read -r answer; then
            answer=""
        fi
        answer=$(printf '%s' "$answer" | tr '[:upper:]' '[:lower:]' | tr -d '[:space:]')
        if [ -z "$answer" ]; then
            answer="$default"
        fi
        case "$answer" in
            y|yes) return 0 ;;
            n|no) return 1 ;;
            *) printf 'Please answer y or n.\n' ;;
        esac
    done
}

find_python() {
    for candidate in python3 python; do
        if command -v "$candidate" >/dev/null 2>&1 &&
           "$candidate" -c 'import sys; raise SystemExit(0 if sys.version_info >= (3, 7) else 1)' >/dev/null 2>&1; then
            printf '%s\n' "$candidate"
            return 0
        fi
    done
    return 1
}

run_privileged() {
    if [ "$(id -u)" -eq 0 ]; then
        "$@"
    elif command -v sudo >/dev/null 2>&1; then
        sudo "$@"
    else
        printf 'Root privileges are required for: %s\n' "$*" >&2
        return 1
    fi
}

install_python_linux() {
    if command -v apt-get >/dev/null 2>&1; then
        ask_yes_no "Install Python 3 with apt-get (runs sudo apt-get update and sudo apt-get install -y python3)?" n || return 1
        run_privileged apt-get update && run_privileged apt-get install -y python3
        return $?
    elif command -v dnf >/dev/null 2>&1; then
        ask_yes_no "Install Python 3 with dnf (runs sudo dnf install -y python3)?" n || return 1
        run_privileged dnf install -y python3
        return $?
    elif command -v yum >/dev/null 2>&1; then
        ask_yes_no "Install Python 3 with yum (runs sudo yum install -y python3)?" n || return 1
        run_privileged yum install -y python3
        return $?
    elif command -v pacman >/dev/null 2>&1; then
        ask_yes_no "Install Python 3 with pacman (runs sudo pacman -Sy --noconfirm python)?" n || return 1
        run_privileged pacman -Sy --noconfirm python
        return $?
    elif command -v zypper >/dev/null 2>&1; then
        ask_yes_no "Install Python 3 with zypper (runs sudo zypper --non-interactive install python3)?" n || return 1
        run_privileged zypper --non-interactive install python3
        return $?
    elif command -v apk >/dev/null 2>&1; then
        ask_yes_no "Install Python 3 with apk (runs sudo apk add python3)?" n || return 1
        run_privileged apk add python3
        return $?
    else
        printf 'No supported package manager found. Install Python 3.7+ manually, then re-run.\n' >&2
        return 1
    fi
}

install_python_macos() {
    if command -v brew >/dev/null 2>&1; then
        ask_yes_no "Install Python 3 with Homebrew (brew install python)?" n || return 1
        brew install python
        return $?
    else
        printf 'Homebrew is not installed. Install Python 3 from https://www.python.org/downloads/macos/ (or run xcode-select --install), then re-run.\n' >&2
        return 1
    fi
}

find_ollama() {
    if command -v ollama >/dev/null 2>&1; then
        command -v ollama
        return 0
    fi
    for path in /usr/local/bin/ollama /opt/homebrew/bin/ollama "$HOME/.local/bin/ollama"; do
        if [ -x "$path" ]; then
            printf '%s\n' "$path"
            return 0
        fi
    done
    return 1
}

download_file() {
    url="$1"
    dest="$2"
    if command -v curl >/dev/null 2>&1; then
        curl -fsSL --retry 2 -A 'ai-tester-installer' "$url" -o "$dest"
    elif command -v wget >/dev/null 2>&1; then
        wget -q -O "$dest" "$url"
    else
        "$PYTHON" - "$url" "$dest" <<'PY'
import sys, urllib.request
url, dest = sys.argv[1], sys.argv[2]
req = urllib.request.Request(url, headers={"User-Agent": "ai-tester-installer"})
with urllib.request.urlopen(req, timeout=60) as response, open(dest, "wb") as handle:
    while True:
        chunk = response.read(65536)
        if not chunk:
            break
        handle.write(chunk)
PY
    fi
}

while [ "$#" -gt 0 ]; do
    case "$1" in
        --dir)
            if [ "$#" -lt 2 ]; then
                printf 'Option --dir needs a folder path.\n' >&2
                exit 2
            fi
            INSTALL_DIR="$2"
            shift 2
            ;;
        --branch)
            if [ "$#" -lt 2 ]; then
                printf 'Option --branch needs a branch name.\n' >&2
                exit 2
            fi
            BRANCH="$2"
            shift 2
            ;;
        --repo)
            if [ "$#" -lt 2 ]; then
                printf 'Option --repo needs a URL.\n' >&2
                exit 2
            fi
            REPO="$2"
            shift 2
            ;;
        --help|-h)
            usage
            exit 0
            ;;
        *)
            printf 'Unknown option: %s\n' "$1" >&2
            usage >&2
            exit 2
            ;;
    esac
done

RAW_OS=$(uname -s 2>/dev/null || printf 'unknown')
case "$RAW_OS" in
    Linux*) OS="linux" ;;
    Darwin*) OS="macos" ;;
    MINGW*|MSYS*|CYGWIN*)
        printf 'Windows detected. Use install.cmd or install.ps1 instead.\n' >&2
        exit 1
        ;;
    *)
        printf 'Unsupported operating system: %s\n' "$RAW_OS" >&2
        exit 1
        ;;
esac

printf '\n=== ai-tester installer ===\n'
printf 'Platform : %s (%s)\n' "$OS" "$RAW_OS"
printf 'Source   : %s (branch %s)\n' "$REPO" "$BRANCH"

# ---------------------------------------------------------------------------
# Dependency 1: Python 3.7+
# ---------------------------------------------------------------------------
PYTHON=$(find_python || true)
if [ -z "$PYTHON" ]; then
    printf '\nPython 3.7+ is required and was not found.\n'
    if [ "$OS" = "macos" ]; then
        install_python_macos || true
    else
        install_python_linux || true
    fi
    hash -r 2>/dev/null || true
    PYTHON=$(find_python || true)
fi
if [ -z "$PYTHON" ]; then
    printf 'ERROR: Python 3.7+ is missing, so ai-tester cannot be installed.\n' >&2
    exit 1
fi
PYTHON_VERSION=$("$PYTHON" -c 'import sys; print("%d.%d" % (sys.version_info[0], sys.version_info[1]))')
printf 'Python   : %s (%s)\n' "$PYTHON_VERSION" "$(command -v "$PYTHON" || printf '%s' "$PYTHON")"

# ---------------------------------------------------------------------------
# Dependency 2: Ollama (needed to run models/tests)
# ---------------------------------------------------------------------------
OLLAMA=$(find_ollama || true)
if [ -z "$OLLAMA" ]; then
    printf '\nOllama is not installed (needed to run models and tests).\n'
    if [ "$OS" = "macos" ]; then
        if command -v brew >/dev/null 2>&1; then
            if ask_yes_no "Install Ollama with Homebrew (brew install ollama)?" n; then
                brew install ollama || true
                hash -r 2>/dev/null || true
                OLLAMA=$(find_ollama || true)
            fi
        else
            printf 'Homebrew is not installed. Install Ollama from https://ollama.com/download/mac and re-run.\n'
        fi
    else
        if ask_yes_no "Download Ollama's official Linux install script (https://ollama.com/install.sh) to a temp file?" n; then
            OLLAMA_SCRIPT=$(mktemp "${TMPDIR:-/tmp}/ollama-install.XXXXXX" 2>/dev/null || true)
            if [ -n "$OLLAMA_SCRIPT" ]; then
                if download_file "https://ollama.com/install.sh" "$OLLAMA_SCRIPT"; then
                    if ask_yes_no "Run the downloaded Ollama install script now? It may ask for sudo and start the Ollama service." n; then
                        sh "$OLLAMA_SCRIPT" || true
                    fi
                else
                    printf 'Could not download the Ollama install script.\n' >&2
                fi
                rm -f "$OLLAMA_SCRIPT"
            fi
            hash -r 2>/dev/null || true
            OLLAMA=$(find_ollama || true)
        fi
    fi
fi
if [ -n "$OLLAMA" ]; then
    printf 'Ollama   : %s\n' "$OLLAMA"
    OLLAMA_VERSION=$("$PYTHON" - <<'PY' 2>/dev/null || true
import json, urllib.request
try:
    with urllib.request.urlopen("http://127.0.0.1:11434/api/version", timeout=3) as response:
        print(json.load(response).get("version", ""))
except Exception:
    pass
PY
)
    if [ -n "$OLLAMA_VERSION" ]; then
        printf 'Ollama server: %s\n' "$OLLAMA_VERSION"
    else
        printf 'Ollama is installed but its server is not answering at http://127.0.0.1:11434.\n'
        printf 'Start Ollama (ollama serve, or the desktop app) before running benchmarks/tests.\n'
    fi
else
    printf 'Ollama   : not installed (tests that use Ollama will not work until it is installed).\n'
    printf '           Install it later from https://ollama.com/download\n'
fi

# ---------------------------------------------------------------------------
# Destination and permission to download/install
# ---------------------------------------------------------------------------
if [ -z "$INSTALL_DIR" ]; then
    default_dir="$HOME/ai-tester"
    printf 'Install ai-tester into [%s]: ' "$default_dir"
    if IFS= read -r answer; then :; else answer=""; fi
    if [ -n "$answer" ]; then
        INSTALL_DIR="$answer"
    else
        INSTALL_DIR="$default_dir"
    fi
fi
case "$INSTALL_DIR" in
    "~") INSTALL_DIR="$HOME" ;;
    "~/"*) INSTALL_DIR="$HOME/${INSTALL_DIR#\~/}" ;;
esac
case "$INSTALL_DIR" in
    /*) ;;
    *) INSTALL_DIR="$(pwd)/$INSTALL_DIR" ;;
esac

if [ -e "$INSTALL_DIR" ]; then
    if [ ! -d "$INSTALL_DIR" ]; then
        printf 'ERROR: install path exists and is not a folder: %s\n' "$INSTALL_DIR" >&2
        exit 1
    fi
    if [ -n "$(ls -A "$INSTALL_DIR" 2>/dev/null)" ]; then
        printf 'Folder already exists and is not empty: %s\n' "$INSTALL_DIR"
        if ! ask_yes_no "Install/update ai-tester files there? Same-name files are replaced; other files are kept." n; then
            printf 'Cancelled; nothing changed.\n'
            exit 1
        fi
    fi
fi

if ! ask_yes_no "Download $REPO branch '$BRANCH' from GitHub and install into $INSTALL_DIR now?" y; then
    printf 'Cancelled; nothing changed.\n'
    exit 1
fi

# ---------------------------------------------------------------------------
# Download and install
# ---------------------------------------------------------------------------
TMP_DIR=$(mktemp -d "${TMPDIR:-/tmp}/ai-tester-install.XXXXXX" 2>/dev/null || true)
if [ -z "$TMP_DIR" ] || [ ! -d "$TMP_DIR" ]; then
    printf 'ERROR: could not create a temporary folder.\n' >&2
    exit 1
fi
cleanup() {
    rm -rf "$TMP_DIR"
}
trap cleanup EXIT HUP INT TERM

ARCHIVE="$TMP_DIR/ai-tester.tar.gz"
URL="${REPO%/}/archive/refs/heads/${BRANCH}.tar.gz"
printf 'Downloading %s\n' "$URL"
if ! download_file "$URL" "$ARCHIVE" || [ ! -s "$ARCHIVE" ]; then
    printf 'ERROR: download failed.\n' >&2
    exit 1
fi

printf 'Extracting and installing...\n'
if ! "$PYTHON" - "$ARCHIVE" "$TMP_DIR/extract" "$INSTALL_DIR" <<'PY'
import pathlib
import shutil
import sys
import tarfile

archive, extract, destination = sys.argv[1], sys.argv[2], sys.argv[3]
extract_path = pathlib.Path(extract)
extract_path.mkdir(parents=True, exist_ok=False)

with tarfile.open(archive, "r:gz") as tf:
    for member in tf.getmembers():
        pure = pathlib.PurePosixPath(member.name)
        if pure.is_absolute() or ".." in pure.parts:
            raise SystemExit("unsafe archive path: %s" % member.name)
        if member.issym() or member.islnk():
            raise SystemExit("unexpected link in archive: %s" % member.name)
    try:
        tf.extractall(extract_path, filter="data")
    except TypeError:
        tf.extractall(extract_path)

roots = [p for p in extract_path.iterdir() if p.is_dir()]
if len(roots) != 1:
    raise SystemExit("unexpected archive layout")
source = roots[0]
for name in ("ollama-bench.py", "enter-prompt-models-spreadsheet-safe.ps1",
             "README.md", "README-PORTABLE.md", "TESTING-WORKFLOW.md"):
    if not (source / name).is_file():
        raise SystemExit("downloaded archive is missing required file: %s" % name)

dest = pathlib.Path(destination)
dest.mkdir(parents=True, exist_ok=True)

def merge(src, dst):
    for item in src.iterdir():
        target = dst / item.name
        if item.is_dir():
            target.mkdir(exist_ok=True)
            merge(item, target)
        else:
            shutil.copy2(item, target)

merge(source, dest)
PY
then
    printf 'ERROR: could not extract/install the downloaded archive.\n' >&2
    exit 1
fi

if ! "$PYTHON" "$INSTALL_DIR/ollama-bench.py" --help >/dev/null 2>&1; then
    printf 'ERROR: installed runner failed its --help check.\n' >&2
    exit 1
fi

FILE_COUNT=$(find "$INSTALL_DIR" -type f 2>/dev/null | wc -l | tr -d ' ')
printf '\nInstalled ai-tester into: %s\n' "$INSTALL_DIR"
printf 'Files                    : %s\n' "$FILE_COUNT"
printf 'Python                   : %s (%s)\n' "$PYTHON_VERSION" "$PYTHON"
if [ -n "$OLLAMA" ]; then
    printf 'Ollama                   : %s\n' "$OLLAMA"
else
    printf 'Ollama                   : missing (install before running tests)\n'
fi
printf '\nNext steps:\n'
printf '  cd "%s"\n' "$INSTALL_DIR"
printf '  Read README.md and README-PORTABLE.md\n'
if [ "$OS" = "macos" ]; then
    printf '  Run: bash enter-prompt-tiny-models-spreadsheet-unload.mac\n'
else
    printf '  Run: ./enter-prompt-tiny-models-spreadsheet-unload.sh\n'
fi
exit 0
