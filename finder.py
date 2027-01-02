#!/usr/bin/env python3
"""Finder: local file index and menu implementation.

Implements the Finder menu workflow on top of a Fossil unversioned-file store:
selected Drive/Folder state, drive-aware add/remove, mask search, strict/fuzzy
duplicate review, and a recoverable per-area Trash Can.
"""
from __future__ import annotations

import ctypes
import datetime
import errno
import fnmatch
import hashlib
import importlib
import json
import os
import pathlib
import re
import secrets
import shutil
import stat
import subprocess
import sys
import tempfile
import time
import uuid
from collections import defaultdict

FINDER_VERSION = "0.1.0"
MIN_PYTHON = (3, 9)
MIN_FOSSIL = (2, 26)

REQUIRED_STDLIB_MODULES = (
    "argparse",
    "json",
    "os",
    "pathlib",
    "hashlib",
    "subprocess",
    "shutil",
    "tempfile",
    "time",
    "datetime",
    "re",
    "fnmatch",
    "uuid",
    "secrets",
    "sys",
    "stat",
    "errno",
)

PLANNED_COMMANDS = (
    "init",
    "add",
    "remove",
    "scan",
    "changes",
    "history",
    "duplicates",
    "find",
    "status",
    "open",
    "serve",
    "project",
    "scripts",
)

DEFAULT_EXCLUDES = [
    ".git",
    ".hg",
    ".svn",
    "node_modules",
    "__pycache__",
    ".DS_Store",
    "Thumbs.db",
]

KIND_MAP = {
    ".pdf": "pdf",
    ".doc": "doc", ".docx": "doc", ".odt": "doc", ".rtf": "doc",
    ".xls": "sheet", ".xlsx": "sheet", ".ods": "sheet", ".csv": "sheet",
    ".ppt": "slide", ".pptx": "slide", ".odp": "slide",
    ".txt": "text", ".md": "text", ".log": "text",
    ".jpg": "image", ".jpeg": "image", ".png": "image", ".gif": "image",
    ".bmp": "image", ".tif": "image", ".tiff": "image", ".webp": "image", ".svg": "image",
    ".mp3": "audio", ".wav": "audio", ".flac": "audio", ".aac": "audio", ".ogg": "audio",
    ".mp4": "video", ".mkv": "video", ".avi": "video", ".mov": "video", ".wmv": "video",
    ".zip": "archive", ".7z": "archive", ".rar": "archive", ".tar": "archive",
    ".gz": "archive", ".bz2": "archive", ".xz": "archive", ".zst": "archive",
    ".lz4": "archive", ".cab": "archive", ".iso": "archive", ".jar": "archive", ".whl": "archive",
    ".py": "code", ".js": "code", ".ts": "code", ".ps1": "code", ".sh": "code",
    ".bat": "code", ".cmd": "code", ".c": "code", ".h": "code", ".cpp": "code",
    ".java": "code", ".go": "code", ".rs": "code", ".rb": "code", ".pl": "code",
    ".json": "code", ".xml": "code", ".yaml": "code", ".yml": "code",
}

TRASH_TOKEN = "Trash Can"


class FinderError(Exception):
    pass


# ---------------------------------------------------------------------------
# Basic helpers
# ---------------------------------------------------------------------------
def script_dir() -> pathlib.Path:
    return pathlib.Path(__file__).resolve().parent


def version_text() -> str:
    return "Finder %s" % FINDER_VERSION


def now_utc() -> str:
    return datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def data_home_path() -> pathlib.Path:
    override = os.environ.get("FINDER_HOME")
    if override:
        return pathlib.Path(os.path.expanduser(os.path.expandvars(override))).resolve()
    if os.name == "nt":
        base = os.environ.get("LOCALAPPDATA") or str(pathlib.Path.home() / "AppData" / "Local")
        return pathlib.Path(base) / "finder"
    if sys.platform == "darwin":
        return pathlib.Path.home() / "Library" / "Application Support" / "finder"
    xdg = os.environ.get("XDG_DATA_HOME")
    if xdg:
        return pathlib.Path(xdg) / "finder"
    return pathlib.Path.home() / ".local" / "share" / "finder"


def atomic_write_text(path: pathlib.Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fd, tmp = tempfile.mkstemp(prefix="." + path.name + ".", suffix=".tmp", dir=str(path.parent))
    try:
        with os.fdopen(fd, "w", encoding="utf-8", newline="\n") as handle:
            handle.write(text)
        os.replace(tmp, str(path))
    except Exception:
        try:
            os.unlink(tmp)
        except OSError:
            pass
        raise


def atomic_write_json(path: pathlib.Path, data) -> None:
    atomic_write_text(path, json.dumps(data, indent=2, sort_keys=False) + "\n")


def read_json(path: pathlib.Path, default=None):
    try:
        with path.open("r", encoding="utf-8") as handle:
            return json.load(handle)
    except (OSError, ValueError):
        return default


def normalize_path(value: str) -> str:
    text = value.strip()
    if len(text) >= 2 and text[0] == '"' and text[-1] == '"':
        text = text[1:-1].strip()
    text = os.path.expandvars(os.path.expanduser(text))
    return os.path.abspath(text)


def path_under(path: str, base: str) -> bool:
    try:
        p = os.path.normcase(os.path.abspath(path))
        b = os.path.normcase(os.path.abspath(base))
        return os.path.commonpath([p, b]) == b
    except (ValueError, OSError):
        return False


def path_key(path: str) -> str:
    return os.path.normcase(os.path.abspath(path))


def is_link_or_reparse(path: pathlib.Path) -> bool:
    try:
        return path.is_symlink()
    except OSError:
        return True


def format_size(value) -> str:
    try:
        n = float(value)
    except (TypeError, ValueError):
        return "?"
    for unit in ("B", "KB", "MB", "GB", "TB"):
        if abs(n) < 1024 or unit == "TB":
            if unit == "B":
                return "%d %s" % (int(n), unit)
            return "%.1f %s" % (n, unit)
        n /= 1024.0
    return "%.1f TB" % n


def format_time_ns(value) -> str:
    if not value:
        return "?"
    try:
        stamp = datetime.datetime.fromtimestamp(int(value) / 1e9)
        return stamp.strftime("%Y-%m-%d %H:%M")
    except (ValueError, OSError, OverflowError):
        return "?"


def file_kind(name: str) -> str:
    suffix = pathlib.Path(name).suffix.lower()
    return KIND_MAP.get(suffix, "other")


def hash_file(path: str) -> str:
    digest = hashlib.blake2b(digest_size=16)
    with open(path, "rb") as handle:
        while True:
            chunk = handle.read(1024 * 1024)
            if not chunk:
                break
            digest.update(chunk)
    return digest.hexdigest()


def owner_permissions(st) -> tuple:
    owner = None
    permissions = None
    if os.name == "posix":
        try:
            import pwd
            owner = pwd.getpwuid(st.st_uid).pw_name
        except Exception:
            owner = "uid:%s" % getattr(st, "st_uid", "?")
        try:
            permissions = format(stat.S_IMODE(st.st_mode), "04o")
        except Exception:
            permissions = None
    elif os.name == "nt":
        perms = []
        attrs = getattr(st, "st_file_attributes", 0)
        mapping = [
            (0x1, "readonly"), (0x2, "hidden"), (0x4, "system"),
            (0x20, "archive"), (0x400, "reparse_point"), (0x200, "sparse"),
        ]
        for bit, label in mapping:
            if attrs & bit:
                perms.append(label)
        permissions = ",".join(perms) if perms else "normal"
    return owner, permissions


# ---------------------------------------------------------------------------
# Fossil store
# ---------------------------------------------------------------------------
def load_install_marker() -> dict:
    marker_path = script_dir() / "install.json"
    if not marker_path.is_file():
        return {}
    try:
        with marker_path.open("r", encoding="utf-8") as handle:
            data = json.load(handle)
        if isinstance(data, dict) and data.get("product") == "Finder":
            return data
    except (OSError, ValueError):
        pass
    return {}


def check_python() -> tuple:
    ok = sys.version_info[:2] >= MIN_PYTHON
    detail = "%d.%d.%d (%s)" % (
        sys.version_info[0], sys.version_info[1], sys.version_info[2], sys.executable
    )
    return ok, detail


def check_stdlib_modules() -> tuple:
    missing = []
    for name in REQUIRED_STDLIB_MODULES:
        try:
            importlib.import_module(name)
        except Exception:
            missing.append(name)
    if missing:
        return False, "missing: %s" % ", ".join(missing)
    return True, "%d modules" % len(REQUIRED_STDLIB_MODULES)


def check_data_home() -> tuple:
    target = data_home_path()
    existing = target
    while not existing.exists() and existing != existing.parent:
        existing = existing.parent
    if not existing.exists() or not existing.is_dir():
        return False, "no existing parent directory for %s" % target
    if not os.access(str(existing), os.W_OK):
        return False, "parent not writable: %s" % existing
    state = "exists" if target.exists() else "not created"
    return True, "%s (%s)" % (target, state)


def fossil_candidates(explicit: str = "") -> list:
    candidates = []
    if explicit:
        candidates.append(explicit)
    marker = load_install_marker()
    marker_fossil = marker.get("fossil_path")
    if isinstance(marker_fossil, str) and marker_fossil:
        candidates.append(marker_fossil)
    env_fossil = os.environ.get("FINDER_FOSSIL")
    if env_fossil:
        candidates.append(env_fossil)
    if os.name == "nt":
        adjacent = script_dir() / "bin" / "fossil.exe"
    else:
        adjacent = script_dir() / "bin" / "fossil"
    candidates.append(str(adjacent))
    which = shutil.which("fossil")
    if which:
        candidates.append(which)
    if os.name == "nt":
        local = os.environ.get("LOCALAPPDATA", "")
        program_files = os.environ.get("ProgramFiles", "")
        if local:
            candidates.append(str(pathlib.Path(local) / "Programs" / "Fossil" / "fossil.exe"))
            candidates.append(str(pathlib.Path(local) / "Microsoft" / "WinGet" / "Links" / "fossil.exe"))
        if program_files:
            candidates.append(str(pathlib.Path(program_files) / "Fossil" / "fossil.exe"))
    else:
        candidates.extend([
            "/usr/local/bin/fossil", "/usr/bin/fossil", "/opt/homebrew/bin/fossil",
            "/opt/local/bin/fossil", "/opt/pkg/bin/fossil",
        ])
    seen = set()
    unique = []
    for item in candidates:
        if not item:
            continue
        expanded = os.path.expanduser(os.path.expandvars(item))
        key = os.path.normcase(os.path.abspath(expanded))
        if key in seen:
            continue
        seen.add(key)
        unique.append(expanded)
    return unique


def probe_fossil(path: str) -> tuple:
    try:
        if not os.path.isfile(path):
            return None
        result = subprocess.run(
            [path, "version"], stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
            text=True, timeout=15, check=False,
        )
        if result.returncode != 0:
            return None
        match = re.search(r"version\s+(\d+)\.(\d+)", result.stdout, re.IGNORECASE)
        if not match:
            return None
        version = (int(match.group(1)), int(match.group(2)))
        return version, "%d.%d" % version
    except (OSError, subprocess.SubprocessError):
        return None


def find_fossil_executable(explicit: str = "") -> str:
    for candidate in fossil_candidates(explicit):
        probed = probe_fossil(candidate)
        if probed is not None and probed[0] >= MIN_FOSSIL:
            return candidate
    return ""


def check_fossil(explicit: str = "") -> tuple:
    old = None
    for candidate in fossil_candidates(explicit):
        probed = probe_fossil(candidate)
        if probed is None:
            continue
        version, text = probed
        if version >= MIN_FOSSIL:
            return True, "%s (%s)" % (text, os.path.abspath(candidate))
        if old is None:
            old = (text, os.path.abspath(candidate))
    if old is not None:
        return False, "found Fossil %s at %s, need %d.%d+" % (
            old[0], old[1], MIN_FOSSIL[0], MIN_FOSSIL[1]
        )
    return False, "Fossil %d.%d+ not found" % MIN_FOSSIL


class FossilStore:
    def __init__(self, home: pathlib.Path = None, fossil: str = ""):
        self.home = pathlib.Path(home) if home else data_home_path()
        self.repo = self.home / "finder.fossil"
        self.fossil_home = self.home / "fossil-home"
        self.fossil = fossil or find_fossil_executable()
        self._initialized = self.repo.is_file()

    def _require_fossil(self) -> str:
        if not self.fossil:
            raise FinderError(
                "Fossil %d.%d+ was not found; install Fossil or set FINDER_FOSSIL." % MIN_FOSSIL
            )
        return self.fossil

    def _env(self) -> dict:
        env = os.environ.copy()
        env["FOSSIL_HOME"] = str(self.fossil_home)
        env["NO_COLOR"] = "1"
        return env

    def _run(self, args: list, check: bool = True, binary: bool = False):
        exe = self._require_fossil()
        self.home.mkdir(parents=True, exist_ok=True)
        self.fossil_home.mkdir(parents=True, exist_ok=True)
        result = subprocess.run(
            [exe] + args, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
            env=self._env(), timeout=120, check=False,
        )
        if check and result.returncode != 0:
            err = result.stderr.decode("utf-8", "replace").strip()
            raise FinderError("fossil %s failed: %s" % (" ".join(args[:2]), err or result.returncode))
        if binary:
            return result
        return result

    def init(self) -> None:
        if self.repo.is_file():
            self._initialized = True
            return
        self._run(["init", "-A", "finder", "--project-name", "Finder",
                   "--project-desc", "Local file index managed by Finder", str(self.repo)])
        self._run(["user", "default", "finder", "-R", str(self.repo)])
        self._initialized = True

    def exists(self) -> bool:
        return self.repo.is_file()

    def uv_get(self, name: str):
        if not self.exists():
            return None
        result = self._run(["uv", "cat", "-R", str(self.repo), name], check=False, binary=True)
        if result.returncode != 0:
            return None
        return result.stdout

    def uv_put(self, name: str, data) -> None:
        self.init()
        if isinstance(data, str):
            raw = data.encode("utf-8")
        else:
            raw = bytes(data)
        temp = self.home / (".uvtmp-" + secrets.token_hex(6))
        temp.write_bytes(raw)
        try:
            self._run(["uv", "add", "-R", str(self.repo), "--as", name, str(temp)])
        finally:
            try:
                temp.unlink()
            except OSError:
                pass

    def uv_remove(self, name: str) -> None:
        if not self.exists():
            return
        self._run(["uv", "rm", "-R", str(self.repo), name], check=False)

    def uv_list(self) -> list:
        if not self.exists():
            return []
        result = self._run(["uv", "ls", "-R", str(self.repo)], check=False, binary=True)
        if result.returncode != 0:
            return []
        text = result.stdout.decode("utf-8", "replace")
        return [line.strip() for line in text.splitlines() if line.strip()]


def default_config() -> dict:
    return {
        "schema": 1,
        "settings": {
            "default_excludes": list(DEFAULT_EXCLUDES),
            "extra_excludes": [],
            "fingerprint": "metadata",
            "hash_files": True,
            "content_hash_max_bytes": 0,
        },
        "roots": [],
    }


def load_config(store: FossilStore) -> dict:
    raw = store.uv_get("finder/config.json")
    if not raw:
        return default_config()
    try:
        data = json.loads(raw.decode("utf-8"))
    except (ValueError, UnicodeDecodeError):
        raise FinderError("finder/config.json is not valid JSON")
    if not isinstance(data, dict):
        return default_config()
    data.setdefault("schema", 1)
    data.setdefault("settings", {})
    data.setdefault("roots", [])
    for key, value in default_config()["settings"].items():
        data["settings"].setdefault(key, value)
    return data


def save_config(store: FossilStore, config: dict) -> None:
    store.uv_put("finder/config.json", json.dumps(config, indent=2) + "\n")


def load_manifest(store: FossilStore) -> dict:
    raw = store.uv_get("finder/site/data/manifest.json")
    if not raw:
        return {"schema": 1, "scan_id": "", "generated_at": "", "roots": []}
    try:
        data = json.loads(raw.decode("utf-8"))
        if isinstance(data, dict):
            data.setdefault("roots", [])
            return data
    except (ValueError, UnicodeDecodeError):
        pass
    return {"schema": 1, "scan_id": "", "generated_at": "", "roots": []}


def save_manifest(store: FossilStore, manifest: dict) -> None:
    store.uv_put("finder/site/data/manifest.json", json.dumps(manifest, indent=2) + "\n")


def record_to_array(record: dict) -> list:
    return [
        record["name"], record["rel_path"], record["source_path"], record["size_bytes"],
        record.get("created_ns"), record["mtime_ns"], record["kind"],
        record.get("owner"), record.get("permissions"), record.get("hash"),
        record.get("change"), record.get("archive"),
    ]


def array_to_record(arr: list, root: dict) -> dict:
    if isinstance(arr, dict):
        rec = dict(arr)
        rec.update({"root_id": root.get("id"), "root_path": root.get("path"),
                    "root_label": root.get("label")})
        return rec
    return {
        "name": arr[0], "rel_path": arr[1], "source_path": arr[2],
        "size_bytes": arr[3], "created_ns": arr[4], "mtime_ns": arr[5],
        "kind": arr[6], "owner": arr[7], "permissions": arr[8], "hash": arr[9],
        "change": arr[10] if len(arr) > 10 else None,
        "archive": arr[11] if len(arr) > 11 else None,
        "root_id": root.get("id"), "root_path": root.get("path"),
        "root_label": root.get("label"),
    }


def remove_uv_shards(store: FossilStore, shards: list) -> None:
    for shard in shards:
        if not shard:
            continue
        store.uv_remove("finder/site/" + shard.lstrip("/"))


def matches_excludes(name: str, patterns: list) -> bool:
    for pattern in patterns:
        if os.name == "nt":
            if fnmatch.fnmatchcase(name.casefold(), pattern.casefold()):
                return True
        else:
            if fnmatch.fnmatchcase(name, pattern):
                return True
    return False


def scan_root_files(root: dict, config: dict, store: FossilStore):
    root_path = pathlib.Path(root["path"])
    excludes = list(config.get("settings", {}).get("default_excludes", DEFAULT_EXCLUDES))
    excludes += list(config.get("settings", {}).get("extra_excludes", []))
    excludes += list(root.get("excludes", []))
    records = []
    errors = 0
    label = root_path.name or str(root_path)
    home = store.home
    if not root_path.exists():
        return [], 0, "missing", "root path not found"
    if not root_path.is_dir():
        return [], 0, "unreadable", "root path is not a directory"

    try:
        root_entries = list(os.scandir(str(root_path)))
    except OSError as exc:
        return [], 1, "unreadable", str(exc)

    def record_empty_folder(dir_path: pathlib.Path, rel_path: str):
        try:
            st = dir_path.stat()
        except OSError:
            return
        owner, permissions = owner_permissions(st)
        created = getattr(st, "st_birthtime_ns", None)
        if created is None and hasattr(st, "st_birthtime"):
            created = int(st.st_birthtime * 1e9)
        name = dir_path.name if rel_path else label
        records.append({
            "name": name, "rel_path": rel_path, "source_path": str(dir_path),
            "size_bytes": 0, "created_ns": created, "mtime_ns": st.st_mtime_ns,
            "kind": "dir", "owner": owner, "permissions": permissions,
            "hash": None, "change": None, "archive": None,
        })

    def walk_dir(dir_path: pathlib.Path, entries: list):
        nonlocal errors
        rel_dir = os.path.relpath(str(dir_path), str(root_path))
        if rel_dir == ".":
            rel_dir = ""
        if len(entries) == 0:
            record_empty_folder(dir_path, rel_dir)
            return
        subdirs = []
        for entry in entries:
            name = entry.name
            try:
                if matches_excludes(name, excludes):
                    continue
                entry_path = pathlib.Path(entry.path)
                if path_key(str(entry_path)) == path_key(str(home)) or path_under(str(entry_path), str(home)):
                    continue
                if entry.is_symlink():
                    continue
                if entry.is_dir(follow_symlinks=False):
                    subdirs.append(entry_path)
                    continue
                if not entry.is_file(follow_symlinks=False):
                    continue
                st = entry.stat(follow_symlinks=False)
                rel = os.path.relpath(str(entry_path), str(root_path))
                owner, permissions = owner_permissions(st)
                created = getattr(st, "st_birthtime_ns", None)
                if created is None and hasattr(st, "st_birthtime"):
                    created = int(st.st_birthtime * 1e9)
                digest = None
                try:
                    digest = hash_file(str(entry_path))
                except OSError:
                    digest = None
                records.append({
                    "name": name, "rel_path": rel, "source_path": str(entry_path),
                    "size_bytes": st.st_size, "created_ns": created,
                    "mtime_ns": st.st_mtime_ns, "kind": file_kind(name),
                    "owner": owner, "permissions": permissions,
                    "hash": digest, "change": None, "archive": None,
                })
            except OSError:
                errors += 1
        for sub in sorted(subdirs, key=lambda p: p.name.casefold()):
            try:
                sub_entries = list(os.scandir(str(sub)))
            except OSError:
                errors += 1
                continue
            walk_dir(sub, sub_entries)

    walk_dir(root_path, root_entries)
    records.sort(key=lambda rec: (rec["rel_path"].casefold(), rec["rel_path"]))
    status = "partial" if errors else "ok"
    return records, errors, status, None


def scan_roots(store: FossilStore, config: dict, only_root_id: str = None) -> dict:
    store.init()
    scan_id = datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%dT%H%M%SZ") + "-" + secrets.token_hex(2)
    old_manifest = load_manifest(store)
    old_shards = set()
    for r in old_manifest.get("roots", []):
        for shard in r.get("shards", []):
            old_shards.add(shard)
    old_root_map = {r.get("id"): r for r in old_manifest.get("roots", [])}
    new_roots = []
    new_shards = set()
    summary = {"scan_id": scan_id, "roots": [], "files": 0, "empty_folders": 0, "errors": 0}
    target_roots = config.get("roots", [])
    if only_root_id:
        target_roots = [r for r in target_roots if r.get("id") == only_root_id]
    for root in target_roots:
        records, errors, status, error = scan_root_files(root, config, store)
        root_path = pathlib.Path(root["path"])
        label = root_path.name or str(root_path)
        if status in ("missing", "unreadable"):
            old = old_root_map.get(root.get("id"), {})
            entry = dict(old)
            entry.update({
                "id": root["id"], "label": label, "path": root["path"],
                "status": status, "error": error, "index_scan_id": old.get("index_scan_id", ""),
                "fingerprint": root.get("fingerprint") or config.get("settings", {}).get("fingerprint", "metadata"),
            })
            new_roots.append(entry)
            for shard in entry.get("shards", []):
                new_shards.add(shard)
            summary["roots"].append({"id": root["id"], "path": root["path"], "status": status, "files": entry.get("file_count", 0), "errors": errors, "error": error})
            continue
        file_count = len([r for r in records if r["kind"] != "dir"])
        empty_count = len([r for r in records if r["kind"] == "dir"])
        shards = []
        chunk_size = 5000
        for index in range(0, len(records), chunk_size) or [0]:
            chunk = records[index:index + chunk_size] if records else []
            if not records and index > 0:
                break
            if not records and index == 0:
                chunk = []
            name = "data/g-%s-%s-%03d.json" % (scan_id, root["id"], index // chunk_size)
            arr = [record_to_array(rec) for rec in chunk]
            store.uv_put("finder/site/" + name, json.dumps(arr, separators=(",", ":")) + "\n")
            shards.append(name)
            new_shards.add(name)
        entry = {
            "id": root["id"], "label": label, "path": root["path"],
            "status": status, "error": error,
            "file_count": file_count, "empty_folder_count": empty_count,
            "errors": errors, "index_scan_id": scan_id,
            "fingerprint": root.get("fingerprint") or config.get("settings", {}).get("fingerprint", "metadata"),
            "shards": shards,
        }
        new_roots.append(entry)
        summary["roots"].append({"id": root["id"], "path": root["path"], "status": status, "files": file_count, "empty_folders": empty_count, "errors": errors})
        summary["files"] += file_count
        summary["empty_folders"] += empty_count
        summary["errors"] += errors
    if only_root_id and len(new_roots) < len(old_manifest.get("roots", [])):
        for old in old_manifest.get("roots", []):
            if old.get("id") == only_root_id:
                continue
            if not any(r.get("id") == old.get("id") for r in new_roots):
                new_roots.append(old)
                for shard in old.get("shards", []):
                    new_shards.add(shard)
    # preserve any configured roots not included (only_root_id partial scan)
    included = {r.get("id") for r in new_roots}
    for root in config.get("roots", []):
        if root.get("id") in included:
            continue
        old = old_root_map.get(root.get("id"))
        if old:
            new_roots.append(old)
            for shard in old.get("shards", []):
                new_shards.add(shard)
    total_files = sum(int(r.get("file_count", 0)) for r in new_roots)
    total_empty = sum(int(r.get("empty_folder_count", 0)) for r in new_roots)
    total_errors = sum(int(r.get("errors", 0)) for r in new_roots)
    manifest = {
        "schema": 1, "app_version": FINDER_VERSION, "scan_id": scan_id,
        "generated_at": now_utc(), "sep": os.sep, "roots": new_roots,
        "totals": {"files": total_files, "empty_folders": total_empty, "errors": total_errors},
    }
    save_manifest(store, manifest)
    for old_shard in sorted(old_shards - new_shards):
        store.uv_remove("finder/site/" + old_shard.lstrip("/"))
    summary["files"] = total_files
    summary["empty_folders"] = total_empty
    summary["errors"] = total_errors
    append_history(store, summary)
    return summary


def append_history(store: FossilStore, summary: dict) -> None:
    raw = store.uv_get("finder/history.json")
    history = []
    if raw:
        try:
            history = json.loads(raw.decode("utf-8"))
            if not isinstance(history, list):
                history = []
        except (ValueError, UnicodeDecodeError):
            history = []
    history.insert(0, {
        "scan_id": summary.get("scan_id"), "checked_at": now_utc(),
        "files": summary.get("files", 0), "empty_folders": summary.get("empty_folders", 0),
        "errors": summary.get("errors", 0), "roots": summary.get("roots", []),
    })
    history = history[:50]
    store.uv_put("finder/history.json", json.dumps(history, indent=2) + "\n")


def load_history(store: FossilStore) -> list:
    raw = store.uv_get("finder/history.json")
    if not raw:
        return []
    try:
        data = json.loads(raw.decode("utf-8"))
        return data if isinstance(data, list) else []
    except (ValueError, UnicodeDecodeError):
        return []


def load_records(store: FossilStore):
    manifest = load_manifest(store)
    records = []
    for root in manifest.get("roots", []):
        for shard in root.get("shards", []):
            raw = store.uv_get("finder/site/" + shard.lstrip("/"))
            if not raw:
                continue
            try:
                arr = json.loads(raw.decode("utf-8"))
            except (ValueError, UnicodeDecodeError):
                continue
            for item in arr:
                records.append(array_to_record(item, root))
    return records, manifest


def find_root(config: dict, selector: str):
    norm = path_key(normalize_path(selector)) if os.path.exists(selector) or os.path.isabs(selector) else ""
    for root in config.get("roots", []):
        if root.get("id") == selector:
            return root
        if norm and path_key(root["path"]) == norm:
            return root
    raise FinderError("No indexed Drive/Folder matches: %s" % selector)


def add_root(config: dict, path_value: str) -> dict:
    path = normalize_path(path_value)
    if not os.path.isdir(path):
        raise FinderError("Drive/Folder does not exist or is not a directory: %s" % path)
    for root in config.get("roots", []):
        existing = root["path"]
        if path_key(existing) == path_key(path) or path_under(path, existing) or path_under(existing, path):
            raise FinderError("Drive/Folder overlaps an existing indexed root: %s" % existing)
    root = {
        "id": "r-" + secrets.token_hex(3),
        "path": path,
        "label": pathlib.Path(path).name or path,
        "excludes": [],
        "fingerprint": None,
        "added_at": now_utc(),
    }
    config.setdefault("roots", []).append(root)
    return root


def remove_root(config: dict, selector: str) -> dict:
    root = find_root(config, selector)
    config["roots"] = [r for r in config.get("roots", []) if r.get("id") != root.get("id")]
    return root


# ---------------------------------------------------------------------------
# Menu state and drives
# ---------------------------------------------------------------------------
def menu_state_path(home: pathlib.Path = None) -> pathlib.Path:
    return (home or data_home_path()) / "menu-state.json"


def drive_label_for(path: str) -> str:
    absolute = os.path.abspath(path)
    if os.name == "nt":
        drive, _ = os.path.splitdrive(absolute)
        return drive or absolute[:2]
    for drive in enumerate_drives():
        mount = drive["path"]
        if path_under(absolute, mount):
            return drive["drive"]
    if absolute.startswith("/Volumes/"):
        parts = absolute.split(os.sep)
        if len(parts) >= 3 and parts[2]:
            return "/Volumes/" + parts[2]
    return "/"


def default_menu_state() -> dict:
    install_dir = str(script_dir())
    return {
        "schema": 1, "kind": "folder",
        "selected_drive": drive_label_for(install_dir),
        "selected_folder": install_dir,
        "updated_at": now_utc(),
    }


def load_menu_state() -> dict:
    path = menu_state_path()
    data = read_json(path, None)
    if not isinstance(data, dict) or data.get("kind") not in ("folder", "trash"):
        return default_menu_state()
    if data.get("kind") == "folder":
        folder = data.get("selected_folder")
        if not isinstance(folder, str) or not folder:
            return default_menu_state()
        state = {
            "schema": 1, "kind": "folder",
            "selected_drive": data.get("selected_drive") or drive_label_for(folder),
            "selected_folder": folder,
            "updated_at": data.get("updated_at") or now_utc(),
        }
        return state
    return {"schema": 1, "kind": "trash", "selected_drive": "", "selected_folder": "", "updated_at": data.get("updated_at") or now_utc()}


def save_menu_state(state: dict) -> None:
    state = dict(state)
    state["schema"] = 1
    state["updated_at"] = now_utc()
    atomic_write_json(menu_state_path(), state)


def set_menu_folder(path_value: str) -> dict:
    path = normalize_path(path_value)
    if not os.path.isdir(path):
        raise FinderError("Drive/Folder does not exist: %s" % path)
    state = {"schema": 1, "kind": "folder", "selected_drive": drive_label_for(path),
             "selected_folder": path}
    save_menu_state(state)
    return state


def set_menu_trash() -> dict:
    state = {"schema": 1, "kind": "trash", "selected_drive": "", "selected_folder": ""}
    save_menu_state(state)
    return state


def enumerate_drives() -> list:
    drives = []
    if os.name == "nt":
        try:
            mask = ctypes.windll.kernel32.GetLogicalDrives()
        except Exception:
            mask = 0
        for i in range(26):
            if not (mask & (1 << i)):
                continue
            letter = chr(65 + i)
            drive = letter + ":"
            root = drive + "\\"
            try:
                dtype = ctypes.windll.kernel32.GetDriveTypeW(root)
            except Exception:
                dtype = 0
            if dtype not in (2, 3, 4, 5, 6):
                continue
            kind_map = {2: "removable", 3: "fixed", 4: "network", 5: "optical", 6: "ram"}
            target = ""
            if dtype == 4:
                try:
                    buf = ctypes.create_unicode_buffer(1024)
                    size = ctypes.c_uint(1024)
                    if ctypes.windll.mpr.WNetGetConnectionW(drive, buf, ctypes.byref(size)) == 0:
                        target = buf.value
                except Exception:
                    target = ""
            ready = bool(os.path.exists(root))
            drives.append({
                "id": drive, "drive": drive, "path": root, "target": target,
                "ready": ready, "kind": kind_map.get(dtype, "other"),
            })
    else:
        mounts = []
        if os.path.exists("/proc/mounts"):
            try:
                with open("/proc/mounts", "r", encoding="utf-8", errors="replace") as handle:
                    for line in handle:
                        parts = line.split()
                        if len(parts) >= 3:
                            dev = parts[0].replace("\\040", " ")
                            mnt = parts[1].replace("\\040", " ")
                            mounts.append((dev, mnt, parts[2]))
            except OSError:
                pass
        if not mounts:
            try:
                output = subprocess.check_output(["mount"], stderr=subprocess.DEVNULL, text=True).splitlines()
                for line in output:
                    match = re.match(r"^(.+?) on (.+?) \(([^,)]+)", line)
                    if match:
                        mounts.append((match.group(1), match.group(2), match.group(3)))
            except (OSError, subprocess.SubprocessError):
                pass
        pseudo = {
            "proc", "sysfs", "devfs", "devpts", "tmpfs", "cgroup", "cgroup2",
            "debugfs", "securityfs", "pstore", "tracefs", "ramfs", "autofs",
            "mqueue", "fusectl", "configfs", "efivarfs", "fdescfs", "linprocfs",
        }
        seen = set()
        for dev, mnt, fstype in mounts:
            if fstype in pseudo and mnt != "/":
                continue
            if mnt in seen:
                continue
            seen.add(mnt)
            drives.append({
                "id": mnt, "drive": mnt, "path": mnt, "target": dev,
                "ready": os.path.isdir(mnt), "kind": "network" if fstype in ("nfs", "nfs4", "cifs", "smbfs", "smb3", "afpfs", "fuseblk") else fstype,
            })
        if not any(d["path"] == "/" for d in drives):
            drives.insert(0, {"id": "/", "drive": "/", "path": "/", "target": "/", "ready": True, "kind": "fixed"})
        if sys.platform == "darwin" and os.path.isdir("/Volumes"):
            for entry in sorted(pathlib.Path("/Volumes").iterdir(), key=lambda p: p.name.lower()):
                if entry.is_dir():
                    mp = str(entry)
                    if mp not in seen:
                        seen.add(mp)
                        drives.append({"id": mp, "drive": mp, "path": mp, "target": "", "ready": True, "kind": "volume"})
        drives.sort(key=lambda d: (0 if d["path"] == "/" else 1, d["path"].lower()))
    return drives


# ---------------------------------------------------------------------------
# Find / masks
# ---------------------------------------------------------------------------
def parse_mask_text(mask_text: str) -> list:
    text = (mask_text or "").strip()
    if not text:
        return ["*"]
    masks = []
    for part in text.split(";"):
        part = part.strip()
        if not part:
            continue
        if "/" in part or "\\" in part:
            raise ValueError("masks match file names only; do not include path separators")
        masks.append(part)
    if not masks:
        raise ValueError("mask is empty")
    return masks


def mask_matches(name: str, masks: list) -> bool:
    folded = name.casefold()
    for pattern in masks:
        if fnmatch.fnmatchcase(folded, pattern.casefold()):
            return True
    return False


def indexed_scope_status(scope: str, manifest: dict) -> bool:
    if not scope:
        return False
    scope_norm = os.path.abspath(scope)
    for root in manifest.get("roots", []):
        rp = root.get("path", "")
        if not rp:
            continue
        if path_under(scope_norm, rp) or path_under(rp, scope_norm):
            return True
    return False


def find_files(records: list, manifest: dict, mask_text: str, scope: str = "", all_roots: bool = False) -> dict:
    masks = parse_mask_text(mask_text)
    records = [r for r in records if r.get("kind") != "dir"]
    scope_indexed = True
    if scope and not all_roots:
        scope_indexed = indexed_scope_status(scope, manifest)
    matches = []
    if scope and not all_roots and not scope_indexed:
        return {"masks": masks, "scope": scope, "scope_indexed": False, "all_roots": False, "matches": []}
    for rec in records:
        name = rec.get("name", "")
        if not mask_matches(name, masks):
            continue
        if scope and not all_roots:
            if not path_under(rec.get("source_path", ""), scope):
                continue
        rec_copy = dict(rec)
        rec_copy["drive"] = drive_label_for(rec.get("source_path", ""))
        rec_copy["folder"] = str(pathlib.Path(rec.get("source_path", "")).parent)
        rec_copy["flags"] = {"name": "exact", "size": "match", "hash": "match"}
        matches.append(rec_copy)
    matches.sort(key=lambda r: (r.get("source_path", "").casefold(), r.get("name", "").casefold()))
    return {"masks": masks, "scope": scope, "scope_indexed": scope_indexed,
            "all_roots": bool(all_roots), "matches": matches}


# ---------------------------------------------------------------------------
# Duplicate classification (content groups + strict/fuzzy flags)
# ---------------------------------------------------------------------------
def find_duplicate_groups(records: list) -> dict:
    regular = [r for r in records if r.get("kind") != "dir"]
    hash_missing = [r for r in regular if not r.get("hash")]
    valid = [r for r in regular if r.get("hash")]
    by_content = defaultdict(list)
    for rec in valid:
        by_content[(rec.get("size_bytes", 0), rec.get("hash"))].append(rec)
    groups = []
    group_no = 0
    for (size, digest), recs in sorted(by_content.items(), key=lambda item: (-item[0][0], item[0][1])):
        if len(recs) < 2:
            continue
        group_no += 1
        names = [r.get("name", "") for r in recs]
        name_counts = defaultdict(int)
        folded_counts = defaultdict(int)
        for name in names:
            name_counts[name] += 1
            folded_counts[name.casefold()] += 1
        out_records = []
        all_exact = len(set(names)) == 1
        for rec in sorted(recs, key=lambda r: (r.get("source_path", "").casefold(), r.get("name", ""))):
            name = rec.get("name", "")
            if name_counts[name] >= 2:
                name_flag = "exact"
            elif folded_counts[name.casefold()] >= 2:
                name_flag = "case-diff"
            else:
                name_flag = "different"
            item = dict(rec)
            item["drive"] = drive_label_for(rec.get("source_path", ""))
            item["folder"] = str(pathlib.Path(rec.get("source_path", "")).parent)
            item["flags"] = {"name": name_flag, "size": "match", "hash": "match"}
            out_records.append(item)
        if all_exact:
            name_status = "exact"
            strict = True
        elif any(r["flags"]["name"] == "case-diff" for r in out_records) and not any(r["flags"]["name"] == "different" for r in out_records):
            name_status = "case-diff"
            strict = False
        else:
            name_status = "mixed"
            strict = False
        groups.append({
            "id": "g-%04d" % group_no,
            "strict": strict,
            "size_bytes": size,
            "hash": digest,
            "copies": len(out_records),
            "reclaimable_bytes": size * (len(out_records) - 1),
            "conditions": {"name": name_status, "size": "match", "hash": "match"},
            "records": out_records,
        })
    groups.sort(key=lambda g: (-g["reclaimable_bytes"], -g["size_bytes"], g["hash"]))
    for index, group in enumerate(groups, 1):
        group["id"] = "g-%04d" % index
    return {
        "indexed_files": len(regular),
        "hash_missing": len(hash_missing),
        "groups": groups,
        "content_groups": len(groups),
    }


# ---------------------------------------------------------------------------
# Trash Can
# ---------------------------------------------------------------------------
def trash_root(home: pathlib.Path = None) -> pathlib.Path:
    return (home or data_home_path()) / "trash"


def trash_index_path(home: pathlib.Path = None) -> pathlib.Path:
    return trash_root(home) / "index.json"


def load_trash_index(home: pathlib.Path = None) -> dict:
    data = read_json(trash_index_path(home), None)
    if not isinstance(data, dict) or not isinstance(data.get("items"), list):
        return {"schema": 1, "items": []}
    return data


def save_trash_index(index: dict, home: pathlib.Path = None) -> None:
    root = trash_root(home)
    root.mkdir(parents=True, exist_ok=True)
    (root / "items").mkdir(exist_ok=True)
    atomic_write_json(trash_index_path(home), index)


def trash_item_dir(trash_id: str, home: pathlib.Path = None) -> pathlib.Path:
    return trash_root(home) / "items" / trash_id


def trash_list(home: pathlib.Path = None) -> list:
    index = load_trash_index(home)
    items = []
    for item in index.get("items", []):
        tdir = trash_item_dir(item.get("trash_id", ""), home)
        payload = tdir / "payload" / item.get("name", "")
        entry = dict(item)
        entry["available"] = payload.is_file()
        items.append(entry)
    return items


def make_unique_name(folder: pathlib.Path, name: str) -> str:
    candidate = name
    if not (folder / candidate).exists():
        return candidate
    stem = pathlib.Path(name).stem
    suffix = pathlib.Path(name).suffix
    counter = 1
    while True:
        candidate = "%s (%d)%s" % (stem, counter, suffix)
        if not (folder / candidate).exists():
            return candidate
        counter += 1


def verify_record_for_trash(record: dict) -> pathlib.Path:
    source = pathlib.Path(record.get("source_path", ""))
    if not source.exists() or not source.is_file() or is_link_or_reparse(source):
        raise FinderError("File is missing, not a regular file, or is a link: %s" % source)
    st = source.stat()
    if int(st.st_size) != int(record.get("size_bytes", -1)):
        raise FinderError("File size changed since scan: %s" % source)
    expected_hash = record.get("hash")
    if expected_hash:
        current_hash = hash_file(str(source))
        if current_hash != expected_hash:
            raise FinderError("File hash changed since scan: %s" % source)
    return source


def trash_move_file(source_value: str, operation: str = "manual", group_id: str = "", record: dict = None, home: pathlib.Path = None) -> dict:
    home = home or data_home_path()
    source = pathlib.Path(normalize_path(source_value))
    if not source.exists() or not source.is_file() or is_link_or_reparse(source):
        raise FinderError("Source is not an existing regular file: %s" % source)
    if path_under(str(source), str(trash_root(home))):
        raise FinderError("File is already inside the Trash Can: %s" % source)
    if record is not None:
        source = verify_record_for_trash(record)
    st = source.stat()
    digest = record.get("hash") if record and record.get("hash") else None
    if not digest:
        digest = hash_file(str(source))
    name = source.name
    if not name or name in (".", ".."):
        raise FinderError("Invalid file name: %s" % source)
    stamp = datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%d-%H%M%S")
    trash_id = "t-%s-%s" % (stamp, secrets.token_hex(3))
    index = load_trash_index(home)
    while any(i.get("trash_id") == trash_id for i in index.get("items", [])):
        trash_id = "t-%s-%s" % (stamp, secrets.token_hex(3))
    tdir = trash_item_dir(trash_id, home)
    payload_dir = tdir / "payload"
    payload_dir.mkdir(parents=True, exist_ok=False)
    target = payload_dir / name
    original_folder = str(source.parent)
    origin = {
        "schema": 1, "trash_id": trash_id,
        "original_drive": drive_label_for(str(source)),
        "original_folder": original_folder,
        "original_path": str(source),
        "original_root": drive_label_for(str(source)),
        "name": name, "size_bytes": st.st_size, "hash": digest,
        "moved_at": now_utc(), "source_operation": operation,
        "source_group": group_id or None,
    }
    moved = False
    try:
        # same-volume atomic rename when possible, otherwise copy + verify + unlink
        try:
            os.replace(str(source), str(target))
            moved = True
        except OSError as exc:
            if getattr(exc, "errno", None) not in (errno.EXDEV, errno.EACCES, errno.EPERM):
                # retry copy path for filesystems that cannot rename into trash
                pass
            temp_target = payload_dir / (".partial-" + secrets.token_hex(4))
            shutil.copy2(str(source), str(temp_target))
            if temp_target.stat().st_size != st.st_size or hash_file(str(temp_target)) != digest:
                temp_target.unlink()
                raise FinderError("Verification failed copying file to Trash: %s" % source)
            os.replace(str(temp_target), str(target))
            source.unlink()
            moved = True
        atomic_write_json(tdir / "origin.json", origin)
        index["items"].append(origin)
        save_trash_index(index, home)
        return origin
    except Exception:
        if moved and not source.exists() and target.exists():
            try:
                os.replace(str(target), str(source))
            except OSError:
                try:
                    shutil.copy2(str(target), str(source))
                    target.unlink()
                except OSError:
                    pass
        if target.exists():
            try:
                target.unlink()
            except OSError:
                pass
        try:
            shutil.rmtree(str(tdir))
        except OSError:
            pass
        raise


def trash_restore_item(trash_id: str, conflict_mode: str = None, home: pathlib.Path = None) -> dict:
    home = home or data_home_path()
    index = load_trash_index(home)
    item = None
    for candidate in index.get("items", []):
        if candidate.get("trash_id") == trash_id:
            item = candidate
            break
    if item is None:
        raise FinderError("Trash item not found: %s" % trash_id)
    tdir = trash_item_dir(trash_id, home)
    payload = tdir / "payload" / item.get("name", "")
    if not payload.is_file():
        raise FinderError("Trash payload is missing: %s" % payload)
    original_folder = pathlib.Path(item.get("original_folder", ""))
    original_path = pathlib.Path(item.get("original_path", ""))
    if not original_folder.is_dir():
        raise FinderError("Original drive/folder is unavailable or missing: %s" % original_folder)
    target = original_path
    if target.exists() or target.is_symlink():
        if conflict_mode is None:
            return {"status": "conflict", "trash_id": trash_id, "target": str(target), "item": item}
        if conflict_mode == "skip":
            return {"status": "skipped", "trash_id": trash_id, "target": str(target), "item": item}
        if conflict_mode == "keep-both":
            target = original_folder / make_unique_name(original_folder, item.get("name", "file"))
        elif conflict_mode == "replace":
            if target.is_dir():
                raise FinderError("Cannot replace a folder with a restored file: %s" % target)
        else:
            raise FinderError("Invalid conflict mode: %s" % conflict_mode)
    target.parent.mkdir(parents=True, exist_ok=True)
    temp_target = target.parent / (".finder-restore-" + secrets.token_hex(4))
    restored = False
    try:
        try:
            shutil.copy2(str(payload), str(temp_target))
        except OSError as exc:
            raise FinderError("Could not copy Trash item back: %s" % exc)
        expected_hash = item.get("hash")
        if temp_target.stat().st_size != int(item.get("size_bytes", temp_target.stat().st_size)):
            temp_target.unlink(missing_ok=True)
            raise FinderError("Restored copy size verification failed")
        if expected_hash and hash_file(str(temp_target)) != expected_hash:
            temp_target.unlink(missing_ok=True)
            raise FinderError("Restored copy hash verification failed")
        os.replace(str(temp_target), str(target))
        restored = True
    finally:
        if temp_target.exists():
            try:
                temp_target.unlink()
            except OSError:
                pass
    # remove from trash only after restored file is in place
    try:
        payload.unlink()
    except OSError:
        pass
    try:
        shutil.rmtree(str(tdir))
    except OSError:
        pass
    index["items"] = [i for i in index.get("items", []) if i.get("trash_id") != trash_id]
    save_trash_index(index, home)
    return {"status": "restored", "trash_id": trash_id, "restored_to": str(target), "item": item}


def trash_empty(confirm: bool = False, home: pathlib.Path = None) -> dict:
    if not confirm:
        raise FinderError("Emptying the Trash Can permanently deletes items and requires explicit confirmation.")
    home = home or data_home_path()
    index = load_trash_index(home)
    deleted = []
    failed = []
    remaining = []
    for item in index.get("items", []):
        tdir = trash_item_dir(item.get("trash_id", ""), home)
        try:
            if tdir.exists():
                shutil.rmtree(str(tdir))
            deleted.append({"trash_id": item.get("trash_id"), "original_path": item.get("original_path")})
        except OSError as exc:
            failed.append({"trash_id": item.get("trash_id"), "original_path": item.get("original_path"), "error": str(exc)})
            remaining.append(item)
    index["items"] = remaining
    save_trash_index(index, home)
    return {"deleted": deleted, "failed": failed, "remaining": len(remaining)}


# ---------------------------------------------------------------------------
# Interactive menu
# ---------------------------------------------------------------------------
def _color_enabled() -> bool:
    if not sys.stdout.isatty():
        return False
    if os.environ.get("NO_COLOR"):
        return False
    return True


def highlight_trash(text: str) -> str:
    if _color_enabled():
        return "\033[96m" + text + "\033[0m"
    return "[TRASH] " + text if not text.startswith("[TRASH]") else text


def read_menu_key(prompt: str = "") -> str:
    if prompt:
        sys.stdout.write(prompt)
        sys.stdout.flush()
    if sys.stdin.isatty():
        if os.name == "nt":
            import msvcrt
            ch = msvcrt.getwch()
            if ch in ("\x00", "\xe0"):
                try:
                    msvcrt.getwch()
                except Exception:
                    pass
                return ""
            return ch
        import termios
        import tty
        fd = sys.stdin.fileno()
        old = termios.tcgetattr(fd)
        try:
            tty.setcbreak(fd)
            ch = sys.stdin.read(1)
        finally:
            termios.tcsetattr(fd, termios.TCSADRAIN, old)
        return ch
    line = sys.stdin.readline()
    if line == "":
        return "\x04"
    line = line.rstrip("\r\n")
    if line.lower() in ("esc", "q", "quit") or line == "\x1b":
        return "\x1b"
    if line == "":
        return ""
    return line[0]


def read_line(prompt: str = "") -> str:
    if prompt:
        sys.stdout.write(prompt)
        sys.stdout.flush()
    line = sys.stdin.readline()
    if line == "":
        return None
    return line.rstrip("\r\n")


def ask_yes_no(question: str, default: bool = False) -> bool:
    suffix = "[Y/n]" if default else "[y/N]"
    while True:
        answer = read_line("%s %s " % (question, suffix))
        if answer is None:
            return False
        answer = answer.strip().lower()
        if answer == "":
            return default
        if answer in ("y", "yes"):
            return True
        if answer in ("n", "no"):
            return False
        print("Please answer y or n.")


def print_duplicate_group(group: dict, index: int, total: int) -> None:
    kind = "STRICT duplicate (name exact, size match, hash match)" if group["strict"] else "FUZZY duplicate candidate"
    print("")
    print("Group %d of %d — %s" % (index + 1, total, kind))
    print("  Name: %s | Size: match | Hash: match | copies=%d | potentially reclaimable=%s" % (
        group["conditions"]["name"], group["copies"], format_size(group["reclaimable_bytes"])))
    for pos, rec in enumerate(group["records"], 1):
        flags = rec["flags"]
        print("  %d) %s" % (pos, rec.get("source_path", "")))
        print("     Drive/Folder: %s | %s" % (rec.get("drive", "?"), rec.get("folder", "?")))
        print("     Size: %s | Modified: %s | Conditions: Name=%s, Size=%s, Hash=%s" % (
            format_size(rec.get("size_bytes", 0)), format_time_ns(rec.get("mtime_ns")),
            flags["name"], flags["size"], flags["hash"]))


def interactive_duplicates(store: FossilStore) -> None:
    records, manifest = load_records(store)
    if not manifest.get("roots"):
        print("No folders indexed yet.")
        return
    report = find_duplicate_groups(records)
    groups = report["groups"]
    print("Duplicate scan: %d indexed files, %d groups" % (report["indexed_files"], len(groups)))
    if report["hash_missing"]:
        print("WARNING: %d file(s) have no stored hash and were not considered. Run scan/rescan with hashing enabled." % report["hash_missing"])
    if not groups:
        print("No duplicate groups found.")
        return
    moved_any = False
    for idx, group in enumerate(groups):
        print_duplicate_group(group, idx, len(groups))
        if not group["strict"]:
            if not ask_yes_no("This fuzzy group has non-exact name conditions. Treat it as duplicates? [y/N]", False):
                continue
        while True:
            answer = read_line("Keep which copy? [1-%d, s=skip, q=quit] (Enter skips): " % len(group["records"]))
            if answer is None:
                return
            choice = answer.strip().lower()
            if choice == "" or choice == "s":
                break
            if choice == "q":
                return
            try:
                keep_index = int(choice)
            except ValueError:
                keep_index = 0
            if keep_index < 1 or keep_index > len(group["records"]):
                print("Enter a number from 1 to %d, s, or q." % len(group["records"]))
                continue
            keeper = group["records"][keep_index - 1]
            others = [r for i, r in enumerate(group["records"]) if i != keep_index - 1]
            print("Keep: %s" % keeper.get("source_path", ""))
            if not ask_yes_no("Move %d other copy/copies to Trash Can? [y/N]" % len(others), False):
                print("No files moved.")
                break
            moved_count = 0
            failed = []
            for rec in others:
                try:
                    trash_move_file(rec.get("source_path", ""), "duplicate-keeper", group.get("id", ""), record=rec)
                    moved_count += 1
                    print("  Moved to Trash Can: %s" % rec.get("source_path", ""))
                except Exception as exc:
                    failed.append((rec.get("source_path", ""), str(exc)))
                    print("  FAILED to move %s: %s" % (rec.get("source_path", ""), exc))
            if moved_count:
                moved_any = True
            if failed:
                print("  %d item(s) remained in place due to failures." % len(failed))
            break
    if moved_any:
        if ask_yes_no("Rescan indexed roots now to refresh Finder? [Y/n]", True):
            summary = scan_roots(store, load_config(store))
            print("Rescan complete: %d files in %d roots (errors=%d)." % (
                summary["files"], len(summary["roots"]), summary["errors"]))


def print_drives(drives: list, include_trash: bool = False) -> None:
    for idx, drive in enumerate(drives, 1):
        status = "ready" if drive.get("ready") else "unavailable"
        extra = ""
        if drive.get("target"):
            extra = " -> %s" % drive["target"]
        print("  %d) %s%s  [%s]  %s" % (idx, drive["drive"], extra, drive.get("kind", "?"), status))
    if include_trash:
        print("  t) Trash Can")


def select_folder_flow(stores=None, for_add=False) -> str:
    drives = enumerate_drives()
    if not drives:
        print("No drives/volumes found.")
        return None
    print("")
    print("Available drives/volumes:")
    print_drives(drives, include_trash=False)
    prompt = "Select drive/volume [1-%d, letter/path, Enter = current drive]: " % len(drives)
    answer = read_line(prompt)
    if answer is None:
        return None
    answer = answer.strip()
    selected_drive = None
    if answer == "":
        state = load_menu_state()
        if state.get("kind") == "folder":
            selected_drive = next((d for d in drives if path_under(state["selected_folder"], d["path"])), None)
        if selected_drive is None and drives:
            selected_drive = drives[0]
    elif answer.isdigit() and 1 <= int(answer) <= len(drives):
        selected_drive = drives[int(answer) - 1]
    else:
        if os.path.isdir(normalize_path(answer)):
            return normalize_path(answer)
        match = next((d for d in drives if d["drive"].casefold() == answer.casefold() or d["path"].casefold() == answer.casefold()), None)
        if match:
            selected_drive = match
    if selected_drive is None:
        # try typed path
        candidate = normalize_path(answer)
        if os.path.isdir(candidate):
            return candidate
        print("Drive/volume not recognized: %s" % answer)
        return None
    default_path = selected_drive["path"]
    state = load_menu_state()
    if state.get("kind") == "folder" and path_under(state["selected_folder"], selected_drive["path"]):
        default_path = state["selected_folder"]
    folder = read_line("Drive/Folder path [default: %s]: " % default_path)
    if folder is None:
        return None
    folder = folder.strip()
    path = default_path if folder == "" else normalize_path(folder)
    if not os.path.isdir(path):
        print("Drive/Folder does not exist: %s" % path)
        return None
    return path


def add_folder_flow(store: FossilStore) -> None:
    path = select_folder_flow(for_add=True)
    if not path:
        return
    config = load_config(store)
    root = add_root(config, path)
    save_config(store, config)
    summary = scan_roots(store, config, only_root_id=root["id"])
    set_menu_folder(root["path"])
    print("Added Drive/Folder: %s" % root["path"])
    root_summary = next((r for r in summary["roots"] if r["id"] == root["id"]), None)
    if root_summary:
        print("Indexed %d files, %d empty folders (errors=%d, status=%s)." % (
            root_summary.get("files", 0), root_summary.get("empty_folders", 0),
            root_summary.get("errors", 0), root_summary.get("status", "?")))
    print("Selected Drive/Folder: %s | %s" % (drive_label_for(root["path"]), root["path"]))


def remove_folder_flow(store: FossilStore) -> None:
    config = load_config(store)
    roots = config.get("roots", [])
    if not roots:
        print("No indexed Drive/Folders to remove.")
        return
    manifest = load_manifest(store)
    print("")
    print("Indexed Drive/Folders:")
    for idx, root in enumerate(roots, 1):
        path = root["path"]
        state = "ready" if os.path.isdir(path) else "unavailable"
        print("  %d) %s | %s  [%s]" % (idx, drive_label_for(path), path, state))
    answer = read_line("Remove which Drive/Folder? [1-%d, path, id, Enter = cancel]: " % len(roots))
    if answer is None:
        return
    answer = answer.strip()
    if answer == "":
        return
    root = None
    if answer.isdigit() and 1 <= int(answer) <= len(roots):
        root = roots[int(answer) - 1]
    else:
        try:
            root = find_root(config, answer)
        except FinderError as exc:
            print(str(exc))
            return
    if not ask_yes_no("Remove Drive/Folder '%s' from Finder? Files on disk are not touched. [y/N]" % root["path"], False):
        print("Cancelled.")
        return
    old_shards = []
    for entry in manifest.get("roots", []):
        if entry.get("id") == root["id"]:
            old_shards = entry.get("shards", [])
    remove_root(config, root["id"])
    save_config(store, config)
    manifest["roots"] = [r for r in manifest.get("roots", []) if r.get("id") != root["id"]]
    save_manifest(store, manifest)
    remove_uv_shards(store, old_shards)
    state = load_menu_state()
    if state.get("kind") == "folder" and path_under(state["selected_folder"], root["path"]):
        save_menu_state(default_menu_state())
    print("Removed Drive/Folder: %s (files untouched)." % root["path"])


def change_location_flow() -> None:
    drives = enumerate_drives()
    print("")
    print("Available drives/volumes and Trash Can:")
    print_drives(drives, include_trash=True)
    answer = read_line("Select drive/volume or Trash Can [1-%d, t, letter/path, Enter = cancel]: " % max(1, len(drives)))
    if answer is None:
        return
    answer = answer.strip()
    if answer == "":
        return
    if answer.lower() == "t":
        set_menu_trash()
        print("Selected: Trash Can")
        return
    selected_drive = None
    if answer.isdigit() and 1 <= int(answer) <= len(drives):
        selected_drive = drives[int(answer) - 1]
    elif os.path.isdir(normalize_path(answer)):
        set_menu_folder(normalize_path(answer))
        print("Selected Drive/Folder: %s | %s" % (drive_label_for(normalize_path(answer)), normalize_path(answer)))
        return
    else:
        selected_drive = next((d for d in drives if d["drive"].casefold() == answer.casefold() or d["path"].casefold() == answer.casefold()), None)
    if selected_drive is None:
        print("Drive/volume not recognized: %s" % answer)
        return
    folder = read_line("Drive/Folder path [default: %s]: " % selected_drive["path"])
    if folder is None:
        return
    folder = folder.strip()
    path = selected_drive["path"] if folder == "" else normalize_path(folder)
    if not os.path.isdir(path):
        print("Drive/Folder does not exist: %s" % path)
        return
    set_menu_folder(path)
    print("Selected Drive/Folder: %s | %s" % (drive_label_for(path), path))


def show_status(store: FossilStore) -> None:
    state = load_menu_state()
    print("Finder %s status" % FINDER_VERSION)
    if state.get("kind") == "trash":
        print("Selected: Trash Can")
    else:
        print("Selected Drive/Folder: %s | %s" % (state.get("selected_drive", "?"), state.get("selected_folder", "?")))
    config = load_config(store)
    manifest = load_manifest(store)
    records, _ = load_records(store)
    regular = [r for r in records if r.get("kind") != "dir"]
    empty = [r for r in records if r.get("kind") == "dir"]
    missing_hash = [r for r in regular if not r.get("hash")]
    trash_items = trash_list()
    print("Data home: %s" % data_home_path())
    print("Fossil repo: %s" % (store.repo if store.exists() else "(not initialized)"))
    print("Roots: %d | Files: %d | Empty folders: %d | Missing hash: %d" % (
        len(config.get("roots", [])), len(regular), len(empty), len(missing_hash)))
    print("Last scan: %s" % (manifest.get("scan_id") or "(never)"))
    print("Trash Can items: %d" % len(trash_items))


def read_history(store: FossilStore) -> None:
    history = load_history(store)
    if not history:
        print("No scan history recorded yet.")
        return
    for entry in history:
        print("%s  files=%s  empty_folders=%s  errors=%s  scan=%s" % (
            entry.get("checked_at", "?"), entry.get("files", 0),
            entry.get("empty_folders", 0), entry.get("errors", 0), entry.get("scan_id", "?")))


def trash_menu_loop(store: FossilStore) -> None:
    while True:
        items = trash_list()
        print("")
        print("=== Finder — %s ===" % highlight_trash("Trash Can"))
        if items:
            print("Trash Can items (%d):" % len(items))
            for idx, item in enumerate(items, 1):
                print("  %s %d) %s" % (highlight_trash("[TRASH]"), idx, item.get("original_path", "")))
                print("     name=%s size=%s moved=%s available=%s" % (
                    item.get("name", "?"), format_size(item.get("size_bytes", 0)),
                    item.get("moved_at", "?"), item.get("available", False)))
        else:
            print("Trash Can is empty.")
        print("  r) Restore Trash item(s)")
        print("  e) Empty Trash Can (permanent delete)")
        print("  l) Change selected drive/folder")
        print(" Esc) Exit")
        key = read_menu_key("Select r, e, l, or Esc: ")
        if key == "":
            continue
        if key in ("\x1b", "\x04", "q", "Q"):
            print("\nExiting.")
            return
        if key.lower() == "l":
            change_location_flow()
            state = load_menu_state()
            if state.get("kind") != "trash":
                return
            continue
        if key.lower() == "r":
            items = trash_list()
            if not items:
                print("Trash Can is empty.")
                continue
            choice = read_line("Restore which item? [1-%d, a=all, b=back]: " % len(items))
            if choice is None:
                continue
            choice = choice.strip().lower()
            if choice in ("", "b"):
                continue
            targets = []
            if choice == "a":
                targets = items
            elif choice.isdigit() and 1 <= int(choice) <= len(items):
                targets = [items[int(choice) - 1]]
            else:
                print("Invalid selection.")
                continue
            for item in targets:
                tid = item.get("trash_id", "")
                try:
                    result = trash_restore_item(tid, None)
                    if result.get("status") == "conflict":
                        print("Original path exists: %s" % result.get("target"))
                        mode_key = read_line("  [k]eep both, [r]eplace, [s]kip, [b]ack: ")
                        if mode_key is None:
                            continue
                        mode_choice = mode_key.strip().lower()
                        mode = {"k": "keep-both", "keep": "keep-both", "keep-both": "keep-both",
                                "r": "replace", "replace": "replace", "s": "skip", "skip": "skip"}.get(mode_choice)
                        if not mode:
                            print("  Skipped conflict.")
                            continue
                        result = trash_restore_item(tid, mode)
                    if result.get("status") == "restored":
                        print("Restored to: %s" % result.get("restored_to"))
                    elif result.get("status") == "skipped":
                        print("Skipped: %s" % item.get("original_path", ""))
                except Exception as exc:
                    print("FAILED to restore %s: %s" % (item.get("original_path", ""), exc))
            continue
        if key.lower() == "e":
            items = trash_list()
            if not items:
                print("Trash Can is empty.")
                continue
            total_bytes = sum(int(i.get("size_bytes", 0)) for i in items)
            print("Emptying permanently deletes %d item(s) (%s)." % (len(items), format_size(total_bytes)))
            confirm = read_line("Type EMPTY to permanently delete all Trash Can items: ")
            if confirm != "EMPTY":
                print("Cancelled; nothing deleted.")
                continue
            report = trash_empty(confirm=True)
            print("Empty Trash Can: deleted=%d failed=%d remaining=%d" % (
                len(report.get("deleted", [])), len(report.get("failed", [])), report.get("remaining", 0)))
            for failure in report.get("failed", []):
                print("  FAILED to delete %s: %s" % (failure.get("original_path", ""), failure.get("error", "")))
            continue
        print("Unknown option: %s" % key)


def normal_menu_loop(store: FossilStore) -> None:
    while True:
        state = load_menu_state()
        if state.get("kind") == "trash":
            trash_menu_loop(store)
            if load_menu_state().get("kind") == "trash":
                return
            continue
        folder = state.get("selected_folder", "")
        drive = state.get("selected_drive", "?")
        available = " (unavailable)" if folder and not os.path.isdir(folder) else ""
        print("")
        print("=== Finder ===")
        print("Selected Drive/Folder: %s | %s%s" % (drive, folder, available))
        print("  1) Open Finder web page            (open)")
        print("  2) Check for changes / rescan      (scan)")
        print("  3) Find files by mask              (find)")
        print("  4) Show latest changes             (changes)")
        print("  5) Find duplicates (strict + fuzzy) (duplicates)")
        print("  6) Show status                     (status)")
        print("  7) Add a drive/folder              (add)")
        print("  8) Remove a drive/folder           (remove)")
        print("  9) Change selected drive/folder")
        print("  d) Run doctor                      (doctor)")
        print("  h) Show history                    (history)")
        print("  ?) Show all Finder commands        (--help)")
        print(" Esc) Exit")
        key = read_menu_key("Select 1-9, d, h, ?, or Esc: ")
        if key == "":
            continue
        if key in ("\x1b", "\x04", "q", "Q"):
            print("\nExiting.")
            return
        if key == "1":
            print("Finder web page/open is not implemented in this build yet.")
        elif key == "2":
            config = load_config(store)
            if not config.get("roots"):
                print("No folders indexed yet.")
                continue
            summary = scan_roots(store, config)
            print("Rescan complete: %d files in %d root(s), empty folders=%d, errors=%d." % (
                summary["files"], len(summary["roots"]), summary["empty_folders"], summary["errors"]))
            for entry in summary["roots"]:
                print("  %s: files=%s status=%s errors=%s" % (
                    entry.get("path", "?"), entry.get("files", 0), entry.get("status", "?"), entry.get("errors", 0)))
        elif key == "3":
            records, manifest = load_records(store)
            if not manifest.get("roots"):
                print("No folders indexed yet.")
                continue
            scope = state.get("selected_folder", "")
            all_roots = False
            if scope:
                _, manifest_now = load_records(store)
                if not indexed_scope_status(scope, manifest_now):
                    print("Selected Drive/Folder is not indexed: %s" % scope)
                    if not ask_yes_no("Search all indexed roots instead? [Y/n]", True):
                        continue
                    all_roots = True
            mask_text = read_line("File mask [e.g. *.pdf, report*.docx, *.jpg;*.png — Enter = *]: ")
            if mask_text is None:
                continue
            try:
                parse_mask_text(mask_text)
            except ValueError as exc:
                print("Invalid mask: %s" % exc)
                continue
            result = find_files(records, manifest, mask_text, scope=scope, all_roots=all_roots)
            if not result["scope_indexed"] and not all_roots:
                print("Selected Drive/Folder is not indexed; no search performed.")
                continue
            print("Masks: %s | scope: %s | matches: %d" % (
                "; ".join(result["masks"]), "all indexed roots" if all_roots else scope, len(result["matches"])))
            for rec in result["matches"][:500]:
                print("  [%s] %s | %s | %s | %s" % (
                    rec.get("drive", "?"), rec.get("source_path", ""), rec.get("name", ""),
                    format_size(rec.get("size_bytes", 0)), format_time_ns(rec.get("mtime_ns"))))
            if len(result["matches"]) > 500:
                print("  ... %d more matches." % (len(result["matches"]) - 500))
        elif key == "4":
            print("Change reports are not implemented in this build yet.")
        elif key == "5":
            interactive_duplicates(store)
        elif key == "6":
            show_status(store)
        elif key == "7":
            add_folder_flow(store)
        elif key == "8":
            remove_folder_flow(store)
        elif key == "9":
            change_location_flow()
        elif key.lower() in ("d", "0"):
            ok, checks = collect_checks("")
            print_checks("Finder doctor", checks)
            print("Finder doctor: %s" % ("OK" if ok else "FAIL"))
        elif key.lower() == "h":
            read_history(store)
        elif key == "?":
            print(help_text())
        else:
            print("Unknown option: %s" % key)


def command_menu(store: FossilStore) -> int:
    normal_menu_loop(store)
    return 0


# ---------------------------------------------------------------------------
# CLI commands
# ---------------------------------------------------------------------------
def print_help_text() -> str:
    lines = [
        version_text(),
        "",
        "Usage:",
        "  finder menu                         interactive menu (Esc exits)",
        "  finder --version",
        "  finder --help",
        "  finder doctor [--fossil PATH]",
        "  finder smoke-test [--fossil PATH]",
        "  finder drives [--json]",
        "  finder add <path>",
        "  finder remove <path-or-id>",
        "  finder scan",
        "  finder find --mask <patterns> [--scope PATH] [--all-roots] [--json]",
        "  finder duplicates [--json]",
        "  finder status",
        "  finder trash list [--json]",
        "  finder trash move <path> [--operation NAME] [--group ID]",
        "  finder trash restore <trash-id> [--on-conflict keep-both|replace|skip] [--json]",
        "  finder trash empty --confirm",
        "  finder history",
        "",
        "Implemented in this build: menu, drives, add, remove, scan, find, duplicates,",
        "trash list/move/restore/empty, status, history, doctor, smoke-test.",
        "Not implemented yet: open/serve web page, changes report.",
        "",
        "Environment:",
        "  FINDER_HOME     Finder data home (default per-user app-data location)",
        "  FINDER_FOSSIL   path to the Fossil executable",
        "  FINDER_PYTHON   optional Python path hint (launchers)",
    ]
    return "\n".join(lines)


# Keep the name expected by earlier smoke tests/launchers.
def help_text() -> str:
    return print_help_text()


def collect_checks(fossil_override: str = "") -> tuple:
    checks = []
    py_ok, py_detail = check_python()
    checks.append(("Python", py_ok, py_detail))
    mod_ok, mod_detail = check_stdlib_modules()
    checks.append(("Modules", mod_ok, mod_detail))
    fossil_ok, fossil_detail = check_fossil(fossil_override)
    checks.append(("Fossil", fossil_ok, fossil_detail))
    data_ok, data_detail = check_data_home()
    checks.append(("Data home", data_ok, data_detail))
    return all(item[1] for item in checks), checks


def print_checks(title: str, checks: list) -> None:
    print(title)
    for name, passed, detail in checks:
        print("  %-9s: %s (%s)" % (name, "OK" if passed else "FAIL", detail))


def parse_fossil_option(args: list) -> tuple:
    explicit = ""
    index = 0
    while index < len(args):
        value = args[index]
        if value == "--fossil":
            if index + 1 >= len(args):
                raise ValueError("--fossil requires a path")
            explicit = args[index + 1]
            index += 2
            continue
        if value.startswith("--fossil="):
            explicit = value.split("=", 1)[1]
            index += 1
            continue
        raise ValueError("unknown option for this command: %s" % value)
    return explicit, []


def command_doctor(args: list) -> int:
    explicit, _ = parse_fossil_option(args)
    ok, checks = collect_checks(explicit)
    print_checks("Finder doctor", checks)
    print("Finder doctor: %s" % ("OK" if ok else "FAIL"))
    return 0 if ok else 1


def command_smoke_test(args: list) -> int:
    explicit, _ = parse_fossil_option(args)
    ok, checks = collect_checks(explicit)
    print_checks("%s smoke test" % version_text(), checks)
    print("Finder entry point : OK (%s)" % pathlib.Path(__file__).resolve())
    print("Smoke test: %s" % ("PASS" if ok else "FAIL"))
    return 0 if ok else 1


def cmd_scan(store: FossilStore, args: list) -> int:
    config = load_config(store)
    if not config.get("roots"):
        print("No folders indexed yet.")
        return 1
    summary = scan_roots(store, config)
    print("Rescan complete: %d files in %d root(s), empty folders=%d, errors=%d." % (
        summary["files"], len(summary["roots"]), summary["empty_folders"], summary["errors"]))
    for entry in summary["roots"]:
        print("  %s: files=%s status=%s errors=%s" % (
            entry.get("path", "?"), entry.get("files", 0), entry.get("status", "?"), entry.get("errors", 0)))
    return 0


def cmd_add(store: FossilStore, args: list) -> int:
    if not args:
        raise FinderError("add requires a path")
    config = load_config(store)
    root = add_root(config, args[0])
    save_config(store, config)
    summary = scan_roots(store, config, only_root_id=root["id"])
    print("Added Drive/Folder: %s" % root["path"])
    entry = next((r for r in summary["roots"] if r["id"] == root["id"]), None)
    if entry:
        print("Indexed %d files, %d empty folders (errors=%d, status=%s)." % (
            entry.get("files", 0), entry.get("empty_folders", 0), entry.get("errors", 0), entry.get("status", "?")))
    return 0


def cmd_remove(store: FossilStore, args: list) -> int:
    if not args:
        raise FinderError("remove requires a path or root id")
    config = load_config(store)
    root = find_root(config, args[0])
    manifest = load_manifest(store)
    old_shards = []
    for entry in manifest.get("roots", []):
        if entry.get("id") == root["id"]:
            old_shards = entry.get("shards", [])
    remove_root(config, root["id"])
    save_config(store, config)
    manifest["roots"] = [r for r in manifest.get("roots", []) if r.get("id") != root["id"]]
    save_manifest(store, manifest)
    remove_uv_shards(store, old_shards)
    state = load_menu_state()
    if state.get("kind") == "folder" and path_under(state.get("selected_folder", ""), root["path"]):
        save_menu_state(default_menu_state())
    print("Removed Drive/Folder: %s (files untouched)." % root["path"])
    return 0


def cmd_find(store: FossilStore, args: list) -> int:
    mask = "*"
    scope = ""
    all_roots = False
    as_json = False
    index = 0
    while index < len(args):
        arg = args[index]
        if arg == "--mask":
            if index + 1 >= len(args):
                raise FinderError("--mask requires a value")
            mask = args[index + 1]
            index += 2
        elif arg.startswith("--mask="):
            mask = arg.split("=", 1)[1]
            index += 1
        elif arg == "--scope":
            if index + 1 >= len(args):
                raise FinderError("--scope requires a path")
            scope = args[index + 1]
            index += 2
        elif arg.startswith("--scope="):
            scope = arg.split("=", 1)[1]
            index += 1
        elif arg == "--all-roots":
            all_roots = True
            index += 1
        elif arg == "--json":
            as_json = True
            index += 1
        else:
            raise FinderError("unknown find option: %s" % arg)
    records, manifest = load_records(store)
    result = find_files(records, manifest, mask, scope=scope, all_roots=all_roots)
    if as_json:
        print(json.dumps(result, indent=2))
        return 0 if result["scope_indexed"] or all_roots else 3
    if not result["scope_indexed"] and not all_roots:
        print("Selected Drive/Folder is not indexed: %s" % scope)
        return 3
    print("Masks: %s | scope: %s | matches: %d" % (
        "; ".join(result["masks"]), "all indexed roots" if all_roots else (scope or "all"), len(result["matches"])))
    for rec in result["matches"]:
        print("%s | %s | %s | %s" % (
            rec.get("source_path", ""), format_size(rec.get("size_bytes", 0)),
            format_time_ns(rec.get("mtime_ns")), rec.get("name", "")))
    return 0


def cmd_duplicates(store: FossilStore, args: list) -> int:
    as_json = "--json" in args
    unknown = [a for a in args if a != "--json"]
    if unknown:
        raise FinderError("unknown duplicates option: %s" % unknown[0])
    records, manifest = load_records(store)
    report = find_duplicate_groups(records)
    if as_json:
        print(json.dumps(report, indent=2))
    else:
        print("Duplicate scan: %d indexed files, %d groups" % (report["indexed_files"], len(report["groups"])))
        if report["hash_missing"]:
            print("WARNING: %d file(s) have no stored hash and were ignored." % report["hash_missing"])
        for idx, group in enumerate(report["groups"]):
            print_duplicate_group(group, idx, len(report["groups"]))
    return 0


def cmd_status(store: FossilStore, args: list) -> int:
    show_status(store)
    return 0


def cmd_history(store: FossilStore, args: list) -> int:
    read_history(store)
    return 0


def cmd_drives(args: list) -> int:
    drives = enumerate_drives()
    if "--json" in args:
        print(json.dumps(drives, indent=2))
    else:
        print_drives(drives)
    return 0


def cmd_trash(store: FossilStore, args: list) -> int:
    if not args:
        raise FinderError("trash requires list, move, restore, or empty")
    sub = args[0]
    rest = args[1:]
    if sub == "list":
        items = trash_list()
        if "--json" in rest:
            print(json.dumps({"items": items}, indent=2))
        else:
            if not items:
                print("Trash Can is empty.")
            for idx, item in enumerate(items, 1):
                print("%s %d) %s" % (highlight_trash("[TRASH]"), idx, item.get("original_path", "")))
                print("   name=%s size=%s moved=%s available=%s" % (
                    item.get("name", "?"), format_size(item.get("size_bytes", 0)),
                    item.get("moved_at", "?"), item.get("available", False)))
        return 0
    if sub == "move":
        if not rest:
            raise FinderError("trash move requires a path")
        source = rest[0]
        operation = "manual"
        group_id = ""
        index = 1
        while index < len(rest):
            if rest[index] == "--operation" and index + 1 < len(rest):
                operation = rest[index + 1]
                index += 2
            elif rest[index] == "--group" and index + 1 < len(rest):
                group_id = rest[index + 1]
                index += 2
            else:
                raise FinderError("unknown trash move option: %s" % rest[index])
        item = trash_move_file(source, operation, group_id)
        print("Moved to Trash Can: %s (trash_id=%s)" % (item.get("original_path"), item.get("trash_id")))
        return 0
    if sub == "restore":
        if not rest:
            raise FinderError("trash restore requires a trash id")
        trash_id = rest[0]
        mode = None
        as_json = False
        index = 1
        while index < len(rest):
            if rest[index] == "--on-conflict" and index + 1 < len(rest):
                mode = rest[index + 1]
                index += 2
            elif rest[index].startswith("--on-conflict="):
                mode = rest[index].split("=", 1)[1]
                index += 1
            elif rest[index] == "--json":
                as_json = True
                index += 1
            else:
                raise FinderError("unknown trash restore option: %s" % rest[index])
        result = trash_restore_item(trash_id, mode)
        if as_json:
            print(json.dumps(result, indent=2))
        else:
            status = result.get("status")
            if status == "restored":
                print("Restored to: %s" % result.get("restored_to"))
            elif status == "conflict":
                print("CONFLICT: original path exists: %s (use --on-conflict keep-both|replace|skip)" % result.get("target"))
                return 4
            elif status == "skipped":
                print("Skipped: %s" % result.get("target"))
        return 0
    if sub == "empty":
        confirm = "--confirm" in rest
        as_json = "--json" in rest
        unknown = [a for a in rest if a not in ("--confirm", "--json")]
        if unknown:
            raise FinderError("unknown trash empty option: %s" % unknown[0])
        report = trash_empty(confirm=confirm)
        if as_json:
            print(json.dumps(report, indent=2))
        else:
            print("Empty Trash Can: deleted=%d failed=%d remaining=%d" % (
                len(report.get("deleted", [])), len(report.get("failed", [])), report.get("remaining", 0)))
            for failure in report.get("failed", []):
                print("  FAILED to delete %s: %s" % (failure.get("original_path", ""), failure.get("error", "")))
        return 0 if not report.get("failed") else 5
    raise FinderError("unknown trash subcommand: %s" % sub)


def main(argv=None) -> int:
    args = list(sys.argv[1:] if argv is None else argv)
    # allow global --home before the command
    while args and (args[0] == "--home" or args[0].startswith("--home=")):
        if args[0] == "--home":
            if len(args) < 2:
                print("ERROR: --home requires a path", file=sys.stderr)
                return 2
            os.environ["FINDER_HOME"] = args[1]
            args = args[2:]
        else:
            os.environ["FINDER_HOME"] = args[0].split("=", 1)[1]
            args = args[1:]
    if not args:
        return command_menu(FossilStore())
    command = args[0]
    rest = args[1:]
    if command in ("--version", "-V"):
        print(version_text())
        return 0
    if command in ("--help", "-h"):
        print(help_text())
        return 0
    if command == "--smoke-test":
        command = "smoke-test"
    store = FossilStore()
    try:
        if command == "doctor":
            return command_doctor(rest)
        if command == "smoke-test":
            return command_smoke_test(rest)
        if command == "menu":
            return command_menu(store)
        if command == "drives":
            return cmd_drives(rest)
        if command == "add":
            return cmd_add(store, rest)
        if command == "remove":
            return cmd_remove(store, rest)
        if command == "scan":
            return cmd_scan(store, rest)
        if command == "find":
            return cmd_find(store, rest)
        if command == "duplicates":
            return cmd_duplicates(store, rest)
        if command == "status":
            return cmd_status(store, rest)
        if command == "history":
            return cmd_history(store, rest)
        if command == "trash":
            return cmd_trash(store, rest)
        if command in PLANNED_COMMANDS:
            print("ERROR: Finder command '%s' is not implemented in this build yet." % command, file=sys.stderr)
            return 2
        print("ERROR: unknown Finder command or option: %s" % command, file=sys.stderr)
        print("Run 'finder --help' for usage.", file=sys.stderr)
        return 2
    except FinderError as exc:
        print("ERROR: %s" % exc, file=sys.stderr)
        return 1
    except ValueError as exc:
        print("ERROR: %s" % exc, file=sys.stderr)
        return 2


if __name__ == "__main__":
    sys.exit(main())
