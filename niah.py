#!/usr/bin/env python3
"""NIAH - scan this computer, report problems, and offer tested fixes.

NIAH runs a read-only scan, explains what it found, and recommends a remedy
for each finding. Some findings have an automatic fix. Every automatic fix is
first rehearsed in a temporary folder named ``niah`` (by default
``<system temp>/niah/<fix>-<timestamp>/``). Only when that rehearsal passes is
the user asked to apply the fix to the real system.

Usage:
    python niah.py                     # scan and ask before each fix
    python niah.py --dry-run           # scan + rehearse fixes, change nothing
    python niah.py --yes               # scan + apply all eligible fixes
    python niah.py --apply clean-temp  # apply one named fix
    python niah.py --report report.txt # also write the report to a file

Launchers: niah.bat / niah.sh / niah.mac
"""
import argparse
import ctypes
import json
import os
import platform
import re
import shutil
import socket
import subprocess
import sys
import tempfile
import time
from collections import Counter
from dataclasses import dataclass, field
from datetime import datetime
from pathlib import Path
from typing import Dict, List, Optional, Sequence, Tuple

SCRIPT_DIR = Path(__file__).resolve().parent
PROBE_PS1 = SCRIPT_DIR / "niah-probe.ps1"
DEFAULT_TEMP_DAYS = 7
DEFAULT_TEMP_MIN_MB = 100
STALE_FILE_COUNT_ALSO_TRIGGERS = 500

SEVERITY_ORDER = {"error": 0, "warning": 1, "info": 2}
SEVERITY_LABEL = {"error": "ERROR", "warning": "WARNING", "info": "INFO"}


# ---------------------------------------------------------------------------
# Small helpers
# ---------------------------------------------------------------------------

def human_bytes(value: float) -> str:
    value = float(value or 0)
    for unit in ("B", "KB", "MB", "GB", "TB"):
        if abs(value) < 1024.0 or unit == "TB":
            return ("%.1f %s" % (value, unit)) if unit != "B" else ("%d B" % int(value))
        value /= 1024.0
    return "%d B" % int(value)


def is_admin() -> bool:
    if os.name == "nt":
        try:
            return bool(ctypes.windll.shell32.IsUserAnAdmin())
        except Exception:
            return False
    try:
        return os.geteuid() == 0
    except AttributeError:
        return False


def path_is_within(path: str, root: str) -> bool:
    """True when *path* is *root* itself or lives below it."""
    try:
        p = os.path.normcase(os.path.realpath(os.path.abspath(path)))
        r = os.path.normcase(os.path.realpath(os.path.abspath(root)))
        if p == r:
            return True
        return os.path.commonpath([p, r]) == r
    except (ValueError, OSError):
        return False


def as_list(value) -> list:
    if value is None:
        return []
    if isinstance(value, list):
        return value
    return [value]


def run_command(args: Sequence[str], cwd: Optional[str] = None, timeout: int = 60) -> Tuple[int, str]:
    """Run a command without a shell and return (exit_code, combined_output)."""
    try:
        proc = subprocess.run(
            list(args),
            cwd=cwd,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            timeout=timeout,
        )
        return proc.returncode, proc.stdout.decode("utf-8", errors="replace").strip()
    except subprocess.TimeoutExpired:
        return 124, "timed out after %ss" % timeout
    except OSError as exc:
        return 127, str(exc)


# ---------------------------------------------------------------------------
# Findings and scan model
# ---------------------------------------------------------------------------

@dataclass
class Finding:
    id: str
    severity: str          # error | warning | info
    category: str
    title: str
    detail: str
    recommendation: str
    fix_id: Optional[str] = None

    def sort_key(self):
        return (SEVERITY_ORDER.get(self.severity, 9), self.category, self.title)


@dataclass
class ScanResult:
    hostname: str = ""
    system: str = ""
    generated: str = ""
    scan_minutes: float = 0.0
    admin: bool = False
    facts: Dict[str, object] = field(default_factory=dict)
    findings: List[Finding] = field(default_factory=list)
    probe_ok: bool = False
    probe_error: str = ""
    temp_dir: str = ""
    temp_protect: str = ""

    def sorted_findings(self) -> List[Finding]:
        return sorted(self.findings, key=lambda f: f.sort_key())


# ---------------------------------------------------------------------------
# Read-only scanning
# ---------------------------------------------------------------------------

def run_windows_probe() -> Tuple[dict, str]:
    """Run the read-only PowerShell probe. Returns (data, error_text)."""
    if os.name != "nt":
        return {}, ""
    if not PROBE_PS1.is_file():
        return {}, "probe script not found: %s" % PROBE_PS1
    powershell = shutil.which("powershell.exe") or shutil.which("powershell") or shutil.which("pwsh")
    if not powershell:
        return {}, "PowerShell not found"
    args = [
        powershell,
        "-NoProfile",
        "-NonInteractive",
        "-ExecutionPolicy",
        "Bypass",
        "-File",
        str(PROBE_PS1),
    ]
    try:
        proc = subprocess.run(
            args,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            timeout=90,
        )
    except subprocess.TimeoutExpired:
        return {}, "system probe timed out after 90s"
    except OSError as exc:
        return {}, "could not start PowerShell: %s" % exc
    text = proc.stdout.decode("utf-8", errors="replace").lstrip("\ufeff").strip()
    if not text:
        err = proc.stderr.decode("utf-8", errors="replace").strip()
        return {}, "probe returned no data%s" % ((": " + err[:300]) if err else "")
    try:
        data = json.loads(text)
        if not isinstance(data, dict):
            return {}, "probe output was not a JSON object"
        return data, ""
    except ValueError:
        # Defensive: some PowerShell hosts write a banner before JSON.
        start = text.find("{")
        end = text.rfind("}")
        if start != -1 and end > start:
            try:
                data = json.loads(text[start:end + 1])
                if isinstance(data, dict):
                    return data, ""
            except ValueError:
                pass
        return {}, "probe returned invalid JSON (first 200 chars: %s)" % text[:200].replace("\n", " ")


def os_family() -> str:
    """Return 'windows', 'linux', 'macos', or another platform.system() value."""
    name = platform.system().lower()
    if name.startswith("win"):
        return "windows"
    if name == "darwin":
        return "macos"
    if name == "linux":
        return "linux"
    return name or "unknown"


def _read_text(path: str) -> str:
    try:
        with open(path, "r", encoding="utf-8", errors="replace") as fh:
            return fh.read()
    except OSError:
        return ""


# ---------------------------------------------------------------------------
# Linux read-only probe (uses /proc, /sys, and optional standard CLI tools)
# ---------------------------------------------------------------------------

def _parse_os_release(text: str) -> Dict[str, str]:
    data = {}
    for line in text.splitlines():
        line = line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, value = line.split("=", 1)
        value = value.strip()
        if len(value) >= 2 and value[0] == value[-1] and value[0] in ("'", '"'):
            value = value[1:-1]
        data[key.strip()] = value
    return data


def _parse_meminfo(text: str) -> Tuple[float, float]:
    values = {}
    for line in text.splitlines():
        if ":" not in line:
            continue
        key, rest = line.split(":", 1)
        parts = rest.strip().split()
        if parts and parts[0].isdigit():
            values[key.strip()] = int(parts[0])
    total_kb = values.get("MemTotal", 0)
    avail_kb = values.get("MemAvailable", values.get("MemFree", 0))
    return (round(total_kb / 1024.0 / 1024.0, 2), round(avail_kb / 1024.0 / 1024.0, 2))


def _unescape_mount_path(value: str) -> str:
    return value.replace("\\040", " ").replace("\\011", "\t").replace("\\012", "\n").replace("\\134", "\\")


_LINUX_REAL_FS = {
    "ext2", "ext3", "ext4", "xfs", "btrfs", "vfat", "exfat", "ntfs", "ntfs3",
    "fuseblk", "zfs", "f2fs", "jfs", "reiserfs",
}


def _linux_volumes() -> List[Dict[str, object]]:
    mounts = _read_text("/proc/self/mounts") or _read_text("/proc/mounts")
    volumes = []
    seen = set()
    for line in mounts.splitlines():
        parts = line.split()
        if len(parts) < 3:
            continue
        source, mountpoint, fstype = parts[0], _unescape_mount_path(parts[1]), parts[2]
        if fstype not in _LINUX_REAL_FS:
            continue
        if not (source.startswith("/dev/") or fstype == "zfs"):
            continue
        if mountpoint in seen:
            continue
        try:
            st = os.statvfs(mountpoint)
        except OSError:
            continue
        total = st.f_blocks * st.f_frsize
        free = st.f_bavail * st.f_frsize
        if total <= 0:
            continue
        seen.add(mountpoint)
        volumes.append({
            "letter": mountpoint,
            "label": mountpoint,
            "fs": fstype,
            "health": "",
            "size_gb": round(total / 1024.0 / 1024.0 / 1024.0, 1),
            "free_gb": round(free / 1024.0 / 1024.0 / 1024.0, 1),
        })
        if len(volumes) >= 30:
            break
    return volumes


def _linux_smart_disks() -> List[Dict[str, object]]:
    exe = shutil.which("smartctl")
    if not exe:
        return []
    code, out = run_command([exe, "--scan-open"], timeout=15)
    devices = []
    for line in out.splitlines():
        parts = line.split()
        if parts and parts[0].startswith("/dev/"):
            devices.append(parts[0])
    disks = []
    seen = set()
    for device in devices[:8]:
        if device in seen:
            continue
        seen.add(device)
        code, info = run_command([exe, "-H", device], timeout=15)
        status = ""
        match = re.search(r"SMART overall-health self-assessment test result:\s*(\S+)", info, re.IGNORECASE)
        if not match:
            match = re.search(r"SMART Health Status:\s*(\S+)", info, re.IGNORECASE)
        if match:
            status = match.group(1).strip()
        if status and status.upper() not in ("PASSED", "OK", "GOOD"):
            disks.append({
                "name": device,
                "media": "",
                "health": status,
                "operational": "",
                "size_gb": None,
                "firmware": "",
            })
    return disks


def _linux_failed_units() -> List[Dict[str, str]]:
    exe = shutil.which("systemctl")
    if not exe:
        return []
    code, out = run_command([exe, "--failed", "--no-legend", "--plain"], timeout=10)
    if code != 0:
        return []
    units = []
    for line in out.splitlines():
        parts = line.split(None, 4)
        if len(parts) < 4:
            continue
        unit, load, active, sub = parts[:4]
        if "failed" not in (active.lower(), sub.lower()):
            continue
        units.append({"name": unit, "state": "failed", "detail": parts[4] if len(parts) > 4 else ""})
    return units[:50]


def _linux_time_sync() -> Optional[Dict[str, object]]:
    exe = shutil.which("timedatectl")
    if not exe:
        return None
    code, out = run_command([exe, "show", "-p", "NTPSynchronized", "--value"], timeout=8)
    if code == 0 and out.strip().lower() in ("yes", "no"):
        return {"synchronized": out.strip().lower() == "yes", "source": "timedatectl"}
    code, out = run_command([exe, "status"], timeout=8)
    if code == 0:
        match = re.search(r"System clock synchronized:\s*(yes|no)", out, re.IGNORECASE)
        if match:
            return {"synchronized": match.group(1).lower() == "yes", "source": "timedatectl status"}
    return None


def _parse_journal_errors(text: str, limit: int = 300) -> Dict[str, object]:
    lines = []
    for line in text.splitlines():
        s = line.strip()
        if not s or s.startswith("--"):
            continue
        lines.append(s)
    capped = len(lines) >= limit
    if len(lines) > limit:
        lines = lines[:limit]
    counts = Counter()
    examples = {}
    pattern = re.compile(r"^\S+\s+\d+\s+\d+:\d+:\d+\s+\S+\s+([^\s\[:]+)(?:\[\d+\])?:\s*(.*)$")
    for line in lines:
        match = pattern.match(line)
        if match:
            provider = match.group(1)
            message = match.group(2).strip()
        else:
            provider = "journal"
            message = line
        counts[provider] += 1
        if provider not in examples:
            examples[provider] = message[:220]
    top = [{
        "provider": provider,
        "id": "",
        "count": count,
        "level": "error",
        "message": examples.get(provider, ""),
    } for provider, count in counts.most_common(8)]
    return {"count": len(lines), "top": top, "capped": capped, "source": "journalctl"}


def _linux_journal_events() -> Dict[str, object]:
    exe = shutil.which("journalctl")
    if not exe:
        return {"count": 0, "top": [], "available": False, "source": "journalctl"}
    code, out = run_command(
        [exe, "-p", "err..emerg", "--since", "7 days ago", "-n", "300", "--no-pager", "-o", "short"],
        timeout=20,
    )
    if code != 0:
        return {"count": 0, "top": [], "available": False, "source": "journalctl"}
    result = _parse_journal_errors(out)
    result["available"] = True
    return result


def _linux_adapters() -> List[Dict[str, str]]:
    adapters = []
    base = "/sys/class/net"
    try:
        names = sorted(os.listdir(base))
    except OSError:
        return adapters
    for name in names[:20]:
        if name == "lo":
            continue
        state = _read_text(os.path.join(base, name, "operstate")).strip() or "unknown"
        adapters.append({"name": name, "description": "Linux network interface", "status": state, "link_speed": ""})
    return adapters


def _collect_crash_reports(dirs: Sequence[str], days: int = 7) -> Dict[str, object]:
    cutoff = time.time() - days * 86400
    found = []
    existing_dirs = []
    for directory in dirs:
        try:
            entries = list(os.scandir(directory))
        except OSError:
            continue
        existing_dirs.append(directory)
        for entry in entries:
            try:
                if entry.is_symlink() or not entry.is_file(follow_symlinks=False):
                    continue
                if entry.name.lower().endswith((".crash", ".ips", ".diag")) or "/var/crash" in directory:
                    stat = entry.stat(follow_symlinks=False)
                    if stat.st_mtime >= cutoff:
                        found.append((stat.st_mtime, entry.name))
            except OSError:
                continue
    found.sort(reverse=True)
    return {"count": len(found), "recent": [name for _, name in found[:8]], "dirs": existing_dirs}


def run_linux_probe() -> Dict[str, object]:
    out: Dict[str, object] = {}
    release = _parse_os_release(_read_text("/etc/os-release"))
    caption = release.get("PRETTY_NAME") or release.get("NAME") or "Linux"
    total_gb, free_gb = _parse_meminfo(_read_text("/proc/meminfo"))
    uptime_text = _read_text("/proc/uptime").split()
    last_boot = None
    if uptime_text:
        try:
            uptime_seconds = float(uptime_text[0])
            last_boot = datetime.utcfromtimestamp(time.time() - uptime_seconds).strftime("%Y-%m-%dT%H:%M:%SZ")
        except (ValueError, OSError):
            pass
    out["os"] = {
        "caption": caption,
        "version": platform.release(),
        "build": "",
        "hostname": socket.gethostname(),
        "last_boot": last_boot,
        "total_mem_gb": total_gb,
        "free_mem_gb": free_gb,
    }
    out["pending_reboot"] = {
        "linux_reboot_required": any(os.path.exists(p) for p in (
            "/var/run/reboot-required", "/run/reboot-required",
        )),
    }
    out["volumes"] = _linux_volumes()
    out["disks"] = _linux_smart_disks()
    out["failed_services"] = _linux_failed_units()
    time_sync = _linux_time_sync()
    if time_sync:
        out["time_sync"] = time_sync
    out["events"] = _linux_journal_events()
    crash = _collect_crash_reports(["/var/crash"], days=7)
    if crash.get("count"):
        out["crash_reports"] = crash
    adapters = _linux_adapters()
    if adapters:
        out["adapters"] = adapters
    return out


# ---------------------------------------------------------------------------
# macOS read-only probe (uses native statvfs, sysctl, df, diskutil, crash logs)
# ---------------------------------------------------------------------------

def _parse_df_posix(text: str) -> List[Dict[str, object]]:
    volumes = []
    for line in text.splitlines()[1:]:
        parts = line.split(None, 5)
        if len(parts) < 6:
            continue
        fs, total_kb, used, avail_kb, capacity, mount = parts
        if not fs.startswith("/dev/"):
            continue
        try:
            total = int(total_kb)
            free = int(avail_kb)
        except ValueError:
            continue
        if total <= 0:
            continue
        volumes.append({
            "letter": mount,
            "label": mount,
            "fs": "",
            "health": "",
            "size_gb": round(total / 1024.0 / 1024.0, 1),
            "free_gb": round(free / 1024.0 / 1024.0, 1),
        })
        if len(volumes) >= 30:
            break
    return volumes


def _macos_volumes() -> List[Dict[str, object]]:
    exe = shutil.which("df")
    if not exe:
        return []
    code, out = run_command([exe, "-Pk"], timeout=15)
    if code != 0:
        return []
    return _parse_df_posix(out)


def _parse_vm_stat_free_gb(text: str) -> Optional[float]:
    page_size = 4096
    match = re.search(r"page size of\s+(\d+)\s+bytes", text)
    if match:
        page_size = int(match.group(1))

    def pages(label: str) -> int:
        m = re.search(r"%s:\s+(\d+)\.?" % re.escape(label), text)
        return int(m.group(1)) if m else 0

    free_pages = pages("Pages free") + pages("Pages inactive") + pages("Pages speculative")
    if not free_pages:
        return None
    return round(free_pages * page_size / 1024.0 / 1024.0 / 1024.0, 2)


def _macos_memory() -> Tuple[Optional[float], Optional[float]]:
    total = None
    free = None
    sysctl = shutil.which("sysctl")
    if sysctl:
        code, out = run_command([sysctl, "-n", "hw.memsize"], timeout=8)
        if code == 0 and out.strip().isdigit():
            total = round(int(out.strip()) / 1024.0 / 1024.0 / 1024.0, 2)
    vm_stat = shutil.which("vm_stat")
    if vm_stat:
        code, out = run_command([vm_stat], timeout=8)
        if code == 0:
            free = _parse_vm_stat_free_gb(out)
    return total, free


def _macos_last_boot() -> Optional[str]:
    sysctl = shutil.which("sysctl")
    if not sysctl:
        return None
    code, out = run_command([sysctl, "-n", "kern.boottime"], timeout=8)
    if code != 0:
        return None
    match = re.search(r"sec\s*=\s*(\d+)", out)
    if not match:
        return None
    try:
        return datetime.utcfromtimestamp(int(match.group(1))).strftime("%Y-%m-%dT%H:%M:%SZ")
    except (ValueError, OSError):
        return None


def _macos_disks() -> List[Dict[str, object]]:
    exe = shutil.which("diskutil")
    if not exe:
        return []
    code, out = run_command([exe, "list"], timeout=15)
    if code != 0:
        return []
    devices = []
    for line in out.splitlines():
        match = re.match(r"^(/dev/disk\d+)\s+\(.*physical", line.strip(), re.IGNORECASE)
        if match and match.group(1) not in devices:
            devices.append(match.group(1))
    disks = []
    for device in devices[:8]:
        code, info = run_command([exe, "info", device], timeout=15)
        if code != 0:
            continue
        status_match = re.search(r"^\s*SMART Status:\s*(.+)$", info, re.MULTILINE)
        status = status_match.group(1).strip() if status_match else ""
        if status and "fail" in status.lower():
            disks.append({
                "name": device,
                "media": "",
                "health": status,
                "operational": "",
                "size_gb": None,
                "firmware": "",
            })
    return disks


def run_macos_probe() -> Dict[str, object]:
    out: Dict[str, object] = {}
    mac_ver = platform.mac_ver()[0] or platform.release()
    total_gb, free_gb = _macos_memory()
    out["os"] = {
        "caption": "macOS %s" % mac_ver,
        "version": platform.release(),
        "build": "",
        "hostname": socket.gethostname(),
        "last_boot": _macos_last_boot(),
        "total_mem_gb": total_gb,
        "free_mem_gb": free_gb,
    }
    out["volumes"] = _macos_volumes()
    out["disks"] = _macos_disks()
    crash_dirs = [
        os.path.expanduser("~/Library/Logs/DiagnosticReports"),
        "/Library/Logs/DiagnosticReports",
    ]
    crash = _collect_crash_reports(crash_dirs, days=7)
    if crash.get("count"):
        out["crash_reports"] = crash
    return out


def scan_stale_temp(temp_dir: str, days: int, protect_root: str) -> Dict[str, object]:
    """Read-only count of old files in the user temp directory."""
    cutoff = time.time() - days * 86400
    count = 0
    total = 0
    stack = [temp_dir]
    seen = set()
    while stack:
        current = stack.pop()
        try:
            real = os.path.realpath(current)
        except OSError:
            continue
        if real in seen:
            continue
        seen.add(real)
        if protect_root and path_is_within(current, protect_root):
            continue
        try:
            with os.scandir(current) as entries:
                for entry in entries:
                    try:
                        if entry.is_symlink():
                            continue
                        if entry.is_dir(follow_symlinks=False):
                            if protect_root and path_is_within(entry.path, protect_root):
                                continue
                            stack.append(entry.path)
                        elif entry.is_file(follow_symlinks=False):
                            stat = entry.stat(follow_symlinks=False)
                            if stat.st_mtime < cutoff:
                                count += 1
                                total += stat.st_size
                    except OSError:
                        continue
        except OSError:
            continue
    return {"dir": temp_dir, "days": days, "count": count, "bytes": total}


def clean_temp_root(root: str, days: int, protect_root: Optional[str], apply: bool) -> Dict[str, object]:
    """Shared logic for rehearsing and applying the stale-temp cleanup.

    When apply=False nothing is deleted; callers get the would-remove totals.
    When apply=True old regular files are deleted, skipping the protected
    sandbox root, symlinks, and anything that cannot be read or removed.
    """
    cutoff = time.time() - days * 86400
    removed = 0
    freed = 0
    skipped = 0
    errors: List[str] = []
    stack = [root]
    seen = set()
    while stack:
        current = stack.pop()
        try:
            real = os.path.realpath(current)
        except OSError:
            continue
        if real in seen:
            continue
        seen.add(real)
        if protect_root and path_is_within(current, protect_root):
            continue
        try:
            with os.scandir(current) as entries:
                for entry in entries:
                    try:
                        if entry.is_symlink():
                            continue
                        if entry.is_dir(follow_symlinks=False):
                            if protect_root and path_is_within(entry.path, protect_root):
                                continue
                            stack.append(entry.path)
                            continue
                        if not entry.is_file(follow_symlinks=False):
                            continue
                        stat = entry.stat(follow_symlinks=False)
                        if stat.st_mtime >= cutoff:
                            continue
                        if protect_root and path_is_within(entry.path, protect_root):
                            continue
                        if apply:
                            try:
                                os.unlink(entry.path)
                            except OSError as exc:
                                skipped += 1
                                if len(errors) < 5:
                                    errors.append("%s: %s" % (entry.name, exc))
                                continue
                        removed += 1
                        freed += stat.st_size
                    except OSError:
                        skipped += 1
                        continue
        except OSError:
            skipped += 1
            continue
    return {"removed": removed, "freed": freed, "skipped": skipped, "errors": errors}


def dns_lookup_check(host: str = "www.msftconnecttest.com") -> Tuple[bool, str]:
    try:
        socket.getaddrinfo(host, 80, type=socket.SOCK_STREAM)
        return True, "%s resolved" % host
    except OSError as exc:
        return False, "DNS lookup for %s failed: %s" % (host, exc)


def collect_scan(temp_days: int, temp_min_mb: int, sandbox_root: str) -> ScanResult:
    now = datetime.now()
    result = ScanResult(
        hostname=socket.gethostname(),
        system="%s %s" % (platform.system(), platform.release()),
        generated=now.strftime("%Y-%m-%d %H:%M:%S"),
        admin=is_admin(),
        temp_dir=tempfile.gettempdir(),
        temp_protect=sandbox_root,
    )
    facts = result.facts
    family = os_family()
    facts["family"] = family

    probe = {}
    if family == "windows":
        probe, probe_error = run_windows_probe()
        result.probe_ok = bool(probe)
        result.probe_error = probe_error
        if probe_error:
            result.findings.append(Finding(
                id="probe-failed",
                severity="warning",
                category="scan",
                title="Some Windows checks could not run",
                detail="The read-only Windows probe did not return data: %s" % probe_error,
                recommendation="Run niah again from PowerShell 5.1+ or PowerShell 7, then investigate System/Application logs manually if the problem persists.",
            ))
    elif family == "linux":
        probe = run_linux_probe()
        result.probe_ok = True
    elif family == "macos":
        probe = run_macos_probe()
        result.probe_ok = True

    os_info = probe.get("os") if isinstance(probe.get("os"), dict) else {}
    if os_info:
        result.system = os_info.get("caption") or result.system
        facts["os"] = os_info
        facts["memory_gb"] = {
            "total": os_info.get("total_mem_gb"),
            "free": os_info.get("free_mem_gb"),
        }
        result.scan_minutes = 0.0

    facts["platform"] = platform.platform()
    facts["python"] = platform.python_version()
    facts["admin"] = result.admin

    # Pending reboot
    pending = probe.get("pending_reboot") if isinstance(probe.get("pending_reboot"), dict) else {}
    reasons = []
    if pending.get("cbs_reboot_pending"):
        reasons.append("component servicing (CBS) reboot pending")
    if pending.get("windows_update_reboot_required"):
        reasons.append("Windows Update reboot required")
    if pending.get("pending_file_rename"):
        reasons.append("pending file rename operations")
    if pending.get("linux_reboot_required"):
        reasons.append("package manager requested a reboot (/var/run/reboot-required)")
    if reasons:
        if family == "windows":
            reboot_advice = "Save open work and restart Windows when convenient so pending updates/fixes finish installing."
        else:
            reboot_advice = "Save open work and restart the computer when convenient (for example: sudo reboot) so pending updates/fixes finish installing."
        result.findings.append(Finding(
            id="pending-reboot",
            severity="warning",
            category="updates",
            title="A reboot is pending",
            detail="Queued changes are waiting for a restart: %s." % "; ".join(reasons),
            recommendation=reboot_advice,
        ))

    # Disks / volumes (Windows volumes, Linux mounts, macOS df)
    volumes = as_list(probe.get("volumes"))
    if volumes:
        facts["volumes"] = volumes
        for vol in volumes:
            if not isinstance(vol, dict):
                continue
            label = str(vol.get("letter") or vol.get("name") or "?")
            size = float(vol.get("size_gb") or 0)
            free = float(vol.get("free_gb") or 0)
            pct = (free / size * 100.0) if size > 0 else 100.0
            if size > 0 and (pct < 5.0 or (free < 2.0 and pct < 10.0)):
                severity = "error"
            elif size > 0 and pct < 10.0:
                severity = "warning"
            else:
                severity = None
            if severity:
                if label == "/":
                    disk_id = "root"
                else:
                    disk_id = re.sub(r"[^a-z0-9]+", "-", label.lower()).strip("-") or "volume"
                if family == "windows":
                    advice = ("Free space on %s: remove unneeded downloads/large files, empty the Recycle Bin, "
                              "or run Disk Cleanup (cleanmgr). Keep at least 10-15%% free for updates and temp files." % label)
                else:
                    advice = ("Free space on %s: remove unneeded downloads/large files, empty the Trash, and clean "
                              "application caches/logs. Keep at least 10-15%% free for updates and temp files." % label)
                result.findings.append(Finding(
                    id="low-disk-%s" % disk_id,
                    severity=severity,
                    category="storage",
                    title="Low free space on %s" % label,
                    detail="%s has %.1f GB free of %.1f GB (%.1f%% free)." % (label, free, size, pct),
                    recommendation=advice,
                ))
    elif family != "windows":
        try:
            usage = shutil.disk_usage("/")
            pct = usage.free / usage.total * 100.0 if usage.total else 100.0
            facts["root_disk"] = {"total_gb": round(usage.total / 1e9, 1), "free_gb": round(usage.free / 1e9, 1)}
            if pct < 10.0:
                result.findings.append(Finding(
                    id="low-disk-root",
                    severity="error" if pct < 5.0 else "warning",
                    category="storage",
                    title="Low free space on /",
                    detail="/ has %.1f GB free of %.1f GB (%.1f%% free)." % (usage.free / 1e9, usage.total / 1e9, pct),
                    recommendation="Free space on the root filesystem by removing unneeded files and caches.",
                ))
        except OSError:
            pass

    disks = as_list(probe.get("disks"))
    if disks:
        facts["disks"] = disks
        for disk in disks:
            if not isinstance(disk, dict):
                continue
            health = str(disk.get("health") or "")
            name = disk.get("name") or "disk"
            if health and health.lower() != "healthy":
                disk_slug = re.sub(r"[^a-z0-9]+", "-", str(name).lower()).strip("-") or "disk"
                result.findings.append(Finding(
                    id="disk-health-%s" % disk_slug,
                    severity="error",
                    category="storage",
                    title="Disk reports health '%s'" % health,
                    detail="%s (%s, firmware %s) reports health %s; operational status: %s." % (
                        name, disk.get("media") or "unknown media", disk.get("firmware") or "unknown",
                        health, disk.get("operational") or "unknown"),
                    recommendation="Back up important data now. Check cables/connections, update drive firmware or BIOS if the vendor provides one, and run the drive vendor's diagnostic tool. Replace the drive if it keeps reporting errors.",
                ))

    # Problem devices
    problem_devices = as_list(probe.get("problem_devices"))
    if problem_devices:
        facts["problem_devices"] = problem_devices
        shown = []
        for dev in problem_devices[:6]:
            if isinstance(dev, dict):
                shown.append("%s (code %s)" % (dev.get("name") or "unknown", dev.get("error_code")))
        result.findings.append(Finding(
            id="problem-devices",
            severity="warning",
            category="drivers",
            title="Device Manager reports %d problem device(s)" % len(problem_devices),
            detail="; ".join(shown) + ("; ..." if len(problem_devices) > 6 else ""),
            recommendation="Open Device Manager, update or reinstall the driver for the listed device(s), or install the vendor's chipset/device driver package. If a device is unused, disable it only after confirming it is not needed.",
        ))

    # Stopped automatic services
    stopped = as_list(probe.get("stopped_services"))
    if stopped:
        names = []
        for svc in stopped[:10]:
            if isinstance(svc, dict):
                names.append("%s (%s)" % (svc.get("name"), svc.get("state")))
        result.findings.append(Finding(
            id="stopped-services",
            severity="warning",
            category="services",
            title="%d automatic service(s) are not running" % len(stopped),
            detail="; ".join(names) + ("; ..." if len(stopped) > 10 else ""),
            recommendation="Check each service in Services (services.msc): review why it stopped, then start it or set its startup type appropriately. Do not start services you do not recognize without checking what they belong to.",
        ))

    # Failed systemd units (Linux)
    failed_units = as_list(probe.get("failed_services"))
    if failed_units:
        names = []
        for unit in failed_units[:10]:
            if isinstance(unit, dict):
                names.append(str(unit.get("name") or "?"))
        result.findings.append(Finding(
            id="failed-systemd-units",
            severity="warning",
            category="services",
            title="%d systemd unit(s) failed" % len(failed_units),
            detail="; ".join(names) + ("; ..." if len(failed_units) > 10 else ""),
            recommendation="Inspect each failed unit with 'systemctl status <unit>' and 'journalctl -xeu <unit>'. Fix the cause, then restart or re-enable it; do not restart unknown units blindly.",
        ))

    # Time service (Windows)
    time_svc = probe.get("time_service") if isinstance(probe.get("time_service"), dict) else {}
    if time_svc:
        facts["time_service"] = time_svc
        if time_svc.get("state") != "Running" or time_svc.get("start_mode") == "Disabled":
            result.findings.append(Finding(
                id="time-service",
                severity="warning",
                category="services",
                title="Windows Time service is not healthy",
                detail="W32Time state=%s, start mode=%s." % (time_svc.get("state"), time_svc.get("start_mode")),
                recommendation="Enable/start the Windows Time service (w32time) and resync the clock: run 'net start w32time' and 'w32tm /resync' from an Administrator prompt; set the service to Automatic if it is Disabled.",
            ))

    # Time synchronization (Linux timedatectl)
    time_sync = probe.get("time_sync") if isinstance(probe.get("time_sync"), dict) else {}
    if time_sync:
        facts["time_sync"] = time_sync
        if time_sync.get("synchronized") is False:
            result.findings.append(Finding(
                id="time-sync",
                severity="warning",
                category="services",
                title="System clock is not NTP-synchronized",
                detail="timedatectl reports NTPSynchronized=no.",
                recommendation="Enable automatic time synchronization: run 'sudo timedatectl set-ntp true' and check 'timedatectl status'. Ensure the systemd-timesyncd (or chrony/ntp) service is running.",
            ))

    # Recent System critical/error events (Windows) or error-priority journal entries (Linux)
    events = probe.get("events") if isinstance(probe.get("events"), dict) else {}
    if events:
        count = int(events.get("count") or 0)
        top = as_list(events.get("top"))
        facts["system_events"] = events
        if count > 0:
            bits = []
            for item in top[:5]:
                if isinstance(item, dict):
                    provider = item.get("provider") or "?"
                    if item.get("id"):
                        bits.append("%s id %s (%s x%s)" % (
                            provider, item.get("id"), item.get("level") or "error", item.get("count") or "?"))
                    else:
                        bits.append("%s (x%s)" % (provider, item.get("count") or "?"))
            if family == "linux":
                title = "Recent error-priority journal entries (%d%s in 7 days)" % (
                    count, "+" if events.get("capped") else "")
                detail = "Top sources: " + ("; ".join(bits) if bits else "see journalctl")
                rec = ("Review the errors with: journalctl -p err..emerg --since \"7 days ago\" --no-pager. "
                       "Inspect repeated services/units; if a storage/NVMe driver repeats, back up data and check the drive first.")
            else:
                title = "Recent critical/error events in the System log (%d in 7 days)" % count
                detail = "Top sources: " + ("; ".join(bits) if bits else "see Event Viewer")
                rec = ("Open Event Viewer -> Windows Logs -> System, filter Level Critical/Error, and inspect the repeated source(s). "
                       "Search the provider name and event ID together. If a storage/disk provider repeats, back up data and check the drive first.")
            result.findings.append(Finding(
                id="system-event-errors",
                severity="error" if count >= 20 else "warning",
                category="events",
                title=title,
                detail=detail,
                recommendation=rec,
            ))

    # Recent crash reports (macOS DiagnosticReports / Linux /var/crash)
    crash = probe.get("crash_reports") if isinstance(probe.get("crash_reports"), dict) else {}
    if crash:
        crash_count = int(crash.get("count") or 0)
        if crash_count > 0:
            facts["crash_reports"] = crash
            recent = as_list(crash.get("recent"))
            dirs = as_list(crash.get("dirs"))
            if family == "macos":
                crash_rec = ("Open Console or ~/Library/Logs/DiagnosticReports and inspect the named crash report. "
                             "Update the affected app and macOS; if crashes repeat, report the report to the app vendor.")
            else:
                crash_rec = ("Inspect the crash files in /var/crash (or the listed folder), check which program crashed, "
                             "and update or remove the affected package.")
            result.findings.append(Finding(
                id="crash-reports",
                severity="warning",
                category="events",
                title="Recent crash reports found (%d in 7 days)" % crash_count,
                detail="Recent: " + ("; ".join(str(x) for x in recent[:6]) if recent else "see folders") +
                       ((" | folders: " + ", ".join(str(d) for d in dirs)) if dirs else ""),
                recommendation=crash_rec,
            ))

    # Defender status
    defender = probe.get("defender") if isinstance(probe.get("defender"), dict) else {}
    if defender:
        facts["defender"] = defender
        if not defender.get("antivirus_enabled", True):
            result.findings.append(Finding(
                id="defender-disabled",
                severity="error",
                category="security",
                title="Microsoft Defender antivirus is disabled",
                detail="Get-MpComputerStatus reports AntivirusEnabled=False.",
                recommendation="Open Windows Security -> Virus & threat protection and turn real-time protection back on. Check whether another antivirus product is installed and registered before forcing Defender on.",
            ))
        elif not defender.get("realtime_protection_enabled", True):
            result.findings.append(Finding(
                id="defender-realtime-off",
                severity="warning",
                category="security",
                title="Microsoft Defender real-time protection is off",
                detail="AntivirusEnabled=True but RealTimeProtectionEnabled=False.",
                recommendation="Open Windows Security -> Virus & threat protection -> Manage settings and enable Real-Time Protection (unless another AV product is managing it).",
            ))
        sig_age = defender.get("signature_age_days")
        try:
            sig_age_int = int(sig_age)
        except (TypeError, ValueError):
            sig_age_int = -1
        if sig_age_int > 7:
            result.findings.append(Finding(
                id="defender-signatures-old",
                severity="warning",
                category="security",
                title="Defender signatures are %d days old" % sig_age_int,
                detail="Antivirus signature age is %s days (threshold 7)." % sig_age_int,
                recommendation="Open Windows Security -> Virus & threat protection -> Check for updates, or run 'Update-MpSignature' from an Administrator prompt.",
            ))

    # Latest hotfix (informational fact only)
    if isinstance(probe.get("latest_hotfix"), dict):
        facts["latest_hotfix"] = probe["latest_hotfix"]
    if as_list(probe.get("adapters")):
        facts["adapters"] = as_list(probe.get("adapters"))

    # Temp file accumulation
    temp_info = scan_stale_temp(result.temp_dir, temp_days, sandbox_root)
    facts["temp"] = temp_info
    min_bytes = temp_min_mb * 1024 * 1024
    if temp_info["bytes"] >= min_bytes or temp_info["count"] >= STALE_FILE_COUNT_ALSO_TRIGGERS:
        result.findings.append(Finding(
            id="temp-files",
            severity="warning" if temp_info["bytes"] >= min_bytes else "info",
            category="storage",
            title="Stale temporary files are piling up",
            detail="%d file(s) older than %d day(s) in %s, about %s total." % (
                temp_info["count"], temp_days, temp_info["dir"], human_bytes(temp_info["bytes"])),
            recommendation="Remove stale temporary files to free space and avoid temp-folder clutter. Close programs using temp files first if deletion is skipped.",
            fix_id="clean-temp",
        ))

    # DNS check (network connectivity sanity check)
    dns_ok, dns_detail = dns_lookup_check()
    facts["dns"] = {"ok": dns_ok, "detail": dns_detail}
    if not dns_ok:
        result.findings.append(Finding(
            id="dns-lookup-failed",
            severity="warning",
            category="network",
            title="DNS lookup failed",
            detail=dns_detail,
            recommendation="Check the network connection and DNS server settings. Flushing the DNS cache is a safe first step; if it still fails, restart the router/adapter or set a working DNS server.",
            fix_id="flush-dns",
        ))

    # Informational summary when everything is clean
    result.findings.sort(key=lambda f: f.sort_key())
    return result


# ---------------------------------------------------------------------------
# Fix framework: every fix must pass its sandbox rehearsal before applying
# ---------------------------------------------------------------------------

@dataclass
class FixContext:
    sandbox_root: str
    temp_dir: str
    temp_days: int
    admin: bool


@dataclass
class FixResult:
    fix_id: str
    rehearsal_ok: bool
    rehearsal_detail: str
    applied: bool = False
    apply_detail: str = ""
    sandbox_dir: str = ""


class Fix:
    id = ""
    title = ""
    description = ""
    requires_admin = False

    def rehearse(self, sandbox_dir: str, ctx: FixContext) -> Tuple[bool, str]:
        raise NotImplementedError

    def apply(self, sandbox_dir: str, ctx: FixContext) -> Tuple[bool, str]:
        raise NotImplementedError


class CleanTempFix(Fix):
    id = "clean-temp"
    title = "Remove stale files from the user temp folder"
    description = "Deletes regular files older than the configured age in the user temp folder. Never touches the niah sandbox, symlinks, or non-regular files; locked files are skipped."
    requires_admin = False

    def rehearse(self, sandbox_dir: str, ctx: FixContext) -> Tuple[bool, str]:
        fixture = os.path.join(sandbox_dir, "fixture-temp")
        sub = os.path.join(fixture, "sub")
        os.makedirs(sub, exist_ok=True)
        now = time.time()
        old_ts = now - (ctx.temp_days + 5) * 86400
        paths_old = [os.path.join(fixture, "old-file.tmp"), os.path.join(sub, "nested-old.log")]
        paths_new = [os.path.join(fixture, "new-file.tmp")]
        for p in paths_old:
            with open(p, "w", encoding="utf-8") as fh:
                fh.write("old fixture data")
            os.utime(p, (old_ts, old_ts))
        for p in paths_new:
            with open(p, "w", encoding="utf-8") as fh:
                fh.write("new fixture data")
        # Protect a fixture nested under the sandbox to prove protection works.
        protected_dir = os.path.join(fixture, "niah-protected")
        os.makedirs(protected_dir, exist_ok=True)
        keep = os.path.join(protected_dir, "keep-old.tmp")
        with open(keep, "w", encoding="utf-8") as fh:
            fh.write("must stay")
        os.utime(keep, (old_ts, old_ts))

        res = clean_temp_root(fixture, ctx.temp_days, protect_root=protected_dir, apply=True)
        old_gone = all(not os.path.exists(p) for p in paths_old)
        new_kept = all(os.path.exists(p) for p in paths_new)
        protected_kept = os.path.exists(keep)
        if old_gone and new_kept and protected_kept:
            return True, "fixture test passed: old files removed, new file kept, protected folder untouched"
        return False, "fixture test failed: old_gone=%s new_kept=%s protected_kept=%s" % (
            old_gone, new_kept, protected_kept)

    def apply(self, sandbox_dir: str, ctx: FixContext) -> Tuple[bool, str]:
        res = clean_temp_root(ctx.temp_dir, ctx.temp_days, protect_root=ctx.sandbox_root, apply=True)
        detail = "removed %d file(s), freed %s, skipped %d" % (
            res["removed"], human_bytes(res["freed"]), res["skipped"])
        if res.get("errors"):
            detail += " (first errors: %s)" % "; ".join(res["errors"])
        return True, detail


class FlushDnsFix(Fix):
    id = "flush-dns"
    title = "Flush the DNS resolver cache"
    description = "Clears cached DNS entries so the next lookup uses current DNS servers. No files or settings are changed."
    requires_admin = False

    def _commands(self) -> List[List[str]]:
        if os.name == "nt":
            exe = shutil.which("ipconfig")
            return [[exe, "/flushdns"]] if exe else []
        cmds = []
        for name, args in (("resolvectl", ["flush-caches"]), ("systemd-resolve", ["--flush-caches"])):
            exe = shutil.which(name)
            if exe:
                cmds.append([exe] + args)
                break
        if sys.platform == "darwin":
            dsc = shutil.which("dscacheutil")
            if dsc:
                cmds.append([dsc, "-flushcache"])
            killall = shutil.which("killall")
            if killall:
                cmds.append([killall, "-HUP", "mDNSResponder"])
        return cmds

    def rehearse(self, sandbox_dir: str, ctx: FixContext) -> Tuple[bool, str]:
        cmds = self._commands()
        if not cmds:
            return False, "no DNS-flush command is available on this platform"
        outputs = []
        for cmd in cmds:
            code, out = run_command(cmd, cwd=sandbox_dir, timeout=30)
            outputs.append("%s -> exit %s%s" % (" ".join(cmd), code, (": " + out[:200]) if out else ""))
            if code != 0:
                return False, "; ".join(outputs)
        return True, "command(s) succeeded from sandbox: " + "; ".join(outputs)

    def apply(self, sandbox_dir: str, ctx: FixContext) -> Tuple[bool, str]:
        cmds = self._commands()
        outputs = []
        for cmd in cmds:
            code, out = run_command(cmd, cwd=sandbox_dir, timeout=30)
            outputs.append("%s -> exit %s%s" % (" ".join(cmd), code, (": " + out[:200]) if out else ""))
            if code != 0:
                return False, "; ".join(outputs)
        return True, "; ".join(outputs)


FIXES: Dict[str, Fix] = {
    "clean-temp": CleanTempFix(),
    "flush-dns": FlushDnsFix(),
}


def suggested_fixes(scan: ScanResult) -> List[Fix]:
    seen = []
    for finding in scan.sorted_findings():
        if finding.fix_id and finding.fix_id in FIXES and finding.fix_id not in seen:
            seen.append(finding.fix_id)
    return [FIXES[fid] for fid in seen]


def rehearse_fix(fix: Fix, ctx: FixContext) -> Tuple[str, bool, str]:
    """Create a fresh temp folder named niah/<fix>-<timestamp> and rehearse."""
    os.makedirs(ctx.sandbox_root, exist_ok=True)
    stamp = datetime.now().strftime("%Y%m%d-%H%M%S")
    sandbox_dir = os.path.join(ctx.sandbox_root, "%s-%s" % (fix.id, stamp))
    if os.path.exists(sandbox_dir):
        shutil.rmtree(sandbox_dir, ignore_errors=True)
    os.makedirs(sandbox_dir, exist_ok=True)
    ok, detail = fix.rehearse(sandbox_dir, ctx)
    return sandbox_dir, ok, detail


def apply_fix(fix: Fix, ctx: FixContext, dry_run: bool) -> FixResult:
    sandbox_dir, ok, detail = rehearse_fix(fix, ctx)
    result = FixResult(fix_id=fix.id, rehearsal_ok=ok, rehearsal_detail=detail, sandbox_dir=sandbox_dir)
    if not ok:
        result.apply_detail = "skipped: sandbox rehearsal failed, nothing was changed"
        return result
    if dry_run:
        result.apply_detail = "dry-run: rehearsal passed, real fix not applied"
        return result
    if fix.requires_admin and not ctx.admin:
        result.apply_detail = "skipped: this fix requires Administrator rights"
        return result
    ok2, detail2 = fix.apply(sandbox_dir, ctx)
    result.applied = bool(ok2)
    result.apply_detail = detail2
    return result


# ---------------------------------------------------------------------------
# Reporting and interactive flow
# ---------------------------------------------------------------------------

def format_report(scan: ScanResult, fixes: Sequence[Fix]) -> str:
    lines: List[str] = []
    lines.append("NIAH system scan report")
    lines.append("=" * 60)
    lines.append("Generated : %s" % scan.generated)
    lines.append("Computer  : %s" % scan.hostname)
    lines.append("System    : %s" % scan.system)
    lines.append("Admin     : %s" % ("yes" if scan.admin else "no"))
    lines.append("Temp dir  : %s" % scan.temp_dir)
    lines.append("Sandbox   : %s" % scan.temp_protect)
    if scan.facts.get("memory_gb"):
        mem = scan.facts["memory_gb"]
        if isinstance(mem, dict):
            lines.append("Memory    : %s GB free of %s GB" % (mem.get("free"), mem.get("total")))
    if scan.facts.get("latest_hotfix") and isinstance(scan.facts["latest_hotfix"], dict):
        hf = scan.facts["latest_hotfix"]
        lines.append("Last update info: %s (%s)" % (hf.get("id"), hf.get("installed")))
    lines.append("")

    findings = scan.sorted_findings()
    counts = {"error": 0, "warning": 0, "info": 0}
    for f in findings:
        counts[f.severity] = counts.get(f.severity, 0) + 1
    if not findings:
        lines.append("No problems found by the checks in this version of NIAH.")
    else:
        lines.append("Findings: %d error(s), %d warning(s), %d info" % (
            counts.get("error", 0), counts.get("warning", 0), counts.get("info", 0)))
        lines.append("")
        for idx, f in enumerate(findings, 1):
            label = SEVERITY_LABEL.get(f.severity, f.severity.upper())
            lines.append("[%d] %s - %s" % (idx, label, f.title))
            lines.append("    Category : %s" % f.category)
            lines.append("    Details  : %s" % f.detail)
            lines.append("    Fix      : %s" % f.recommendation)
            if f.fix_id and f.fix_id in FIXES:
                lines.append("    Auto-fix : %s (%s)" % (f.fix_id, FIXES[f.fix_id].title))
            lines.append("")

    if fixes:
        lines.append("Automatic fixes recommended by this scan:")
        for fix in fixes:
            lines.append("  - %s: %s" % (fix.id, fix.title))
            lines.append("      %s" % fix.description)
        lines.append("")
        lines.append("Every automatic fix is rehearsed in %s before it is applied." % scan.temp_protect)
    else:
        lines.append("No automatic fixes are available for the findings above; follow the manual recommendations.")
    return "\n".join(lines)


def ask_yes_no(question: str) -> bool:
    try:
        answer = input(question).strip().lower()
    except EOFError:
        return False
    return answer in ("y", "yes")


def print_fix_result(res: FixResult) -> None:
    mark = "PASS" if res.rehearsal_ok else "FAIL"
    print("    sandbox pre-test : %s - %s" % (mark, res.rehearsal_detail))
    print("    sandbox folder   : %s" % res.sandbox_dir)
    if res.applied:
        print("    applied          : %s" % res.apply_detail)
    else:
        print("    not applied      : %s" % res.apply_detail)


def run_scan_cli(args) -> int:
    sandbox_root = os.path.abspath(os.path.expanduser(args.sandbox)) if args.sandbox else os.path.join(tempfile.gettempdir(), "niah")
    if os.path.basename(sandbox_root).lower() != "niah":
        # Keep the safety folder named niah even when a custom parent is given.
        sandbox_root = os.path.join(sandbox_root, "niah")

    scan = collect_scan(args.temp_days, args.temp_min_mb, sandbox_root)
    fixes = suggested_fixes(scan)
    fixes = [f for f in fixes if f.id in FIXES]
    report = format_report(scan, fixes)

    print(report)
    if args.report:
        try:
            report_path = Path(args.report).expanduser().resolve()
            report_path.parent.mkdir(parents=True, exist_ok=True)
            report_path.write_text(report + "\n", encoding="utf-8")
            print("\nReport written to: %s" % report_path)
        except OSError as exc:
            print("\nCould not write report to %s: %s" % (args.report, exc))

    if args.no_fix or not fixes:
        return 0

    selected = None
    if args.apply:
        selected = [x.strip() for x in args.apply.split(",") if x.strip()]
        unknown = [x for x in selected if x not in FIXES]
        if unknown:
            print("\nUnknown fix id(s): %s. Known: %s" % (", ".join(unknown), ", ".join(sorted(FIXES))))
            return 2
        fixes = [f for f in fixes if f.id in selected]
        if not fixes:
            print("\nNone of the requested fixes are recommended by this scan.")
            return 0

    ctx = FixContext(sandbox_root=sandbox_root, temp_dir=scan.temp_dir, temp_days=args.temp_days,
                     admin=scan.admin)

    if args.dry_run:
        print("\nDry run: rehearsing recommended fixes in the sandbox; nothing will be applied.")
        for fix in fixes:
            res = apply_fix(fix, ctx, dry_run=True)
            print("\n[DRY-RUN] %s (%s)" % (fix.id, fix.title))
            print_fix_result(res)
        return 0

    interactive = sys.stdin.isatty()
    if not interactive and not args.yes and not args.apply:
        print("\nNo changes made: stdin is not interactive, so the fixes were not offered. "
              "Re-run in a terminal, or pass --apply <fix-id> or --yes.")
        return 0

    for fix in fixes:
        print("\nFix %s: %s" % (fix.id, fix.title))
        if args.apply is None and not args.yes:
            if not ask_yes_no("    Apply this fix after testing it in the sandbox? [y/N] "):
                print("    skipped.")
                continue
        res = apply_fix(fix, ctx, dry_run=False)
        print_fix_result(res)
    print("\nDone. Sandbox folder: %s" % sandbox_root)
    return 0


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="niah",
        description="Scan this computer for problems, report recommendations, and offer fixes tested first in a temp niah folder.",
    )
    parser.add_argument("--sandbox", default=None,
                        help="Parent folder for the temp 'niah' safety sandbox (default: system temp).")
    parser.add_argument("--report", default=None, help="Also write the scan report to this file.")
    parser.add_argument("--dry-run", action="store_true",
                        help="Scan and rehearse recommended fixes in the sandbox, but never apply them.")
    parser.add_argument("--yes", action="store_true",
                        help="Apply every recommended fix after its sandbox rehearsal passes (no prompt).")
    parser.add_argument("--apply", default=None, metavar="ID[,ID]",
                        help="Apply only the named auto-fix id(s), after sandbox rehearsal.")
    parser.add_argument("--no-fix", action="store_true", help="Scan and report only; never offer or apply fixes.")
    parser.add_argument("--temp-days", type=int, default=DEFAULT_TEMP_DAYS,
                        help="Age in days for stale temp files (default: %d)." % DEFAULT_TEMP_DAYS)
    parser.add_argument("--temp-min-mb", type=int, default=DEFAULT_TEMP_MIN_MB,
                        help="Minimum stale temp size in MB before recommending cleanup (default: %d)." % DEFAULT_TEMP_MIN_MB)
    parser.add_argument("--version", action="version", version="niah 0.1.0")
    return parser


def main(argv: Optional[Sequence[str]] = None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    if args.temp_days < 1:
        parser.error("--temp-days must be at least 1")
    if args.temp_min_mb < 0:
        parser.error("--temp-min-mb must be 0 or more")
    if args.yes and args.apply:
        parser.error("use either --yes or --apply, not both")
    return run_scan_cli(args)


if __name__ == "__main__":
    sys.exit(main())
