#!/usr/bin/env python3
"""Self-tests for niah.py (run: python test-niah.py)."""
import os
import shutil
import sys
import tempfile
import time
import unittest
from pathlib import Path
from unittest import mock

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import niah  # noqa: E402


class FailingFix(niah.Fix):
    id = "failing-fix"
    title = "Always fails rehearsal"
    description = "test double"
    touched = False

    def rehearse(self, sandbox_dir, ctx):
        return False, "forced failure"

    def apply(self, sandbox_dir, ctx):
        FailingFix.touched = True
        return True, "should never run"


class NiahTests(unittest.TestCase):
    def setUp(self):
        self.base = tempfile.mkdtemp(prefix="niah-tests-")
        self.sandbox = os.path.join(self.base, "niah")
        self.temp_root = os.path.join(self.base, "fake-temp")
        os.makedirs(self.temp_root)
        self.ctx = niah.FixContext(
            sandbox_root=self.sandbox,
            temp_dir=self.temp_root,
            temp_days=7,
            admin=True,
        )

    def tearDown(self):
        shutil.rmtree(self.base, ignore_errors=True)

    def _old_file(self, path, days=30):
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "w", encoding="utf-8") as fh:
            fh.write("old data")
        stamp = time.time() - days * 86400
        os.utime(path, (stamp, stamp))

    def test_default_sandbox_is_named_niah(self):
        sandbox = os.path.join(tempfile.gettempdir(), "niah")
        self.assertEqual(os.path.basename(sandbox).lower(), "niah")

    def test_clean_temp_rehearsal_passes_in_sandbox(self):
        fix = niah.CleanTempFix()
        sandbox_dir, ok, detail = niah.rehearse_fix(fix, self.ctx)
        self.assertTrue(ok, detail)
        self.assertTrue(niah.path_is_within(sandbox_dir, self.sandbox))
        self.assertIn("clean-temp", os.path.basename(sandbox_dir))
        fixture = os.path.join(sandbox_dir, "fixture-temp")
        self.assertFalse(os.path.exists(os.path.join(fixture, "old-file.tmp")))
        self.assertTrue(os.path.exists(os.path.join(fixture, "new-file.tmp")))
        self.assertTrue(os.path.exists(os.path.join(fixture, "niah-protected", "keep-old.tmp")))

    def test_clean_temp_apply_only_removes_old_files_and_protects_sandbox(self):
        old = os.path.join(self.temp_root, "old.tmp")
        new = os.path.join(self.temp_root, "new.tmp")
        nested_old = os.path.join(self.temp_root, "sub", "old.log")
        protected_old = os.path.join(self.sandbox, "keep", "protected.tmp")
        self._old_file(old)
        self._old_file(nested_old)
        self._old_file(protected_old)
        with open(new, "w", encoding="utf-8") as fh:
            fh.write("fresh")

        fix = niah.CleanTempFix()
        res = niah.apply_fix(fix, self.ctx, dry_run=False)
        self.assertTrue(res.rehearsal_ok, res.rehearsal_detail)
        self.assertTrue(res.applied, res.apply_detail)
        self.assertFalse(os.path.exists(old))
        self.assertFalse(os.path.exists(nested_old))
        self.assertTrue(os.path.exists(new))
        self.assertTrue(os.path.exists(protected_old), "sandbox contents must never be deleted")

    def test_failed_rehearsal_blocks_apply(self):
        FailingFix.touched = False
        res = niah.apply_fix(FailingFix(), self.ctx, dry_run=False)
        self.assertFalse(res.rehearsal_ok)
        self.assertFalse(res.applied)
        self.assertFalse(FailingFix.touched, "apply must not run when rehearsal fails")
        self.assertIn("nothing was changed", res.apply_detail)

    def test_dry_run_rehearses_but_does_not_apply(self):
        old = os.path.join(self.temp_root, "old.tmp")
        self._old_file(old)
        fix = niah.CleanTempFix()
        res = niah.apply_fix(fix, self.ctx, dry_run=True)
        self.assertTrue(res.rehearsal_ok, res.rehearsal_detail)
        self.assertFalse(res.applied)
        self.assertTrue(os.path.exists(old), "dry-run must not delete real temp files")
        self.assertIn("dry-run", res.apply_detail)

    def test_flush_dns_uses_mock_command_without_network(self):
        fix = niah.FlushDnsFix()
        with mock.patch.object(niah, "run_command", return_value=(0, "ok")) as run:
            res = niah.apply_fix(fix, self.ctx, dry_run=False)
        self.assertTrue(res.rehearsal_ok, res.rehearsal_detail)
        self.assertTrue(res.applied, res.apply_detail)
        self.assertGreaterEqual(run.call_count, 1)
        for call in run.call_args_list:
            cwd = call.kwargs.get("cwd")
            self.assertTrue(niah.path_is_within(cwd, self.sandbox), cwd)

    def test_flush_dns_no_command_fails_rehearsal(self):
        fix = niah.FlushDnsFix()
        with mock.patch.object(fix, "_commands", return_value=[]):
            res = niah.apply_fix(fix, self.ctx, dry_run=False)
        self.assertFalse(res.rehearsal_ok)
        self.assertFalse(res.applied)

    def test_scan_stale_temp_skips_protected_sandbox(self):
        old = os.path.join(self.temp_root, "old.tmp")
        self._old_file(old)
        inside = os.path.join(self.sandbox, "protected-old.tmp")
        self._old_file(inside)
        info = niah.scan_stale_temp(self.temp_root, 7, self.sandbox)
        self.assertEqual(info["count"], 1)
        self.assertGreaterEqual(info["bytes"], 1)

    def test_report_includes_recommendation_and_auto_fix(self):
        scan = niah.ScanResult(hostname="host", system="test", temp_dir=self.temp_root,
                               temp_protect=self.sandbox)
        scan.findings.append(niah.Finding(
            id="temp-files", severity="warning", category="storage",
            title="Stale temp", detail="d", recommendation="Remove stale temp files",
            fix_id="clean-temp",
        ))
        text = niah.format_report(scan, [niah.FIXES["clean-temp"]])
        self.assertIn("WARNING - Stale temp", text)
        self.assertIn("Remove stale temp files", text)
        self.assertIn("clean-temp", text)
        self.assertIn("sandbox", text.lower())

    # --- cross-platform parsing and probe tests ---------------------------

    def test_os_family_detects_all_three_platforms(self):
        with mock.patch.object(niah.platform, "system", return_value="Windows"):
            self.assertEqual(niah.os_family(), "windows")
        with mock.patch.object(niah.platform, "system", return_value="Linux"):
            self.assertEqual(niah.os_family(), "linux")
        with mock.patch.object(niah.platform, "system", return_value="Darwin"):
            self.assertEqual(niah.os_family(), "macos")

    def test_parse_os_release_and_meminfo(self):
        rel = niah._parse_os_release('NAME="Ubuntu"\nPRETTY_NAME="Ubuntu 24.04 LTS"\nID=ubuntu\n')
        self.assertEqual(rel["NAME"], "Ubuntu")
        self.assertEqual(rel["PRETTY_NAME"], "Ubuntu 24.04 LTS")
        total, avail = niah._parse_meminfo("MemTotal:       16384000 kB\nMemFree:         1000000 kB\nMemAvailable:    8192000 kB\n")
        self.assertAlmostEqual(total, 15.62, places=2)
        self.assertAlmostEqual(avail, 7.81, places=2)

    def test_parse_journal_errors_groups_sources(self):
        sample = (
            "Dec 29 08:00:00 host systemd[1]: Failed to start foo.service.\n"
            "Dec 29 08:00:01 host systemd[1]: Another failure.\n"
            "Dec 29 08:00:02 host kernel: nvme reset happened.\n"
            "-- No entries --\n"
        )
        parsed = niah._parse_journal_errors(sample)
        self.assertEqual(parsed["count"], 3)
        providers = {item["provider"]: item["count"] for item in parsed["top"]}
        self.assertEqual(providers["systemd"], 2)
        self.assertEqual(providers["kernel"], 1)

    def test_parse_df_posix_for_macos(self):
        sample = (
            "Filesystem     1024-blocks      Used Available Capacity  Mounted on\n"
            "/dev/disk3s1s1   971350180  10222984 494431632     3%    /\n"
            "devfs                  200       200         0   100%    /dev\n"
            "/dev/disk3s5     971350180 450000000 494431632    48%    /System/Volumes/Data\n"
        )
        vols = niah._parse_df_posix(sample)
        self.assertEqual(len(vols), 2)
        self.assertEqual(vols[0]["letter"], "/")
        self.assertEqual(vols[1]["letter"], "/System/Volumes/Data")

    def test_parse_vm_stat_free_pages(self):
        sample = (
            "Mach Virtual Memory Statistics: (page size of 16384 bytes)\n"
            "Pages free:                               1000.\n"
            "Pages active:                             2000.\n"
            "Pages inactive:                           1500.\n"
            "Pages speculative:                         500.\n"
        )
        free_gb = niah._parse_vm_stat_free_gb(sample)
        self.assertIsNotNone(free_gb)
        self.assertAlmostEqual(free_gb, 0.05, places=2)

    def test_macos_probe_returns_platform_keys(self):
        probe = niah.run_macos_probe()
        self.assertIn("os", probe)
        self.assertIn("volumes", probe)

    def test_collect_scan_linux_probe_generates_linux_findings(self):
        fake_linux_probe = {
            "os": {
                "caption": "Ubuntu 24.04 LTS", "version": "6.8", "build": "",
                "hostname": "linuxbox", "last_boot": None,
                "total_mem_gb": 16.0, "free_mem_gb": 4.0,
            },
            "pending_reboot": {"linux_reboot_required": True},
            "volumes": [{
                "letter": "/", "label": "/", "fs": "ext4", "health": "",
                "size_gb": 100.0, "free_gb": 3.0,
            }],
            "disks": [],
            "failed_services": [{"name": "foo.service", "state": "failed", "detail": "boom"}],
            "time_sync": {"synchronized": False, "source": "timedatectl"},
            "events": {
                "count": 2, "available": True, "source": "journalctl", "capped": False,
                "top": [{"provider": "systemd", "id": "", "count": 2, "level": "error", "message": "x"}],
            },
            "crash_reports": {"count": 1, "recent": ["foo.crash"], "dirs": ["/var/crash"]},
            "adapters": [],
        }
        with mock.patch.object(niah, "os_family", return_value="linux"), \
             mock.patch.object(niah, "run_linux_probe", return_value=fake_linux_probe), \
             mock.patch.object(niah, "dns_lookup_check", return_value=(True, "ok")), \
             mock.patch.object(niah.tempfile, "gettempdir", return_value=self.temp_root):
            scan = niah.collect_scan(7, 100, self.sandbox)
        ids = {f.id for f in scan.findings}
        self.assertEqual(scan.system, "Ubuntu 24.04 LTS")
        self.assertTrue(scan.probe_ok)
        self.assertIn("pending-reboot", ids)
        self.assertIn("low-disk-root", ids)
        self.assertIn("failed-systemd-units", ids)
        self.assertIn("time-sync", ids)
        self.assertIn("system-event-errors", ids)
        self.assertIn("crash-reports", ids)
        low = [f for f in scan.findings if f.id == "low-disk-root"][0]
        self.assertNotIn("cleanmgr", low.recommendation)
        event = [f for f in scan.findings if f.id == "system-event-errors"][0]
        self.assertIn("journalctl", event.recommendation)
        report = niah.format_report(scan, [])
        self.assertIn("Ubuntu 24.04 LTS", report)

    def test_collect_scan_macos_probe_generates_macos_findings(self):
        fake_macos_probe = {
            "os": {
                "caption": "macOS 15.2", "version": "24.2", "build": "",
                "hostname": "macbook", "last_boot": None,
                "total_mem_gb": 16.0, "free_mem_gb": 5.0,
            },
            "volumes": [{
                "letter": "/", "label": "/", "fs": "", "health": "",
                "size_gb": 500.0, "free_gb": 20.0,
            }],
            "disks": [{
                "name": "/dev/disk0", "media": "", "health": "Failing", "operational": "",
                "size_gb": None, "firmware": "",
            }],
            "crash_reports": {"count": 2, "recent": ["app.ips"], "dirs": ["/Users/x/Library/Logs/DiagnosticReports"]},
        }
        with mock.patch.object(niah, "os_family", return_value="macos"), \
             mock.patch.object(niah, "run_macos_probe", return_value=fake_macos_probe), \
             mock.patch.object(niah, "dns_lookup_check", return_value=(True, "ok")), \
             mock.patch.object(niah.tempfile, "gettempdir", return_value=self.temp_root):
            scan = niah.collect_scan(7, 100, self.sandbox)
        ids = {f.id for f in scan.findings}
        self.assertEqual(scan.system, "macOS 15.2")
        self.assertIn("low-disk-root", ids)
        self.assertIn("disk-health-dev-disk0", ids)
        self.assertIn("crash-reports", ids)
        crash = [f for f in scan.findings if f.id == "crash-reports"][0]
        self.assertIn("DiagnosticReports", crash.recommendation)


if __name__ == "__main__":
    unittest.main(verbosity=2)
