#!/usr/bin/env python3
"""Finder smoke-test scaffold.

This is the initial finder.py entry point. It implements the read-only
--version, --help, doctor, and smoke-test checks so the installer and launcher
can verify that Finder is operational. Full indexing/search commands will be
added in later implementation phases.
"""
from __future__ import annotations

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


def script_dir() -> pathlib.Path:
    return pathlib.Path(__file__).resolve().parent


def version_text() -> str:
    return "Finder %s" % FINDER_VERSION


def help_text() -> str:
    lines = [
        version_text(),
        "",
        "Usage:",
        "  finder --version",
        "  finder --help",
        "  finder doctor [--fossil PATH]",
        "  finder smoke-test [--fossil PATH]",
        "",
        "Implemented in this smoke-test scaffold: --version, --help, doctor, smoke-test.",
        "Planned Finder commands (not implemented yet): %s." % ", ".join(PLANNED_COMMANDS),
        "",
        "Environment:",
        "  FINDER_FOSSIL   path to the Fossil executable",
        "  FINDER_HOME     Finder data home (not created by doctor/smoke-test)",
    ]
    return "\n".join(lines)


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
        sys.version_info[0],
        sys.version_info[1],
        sys.version_info[2],
        sys.executable,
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
        candidates.extend(
            [
                "/usr/local/bin/fossil",
                "/usr/bin/fossil",
                "/opt/homebrew/bin/fossil",
                "/opt/local/bin/fossil",
                "/opt/pkg/bin/fossil",
            ]
        )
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
            [path, "version"],
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True,
            timeout=15,
            check=False,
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
            old[0],
            old[1],
            MIN_FOSSIL[0],
            MIN_FOSSIL[1],
        )
    return False, "Fossil %d.%d+ not found" % MIN_FOSSIL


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
    ok = all(item[1] for item in checks)
    return ok, checks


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


def main(argv=None) -> int:
    args = list(sys.argv[1:] if argv is None else argv)
    if not args:
        print(help_text())
        return 0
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
    if command == "doctor":
        try:
            return command_doctor(rest)
        except ValueError as exc:
            print("ERROR: %s" % exc, file=sys.stderr)
            return 2
    if command == "smoke-test":
        try:
            return command_smoke_test(rest)
        except ValueError as exc:
            print("ERROR: %s" % exc, file=sys.stderr)
            return 2
    if command in PLANNED_COMMANDS:
        print(
            "ERROR: Finder command '%s' is not implemented in this smoke-test scaffold yet."
            % command,
            file=sys.stderr,
        )
        return 2
    print("ERROR: unknown Finder command or option: %s" % command, file=sys.stderr)
    print("Run 'finder --help' for usage.", file=sys.stderr)
    return 2


if __name__ == "__main__":
    sys.exit(main())
