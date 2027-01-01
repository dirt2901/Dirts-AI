#!/usr/bin/env python3
"""Canonical, reusable grading templates stored in the Chief folder.

Each prompt gets one folder under:

    <Chief>/chief/grading/templates/<prompt-key>/

containing:

    prompt.txt          normalised prompt text
    eval-template.md    canonical reference answer + scoring rubric
    meta.json           key, hashes, version and refresh dates
    history/            earlier versions archived on monthly refresh

The canonical template is created once per prompt, refreshed monthly, and
copied into each run folder as an immutable-looking snapshot before grading.
"""
from __future__ import annotations

import calendar
import datetime as _dt
import hashlib
import json
import os
import re
import subprocess
import tempfile
from pathlib import Path

DEFAULT_CHIEF_ROOT = Path.home() / "chief" / "folder-chief-main"
TEMPLATE_ROOT_REL = Path("chief") / "grading" / "templates"
DEFAULT_TEMPLATE_ROOT = DEFAULT_CHIEF_ROOT / TEMPLATE_ROOT_REL
ENV_TEMPLATE_ROOT = "TEST_GRADE_TEMPLATE_ROOT"

SCHEMA_VERSION = 1
TEMPLATE_FORMAT_VERSION = 1

PROMPT_FILE = "prompt.txt"
TEMPLATE_FILE = "eval-template.md"
META_FILE = "meta.json"
HISTORY_DIR = "history"
MANIFEST_FILE = "manifest.json"

REQUIRED_SECTIONS = (
    "## Prompt (verbatim)",
    "## Reference answer",
    "## Scoring rubric",
)

_META_COMMENT = re.compile(r"^<!--\s*([a-zA-Z0-9_]+):\s*(.*?)\s*-->$")


class TemplateError(Exception):
    pass


def default_template_root():
    """Return the configured canonical template root."""
    override = os.environ.get(ENV_TEMPLATE_ROOT, "").strip()
    if override:
        return Path(override).expanduser()
    return DEFAULT_TEMPLATE_ROOT


def _root(root=None):
    return Path(root).expanduser() if root else default_template_root()


def normalize_prompt(text):
    """Normalise line endings and surrounding whitespace only.

    Internal wording, case and punctuation are preserved because they are part
    of the prompt's identity.
    """
    return (text or "").replace("\r\n", "\n").replace("\r", "\n").strip()


def prompt_sha256(text):
    normal = normalize_prompt(text)
    return hashlib.sha256(normal.encode("utf-8")).hexdigest()


def slugify_label(label):
    slug = re.sub(r"[^a-z0-9]+", "-", (label or "").lower()).strip("-")
    return slug or "prompt"


def prompt_key(label, prompt, hash_length=8):
    digest = prompt_sha256(prompt)
    return "%s-%s" % (slugify_label(label), digest[:hash_length])


def _text_sha256(text):
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def add_one_month(day):
    """Add one calendar month, clamping to the target month's last day."""
    if isinstance(day, str):
        day = _dt.date.fromisoformat(day)
    if isinstance(day, _dt.datetime):
        day = day.date()
    year = day.year + (1 if day.month == 12 else 0)
    month = 1 if day.month == 12 else day.month + 1
    last_day = calendar.monthrange(year, month)[1]
    return _dt.date(year, month, min(day.day, last_day))


def parse_date(value, default=None):
    if isinstance(value, _dt.datetime):
        return value.date()
    if isinstance(value, _dt.date):
        return value
    if not value:
        return default if default is not None else _dt.date.today()
    try:
        return _dt.date.fromisoformat(str(value).strip())
    except ValueError as exc:
        raise TemplateError("Invalid date %r; expected YYYY-MM-DD." % (value,)) from exc


def _atomic_write_text(path, text):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    temp = path.with_name(path.name + ".tmp")
    temp.write_text(text, encoding="utf-8", newline="\n")
    os.replace(temp, path)


def _atomic_write_bytes(path, data):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    temp = path.with_name(path.name + ".tmp")
    temp.write_bytes(data)
    os.replace(temp, path)


def _relative_posix(path):
    return Path(path).as_posix()


def _empty_manifest():
    return {
        "schema_version": SCHEMA_VERSION,
        "updated_at": "",
        "templates": {},
    }


def manifest_path(root=None):
    return _root(root) / MANIFEST_FILE


def load_manifest(root=None):
    root = _root(root)
    path = manifest_path(root)
    if path.is_file():
        try:
            data = json.loads(path.read_text(encoding="utf-8"))
        except (OSError, ValueError) as exc:
            raise TemplateError("Could not read %s: %s" % (path, exc)) from exc
        if not isinstance(data, dict) or not isinstance(data.get("templates"), dict):
            raise TemplateError("Invalid template manifest: %s" % path)
        data.setdefault("schema_version", SCHEMA_VERSION)
        data.setdefault("updated_at", "")
        return data
    data = _empty_manifest()
    if root.is_dir():
        for meta_path in sorted(root.glob("*/" + META_FILE)):
            try:
                meta = json.loads(meta_path.read_text(encoding="utf-8"))
            except (OSError, ValueError):
                continue
            key = str(meta.get("key") or meta_path.parent.name)
            data["templates"][key] = meta
    return data


def save_manifest(manifest, root=None):
    root = _root(root)
    data = dict(manifest)
    data["schema_version"] = SCHEMA_VERSION
    data["updated_at"] = _dt.datetime.now().astimezone().isoformat(timespec="seconds")
    data["templates"] = {
        key: manifest["templates"][key]
        for key in sorted(manifest.get("templates", {}))
    }
    _atomic_write_text(
        manifest_path(root),
        json.dumps(data, indent=2, ensure_ascii=False) + "\n",
    )
    return data


def find_entry_by_prompt(prompt, manifest):
    digest = prompt_sha256(prompt)
    for key, meta in (manifest.get("templates") or {}).items():
        if meta.get("prompt_sha256") == digest:
            return key, meta
    return None, None


def find_entry_by_label(label, manifest):
    if not label:
        return None, None
    for key, meta in (manifest.get("templates") or {}).items():
        if label in (meta.get("labels") or []):
            return key, meta
    return None, None


def template_paths(root, key):
    root = _root(root)
    folder = root / key
    return {
        "folder": folder,
        "prompt": folder / PROMPT_FILE,
        "template": folder / TEMPLATE_FILE,
        "meta": folder / META_FILE,
        "history": folder / HISTORY_DIR,
    }


def parse_template_metadata(text):
    fields = {}
    for line in (text or "").splitlines():
        match = _META_COMMENT.match(line.strip())
        if match:
            fields[match.group(1)] = match.group(2).strip()
    return fields


def compose_template(
    prompt,
    label,
    reference_answer,
    scoring_rubric,
    grading_notes="",
    *,
    key,
    prompt_hash=None,
    template_version=1,
    refreshed=None,
    next_refresh=None,
):
    """Build a canonical template in the required stable Markdown format."""
    prompt = normalize_prompt(prompt)
    digest = prompt_hash or prompt_sha256(prompt)
    refreshed = str(refreshed or _dt.date.today().isoformat())
    next_refresh = str(
        next_refresh or add_one_month(refreshed).isoformat()
    )
    title = label or key or "prompt"
    lines = [
        "# Reference template - %s" % title,
        "",
        "<!-- template_key: %s -->" % key,
        "<!-- prompt_sha256: %s -->" % digest,
        "<!-- template_version: %s -->" % template_version,
        "<!-- refreshed: %s -->" % refreshed,
        "<!-- next_refresh: %s -->" % next_refresh,
        "",
        "## Prompt (verbatim)",
        "",
        "```text",
        prompt,
        "```",
        "",
        "## Reference answer",
        "",
        (reference_answer or "").strip(),
        "",
        "## Scoring rubric",
        "",
        (scoring_rubric or "").strip(),
        "",
    ]
    if (grading_notes or "").strip():
        lines.extend([
            "## Grading notes",
            "",
            (grading_notes or "").strip(),
            "",
        ])
    return "\n".join(lines)


def _section_body(text, heading):
    start = text.find(heading)
    if start < 0:
        return ""
    start += len(heading)
    if text[start:start + 1] == "\n":
        start += 1
    next_heading = text.find("\n## ", start)
    if next_heading < 0:
        return text[start:].strip()
    return text[start:next_heading].strip()


def validate_template_text(prompt, text):
    """Validate the reusable template shape; raise TemplateError on failure."""
    prompt = normalize_prompt(prompt)
    if not prompt:
        raise TemplateError("Cannot validate a template for an empty prompt.")
    if not text or not text.strip():
        raise TemplateError("Template is empty.")
    for heading in REQUIRED_SECTIONS:
        if heading not in text:
            raise TemplateError("Template is missing required section %r." % heading)
    if prompt not in text:
        raise TemplateError("Template does not contain the prompt verbatim.")
    for heading in ("## Reference answer", "## Scoring rubric"):
        body = _section_body(text, heading)
        if not body:
            raise TemplateError("Template section %r is empty." % heading)
    return True


_GENERATOR_TEMPLATE = (
    "You create one reusable grading reference template for a benchmark prompt. "
    "Work ONLY inside this folder: {folder}\n"
    "\n"
    "Read `prompt.txt`. Do not grade any model outputs and do not invent model results.\n"
    "Write `eval-template.md` with EXACTLY this structure and headings:\n"
    "\n"
    "# Reference template - {heading}\n"
    "<!-- template_key: {key} -->\n"
    "<!-- prompt_sha256: {digest} -->\n"
    "<!-- template_version: {version} -->\n"
    "<!-- refreshed: {refreshed} -->\n"
    "<!-- next_refresh: {next_refresh} -->\n"
    "\n"
    "## Prompt (verbatim)\n"
    "\n"
    "```text\n"
    "<the prompt text exactly>\n"
    "```\n"
    "\n"
    "## Reference answer\n"
    "\n"
    "<a concise reusable reference answer or expected outcome/rubric>\n"
    "\n"
    "## Scoring rubric\n"
    "\n"
    "<clear 0-100 anchors and what separates correct, partial and incorrect answers>\n"
    "\n"
    "## Grading notes\n"
    "\n"
    "<stable notes, pitfalls, and what not to over-penalise; optional but preferred>\n"
    "\n"
    "Requirements:\n"
    "- Include the prompt verbatim exactly as written in `prompt.txt`.\n"
    "- Make the reference reusable across models and runs.\n"
    "- For factual or narrow prompts, give the ideal answer and key alternatives.\n"
    "- For plans, lists, code tasks or open-ended/subjective prompts, give quality criteria and scoring anchors rather than requiring one arbitrary answer.\n"
    "- Do not include run-specific counts, averages, model names, host names, current-run dates, or other current-run statistics.\n"
    "- Prefer stable criteria over facts that change often; when a prompt is time-sensitive, say so in Grading notes.\n"
    "- Do not include secrets or credentials.\n"
    "Reply TEMPLATE_DONE when `eval-template.md` is written.\n"
)


def generate_with_opencode(prompt, label, *, key, digest, refreshed, next_refresh,
                            version=1, cli_path=None, timeout=900):
    """Ask OpenCode CLI to author a template in a temporary folder."""
    if not cli_path:
        raise TemplateError("OpenCode CLI path is required to generate a template.")
    cli = Path(cli_path).expanduser()
    if not cli.is_file():
        raise TemplateError("OpenCode CLI not found: %s" % cli)
    with tempfile.TemporaryDirectory(prefix="eval-template-") as temp_name:
        temp = Path(temp_name)
        (temp / PROMPT_FILE).write_text(normalize_prompt(prompt), encoding="utf-8", newline="\n")
        message = _GENERATOR_TEMPLATE.format(
            folder=temp,
            heading=label or key,
            key=key,
            digest=digest,
            version=version,
            refreshed=refreshed,
            next_refresh=next_refresh,
        )
        command = [str(cli), "run", "--auto", "--format", "default", message]
        try:
            completed = subprocess.run(
                command,
                cwd=str(temp),
                capture_output=True,
                text=True,
                timeout=timeout,
            )
        except (OSError, subprocess.TimeoutExpired) as exc:
            raise TemplateError("OpenCode template generation failed: %s" % exc) from exc
        if completed.returncode != 0:
            detail = (completed.stderr or completed.stdout or "").strip()
            if len(detail) > 500:
                detail = detail[-500:]
            raise TemplateError(
                "OpenCode template generation exited %d%s"
                % (completed.returncode, (": " + detail) if detail else "")
            )
        output = temp / TEMPLATE_FILE
        if not output.is_file():
            raise TemplateError("OpenCode did not write %s" % TEMPLATE_FILE)
        text = output.read_text(encoding="utf-8", errors="replace")
        validate_template_text(prompt, text)
        return text


def _meta_from_values(*, key, labels, prompt, prompt_hash, template_text,
                      version, created_at, last_refreshed, next_refresh,
                      generator):
    return {
        "key": key,
        "labels": sorted({x for x in labels if x}),
        "prompt_sha256": prompt_hash,
        "template_sha256": _text_sha256(template_text),
        "template_version": int(version),
        "created_at": str(created_at),
        "last_refreshed": str(last_refreshed),
        "next_refresh": str(next_refresh),
        "generator": generator,
        "prompt_path": "%s/%s" % (key, PROMPT_FILE),
        "template_path": "%s/%s" % (key, TEMPLATE_FILE),
    }


def _archive_old_template(root, key, old_meta):
    paths = template_paths(root, key)
    template = paths["template"]
    if not template.is_file():
        return None
    paths["history"].mkdir(parents=True, exist_ok=True)
    stamp = old_meta.get("last_refreshed") or _dt.date.today().isoformat()
    version = old_meta.get("template_version") or 1
    destination = paths["history"] / ("%s-v%s.md" % (stamp, version))
    n = 2
    while destination.exists():
        destination = paths["history"] / ("%s-v%s-%d.md" % (stamp, version, n))
        n += 1
    destination.write_bytes(template.read_bytes())
    return destination


def _save_entry(root, key, meta, prompt, template_text, manifest):
    paths = template_paths(root, key)
    paths["folder"].mkdir(parents=True, exist_ok=True)
    _atomic_write_text(paths["prompt"], normalize_prompt(prompt) + "\n")
    _atomic_write_text(paths["template"], template_text)
    _atomic_write_text(paths["meta"], json.dumps(meta, indent=2, ensure_ascii=False) + "\n")
    manifest["templates"][key] = meta
    save_manifest(manifest, root)


def _generation_callback(generator, cli_path, timeout):
    if generator is not None:
        return generator
    if cli_path:
        return lambda context: generate_with_opencode(
            context["prompt"],
            context["label"],
            key=context["key"],
            digest=context["prompt_hash"],
            refreshed=context["last_refreshed"],
            next_refresh=context["next_refresh"],
            version=context["template_version"],
            cli_path=cli_path,
            timeout=timeout,
        )
    return None


def ensure_prompt_template(prompt, label="", root=None, *, generator=None,
                           cli_path=None, timeout=900, today=None,
                           dry_run=False, force=False, generator_name=None):
    """Create or refresh the canonical template for one prompt.

    Returns a dict describing the action/status. Generation is skipped when
    dry_run is true; the returned status is then NEW/CHANGED/DUE/FORCE/OK.
    """
    root = _root(root)
    prompt = normalize_prompt(prompt)
    if not prompt:
        raise TemplateError("Cannot create a template for an empty prompt.")
    digest = prompt_sha256(prompt)
    today_date = parse_date(today)
    today_s = today_date.isoformat()
    manifest = load_manifest(root)
    key, meta = find_entry_by_prompt(prompt, manifest)

    if key is not None:
        labels = list(meta.get("labels") or [])
        if label and label not in labels:
            labels.append(label)
        due = bool(meta.get("next_refresh")) and today_s >= str(meta.get("next_refresh"))
        refresh = bool(due or force)
        if not refresh:
            if label and label not in (meta.get("labels") or []):
                if not dry_run:
                    meta["labels"] = sorted({x for x in labels if x})
                    _save_entry(root, key, meta, prompt,
                                template_paths(root, key)["template"].read_text(
                                    encoding="utf-8", errors="replace"
                                ), manifest)
            return {
                "status": "OK",
                "key": key,
                "meta": meta,
                "changed": False,
                "due": False,
                "label": label,
                "prompt": prompt,
            }
        status = "FORCE" if force else "DUE"
        if dry_run:
            return {
                "status": status,
                "key": key,
                "meta": meta,
                "changed": False,
                "due": due,
                "label": label,
                "prompt": prompt,
            }
        effective_label = label or (labels[0] if labels else "")
        new_version = int(meta.get("template_version") or 1) + 1
        next_refresh = add_one_month(today_date).isoformat()
        context = {
            "prompt": prompt,
            "label": effective_label,
            "key": key,
            "prompt_hash": digest,
            "template_version": new_version,
            "last_refreshed": today_s,
            "next_refresh": next_refresh,
            "previous_template": (
                template_paths(root, key)["template"].read_text(
                    encoding="utf-8", errors="replace"
                ) if template_paths(root, key)["template"].is_file() else ""
            ),
        }
        callback = _generation_callback(generator, cli_path, timeout)
        if callback is None:
            raise TemplateError("No template generator available for %s" % key)
        template_text = callback(context)
        validate_template_text(prompt, template_text)
        archived = _archive_old_template(root, key, meta)
        new_meta = _meta_from_values(
            key=key,
            labels=labels,
            prompt=prompt,
            prompt_hash=digest,
            template_text=template_text,
            version=new_version,
            created_at=meta.get("created_at") or today_s,
            last_refreshed=today_s,
            next_refresh=next_refresh,
            generator=generator_name or (
                getattr(generator, "__name__", "opencode-cli")
                if generator is not None else "opencode-cli"
            ),
        )
        _save_entry(root, key, new_meta, prompt, template_text, manifest)
        return {
            "status": "REFRESHED",
            "key": key,
            "meta": new_meta,
            "changed": True,
            "due": due,
            "label": effective_label,
            "prompt": prompt,
            "archived": str(archived) if archived else "",
        }

    old_label_key, old_label_meta = find_entry_by_label(label, manifest)
    status = "CHANGED" if old_label_meta else "NEW"
    if dry_run:
        candidate = prompt_key(label, prompt)
        return {
            "status": status,
            "key": candidate,
            "meta": None,
            "changed": False,
            "due": None,
            "label": label,
            "prompt": prompt,
            "changed_from": old_label_key or "",
        }

    candidate = prompt_key(label, prompt)
    # Avoid colliding with a different prompt that happened to share the key.
    hash_length = 8
    while candidate in manifest.get("templates", {}):
        existing = manifest["templates"][candidate]
        if existing.get("prompt_sha256") == digest:
            key, meta = candidate, existing
            break
        hash_length += 4
        candidate = prompt_key(label, prompt, hash_length=hash_length)
    else:
        key = candidate
    if key in manifest.get("templates", {}) and manifest["templates"][key].get("prompt_sha256") == digest:
        meta = manifest["templates"][key]
        labels = sorted({*(meta.get("labels") or []), label} if label else (meta.get("labels") or []))
        if label and label not in (meta.get("labels") or []):
            meta["labels"] = labels
            _save_entry(root, key, meta, prompt,
                        template_paths(root, key)["template"].read_text(
                            encoding="utf-8", errors="replace"
                        ), manifest)
        return {
            "status": "OK",
            "key": key,
            "meta": meta,
            "changed": False,
            "due": False,
            "label": label,
            "prompt": prompt,
        }

    next_refresh = add_one_month(today_date).isoformat()
    context = {
        "prompt": prompt,
        "label": label,
        "key": key,
        "prompt_hash": digest,
        "template_version": 1,
        "last_refreshed": today_s,
        "next_refresh": next_refresh,
        "previous_template": "",
    }
    callback = _generation_callback(generator, cli_path, timeout)
    if callback is None:
        raise TemplateError("No template generator available for %s" % key)
    template_text = callback(context)
    validate_template_text(prompt, template_text)
    new_meta = _meta_from_values(
        key=key,
        labels=[label] if label else [],
        prompt=prompt,
        prompt_hash=digest,
        template_text=template_text,
        version=1,
        created_at=today_s,
        last_refreshed=today_s,
        next_refresh=next_refresh,
        generator=generator_name or (
            getattr(generator, "__name__", "opencode-cli")
            if generator is not None else "opencode-cli"
        ),
    )
    _save_entry(root, key, new_meta, prompt, template_text, manifest)
    return {
        "status": "CREATED",
        "key": key,
        "meta": new_meta,
        "changed": True,
        "due": False,
        "label": label,
        "prompt": prompt,
        "changed_from": old_label_key or "",
    }


def check_or_refresh_templates(prompt_items, root=None, *, generator=None,
                               cli_path=None, timeout=900, today=None,
                               dry_run=False, force=False, generator_name=None):
    """Run ensure_prompt_template over [(label, prompt), ...] in order."""
    results = []
    seen = set()
    for item in prompt_items:
        if isinstance(item, dict):
            label = item.get("label") or ""
            prompt = item.get("prompt") or ""
        else:
            label, prompt = item
        prompt = normalize_prompt(prompt)
        if not prompt:
            continue
        digest = prompt_sha256(prompt)
        if digest in seen:
            continue
        seen.add(digest)
        result = ensure_prompt_template(
            prompt,
            label,
            root=root,
            generator=generator,
            cli_path=cli_path,
            timeout=timeout,
            today=today,
            dry_run=dry_run,
            force=force,
            generator_name=generator_name,
        )
        result["label"] = label
        results.append(result)
    return results


def template_for_prompt(prompt, root=None):
    """Return (key, meta, template_path) for a prompt, or (None, None, None)."""
    root = _root(root)
    manifest = load_manifest(root)
    key, meta = find_entry_by_prompt(prompt, manifest)
    if key is None:
        return None, None, None
    return key, meta, template_paths(root, key)["template"]


def copy_template_snapshot(run_folder, prompt=None, root=None, dry_run=False):
    """Copy the canonical template into a run folder as eval-template.md.

    The snapshot is copied verbatim; metadata is carried in the template's
    HTML-comment header. Existing snapshots are not changed if the run already
    has proposals or grades unless their bytes already match.
    """
    run_folder = Path(run_folder)
    if prompt is None:
        prompt_path = run_folder / "prompt.txt"
        if not prompt_path.is_file():
            raise TemplateError("Run has no prompt.txt: %s" % run_folder)
        prompt = prompt_path.read_text(encoding="utf-8", errors="replace")
    prompt = normalize_prompt(prompt)
    if not prompt:
        raise TemplateError("Run has an empty prompt: %s" % run_folder)
    key, meta, source = template_for_prompt(prompt, root)
    if key is None or not source.is_file():
        raise TemplateError(
            "No canonical eval-template for prompt %s (key missing). "
            "Run the template preflight/refresh first." % prompt_sha256(prompt)[:12]
        )
    text = source.read_text(encoding="utf-8", errors="replace")
    validate_template_text(prompt, text)
    destination = run_folder / TEMPLATE_FILE
    source_bytes = source.read_bytes()
    if destination.is_file():
        if destination.read_bytes() == source_bytes:
            return {
                "status": "current",
                "key": key,
                "meta": meta,
                "changed": False,
                "path": str(destination),
            }
        has_outputs = any(
            (run_folder / name).is_file()
            for name in ("eval-proposals.csv", "eval-grades.csv")
        )
        if has_outputs:
            raise TemplateError(
                "Existing %s differs from canonical %s and the run already has "
                "eval-proposals.csv or eval-grades.csv; not overwriting."
                % (destination, key)
            )
    if dry_run:
        return {
            "status": "would_copy",
            "key": key,
            "meta": meta,
            "changed": True,
            "path": str(destination),
        }
    destination.parent.mkdir(parents=True, exist_ok=True)
    _atomic_write_bytes(destination, source_bytes)
    return {
        "status": "copied",
        "key": key,
        "meta": meta,
        "changed": True,
        "path": str(destination),
    }


def snapshot_metadata(run_folder):
    """Return parsed header metadata from a run's template snapshot."""
    path = Path(run_folder) / TEMPLATE_FILE
    if not path.is_file():
        return {}
    return parse_template_metadata(path.read_text(encoding="utf-8", errors="replace"))
