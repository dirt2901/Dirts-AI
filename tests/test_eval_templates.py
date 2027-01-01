#!/usr/bin/env python3
import sys
import tempfile
import unittest
from pathlib import Path

AI_EVAL_DIR = Path(__file__).resolve().parents[1]
if str(AI_EVAL_DIR) not in sys.path:
    sys.path.insert(0, str(AI_EVAL_DIR))

import eval_templates as et  # noqa: E402


def fake_generator_for(answer="Reference answer body", rubric="100 = complete; 0 = off topic"):
    def generator(context):
        return et.compose_template(
            context["prompt"],
            context["label"],
            answer,
            rubric,
            "Stable grading note.",
            key=context["key"],
            prompt_hash=context["prompt_hash"],
            template_version=context["template_version"],
            refreshed=context["last_refreshed"],
            next_refresh=context["next_refresh"],
        )
    return generator


class TemplateStoreTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory(prefix="eval-templates-test-")
        self.root = Path(self.tmp.name) / "templates"
        self.prompt = "What is 17 + 25? Reply with only the integer."

    def tearDown(self):
        self.tmp.cleanup()

    def test_prompt_key_and_hash(self):
        self.assertEqual(et.normalize_prompt("  hi\r\nthere \n"), "hi\nthere")
        self.assertEqual(et.prompt_sha256(self.prompt), et.prompt_sha256(" " + self.prompt + "\n"))
        key = et.prompt_key("17+25", self.prompt)
        self.assertTrue(key.startswith("17-25-"))
        self.assertEqual(len(key.rsplit("-", 1)[1]), 8)

    def test_add_one_month_clamps(self):
        self.assertEqual(str(et.add_one_month("2027-01-31")), "2027-02-28")
        self.assertEqual(str(et.add_one_month("2028-01-31")), "2028-02-29")
        self.assertEqual(str(et.add_one_month("2027-12-31")), "2028-01-31")

    def test_dry_run_creates_nothing(self):
        result = et.ensure_prompt_template(
            self.prompt,
            "17+25",
            root=self.root,
            today="2027-01-01",
            dry_run=True,
            generator=fake_generator_for(),
        )
        self.assertEqual(result["status"], "NEW")
        self.assertFalse(self.root.exists())

    def test_create_then_reuse(self):
        calls = []

        def generator(context):
            calls.append(context)
            return fake_generator_for()(context)

        result = et.ensure_prompt_template(
            self.prompt,
            "17+25",
            root=self.root,
            today="2027-01-01",
            generator=generator,
        )
        self.assertEqual(result["status"], "CREATED")
        self.assertEqual(len(calls), 1)
        key = result["key"]
        paths = et.template_paths(self.root, key)
        self.assertTrue(paths["prompt"].is_file())
        self.assertTrue(paths["template"].is_file())
        self.assertTrue(paths["meta"].is_file())
        self.assertEqual(paths["prompt"].read_text(encoding="utf-8"), self.prompt + "\n")
        meta = et.load_manifest(self.root)["templates"][key]
        self.assertEqual(meta["prompt_sha256"], et.prompt_sha256(self.prompt))
        self.assertEqual(meta["last_refreshed"], "2027-01-01")
        self.assertEqual(meta["next_refresh"], "2027-02-01")
        self.assertEqual(meta["template_version"], 1)

        result2 = et.ensure_prompt_template(
            self.prompt,
            "17+25",
            root=self.root,
            today="2027-01-15",
            generator=generator,
        )
        self.assertEqual(result2["status"], "OK")
        self.assertEqual(len(calls), 1)

    def test_due_refresh_archives_old(self):
        created = et.ensure_prompt_template(
            self.prompt,
            "17+25",
            root=self.root,
            today="2027-01-01",
            generator=fake_generator_for("old answer", "old rubric"),
        )
        key = created["key"]
        old_text = et.template_paths(self.root, key)["template"].read_text(encoding="utf-8")

        refreshed = et.ensure_prompt_template(
            self.prompt,
            "17+25",
            root=self.root,
            today="2027-02-01",
            generator=fake_generator_for("new answer", "new rubric"),
        )
        self.assertEqual(refreshed["status"], "REFRESHED")
        self.assertEqual(refreshed["meta"]["template_version"], 2)
        self.assertEqual(refreshed["meta"]["last_refreshed"], "2027-02-01")
        self.assertEqual(refreshed["meta"]["next_refresh"], "2027-03-01")
        new_text = et.template_paths(self.root, key)["template"].read_text(encoding="utf-8")
        self.assertIn("new answer", new_text)
        self.assertNotEqual(old_text, new_text)
        history = list((self.root / key / et.HISTORY_DIR).glob("*.md"))
        self.assertEqual(len(history), 1)
        self.assertEqual(history[0].read_text(encoding="utf-8"), old_text)

    def test_changed_prompt_gets_new_key(self):
        first = et.ensure_prompt_template(
            self.prompt,
            "17+25",
            root=self.root,
            today="2027-01-01",
            generator=fake_generator_for(),
        )
        changed_prompt = self.prompt + " Explain briefly."
        second = et.ensure_prompt_template(
            changed_prompt,
            "17+25",
            root=self.root,
            today="2027-01-01",
            generator=fake_generator_for(),
        )
        self.assertEqual(second["status"], "CREATED")
        self.assertNotEqual(first["key"], second["key"])
        self.assertEqual(second["changed_from"], first["key"])
        manifest = et.load_manifest(self.root)
        self.assertIn(first["key"], manifest["templates"])
        self.assertIn(second["key"], manifest["templates"])
        self.assertEqual(manifest["templates"][second["key"]]["next_refresh"], "2027-02-01")

    def test_copy_snapshot_and_protect_graded_run(self):
        created = et.ensure_prompt_template(
            self.prompt,
            "17+25",
            root=self.root,
            today="2027-01-01",
            generator=fake_generator_for(),
        )
        run = Path(self.tmp.name) / "ollama-run-test-outputs"
        run.mkdir()
        (run / "prompt.txt").write_text(self.prompt + "\n", encoding="utf-8")

        result = et.copy_template_snapshot(run, root=self.root)
        self.assertEqual(result["status"], "copied")
        snapshot = (run / "eval-template.md").read_text(encoding="utf-8")
        canonical = et.template_paths(self.root, created["key"])["template"].read_text(encoding="utf-8")
        self.assertEqual(snapshot, canonical)
        self.assertEqual(et.snapshot_metadata(run)["template_key"], created["key"])

        again = et.copy_template_snapshot(run, root=self.root)
        self.assertEqual(again["status"], "current")

        (run / "eval-template.md").write_text("different snapshot", encoding="utf-8")
        (run / "eval-proposals.csv").write_text("blind,score,verdict,reason\n", encoding="utf-8")
        with self.assertRaises(et.TemplateError):
            et.copy_template_snapshot(run, root=self.root)

    def test_copy_snapshot_missing_canonical_raises(self):
        run = Path(self.tmp.name) / "run-missing"
        run.mkdir()
        (run / "prompt.txt").write_text(self.prompt, encoding="utf-8")
        with self.assertRaises(et.TemplateError):
            et.copy_template_snapshot(run, root=self.root)

    def test_validate_rejects_bad_template(self):
        good = et.compose_template(
            self.prompt,
            "17+25",
            "42",
            "100 = 42; 0 = wrong",
            key="17-25-deadbeef",
        )
        self.assertTrue(et.validate_template_text(self.prompt, good))
        with self.assertRaises(et.TemplateError):
            et.validate_template_text(self.prompt, "# only a title")
        with self.assertRaises(et.TemplateError):
            et.validate_template_text("another prompt", good)
        with self.assertRaises(et.TemplateError):
            et.validate_template_text(self.prompt, good.replace("42", ""))


if __name__ == "__main__":
    unittest.main()
