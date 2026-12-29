#!/bin/sh
# ===========================================================================
#  install.sh - NIAH installer for Linux, macOS, FreeBSD/GhostBSD (and Git Bash)
#
#  Pulls the NIAH files from the GitHub branch "niah", checks for required
#  and optional dependencies, asks permission before installing anything,
#  copies NIAH into a per-user install folder, and optionally installs a
#  "niah" command in ~/.local/bin.
#
#  Examples:
#    bash install.sh
#    bash install.sh --dir "$HOME/.local/share/niah"
#    bash install.sh --src /path/to/niah/branch --no-deps --no-path
#    bash install.sh --yes
#
#  Options:
#    --dir PATH    Install folder
#    --src PATH    Use a local NIAH folder instead of downloading from GitHub
#    --yes         Answer yes to all prompts (use carefully)
#    --no-deps     Do not offer to install missing dependencies
#    --no-path     Do not offer to create the niah command in ~/.local/bin
#    --help        Show this help
# ===========================================================================
set -u

# FreeBSD/GhostBSD and some package-based systems keep tools in /usr/local.
for _extra in /usr/local/bin /usr/local/sbin /opt/homebrew/bin; do
    case ":$PATH:" in
        *":$_extra:"*) ;;
        *) [ -d "$_extra" ] && PATH="$PATH:$_extra" ;;
    esac
done
export PATH

REPO_RAW="${NIAH_REPO_RAW:-https://raw.githubusercontent.com/dirt2901/Dirts-AI/niah}"
FILES="niah.py niah-probe.ps1 niah.bat niah.sh niah.mac test-niah.py NIAH.md"
OS=""
INSTALL_DIR=""
SRC=""
ASSUME_YES=0
NO_DEPS=0
NO_PATH=0

usage() {
    cat <<'EOF'
NIAH installer for Linux, macOS, FreeBSD/GhostBSD (Git Bash can also use this script)
Usage: bash install.sh [options]
  --dir PATH    Install folder
  --src PATH    Use a local NIAH folder instead of downloading from GitHub
  --yes         Answer yes to all prompts (use carefully)
  --no-deps     Do not offer to install missing dependencies
  --no-path     Do not offer to create the niah command in ~/.local/bin
  --help        Show this help
EOF
}

while [ $# -gt 0 ]; do
    case "$1" in
        --dir)
            [ $# -ge 2 ] || { echo "Missing value for --dir" >&2; exit 2; }
            INSTALL_DIR=$2; shift 2 ;;
        --dir=*)
            INSTALL_DIR=${1#--dir=}; shift ;;
        --src)
            [ $# -ge 2 ] || { echo "Missing value for --src" >&2; exit 2; }
            SRC=$2; shift 2 ;;
        --src=*)
            SRC=${1#--src=}; shift ;;
        --yes|-y)
            ASSUME_YES=1; shift ;;
        --no-deps)
            NO_DEPS=1; shift ;;
        --no-path)
            NO_PATH=1; shift ;;
        --help|-h)
            usage; exit 0 ;;
        *)
            echo "Unknown option: $1" >&2
            usage >&2
            exit 2 ;;
    esac
done

confirm() {
    if [ "$ASSUME_YES" = 1 ]; then
        return 0
    fi
    printf '%s [y/N] ' "$1"
    if ! IFS= read -r answer; then
        return 1
    fi
    case "$answer" in
        y|Y|yes|YES|Yes) return 0 ;;
        *) return 1 ;;
    esac
}

uname_s=$(uname -s 2>/dev/null || echo unknown)
case "$uname_s" in
    Linux*) OS=linux ;;
    FreeBSD*|GhostBSD*|DragonFly*) OS=freebsd ;;
    Darwin*) OS=macos ;;
    MINGW*|MSYS*|CYGWIN*) OS=posix ;;
    *)
        echo "Unsupported OS: $uname_s" >&2
        echo "On Windows use install.cmd. On Linux use bash install.sh, on macOS use bash install.mac." >&2
        exit 1 ;;
esac

if [ -z "$INSTALL_DIR" ]; then
    case "$OS" in
        linux) INSTALL_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/niah" ;;
        macos) INSTALL_DIR="$HOME/Library/Application Support/niah" ;;
        freebsd|posix) INSTALL_DIR="$HOME/.local/share/niah" ;;
    esac
fi

# Include common Homebrew locations so a newly installed python is found.
case ":$PATH:" in
    *":/opt/homebrew/bin:"*) ;;
    *) [ -d /opt/homebrew/bin ] && PATH="/opt/homebrew/bin:$PATH" ;;
esac
case ":$PATH:" in
    *":/usr/local/bin:"*) ;;
    *) [ -d /usr/local/bin ] && PATH="/usr/local/bin:$PATH" ;;
esac
export PATH

PM=""
SUDO=""
if [ "$OS" = "linux" ] || [ "$OS" = "freebsd" ]; then
    if [ "$(id -u)" -ne 0 ]; then
        if command -v sudo >/dev/null 2>&1; then
            SUDO="sudo"
        elif command -v doas >/dev/null 2>&1; then
            SUDO="doas"
        fi
    fi
    if [ "$OS" = "freebsd" ]; then
        if command -v pkg >/dev/null 2>&1; then PM=pkg; fi
    else
        if command -v apt-get >/dev/null 2>&1; then PM=apt
        elif command -v dnf >/dev/null 2>&1; then PM=dnf
        elif command -v yum >/dev/null 2>&1; then PM=yum
        elif command -v pacman >/dev/null 2>&1; then PM=pacman
        elif command -v zypper >/dev/null 2>&1; then PM=zypper
        elif command -v apk >/dev/null 2>&1; then PM=apk
        fi
    fi
fi

can_install_pm() {
    [ -n "$PM" ] || return 1
    if [ "$(id -u)" -eq 0 ] || [ -n "$SUDO" ]; then
        return 0
    fi
    return 1
}

python_pkg_name() {
    case "$PM" in
        pacman) echo python ;;
        *) echo python3 ;;
    esac
}

run_pm_install() {
    pkg=$1
    case "$PM" in
        apt) $SUDO apt-get update && $SUDO apt-get install -y "$pkg" ;;
        dnf) $SUDO dnf install -y "$pkg" ;;
        yum) $SUDO yum install -y "$pkg" ;;
        pacman) $SUDO pacman -S --noconfirm "$pkg" ;;
        zypper) $SUDO zypper --non-interactive install "$pkg" ;;
        apk) $SUDO apk add "$pkg" ;;
        pkg) $SUDO pkg install -y "$pkg" ;;
        *) return 1 ;;
    esac
}

install_python_with_pm() {
    if [ "$PM" = "pkg" ]; then
        for pkg_name in python3 python313 python312 python311; do
            if run_pm_install "$pkg_name"; then
                return 0
            fi
        done
        return 1
    fi
    run_pm_install "$(python_pkg_name)"
}

PYTHON=""
PY_VERSION=""
find_python() {
    for candidate in python3 python; do
        if command -v "$candidate" >/dev/null 2>&1; then
            if "$candidate" -c 'import sys; raise SystemExit(0 if sys.version_info >= (3,7) else 2)' >/dev/null 2>&1; then
                PYTHON=$candidate
                PY_VERSION=$("$candidate" -c 'import platform; print(platform.python_version())' 2>/dev/null || echo '3.7+')
                return 0
            fi
        fi
    done
    return 1
}

echo "NIAH installer"
echo "=============="
echo "Target folder: $INSTALL_DIR"

# --- Required dependency: Python 3.7+ -------------------------------------
if ! find_python; then
    echo ""
    echo "Required dependency missing: Python 3.7 or newer."
    if [ "$NO_DEPS" = 1 ]; then
        echo "Automatic dependency installation is disabled (--no-deps)."
        echo "Install Python 3.7+ and run the installer again."
        exit 1
    fi
    installed_hint=0
    if [ "$OS" = "macos" ]; then
        if command -v brew >/dev/null 2>&1; then
            if confirm "Install Python 3 now using Homebrew?"; then
                brew install python
                installed_hint=1
            fi
        else
            echo "Homebrew not found. Install Python 3 manually:"
            echo "  xcode-select --install   (Command Line Tools)  or  https://www.python.org/downloads/"
        fi
    elif [ "$OS" = "linux" ] || [ "$OS" = "freebsd" ]; then
        if [ -n "$PM" ] && can_install_pm; then
            if confirm "Install Python 3 now using $PM?"; then
                install_python_with_pm
                installed_hint=1
            fi
        elif [ -n "$PM" ]; then
            echo "Package manager $PM found, but root/sudo is needed. Run the install command manually:"
            if [ "$PM" = "apt" ]; then
                echo "  sudo apt-get update && sudo apt-get install -y python3"
            elif [ "$PM" = "pkg" ]; then
                echo "  sudo pkg install -y python3"
            else
                echo "  sudo $PM install -y python3"
            fi
        else
            echo "No supported package manager found. Install Python 3.7+ manually and run the installer again."
        fi
    else
        echo "Install Python 3.7+ manually and run the installer again."
    fi
    if [ "$installed_hint" = 1 ]; then
        find_python || {
            echo "Python was installed but is not visible in this shell yet. Open a new terminal and run the installer again."
            exit 1
        }
    fi
    if ! find_python; then
        echo "Skipped. Python 3.7+ is required to run NIAH. Install it and run the installer again."
        exit 1
    fi
fi
echo "Python found: $PY_VERSION ($PYTHON)"

# --- Optional dependency: smartctl (smartmontools) ------------------------
if [ "$NO_DEPS" != 1 ] && ! command -v smartctl >/dev/null 2>&1; then
    echo ""
    echo "Optional dependency missing: smartctl (smartmontools) - disk SMART health checks will be skipped."
    if [ "$OS" = "macos" ]; then
        if command -v brew >/dev/null 2>&1; then
            if confirm "Install smartmontools (optional) now using Homebrew?"; then
                brew install smartmontools || echo "Optional smartmontools install did not complete; continuing without it."
            fi
        else
            echo "Homebrew not found; install smartmontools manually if you want disk-health checks."
        fi
    elif [ "$OS" = "linux" ] || [ "$OS" = "freebsd" ]; then
        if [ -n "$PM" ] && can_install_pm; then
            if confirm "Install smartmontools (optional) now using $PM?"; then
                run_pm_install smartmontools || echo "Optional smartmontools install did not complete; continuing without it."
            fi
        else
            echo "Install smartmontools manually if you want disk-health checks."
        fi
    fi
fi

# --- Download helpers ------------------------------------------------------
download_file() {
    url=$1
    dest=$2
    if command -v curl >/dev/null 2>&1; then
        curl -fsSL --retry 2 -o "$dest" "$url"
    elif command -v wget >/dev/null 2>&1; then
        wget -qO "$dest" "$url"
    elif [ -n "$PYTHON" ]; then
        "$PYTHON" -c 'import sys, urllib.request; urllib.request.urlretrieve(sys.argv[1], sys.argv[2])' "$url" "$dest"
    else
        return 1
    fi
}

STAGE=""
SOURCE_DIR=""
cleanup() {
    if [ -n "$STAGE" ] && [ -d "$STAGE" ]; then
        rm -rf "$STAGE"
    fi
}
trap cleanup EXIT INT TERM

if [ -n "$SRC" ]; then
    if [ ! -d "$SRC" ]; then
        echo "Source folder not found: $SRC" >&2
        exit 1
    fi
    SOURCE_DIR=$SRC
    echo "Source: local folder $SOURCE_DIR"
else
    STAGE=$(mktemp -d "${TMPDIR:-/tmp}/niah-download.XXXXXX") || { echo "Could not create temporary folder" >&2; exit 1; }
    SOURCE_DIR=$STAGE
    echo "Downloading NIAH from GitHub: $REPO_RAW"
    for file in $FILES; do
        if ! download_file "$REPO_RAW/$file" "$STAGE/$file"; then
            echo "Download failed for $REPO_RAW/$file (need curl, wget, or Python)" >&2
            exit 1
        fi
        if [ ! -s "$STAGE/$file" ]; then
            echo "Downloaded file is missing or empty: $file" >&2
            exit 1
        fi
    done
fi

for file in $FILES; do
    if [ ! -f "$SOURCE_DIR/$file" ]; then
        echo "Required NIAH file not found in source: $SOURCE_DIR/$file" >&2
        exit 1
    fi
done

if ! mkdir -p "$INSTALL_DIR"; then
    echo "Could not create install folder: $INSTALL_DIR" >&2
    exit 1
fi
for file in $FILES; do
    if ! cp -f "$SOURCE_DIR/$file" "$INSTALL_DIR/$file"; then
        echo "Could not copy $file to $INSTALL_DIR" >&2
        exit 1
    fi
done
chmod +x "$INSTALL_DIR/niah.sh" "$INSTALL_DIR/niah.mac" "$INSTALL_DIR/niah.py" 2>/dev/null || true

installed_at=$(date -u +%Y-%m-%dT%H:%M:%SZ 2>/dev/null || date)
cat > "$INSTALL_DIR/install.json" <<EOF
{"name":"niah","branch":"niah","source":"$REPO_RAW","installed":"$installed_at"}
EOF

# --- Smoke test ------------------------------------------------------------
if ! "$PYTHON" "$INSTALL_DIR/niah.py" --version >/dev/null 2>&1; then
    echo "Smoke test failed: $PYTHON $INSTALL_DIR/niah.py --version" >&2
    exit 1
fi
echo ""
echo "Installed NIAH to: $INSTALL_DIR"

# --- Optional launcher in ~/.local/bin ------------------------------------
if [ "$NO_PATH" != 1 ]; then
    if confirm "Add 'niah' command to $HOME/.local/bin?"; then
        if mkdir -p "$HOME/.local/bin"; then
            escaped_path=$(printf '%s' "$INSTALL_DIR/niah.sh" | sed "s/'/'\\\\''/g")
            printf '#!/bin/sh\nexec sh '\''%s'\'' "$@"\n' "$escaped_path" > "$HOME/.local/bin/niah"
            chmod +x "$HOME/.local/bin/niah"
            echo "Created $HOME/.local/bin/niah"
            case ":$PATH:" in
                *":$HOME/.local/bin:"*) ;;
                *) echo "Note: $HOME/.local/bin is not on PATH; add it to run 'niah' directly." ;;
            esac
        else
            echo "Could not create $HOME/.local/bin; skipping the niah command."
        fi
    fi
fi

echo ""
echo "Run NIAH:"
if [ "$OS" = "macos" ]; then
    echo "  bash \"$INSTALL_DIR/niah.mac\""
else
    echo "  bash \"$INSTALL_DIR/niah.sh\""
fi
echo "Or from a new terminal after creating the command:"
echo "  niah"
echo ""
echo "Done."
