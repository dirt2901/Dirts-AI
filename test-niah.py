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


if __name__ == "__main__":
    unittest.main(verbosity=2)
