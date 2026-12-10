#!/usr/bin/env python3
"""List Ollama library models you do not have installed, with weights and size.

Scrapes the public catalog at ollama.com (the /library index, then each model's
/tags page), reads the installed set from the local Ollama server, and writes a
CSV with one row per downloadable tag you do not already have:

    model,weights,size_gb

A catalog tag is treated as "already have" when its digest matches an installed
model's digest (so aliases like :latest are recognised too), or, if no digest is
shown, when the names match. /api/tags is read from an explicit loopback
endpoint, with the same endpoint rules as the benchmark runners.

The CSV is an accumulator: entries already in it are kept and never rewritten,
so running this again only adds catalog entries that are new. `--prune-installed`
also drops rows for models you have since installed.

ignore-models.txt (written by build-ignore-list.py, step 1 of get-updates) lists
the models Ollama already has plus the weeded models that cannot chat. Those
names are removed from consideration twice over: catalog tags matching them are
not added, and rows already accumulated for them are dropped from the
spreadsheet - which is what stops an installed model being reported as missing
run after run. ":latest" is ignored when comparing, so "x" and "x:latest" are
the same model. Use --ignore to point somewhere else, or --ignore "" to disable.

Usage:
    python3 update-ollama-models.py
    python3 update-ollama-models.py --out my-missing-models.csv
    python3 update-ollama-models.py --include-installed
    python3 update-ollama-models.py --limit 5          # quick look

On Windows, Linux and macOS the matching launcher does the same thing:
    update-ollama-models.bat / .sh / .mac
"""
import argparse
import csv
import ipaddress
import json
import re
import sys
import time
from pathlib import Path
from urllib import error, parse, request

SCRIPT_DIR = Path(__file__).resolve().parent
CATALOG = "https://ollama.com"
USER_AGENT = "Mozilla/5.0 (compatible; ollama-model-list/1.0)"


class ListError(Exception):
    pass


class _NoRedirect(request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())


def fetch(url, *, timeout=30, attempts=2):
    last = None
    for attempt in range(1, attempts + 1):
        req = request.Request(url, headers={"User-Agent": USER_AGENT,
                                            "Accept": "text/html"})
        try:
            with OPENER.open(req, timeout=timeout) as response:
                return response.read().decode("utf-8", "replace")
        except error.HTTPError as exc:
            last = "HTTP %s %s" % (exc.code, exc.reason)
            if exc.code == 404:
                break
        except Exception as exc:
            last = str(getattr(exc, "reason", exc))
        if attempt < attempts:
            time.sleep(1.0)
    raise ListError("%s: %s" % (url, last))


def resolve_endpoint(text, allow_remote):
    uri = parse.urlsplit(text)
    if not uri.scheme or not uri.netloc:
        raise ListError("Invalid --api value '%s'. Expected a full URL such as "
                        "http://127.0.0.1:11434" % text)
    if uri.scheme.lower() not in ("http", "https"):
        raise ListError("Invalid --api scheme '%s'. Only http and https are "
                        "supported." % uri.scheme)
    if uri.path not in ("", "/") or uri.query or uri.fragment:
        raise ListError("Invalid --api value '%s'. Give only the base URL." % text)
    host = uri.hostname or ""
    loopback = host.lower() == "localhost"
    if not loopback:
        try:
            loopback = ipaddress.ip_address(host).is_loopback
        except ValueError:
            loopback = False
    if not loopback and not allow_remote:
        raise ListError("Refusing a non-loopback endpoint '%s'. Pass "
                        "--allow-remote to override deliberately." % text)
    shown = "[%s]" % host if ":" in host else host
    netloc = shown if uri.port is None else "%s:%d" % (shown, uri.port)
    return "%s://%s" % (uri.scheme.lower(), netloc)


def installed_models(api):
    """Name and digest of every installed model; a failed read stops the run."""
    url = api + "/api/tags"
    try:
        with OPENER.open(url, timeout=20) as response:
            payload = json.loads(response.read().decode("utf-8"))
    except error.HTTPError as exc:
        raise ListError("HTTP %s %s from %s" % (exc.code, exc.reason, url)) from None
    except Exception as exc:
        raise ListError("cannot reach %s: %s" % (url, exc)) from None
    # A missing or null list is an unknown answer, not an empty one.
    if not isinstance(payload, dict):
        raise ListError("the server's answer is not a JSON object")
    if "models" not in payload:
        raise ListError("no 'models' field in the answer from %s" % url)
    models = payload["models"]
    if models is None:
        raise ListError("'models' is null in the answer from %s" % url)
    if not isinstance(models, list):
        raise ListError("'models' is not a list in the answer from %s" % url)
    installed = []
    for position, entry in enumerate(models, start=1):
        if not isinstance(entry, dict):
            raise ListError("entry %d is not an object" % position)
        name = entry.get("name")
        if not isinstance(name, str) or not name.strip():
            raise ListError("entry %d has no name" % position)
        digest = str(entry.get("digest") or "")
        if digest.startswith("sha256:"):
            digest = digest[len("sha256:"):]
        installed.append((name.strip(), digest))
    return installed


LINK_RE = re.compile(r'href="/library/([A-Za-z0-9][A-Za-z0-9._-]*)"')
TAG_ANCHOR_RE = re.compile(
    r'<a href="/library/([A-Za-z0-9][^"]*)" class="group-hover:underline">')
SIZE_CELL_RE = re.compile(
    r'<p\s+class="col-span-2 text-neutral-500 text-\[13px\]">\s*([^<]+?)\s*</p>')
DIGEST_RE = re.compile(r'<span class="font-mono text-\[11px\]">([0-9a-f]{6,64})</span>')
BADGE_RE = re.compile(r'bg-\[#ddf4ff\][^>]*>([0-9.]+[bm])<', re.IGNORECASE)
SIZE_RE = re.compile(r'^(\d+(?:\.\d+)?)\s*(MB|GB|TB)$', re.IGNORECASE)


def library_models():
    html = fetch(CATALOG + "/library")
    names = []
    seen = set()
    for match in LINK_RE.finditer(html):
        name = match.group(1)
        if name not in seen:
            seen.add(name)
            names.append(name)
    if not names:
        raise ListError("no models found on %s/library - the page layout changed?" % CATALOG)
    return names


def parse_size(text):
    match = SIZE_RE.match(text.strip())
    if not match:
        return None
    value = float(match.group(1))
    unit = match.group(2).upper()
    if unit == "MB":
        value /= 1000.0
    elif unit == "TB":
        value *= 1000.0
    return value


def parse_tags(model, html):
    """[(tag_name, digest, size_text, size_gb)] for every tag on a /tags page."""
    anchors = list(TAG_ANCHOR_RE.finditer(html))
    rows = []
    for position, anchor in enumerate(anchors):
        tag = anchor.group(1)
        if not tag.startswith(model + ":"):
            continue
        end = anchors[position + 1].start() if position + 1 < len(anchors) else len(html)
        segment = html[anchor.end():end]
        size_match = SIZE_CELL_RE.search(segment)
        digest_match = DIGEST_RE.search(segment)
        size_text = size_match.group(1).strip() if size_match else ""
        digest = digest_match.group(1) if digest_match else ""
        rows.append((tag, digest, size_text, parse_size(size_text)))
    badges = [b.lower() for b in BADGE_RE.findall(html)]
    return rows, badges


PARAM_RE = re.compile(r'(?<![0-9.])(\d+(?:\.\d+)?)([bm])(?![a-z0-9])', re.IGNORECASE)


def tag_weights(tag, badges):
    suffix = tag.split(":", 1)[1] if ":" in tag else tag
    match = PARAM_RE.search(suffix)
    if match:
        return match.group(1) + match.group(2).upper()
    unique = sorted(set(badges))
    if len(unique) == 1:
        # No size in the tag name, but the model page advertises one size.
        return unique[0].upper()
    return "unknown"


def protect_cell(value):
    text = "" if value is None else str(value)
    if text and (text[0] in "=+-@" or text[0] in "\t\n\r"):
        return "'" + text
    return text


MLX_RE = re.compile(r'(?:^|[-_.])mlx(?:$|[-_.])', re.IGNORECASE)


def model_type(name):
    """'mlx' for Apple-silicon MLX builds, 'standard' for everything else."""
    return "mlx" if MLX_RE.search(str(name)) else "standard"


def read_existing(path):
    """Rows already in the spreadsheet, and the set of model names in it.

    The file is an accumulator: this run only adds entries that are not in it.
    Anything unexpected (different columns, a ragged line) is an error, not
    something to overwrite - the owner may have edited it. A file written
    before the model_type column is accepted, and the type is derived from the
    name (an MLX build says so in its tag).
    """
    rows = []
    seen = set()
    migrated = False
    if not path.exists():
        return rows, seen, migrated
    with path.open(newline="", encoding="utf-8") as handle:
        reader = csv.reader(handle)
        try:
            header = next(reader)
        except StopIteration:
            return rows, seen, migrated
        old_header = ["model", "weights", "size_gb"]
        new_header = old_header + ["model_type"]
        if header not in (old_header, new_header):
            raise ListError("%s has unexpected columns (%s); refusing to overwrite it"
                            % (path, ",".join(header)))
        has_type = header == new_header
        migrated = not has_type
        for line_no, record in enumerate(reader, start=2):
            if not record or not any(cell.strip() for cell in record):
                continue
            expected = 4 if has_type else 3
            if len(record) != expected:
                raise ListError("%s line %d has %d fields, expected %d"
                                % (path, line_no, len(record), expected))
            model = record[0]
            if model in seen:
                continue
            seen.add(model)
            if has_type:
                rows.append(tuple(record[:4]))
            else:
                rows.append(tuple(record[:3]) + (model_type(unprotected(model)),))
    return rows, seen, migrated


def unprotected(text):
    return text[1:] if text.startswith("'") else text


def normalized_name(text):
    """Lowercase, without a trailing ":latest", so aliases compare equal."""
    name = str(text).strip().lower()
    return name[:-len(":latest")] if name.endswith(":latest") else name


def read_ignore(path):
    """Normalized names from ignore-models.txt; empty when absent or disabled."""
    if path is None:
        return set()
    try:
        text = path.read_text(encoding="utf-8")
    except FileNotFoundError:
        return set()
    except OSError as exc:
        raise ListError("cannot read %s: %s" % (path, exc)) from None
    names = set()
    for line in text.splitlines():
        name = line.split("#", 1)[0].strip()
        if name:
            names.add(normalized_name(name))
    return names


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="List Ollama library models you do not have installed, "
                    "with weights and download size, to a CSV spreadsheet.")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL used to read the installed set "
                             "(default: %(default)s).")
    parser.add_argument("--out", default=str(Path("results") / "ollama-models-missing.csv"),
                        help="CSV path; relative paths resolve next to this "
                             "script (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api.")
    parser.add_argument("--include-installed", action="store_true",
                        help="Keep models whose digest or name is already installed.")
    parser.add_argument("--limit", type=int, default=0, metavar="N",
                        help="Only scrape the first N catalog entries (quick look).")
    parser.add_argument("--prune-installed", action="store_true",
                        help="Also remove rows whose model is now installed. Off "
                             "by default: an update only adds new entries.")
    parser.add_argument("--ignore", default="ignore-models.txt",
                        help="names to remove from consideration, both from the "
                             "scrape and from rows already in the spreadsheet "
                             "(default: %(default)s). Pass an empty value to "
                             "disable.")
    args = parser.parse_args(argv)

    out = Path(args.out)
    if not out.is_absolute():
        out = SCRIPT_DIR / out
    ignore_path = None
    if args.ignore.strip():
        ignore_path = Path(args.ignore)
        if not ignore_path.is_absolute():
            ignore_path = SCRIPT_DIR / ignore_path

    try:
        api = resolve_endpoint(args.api, args.allow_remote)
        installed = installed_models(api)
        names = library_models()
        existing_rows, existing_models, migrated = read_existing(out)
        ignored = read_ignore(ignore_path)
    except ListError as exc:
        print("error: %s" % exc, file=sys.stderr)
        return 1
    if args.limit > 0:
        names = names[:args.limit]

    installed_names = {name[:-len(":latest")] if name.endswith(":latest") else name
                       for name, _ in installed}
    installed_digests = {digest.lower() for _, digest in installed if digest}

    print("%d catalog entries, %d installed models, %d rows already in the spreadsheet"
          % (len(names), len(installed), len(existing_rows)))
    rows = []
    skipped_installed = 0
    skipped_ignored = 0
    already_listed = 0
    no_size = 0
    failed_pages = 0
    for position, model in enumerate(names, start=1):
        try:
            html = fetch("%s/library/%s/tags" % (CATALOG, model))
        except ListError as exc:
            failed_pages += 1
            print("warning: %s" % exc, file=sys.stderr)
            continue
        tags, badges = parse_tags(model, html)
        # Aliases (latest, cloud, ...) often carry no size in the name but share
        # a digest with a tag that does, so inherit weights when unambiguous.
        by_digest = {}
        for tag, digest, size_text, size_gb in tags:
            weights = tag_weights(tag, badges)
            if digest and weights != "unknown":
                by_digest.setdefault(digest, set()).add(weights)
        for tag, digest, size_text, size_gb in tags:
            if size_gb is None:
                no_size += 1
                continue
            weights = tag_weights(tag, badges)
            if weights == "unknown" and digest and len(by_digest.get(digest, ())) == 1:
                weights = next(iter(by_digest[digest]))
            already = False
            if digest and installed_digests:
                already = any(installed_digest.startswith(digest.lower())
                              for installed_digest in installed_digests)
            if not already:
                base = tag[:-len(":latest")] if tag.endswith(":latest") else tag
                already = base in installed_names
            if already and not args.include_installed:
                skipped_installed += 1
                continue
            if normalized_name(tag) in ignored:
                # On the ignore list: already have it, or it cannot chat.
                skipped_ignored += 1
                continue
            model_cell = protect_cell(tag)
            if model_cell in existing_models:
                # The spreadsheet is the accumulator: never rewrite an entry.
                already_listed += 1
                continue
            existing_models.add(model_cell)
            rows.append((model_cell, protect_cell(weights),
                         ("%.3f" % size_gb).rstrip("0").rstrip("."),
                         model_type(tag)))
        if position % 25 == 0 or position == len(names):
            print("  ... %d/%d pages" % (position, len(names)), flush=True)
        time.sleep(0.2)

    kept = existing_rows
    ignored_dropped = 0
    if ignored:
        # The accumulator would otherwise keep reporting an installed or weeded
        # model as missing for ever, so its rows go when the name is ignored.
        before = len(kept)
        kept = [row for row in kept
                if normalized_name(unprotected(row[0])) not in ignored]
        ignored_dropped = before - len(kept)
    pruned = 0
    if args.prune_installed:
        def is_installed(model_cell):
            base = unprotected(model_cell)
            base = base[:-len(":latest")] if base.endswith(":latest") else base
            return base in installed_names
        kept = [row for row in kept if not is_installed(row[0])]
        pruned = len(existing_rows) - ignored_dropped - len(kept)

    all_rows = kept + rows
    all_rows.sort(key=lambda row: row[0].lower())
    changed = (bool(rows) or pruned > 0 or ignored_dropped > 0
               or not out.exists() or migrated)
    if changed:
        try:
            out.parent.mkdir(parents=True, exist_ok=True)
            with out.open("w", newline="", encoding="utf-8") as handle:
                writer = csv.writer(handle, lineterminator="\r\n")
                writer.writerow(["model", "weights", "size_gb", "model_type"])
                writer.writerows(all_rows)
        except OSError as exc:
            print("error: cannot write %s: %s" % (out, exc), file=sys.stderr)
            return 1

    new_size = sum(float(row[2]) for row in rows if row[2])
    print("")
    if changed:
        print("Wrote %d models to %s" % (len(all_rows), out))
    else:
        print("No new models. Spreadsheet unchanged: %s" % out)
    print("New this run: %d   already listed: %d   pruned (now installed): %d"
          % (len(rows), already_listed, pruned))
    print("Download size of the new models: %.1f GB" % new_size)
    print("Excluded as already installed: %d" % skipped_installed)
    if ignore_path is not None:
        print("Ignore list      : %d name(s) from %s"
              % (len(ignored), ignore_path.name))
        print("Excluded by it   : %d catalog tag(s), %d spreadsheet row(s) removed"
              % (skipped_ignored, ignored_dropped))
    if no_size:
        print("Skipped without a listed size (e.g. cloud-only tags): %d" % no_size)
    if failed_pages:
        print("Pages that could not be read: %d" % failed_pages, file=sys.stderr)
    return 0 if not failed_pages else 1


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        sys.exit(130)
