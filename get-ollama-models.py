#!/usr/bin/env python3
"""Build a spreadsheet of every Ollama library model, tested for MLX and chat.

Run this about once a month. It scrapes the public catalog at ollama.com (the
/library index, then each model's /tags page) and writes one row per tag:

    model,size_gb,parameter_size,mlx,chat

`size_gb` is the resolved manifest's total layer size (the catalog size is the
fallback when a manifest cannot be read). `parameter_size` is the model's own
reported parameter count (the registry config's model_type, e.g. "8.2B"),
normalized like "8.2b"; when a config does not report one, the tag name and the
model page's size badge are used, and anything still unknown is "unknown".

Every distinct model (tags that share a digest are tested once) is checked in
the registry before its flags are written:
  * mlx  - "yes" when the manifest is an MLX/tensor build (runner="mlx", or
    .tensor layers and no GGUF .model layer), "no" for a GGUF model;
  * chat - "yes" when the model can complete/chat, "no" when it cannot. For
    GGUF models this is Ollama's own rule: a <arch>.pooling_type or
    <arch>.decision.type key in the GGUF metadata marks an embedding or
    decision model; those keys sit in the first kilobytes of the file, so only
    the head of the model blob is read. When no such key appears in the head
    the model is marked chat-capable. Tensor/new-engine builds use the
    capabilities their config blob declares.
A test that cannot be read (missing manifest, unreadable blob) is "unknown",
never guessed.

A successful full run records today's date in last-ollama-pull.txt, so the file
says when the spreadsheet was last refreshed and the monthly run is next due.
A partial run (--limit, or a catalog page that could not be read) still writes
what it gathered but does not touch that date.

Usage:
    python3 get-ollama-models.py
    python3 get-ollama-models.py --limit 5            # quick look
    python3 get-ollama-models.py --workers 4
    python3 get-ollama-models.py --out catalogs/ollama-models.csv

Launchers for each platform:
    get-ollama-models.bat / .sh / .mac
"""
import argparse
import csv
import json
import re
import struct
import sys
import threading
import time
from concurrent.futures import ThreadPoolExecutor, as_completed
from datetime import date
from pathlib import Path
from urllib import error, parse, request

SCRIPT_DIR = Path(__file__).resolve().parent
CATALOG = "https://ollama.com"
REGISTRY = "https://registry.ollama.ai"
USER_AGENT = "Mozilla/5.0 (compatible; ollama-model-list/1.0)"
GGUF_HEAD = 256 * 1024
# Some new-engine builds keep their metadata megabytes in, so the read grows
# up to this bound before the model is treated as chat-capable.
MAX_GGUF_HEAD = 16 * 1024 * 1024


class CatalogError(Exception):
    pass


class _NoRedirect(request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


class _BlobRedirect(request.HTTPRedirectHandler):
    """Blobs are served from a storage host after a 307, so follow it - but
    only to https, and never many hops."""

    max_redirections = 5

    def redirect_request(self, req, fp, code, msg, headers, newurl):
        target = parse.urlsplit(newurl)
        if target.scheme.lower() != "https":
            raise error.HTTPError(req.full_url, code,
                                  "redirect to %s refused" % newurl, headers, fp)
        return super().redirect_request(req, fp, code, msg, headers, newurl)


_local = threading.local()
CATALOG_OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())


def _opener(blob=False):
    """One opener per thread (the registry tests run in worker threads)."""
    key = "blob" if blob else "plain"
    opener = getattr(_local, key, None)
    if opener is None:
        opener = request.build_opener(
            request.ProxyHandler({}),
            _BlobRedirect() if blob else _NoRedirect())
        setattr(_local, key, opener)
    return opener


def fetch_bytes(url, headers=None, *, blob=False, length=None, attempts=2,
                timeout=30):
    """Bytes from a URL, retried once; None when the answer never arrives."""
    last = None
    for attempt in range(1, attempts + 1):
        req = request.Request(url, headers=headers or {})
        try:
            with _opener(blob).open(req, timeout=timeout) as response:
                return response.read(length) if length else response.read()
        except error.HTTPError as exc:
            last = "HTTP %s %s" % (exc.code, exc.reason)
            if exc.code == 404:
                break
        except Exception as exc:  # network, timeout, short read
            last = str(getattr(exc, "reason", exc))
        if attempt < attempts:
            time.sleep(0.5)
    if last:
        print("    note: could not read %s (%s)" % (url, last), file=sys.stderr)
    return None


def fetch_text(url, *, attempts=2, timeout=30):
    """Catalog HTML; a failed read is an error the caller reports."""
    raw = fetch_bytes(url, {"User-Agent": USER_AGENT, "Accept": "text/html"},
                      attempts=attempts, timeout=timeout)
    if raw is None:
        raise CatalogError("could not read %s" % url)
    return raw.decode("utf-8", "replace")


def fetch_json(url, headers=None, *, blob=False, attempts=2, timeout=30):
    raw = fetch_bytes(url, headers, blob=blob, attempts=attempts, timeout=timeout)
    if raw is None:
        return None
    try:
        payload = json.loads(raw.decode("utf-8"))
    except (ValueError, UnicodeDecodeError):
        return None
    return payload if isinstance(payload, dict) else None


# --------------------------------------------------------------------------
# Catalog scraping (the /library index and each model's /tags page)
# --------------------------------------------------------------------------

LINK_RE = re.compile(r'href="/library/([A-Za-z0-9][A-Za-z0-9._-]*)"')
TAG_ANCHOR_RE = re.compile(
    r'<a href="/library/([A-Za-z0-9][^"]*)" class="group-hover:underline">')
SIZE_CELL_RE = re.compile(
    r'<p\s+class="col-span-2 text-neutral-500 text-\[13px\]">\s*([^<]+?)\s*</p>')
DIGEST_RE = re.compile(r'<span class="font-mono text-\[11px\]">([0-9a-f]{6,64})</span>')
BADGE_RE = re.compile(r'bg-\[#ddf4ff\][^>]*>([0-9.]+[bm])<', re.IGNORECASE)
SIZE_RE = re.compile(r'^(\d+(?:\.\d+)?)\s*(MB|GB|TB)$', re.IGNORECASE)
PARAM_RE = re.compile(r'(?<![0-9.])(\d+(?:\.\d+)?)([bm])(?![a-z0-9])', re.IGNORECASE)


def library_models(catalog):
    html = fetch_text(catalog.rstrip("/") + "/library")
    names = []
    seen = set()
    for match in LINK_RE.finditer(html):
        name = match.group(1)
        if name not in seen:
            seen.add(name)
            names.append(name)
    if not names:
        raise CatalogError("no models found on %s/library - the page layout changed?"
                           % catalog.rstrip("/"))
    return names


def parse_size(text):
    """'523MB'/'5.2GB' -> GB float; a range ('6.6GB - 9.5GB') -> None."""
    match = SIZE_RE.match((text or "").strip())
    if not match:
        return None
    value = float(match.group(1))
    unit = match.group(2).upper()
    if unit == "MB":
        value /= 1000.0
    elif unit == "TB":
        value *= 1000.0
    return value


def format_number(value):
    """Trim trailing zeros the way the other sheets do: 5.200 -> '5.2'."""
    if value is None:
        return ""
    return ("%.3f" % value).rstrip("0").rstrip(".") or "0"


def normalize_parameter_size(text):
    """'8.2B'/'271.00M'/'9b' -> '8.2b'/'271m'/'9b'; '' when there is none."""
    if not text:
        return ""
    match = PARAM_RE.search(str(text).strip())
    if not match:
        return ""
    number = match.group(1)
    if "." in number:
        number = number.rstrip("0").rstrip(".")
    return number + match.group(2).lower()


def tag_parameter_size(tag, badges):
    """Parameter size from the tag name, else the page's only size badge."""
    suffix = tag.split(":", 1)[1] if ":" in tag else tag
    found = normalize_parameter_size(suffix)
    if found:
        return found
    unique = sorted({normalize_parameter_size(b) for b in badges} - {""})
    if len(unique) == 1:
        return unique[0]
    return ""


def parse_tags(model, html):
    """Tag rows from a /tags page: dicts with model/digest/catalog size/params."""
    anchors = list(TAG_ANCHOR_RE.finditer(html))
    badges = [b.lower() for b in BADGE_RE.findall(html)]
    rows = []
    for position, anchor in enumerate(anchors):
        tag = anchor.group(1)
        if not tag.startswith(model + ":"):
            continue
        end = anchors[position + 1].start() if position + 1 < len(anchors) else len(html)
        segment = html[anchor.end():end]
        size_match = SIZE_CELL_RE.search(segment)
        digest_match = DIGEST_RE.search(segment)
        rows.append({
            "model": tag,
            "digest": digest_match.group(1).lower() if digest_match else "",
            "catalog_size_gb": parse_size(size_match.group(1)) if size_match else None,
            "tag_parameter_size": tag_parameter_size(tag, badges),
        })
    return rows


def protect_cell(value):
    text = "" if value is None else str(value)
    if text and (text[0] in "=+-@" or text[0] in "\t\n\r"):
        return "'" + text
    return text


# --------------------------------------------------------------------------
# Registry tests: MLX layers and chat capability, one distinct model at a time
# --------------------------------------------------------------------------

def registry_ref(name):
    """'qwen3:8b' -> ('library/qwen3', '8b'); 'me/m:tag' -> ('me/m', 'tag')."""
    base, _, tag = name.partition(":")
    tag = tag or "latest"
    path = base if "/" in base else "library/" + base
    return path, tag


def fetch_manifest(name, registry):
    path, tag = registry_ref(name)
    url = "%s/v2/%s/manifests/%s" % (registry.rstrip("/"), path, tag)
    return fetch_json(url, {"Accept": "application/vnd.docker.distribution.manifest.v2+json"})


def fetch_config(registry, path, manifest):
    digest = str((manifest.get("config") or {}).get("digest") or "")
    if not digest:
        return None
    url = "%s/v2/%s/blobs/%s" % (registry.rstrip("/"), path, digest)
    return fetch_json(url, {"Accept": "application/json"}, blob=True)


def manifest_is_mlx_only(manifest):
    """True (MLX/tensor build), False (GGUF), or None (manifest unreadable)."""
    if not isinstance(manifest, dict):
        return None
    if str(manifest.get("runner") or "").lower() == "mlx":
        return True
    kinds = [str(layer.get("mediaType") or "")
             for layer in manifest.get("layers") or []
             if isinstance(layer, dict)]
    if any(kind.endswith(".model") for kind in kinds):
        return False
    if any(kind.endswith(".tensor") for kind in kinds):
        return True
    return None


def manifest_total_size(manifest):
    total = 0
    for layer in manifest.get("layers") or []:
        if isinstance(layer, dict) and isinstance(layer.get("size"), (int, float)):
            total += layer["size"]
    return total / 1e9 if total > 0 else None


def model_layer_digests(manifest):
    return [str(layer.get("digest") or "")
            for layer in manifest.get("layers") or []
            if isinstance(layer, dict)
            and str(layer.get("mediaType") or "").endswith(".model")]


def fetch_blob_head(registry, path, digest, length=GGUF_HEAD):
    """The first bytes of a blob: GGUF metadata lives at the very start."""
    url = "%s/v2/%s/blobs/%s" % (registry.rstrip("/"), path, digest)
    return fetch_bytes(url, {"Range": "bytes=0-%d" % (length - 1)},
                       blob=True, length=length, attempts=2, timeout=30)


FIXED_SIZES = {0: 1, 1: 1, 2: 2, 3: 2, 4: 4, 5: 4, 6: 4, 7: 1,
               10: 8, 11: 8, 12: 8}


def _skip_gguf_value(raw, pos, vtype):
    if vtype in FIXED_SIZES:
        return pos + FIXED_SIZES[vtype]
    if vtype == 8:
        (length,) = struct.unpack_from("<Q", raw, pos)
        return pos + 8 + length
    if vtype == 9:
        (atype,) = struct.unpack_from("<I", raw, pos)
        (count,) = struct.unpack_from("<Q", raw, pos + 4)
        pos += 12
        if atype in FIXED_SIZES:
            return pos + FIXED_SIZES[atype] * count
        if atype == 8:
            for _ in range(count):
                (length,) = struct.unpack_from("<Q", raw, pos)
                pos += 8 + length
            return pos
        raise struct.error("unknown GGUF array type %s" % atype)
    raise struct.error("unknown GGUF value type %s" % vtype)


def gguf_keys(raw):
    """Metadata key names at the start of a GGUF file: (keys, complete).

    complete is False when the bytes given ran out before the key list ended.
    Returns (None, False) when the bytes are not a GGUF header at all.
    """
    if not raw or len(raw) < 24 or raw[:4] != b"GGUF":
        return None, False
    pos = 4
    (version,) = struct.unpack_from("<I", raw, pos)
    pos += 4
    if version < 2:
        return None, False
    pos += 8  # tensor count
    (count,) = struct.unpack_from("<Q", raw, pos)
    pos += 8
    keys = []
    try:
        for _ in range(count):
            (length,) = struct.unpack_from("<Q", raw, pos)
            pos += 8
            key = raw[pos:pos + length]
            if len(key) < length:
                raise struct.error("key cut short")
            pos += length
            keys.append(key.decode("utf-8", "replace"))
            (vtype,) = struct.unpack_from("<I", raw, pos)
            pos = _skip_gguf_value(raw, pos + 4, vtype)
    except struct.error:
        return keys, False
    return keys, True


def is_non_chat_key(key):
    """Ollama's own markers: <arch>.pooling_type (embedding) / decision.type."""
    return (key in ("pooling_type", "decision.type")
            or key.endswith(".pooling_type")
            or key.endswith(".decision.type"))


def config_capabilities(config):
    if not isinstance(config, dict):
        return None
    capabilities = config.get("capabilities")
    if not isinstance(capabilities, list) or not capabilities:
        return None
    return [str(c).lower() for c in capabilities]


def flag(value):
    return "unknown" if value is None else ("yes" if value else "no")


def test_model(name, registry, head_bytes=GGUF_HEAD):
    """(mlx, chat, config_parameter_size, manifest_size_gb) for one tag.

    Each of mlx/chat is True, False or None (unknown). Nothing is downloaded
    beyond the manifest, the small config blob and the head of the model file.
    The head starts small and grows only when the metadata runs past it, so a
    model whose pooling/decision key sits megabytes in (some new-engine models
    do) is still classified instead of being assumed chat-capable.
    """
    manifest = fetch_manifest(name, registry)
    if manifest is None:
        return None, None, "", None
    mlx = manifest_is_mlx_only(manifest)
    size_gb = manifest_total_size(manifest)
    path, _tag = registry_ref(name)
    config = fetch_config(registry, path, manifest)
    config_parameter = normalize_parameter_size(
        config.get("model_type") if isinstance(config, dict) else "")
    capabilities = config_capabilities(config)
    if capabilities is not None:
        # A config that declares capabilities is decisive either way.
        chat = "completion" in capabilities
        return mlx, chat, config_parameter, size_gb
    digests = model_layer_digests(manifest)
    if not digests:
        # A tensor/new-engine build with no declared capabilities.
        return mlx, None, config_parameter, size_gb
    keys = None
    length = head_bytes
    while True:
        raw = fetch_blob_head(registry, path, digests[0], length)
        keys, complete = gguf_keys(raw)
        if keys is None:
            return mlx, None, config_parameter, size_gb
        if any(is_non_chat_key(key) for key in keys):
            return mlx, False, config_parameter, size_gb
        if complete or length >= MAX_GGUF_HEAD:
            # No pooling/decision marker in the whole metadata block: the
            # marker keys Ollama looks for are not there, so it is chat.
            return mlx, True, config_parameter, size_gb
        length = min(length * 4, MAX_GGUF_HEAD)


# --------------------------------------------------------------------------
# last-ollama-pull.txt
# --------------------------------------------------------------------------

def read_last_pull(path):
    """The recorded date, or None when the file is missing or unreadable."""
    try:
        text = path.read_text(encoding="utf-8").strip()
    except (OSError, UnicodeDecodeError):
        return None
    if not text:
        return None
    try:
        return date.fromisoformat(text.split()[0])
    except ValueError:
        return None


def write_last_pull(path, day):
    path.write_text(day.isoformat() + "\n", encoding="utf-8", newline="\n")


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="List every Ollama library model with its size and parameter "
                    "size, testing each one for MLX and chat support.")
    parser.add_argument("--out", default=str(Path("catalogs") / "ollama-models.csv"),
                        help="spreadsheet to write; relative paths resolve next "
                             "to this script (default: %(default)s).")
    parser.add_argument("--last-pull", default="last-ollama-pull.txt",
                        help="file recording the date of the last full run "
                             "(default: %(default)s).")
    parser.add_argument("--catalog", default=CATALOG,
                        help="catalog base URL (default: %(default)s).")
    parser.add_argument("--registry", default=REGISTRY,
                        help="registry asked for each model's manifest "
                             "(default: %(default)s).")
    parser.add_argument("--limit", type=int, default=0, metavar="N",
                        help="Only scrape the first N catalog entries (quick look). "
                             "A limited run does not update the last-pull date.")
    parser.add_argument("--workers", type=int, default=8,
                        help="registry tests run at once (default: %(default)s).")
    parser.add_argument("--delay", type=float, default=0.1,
                        help="seconds between catalog page fetches "
                             "(default: %(default)s).")
    parser.add_argument("--dry-run", action="store_true",
                        help="Test and report, but write neither file.")
    args = parser.parse_args(argv)

    if args.workers < 1:
        print("error: --workers must be at least 1", file=sys.stderr)
        return 2
    if args.limit < 0:
        print("error: --limit cannot be negative", file=sys.stderr)
        return 2

    out = Path(args.out)
    if not out.is_absolute():
        out = SCRIPT_DIR / out
    last_pull = Path(args.last_pull)
    if not last_pull.is_absolute():
        last_pull = SCRIPT_DIR / last_pull

    started = time.monotonic()
    previous = read_last_pull(last_pull)
    if previous is not None:
        age = (date.today() - previous).days
        print("Last full pull: %s (%d day(s) ago%s)"
              % (previous.isoformat(), age,
                 "; due for this month's run" if age >= 30 else ""))
    else:
        print("Last full pull: never recorded")

    try:
        bases = library_models(args.catalog)
    except CatalogError as exc:
        print("error: %s" % exc, file=sys.stderr)
        return 1
    if args.limit > 0:
        bases = bases[:args.limit]

    # Scrape every tag, grouped by digest so alias tags are tested only once.
    groups = []            # {"representative": tag, "rows": [tag rows]}
    group_by_key = {}
    failed_pages = 0
    tag_count = 0
    for position, base in enumerate(bases, start=1):
        try:
            html = fetch_text("%s/library/%s/tags"
                              % (args.catalog.rstrip("/"), base))
        except CatalogError as exc:
            failed_pages += 1
            print("warning: %s" % exc, file=sys.stderr)
            continue
        for row in parse_tags(base, html):
            tag_count += 1
            key = (base, row["digest"] or row["model"])
            group = group_by_key.get(key)
            if group is None:
                group = {"representative": row["model"], "rows": []}
                group_by_key[key] = group
                groups.append(group)
            group["rows"].append(row)
        if position % 25 == 0 or position == len(bases):
            print("  ... %d/%d catalog pages, %d tags"
                  % (position, len(bases), tag_count), flush=True)
        if args.delay > 0:
            time.sleep(args.delay)

    if tag_count == 0:
        print("error: no model tags were found; nothing was written", file=sys.stderr)
        return 1

    print("")
    print("%d catalog entries, %d tags, %d distinct models to test"
          % (len(bases), tag_count, len(groups)))

    # Test each distinct model in the registry (bounded concurrency).
    results = [None] * len(groups)
    done = 0
    with ThreadPoolExecutor(max_workers=args.workers) as pool:
        futures = {
            pool.submit(test_model, group["representative"], args.registry): index
            for index, group in enumerate(groups)
        }
        for future in as_completed(futures):
            index = futures[future]
            try:
                results[index] = future.result()
            except Exception as exc:  # a worker must never lose the whole run
                print("    warning: test failed for %s (%s)"
                      % (groups[index]["representative"], exc), file=sys.stderr)
                results[index] = (None, None, "", None)
            done += 1
            if done % 500 == 0 or done == len(groups):
                print("  ... tested %d/%d distinct models" % (done, len(groups)),
                      flush=True)

    rows = []
    mlx_counts = {"yes": 0, "no": 0, "unknown": 0}
    chat_counts = {"yes": 0, "no": 0, "unknown": 0}
    for group, (mlx, chat, config_parameter, manifest_size) in zip(groups, results):
        # A tag with no size of its own inherits its digest group's.
        group_parameters = {row["tag_parameter_size"] for row in group["rows"]
                            if row["tag_parameter_size"]}
        inherited = group_parameters.pop() if len(group_parameters) == 1 else ""
        for row in group["rows"]:
            parameter = (config_parameter or row["tag_parameter_size"]
                         or inherited or "unknown")
            size = manifest_size if manifest_size is not None else row["catalog_size_gb"]
            mlx_flag = flag(mlx)
            chat_flag = flag(chat)
            mlx_counts[mlx_flag] += 1
            chat_counts[chat_flag] += 1
            rows.append((protect_cell(row["model"]),
                         format_number(size),
                         protect_cell(parameter),
                         mlx_flag,
                         chat_flag))
    rows.sort(key=lambda row: row[0].lower())

    written = False
    if not args.dry_run:
        try:
            out.parent.mkdir(parents=True, exist_ok=True)
            with out.open("w", newline="", encoding="utf-8") as handle:
                writer = csv.writer(handle, lineterminator="\r\n")
                writer.writerow(["model", "size_gb", "parameter_size", "mlx", "chat"])
                writer.writerows(rows)
            written = True
        except OSError as exc:
            print("error: cannot write %s: %s" % (out, exc), file=sys.stderr)
            return 1

    complete = failed_pages == 0 and args.limit == 0
    if written and complete:
        try:
            write_last_pull(last_pull, date.today())
        except OSError as exc:
            print("error: cannot write %s: %s" % (last_pull, exc), file=sys.stderr)
            return 1

    elapsed = time.monotonic() - started
    print("")
    if args.dry_run:
        print("(dry run - nothing written)")
    elif written:
        print("Wrote %d models to %s" % (len(rows), out))
    print("Distinct models tested : %d (%d tags)" % (len(groups), len(rows)))
    print("MLX                    : %s" % ", ".join(
        "%s=%d" % item for item in sorted(mlx_counts.items())))
    print("Chat capable           : %s" % ", ".join(
        "%s=%d" % item for item in sorted(chat_counts.items())))
    if failed_pages:
        print("Catalog pages not read : %d (spreadsheet is incomplete)" % failed_pages,
              file=sys.stderr)
    if complete and written:
        print("Last pull recorded     : %s (%s)"
              % (date.today().isoformat(), last_pull))
    elif not args.dry_run:
        print("Last pull not updated  : this was not a complete run")
    print("Elapsed                : %.0f seconds" % elapsed)
    return 0 if failed_pages == 0 else 1


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        print("\nInterrupted. Nothing was written.", file=sys.stderr)
        sys.exit(130)
