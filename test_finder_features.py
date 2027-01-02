#!/usr/bin/env python3
"""Local tests for the Finder menu/duplicate/trash implementation.

Requires Fossil >= 2.26 either on FINDER_FOSSIL/PATH. If unavailable, the
Fossil-backed tests are skipped with a clear message.
"""
import importlib.util
import json
import os
import pathlib
import shutil
import subprocess
import sys
import tempfile
import unittest
from unittest import mock

ROOT = pathlib.Path(__file__).resolve().parent
FINDER_PY = ROOT / "finder.py"
FOSSIL = os.environ.get("FINDER_FOSSIL", "") or shutil.which("fossil") or ""


def load_finder_module():
    spec = importlib.util.spec_from_file_location("finder_local", str(FINDER_PY))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


class FinderFeatureTests(unittest.TestCase):
    maxDiff = None

    def setUp(self):
        self.repo = pathlib.Path(tempfile.mkdtemp(prefix="finder-test-"))
        self.home = self.repo / "home"
        self.root = self.repo / "root"
        self.root.mkdir(parents=True)
        self.env = os.environ.copy()
        self.env["FINDER_HOME"] = str(self.home)
        self.env["NO_COLOR"] = "1"
        if FOSSIL:
            self.env["FINDER_FOSSIL"] = FOSSIL
        self.env["PYTHONIOENCODING"] = "utf-8"

    def tearDown(self):
        shutil.rmtree(self.repo, ignore_errors=True)

    def write(self, relative, content):
        path = self.root / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content, encoding="utf-8", newline="\n")
        return str(path)

    def run_finder(self, args, input_text=None, env=None, check=False):
        run_env = dict(self.env)
        if env:
            run_env.update(env)
        result = subprocess.run(
            [sys.executable, str(FINDER_PY)] + args,
            input=input_text,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            encoding="utf-8",
            errors="replace",
            env=run_env,
            check=False,
        )
        if check and result.returncode != 0:
            self.fail("finder %s failed rc=%s\nstdout=%s\nstderr=%s" % (
                args, result.returncode, result.stdout, result.stderr))
        return result

    def need_fossil(self):
        if not FOSSIL:
            self.skipTest("Fossil >= 2.26 not available (set FINDER_FOSSIL or PATH)")

    # ------------------------------------------------------------------
    # Pure functions and menu state (no Fossil needed)
    # ------------------------------------------------------------------
    def test_mask_parser_and_state(self):
        sys.path.insert(0, str(ROOT))
        finder = load_finder_module()
        self.assertEqual(finder.parse_mask_text(""), ["*"])
        self.assertEqual(finder.parse_mask_text(" *.pdf ; *.jpg;; "), ["*.pdf", "*.jpg"])
        with self.assertRaises(ValueError):
            finder.parse_mask_text(r"backup\*.zip")
        self.assertTrue(finder.mask_matches("REPORT.PDF", ["*.pdf"]))
        self.assertTrue(finder.mask_matches("report.pdf", ["*.jpg", "*.pdf"]))

        old_home = os.environ.get("FINDER_HOME")
        os.environ["FINDER_HOME"] = str(self.home)
        try:
            state = finder.load_menu_state()
            self.assertEqual(state["kind"], "folder")
            self.assertEqual(pathlib.Path(state["selected_folder"]).resolve(), (ROOT / "finder.py").resolve().parent)
            state = finder.set_menu_folder(str(self.root))
            self.assertEqual(state["selected_drive"], finder.drive_label_for(str(self.root)))
            self.assertEqual(finder.load_menu_state()["selected_folder"], str(self.root))
            state = finder.set_menu_trash()
            self.assertEqual(state["kind"], "trash")
            self.assertEqual(finder.load_menu_state()["kind"], "trash")
            (self.home / "menu-state.json").write_text("{bad json", encoding="utf-8")
            self.assertEqual(finder.load_menu_state()["kind"], "folder")
        finally:
            if old_home is None:
                os.environ.pop("FINDER_HOME", None)
            else:
                os.environ["FINDER_HOME"] = old_home

    def test_drives_enumeration(self):
        result = self.run_finder(["drives", "--json"], check=True)
        drives = json.loads(result.stdout)
        self.assertGreater(len(drives), 0)
        for drive in drives:
            for key in ("id", "drive", "path", "target", "ready", "kind"):
                self.assertIn(key, drive)
        # Windows mapped drives should include any existing mapped drive letter
        if os.name == "nt":
            self.assertTrue(any(d["drive"].endswith(":") for d in drives))

    # ------------------------------------------------------------------
    # Index/menu features (Fossil-backed)
    # ------------------------------------------------------------------
    def test_add_find_mask_remove_and_scope(self):
        self.need_fossil()
        self.write("docs/report.txt", "report")
        self.write("docs/image.jpg", "jpg")
        self.write("docs/other.csv", "a,b")
        result = self.run_finder(["add", str(self.root)], check=True)
        self.assertIn("Added Drive/Folder", result.stdout)

        result = self.run_finder(["find", "--mask", "*.txt;*.jpg", "--scope", str(self.root), "--json"], check=True)
        data = json.loads(result.stdout)
        self.assertTrue(data["scope_indexed"])
        names = sorted(m["name"] for m in data["matches"])
        self.assertEqual(names, ["image.jpg", "report.txt"])
        self.assertEqual(len(data["matches"]), 2)

        outside = self.repo / "outside"
        outside.mkdir()
        result = self.run_finder(["find", "--mask", "*.txt", "--scope", str(outside), "--json"])
        self.assertEqual(result.returncode, 3)
        data = json.loads(result.stdout)
        self.assertFalse(data["scope_indexed"])
        result = self.run_finder(["find", "--mask", "*.txt", "--scope", str(outside), "--all-roots", "--json"], check=True)
        data = json.loads(result.stdout)
        self.assertEqual([m["name"] for m in data["matches"]], ["report.txt"])

        result = self.run_finder(["find", "--mask", r"sub\*.txt"], check=False)
        self.assertEqual(result.returncode, 2)

        result = self.run_finder(["remove", str(self.root)], check=True)
        self.assertIn("Removed Drive/Folder", result.stdout)
        self.assertTrue((self.root / "docs" / "report.txt").is_file())

    def test_duplicates_strict_and_fuzzy_flags(self):
        self.need_fossil()
        self.write("A/report.txt", "strict-content")
        self.write("B/report.txt", "strict-content")
        self.write("C/Data.txt", "fuzzy-content")
        self.write("D/data.txt", "fuzzy-content")
        self.write("E/other.txt", "fuzzy-content")
        self.run_finder(["add", str(self.root)], check=True)
        result = self.run_finder(["duplicates", "--json"], check=True)
        report = json.loads(result.stdout)
        self.assertEqual(len(report["groups"]), 2)
        strict_group = next(g for g in report["groups"] if any(r["name"] == "report.txt" for r in g["records"]))
        fuzzy_group = next(g for g in report["groups"] if any(r["name"] == "Data.txt" for r in g["records"]))
        self.assertTrue(strict_group["strict"])
        self.assertEqual(strict_group["conditions"], {"name": "exact", "size": "match", "hash": "match"})
        self.assertEqual({r["flags"]["name"] for r in strict_group["records"]}, {"exact"})
        self.assertFalse(fuzzy_group["strict"])
        flags_by_name = {r["name"]: r["flags"]["name"] for r in fuzzy_group["records"]}
        self.assertEqual(flags_by_name["Data.txt"], "case-diff")
        self.assertEqual(flags_by_name["data.txt"], "case-diff")
        self.assertEqual(flags_by_name["other.txt"], "different")

        finder = load_finder_module()
        synthetic = [
            {"name": "x.txt", "kind": "text", "size_bytes": 1, "hash": None},
            {"name": "x.txt", "kind": "text", "size_bytes": 1, "hash": "aa"},
            {"name": "x.txt", "kind": "text", "size_bytes": 1, "hash": "aa"},
            {"name": "empty", "kind": "dir", "size_bytes": 0, "hash": None},
        ]
        synthetic_report = finder.find_duplicate_groups(synthetic)
        self.assertEqual(synthetic_report["hash_missing"], 1)
        self.assertEqual(len(synthetic_report["groups"]), 1)
        self.assertTrue(synthetic_report["groups"][0]["strict"])

    def test_trash_move_restore_conflicts_and_empty(self):
        self.need_fossil()
        source = pathlib.Path(self.write("sub/report.txt", "duplicate-content"))
        self.write("sub2/report.txt", "duplicate-content")
        self.run_finder(["add", str(self.root)], check=True)
        report = json.loads(self.run_finder(["duplicates", "--json"], check=True).stdout)
        group = report["groups"][0]
        keeper_path = group["records"][0]["source_path"]
        move_path = source if str(source) != keeper_path else pathlib.Path(group["records"][1]["source_path"])

        moved = self.run_finder([
            "trash", "move", str(move_path), "--operation", "duplicate-keeper", "--group", group["id"]
        ], check=True)
        self.assertIn("Moved to Trash Can", moved.stdout)
        self.assertFalse(move_path.exists())
        items = json.loads(self.run_finder(["trash", "list", "--json"], check=True).stdout)["items"]
        self.assertEqual(len(items), 1)
        item = items[0]
        self.assertEqual(item["original_path"], str(move_path))
        self.assertTrue(item["available"])
        self.assertEqual(item["source_operation"], "duplicate-keeper")
        tid = item["trash_id"]

        # Restore conflict: original path now occupied.
        move_path.write_text("replacement", encoding="utf-8", newline="\n")
        conflict = self.run_finder(["trash", "restore", tid])
        self.assertEqual(conflict.returncode, 4)
        self.assertIn("CONFLICT", conflict.stdout)
        restored = self.run_finder(["trash", "restore", tid, "--on-conflict", "keep-both"], check=True)
        self.assertIn("Restored to", restored.stdout)
        self.assertEqual(move_path.read_text(encoding="utf-8"), "replacement")
        self.assertTrue((move_path.parent / (move_path.stem + " (1)" + move_path.suffix)).is_file())
        self.assertEqual(json.loads(self.run_finder(["trash", "list", "--json"], check=True).stdout)["items"], [])

        # Skip keeps the original and leaves the item in Trash; replace overwrites.
        extra = pathlib.Path(self.write("sub/extra.txt", "from-trash"))
        self.run_finder(["trash", "move", str(extra)], check=True)
        extra.write_text("occupied", encoding="utf-8", newline="\n")
        extra_tid = json.loads(self.run_finder(["trash", "list", "--json"], check=True).stdout)["items"][0]["trash_id"]
        skipped = self.run_finder(["trash", "restore", extra_tid, "--on-conflict", "skip"], check=True)
        self.assertIn("Skipped", skipped.stdout)
        self.assertEqual(extra.read_text(encoding="utf-8"), "occupied")
        self.assertEqual(len(json.loads(self.run_finder(["trash", "list", "--json"], check=True).stdout)["items"]), 1)
        replaced = self.run_finder(["trash", "restore", extra_tid, "--on-conflict", "replace"], check=True)
        self.assertIn("Restored to", replaced.stdout)
        self.assertEqual(extra.read_text(encoding="utf-8"), "from-trash")
        self.assertEqual(json.loads(self.run_finder(["trash", "list", "--json"], check=True).stdout)["items"], [])

        # Empty Trash Can requires confirmation and reports failures.
        self.run_finder(["trash", "move", str(keeper_path)], check=True)
        refused = self.run_finder(["trash", "empty"])
        self.assertNotEqual(refused.returncode, 0)
        self.assertIn("requires explicit confirmation", refused.stderr)
        items = json.loads(self.run_finder(["trash", "list", "--json"], check=True).stdout)["items"]
        self.assertEqual(len(items), 1)

        finder = load_finder_module()
        os.environ["FINDER_HOME"] = str(self.home)
        try:
            # Simulate one deletion failure: item remains and is reported.
            real_rmtree = shutil.rmtree
            def flaky_rmtree(path, *args, **kwargs):
                if "items" in str(path):
                    raise OSError("simulated delete failure")
                return real_rmtree(path, *args, **kwargs)
            with mock.patch.object(finder.shutil, "rmtree", side_effect=flaky_rmtree):
                report = finder.trash_empty(confirm=True)
            self.assertEqual(len(report["deleted"]), 0)
            self.assertEqual(len(report["failed"]), 1)
            self.assertEqual(report["remaining"], 1)
            self.assertEqual(len(finder.trash_list()), 1)
            report = finder.trash_empty(confirm=True)
            self.assertEqual(len(report["deleted"]), 1)
            self.assertEqual(report["remaining"], 0)
        finally:
            os.environ["FINDER_HOME"] = str(self.home)
        # CLI confirmed JSON empty report.
        extra2 = pathlib.Path(self.write("sub/extra2.txt", "empty-json"))
        self.run_finder(["trash", "move", str(extra2)], check=True)
        emptied = self.run_finder(["trash", "empty", "--confirm", "--json"], check=True)
        emptied_report = json.loads(emptied.stdout)
        self.assertEqual(len(emptied_report["deleted"]), 1)
        self.assertEqual(emptied_report["failed"], [])
        self.assertEqual(emptied_report["remaining"], 0)

    # ------------------------------------------------------------------
    # Interactive menu via non-TTY scripted input
    # ------------------------------------------------------------------
    def test_menu_flows_and_esc(self):
        self.need_fossil()
        self.write("docs/report.txt", "menu strict duplicate")
        self.write("docs2/report.txt", "menu strict duplicate")
        self.write("docs/notes.txt", "notes")
        # Add via menu: choose option 7, type path directly at drive prompt, Esc.
        add_input = "\n".join(["7", str(self.root), "esc"]) + "\n"
        result = self.run_finder(["menu"], input_text=add_input, check=True)
        self.assertIn("Selected Drive/Folder:", result.stdout)
        self.assertIn("Added Drive/Folder", result.stdout)
        self.assertIn("Exiting.", result.stdout)

        # Folder menu should not show Empty Trash Can.
        folder_menu = "\n".join(["esc"]) + "\n"
        result = self.run_finder(["menu"], input_text=folder_menu, check=True)
        self.assertNotIn("Empty Trash Can", result.stdout)

        # Find by mask in selected folder.
        find_input = "\n".join(["3", "*.txt", "esc"]) + "\n"
        result = self.run_finder(["menu"], input_text=find_input, check=True)
        self.assertIn("Masks: *.txt", result.stdout)
        self.assertIn("notes.txt", result.stdout)

        # Duplicates: strict keeper selection, move to Trash, rescan, then exit.
        dup_input = "\n".join(["5", "1", "y", "y", "esc"]) + "\n"
        result = self.run_finder(["menu"], input_text=dup_input, check=True)
        self.assertIn("STRICT duplicate", result.stdout)
        self.assertIn("Moved to Trash Can", result.stdout)
        self.assertEqual(result.returncode, 0)
        remaining = self.run_finder(["trash", "list", "--json"], check=True)
        items = json.loads(remaining.stdout)["items"]
        self.assertEqual(len(items), 1)
        fact = items[0]
        original = pathlib.Path(fact["original_path"])
        self.assertFalse(original.exists())

        # Trash menu via Change location -> t: highlighted items, Empty option present.
        # Restore item 1, then change back to the root folder and exit.
        trash_input = "\n".join(["9", "t", "r", "1", "l", str(self.root), "esc"]) + "\n"
        result = self.run_finder(["menu"], input_text=trash_input, check=True)
        self.assertIn("Selected: Trash Can", result.stdout)
        self.assertIn("[TRASH]", result.stdout)
        self.assertIn("Empty Trash Can", result.stdout)
        self.assertIn("Restored to:", result.stdout)
        self.assertTrue(original.exists())

        # Move something into Trash directly, then enter Trash and empty with cancellation first.
        self.run_finder(["trash", "move", str(original)], check=True)
        empty_input = "\n".join(["9", "t", "e", "no", "e", "EMPTY", "l", str(self.root), "esc"]) + "\n"
        result = self.run_finder(["menu"], input_text=empty_input, check=True)
        self.assertIn("Cancelled; nothing deleted.", result.stdout)
        self.assertIn("Empty Trash Can: deleted=1 failed=0 remaining=0", result.stdout)
        self.assertEqual(json.loads(self.run_finder(["trash", "list", "--json"], check=True).stdout)["items"], [])
        self.assertIn("Selected Drive/Folder:", result.stdout)

    def test_menu_fuzzy_flags_and_restore_conflict(self):
        self.need_fossil()
        self.write("one/Report.txt", "case fuzzy content")
        self.write("two/report.txt", "case fuzzy content")
        self.run_finder(["add", str(self.root)], check=True)
        # Fuzzy group is displayed with per-condition flags; declining treat leaves files.
        fuzzy_input = "\n".join(["5", "n", "esc"]) + "\n"
        result = self.run_finder(["menu"], input_text=fuzzy_input, check=True)
        self.assertIn("FUZZY duplicate candidate", result.stdout)
        self.assertIn("Name=case-diff", result.stdout)
        self.assertIn("Size=match", result.stdout)
        self.assertIn("Hash=match", result.stdout)
        self.assertTrue((self.root / "one" / "Report.txt").is_file())
        self.assertTrue((self.root / "two" / "report.txt").is_file())

        # Move one, recreate original path, restore from Trash menu with Keep both.
        target = self.root / "two" / "report.txt"
        self.run_finder(["trash", "move", str(target)], check=True)
        target.write_text("replacement copy", encoding="utf-8", newline="\n")
        trash_input = "\n".join(["9", "t", "r", "1", "k", "l", str(self.root), "esc"]) + "\n"
        result = self.run_finder(["menu"], input_text=trash_input, check=True)
        self.assertIn("Original path exists", result.stdout)
        self.assertIn("Restored to:", result.stdout)
        self.assertEqual(target.read_text(encoding="utf-8"), "replacement copy")
        self.assertTrue((self.root / "two" / "report (1).txt").is_file())

    def test_menu_remove_and_nonexistent_scope_prompt(self):
        self.need_fossil()
        self.write("a/file.txt", "hello")
        self.run_finder(["add", str(self.root)], check=True)
        outside = self.repo / "outside"
        outside.mkdir()
        # Change location to outside, try Find: should ask to search all roots instead.
        input_text = "\n".join([
            "9", str(outside),
            "3",        # Find files
            "y",        # Search all indexed roots instead? [Y/n]
            "*.txt",
            "esc",
        ]) + "\n"
        result = self.run_finder(["menu"], input_text=input_text, check=True)
        self.assertIn("Selected Drive/Folder is not indexed", result.stdout)
        self.assertIn("Search all indexed roots instead?", result.stdout)
        self.assertIn("file.txt", result.stdout)

        # Remove root via menu.
        result = self.run_finder(["menu"], input_text="esc\n", check=True)
        remove_input = "\n".join(["8", "1", "y", "esc"]) + "\n"
        # selected is outside, but remove lists roots by number; still works.
        result = self.run_finder(["menu"], input_text=remove_input, check=True)
        self.assertIn("Removed Drive/Folder", result.stdout)
        self.assertTrue((self.root / "a" / "file.txt").is_file())


if __name__ == "__main__":
    unittest.main(verbosity=2)
