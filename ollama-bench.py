#!/usr/bin/env python3
# ===========================================================================
#  ollama-bench.py  --  one runner for the Linux (.sh) and macOS (.mac) tiers
#
#  This is the Unix port of enter-prompt-models-spreadsheet-safe.ps1. It has the
#  same contract, the same columns and the same exit codes:
#
#    * one explicit endpoint, loopback by default, refusing redirects and
#      environment proxies so a run cannot be silently moved to another host;
#    * the installed inventory is read first and a failed read stops the run
#      before any prompt is sent; nothing is ever pulled;
#    * timing values come only from the API response's numeric fields, never
#      from the model's text;
#    * every CSV append is verified, and a model that stays resident stops the
#      run before the next one is measured;
#    * the headline leads with counts and names one of three verdicts -
#      ALL MODELS COMPLETE, FINISHED WITH ERRORS, RUN STOPPED EARLY - and the
#      console and the .done marker print the same line;
#    * exit 0 only when every model was reached, every row was written and
#      every unload was verified.
#
#  Needs Python 3.7+ and nothing else (standard library only).
# ===========================================================================

from __future__ import annotations

import argparse
import csv
import hashlib
import http.client
import ipaddress
import json
import math
import os
import re
import secrets
import socket
import ssl
import sys
import time
from pathlib import Path
from urllib import error, parse, request

# Column order is fixed: the CSV is what people open in a spreadsheet, and a
# shifted column is worse than a missing row.
HEADER = [
    "run_id", "run_index", "timestamp", "model", "requested_as", "status",
    "request_mode", "api_endpoint", "prompt_chars", "load_s", "total_s",
    "wall_s", "prompt_eval_count", "prompt_eval_rate", "eval_count",
    "eval_rate", "size_gib", "vram_gib", "processor", "context_length",
    "parameter_size", "quantization", "response_chars", "thinking_chars",
    "total_chars", "chars_per_second",
    "resident_after", "output_path", "notes",
]

GB = 1024.0 ** 3
SCRIPT_DIR = Path(__file__).resolve().parent


class RunError(Exception):
    """A problem that must stop the run with a readable message."""


# ---------------------------------------------------------------------------
# HTTP: one endpoint, direct, no proxy, no redirect
# ---------------------------------------------------------------------------

class _NoRedirect(request.HTTPRedirectHandler):
    # "One explicit endpoint" would be a lie if a 302 could move the traffic.
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


# Empty ProxyHandler: http_proxy/https_proxy in the environment cannot reroute a
# benchmark, and no_proxy mistakes cannot send a loopback run off-machine.
OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())


def http_json(url: str, *, method: str = "GET", body=None, timeout: float):
    data = None
    headers = {"Accept": "application/json"}
    if body is not None:
        data = json.dumps(body).encode("utf-8")
        headers["Content-Type"] = "application/json"
    req = request.Request(url, data=data, headers=headers, method=method)
    try:
        with OPENER.open(req, timeout=timeout) as response:
            raw = response.read()
    except error.HTTPError as exc:
        detail = ""
        try:
            text = exc.read().decode("utf-8", "replace").strip()
        except Exception:
            text = ""
        if text:
            try:
                detail = str(json.loads(text).get("error") or text)
            except Exception:
                detail = text
            detail = " ".join(detail.split())[:300]
        message = "HTTP %s %s" % (exc.code, exc.reason)
        raise RunError(message + (": " + detail if detail else "")) from None
    except (error.URLError, socket.timeout, TimeoutError, OSError) as exc:
        raise RunError(str(getattr(exc, "reason", exc))) from None
    try:
        return json.loads(raw.decode("utf-8"))
    except Exception:
        raise RunError("the response was not JSON") from None


# ---------------------------------------------------------------------------
# small helpers
# ---------------------------------------------------------------------------

def resolve_endpoint(text: str, allow_remote: bool) -> str:
    uri = parse.urlsplit(text)
    if not uri.scheme or not uri.netloc:
        raise RunError("Invalid --api value '%s'. Expected a full URL such as "
                       "http://127.0.0.1:11434" % text)
    scheme = uri.scheme.lower()
    if scheme not in ("http", "https"):
        raise RunError("Invalid --api scheme '%s'. Only http and https are "
                       "supported." % uri.scheme)
    if uri.path not in ("", "/") or uri.query or uri.fragment:
        raise RunError("Invalid --api value '%s'. Give only the base URL, for "
                       "example http://127.0.0.1:11434" % text)

    host = uri.hostname or ""
    loopback = host.lower() == "localhost"
    if not loopback:
        try:
            loopback = ipaddress.ip_address(host).is_loopback
        except ValueError:
            loopback = False
    if not loopback and not allow_remote:
        raise RunError(
            "Refusing to run against non-loopback endpoint '%s'. Measurements "
            "from another host are not this machine's numbers. Pass "
            "--allow-remote to override deliberately." % text)

    shown = "[%s]" % host if ":" in host else host
    netloc = shown if uri.port is None else "%s:%d" % (shown, uri.port)
    return "%s://%s" % (scheme, netloc)


def protect_cell(value) -> str:
    # Spreadsheets treat a cell starting with = + - @ (or a leading tab or line
    # break) as a formula, even when the CSV is quoted. A leading single quote
    # keeps it text. CWE-1236 / OWASP CSV injection.
    if value is None:
        return ""
    text = str(value)
    if text and (text[0] in "=+-@" or text[0] in "\t\n\r"):
        return "'" + text
    return text


def fmt_num(value: float) -> str:
    return "%.2f" % round(value, 2)


def short_error(text: str, limit: int = 110) -> str:
    """One readable line for a failed console row, instead of empty timings."""
    flat = " ".join(str(text or "").split())
    if not flat:
        return "no error text returned"
    return flat if len(flat) <= limit else flat[:limit - 3].rstrip() + "..."


def get_metric(value, name: str) -> float:
    # Timing data comes only from the response's numeric fields. A missing or
    # non-numeric value is a failed measurement, not a zero, and text in the
    # model's reply can never be mistaken for one.
    if value is None:
        raise ValueError("no %s in the response" % name)
    if isinstance(value, bool) or not isinstance(value, (int, float)):
        raise ValueError("%s is not a number ('%s')" % (name, value))
    number = float(value)
    if number != number or number in (float("inf"), float("-inf")):
        raise ValueError("%s is not a finite number" % name)
    if number < 0:
        raise ValueError("%s is negative (%s)" % (name, number))
    return number


def read_model_list(path_text: str) -> list:
    path = Path(path_text)
    if not path.is_absolute():
        path = SCRIPT_DIR / path
    if not path.is_file():
        raise RunError("Model list not found: %s" % path)
    names = []
    for line in path.read_text(encoding="utf-8").splitlines():
        name = line.split("#", 1)[0].strip()
        if name:
            names.append(name)
    return names


def resolve_installed(candidate: str, installed: list):
    # Exact match, then :latest-insensitive match. Anything else is not there.
    want = candidate.strip()
    if not want:
        return None
    for name in installed:
        if name.lower() == want.lower():
            return name
    want_base = want[:-len(":latest")] if want.endswith(":latest") else want
    for name in installed:
        base = name[:-len(":latest")] if name.endswith(":latest") else name
        if base.lower() == want_base.lower():
            return name
    return None


def split_names(values) -> list:
    out = []
    for value in values or []:
        for piece in value.replace(";", " ").replace(",", " ").split():
            out.append(piece)
    return out


# ---------------------------------------------------------------------------
# CSV writing: verified
# ---------------------------------------------------------------------------

def write_row(path: Path, row: dict) -> None:
    # A row that never reaches the CSV must not be counted as done: the file
    # would look complete with a model silently missing. Verify the append.
    missing = [name for name in HEADER if name not in row]
    if missing:
        raise RunError("internal error: row is missing %s" % ", ".join(missing))
    before = path.stat().st_size if path.exists() else 0
    try:
        with path.open("a", newline="", encoding="utf-8") as handle:
            writer = csv.writer(handle, lineterminator="\r\n")
            if before == 0:
                writer.writerow(HEADER)
            writer.writerow([row[name] for name in HEADER])
            handle.flush()
            os.fsync(handle.fileno())
    except OSError as exc:
        raise RunError("CSV write failed: %s" % exc) from None
    after = path.stat().st_size if path.exists() else 0
    if after <= before:
        raise RunError("CSV write failed: the file did not grow")


# ---------------------------------------------------------------------------
# Ollama state
# ---------------------------------------------------------------------------

def validated_model_list(payload, label: str) -> list:
    """Only an explicit list of named entries is evidence about residency.

    A missing or null "models" field is an *unknown* answer, not an empty one:
    treating it as empty would let the next model start without the isolation
    this tool promises. Invalid shape raises, so the caller retries and then
    reports 'unknown'. An explicit [] stays a verified empty list.
    """
    if not isinstance(payload, dict):
        raise RunError("%s: the response is not a JSON object" % label)
    if "models" not in payload:
        raise RunError("%s: no 'models' field in the response" % label)
    models = payload["models"]
    if models is None:
        raise RunError("%s: 'models' is null" % label)
    if not isinstance(models, list):
        raise RunError("%s: 'models' is not a list (%s)"
                       % (label, type(models).__name__))
    for position, entry in enumerate(models, start=1):
        if not isinstance(entry, dict):
            raise RunError("%s: entry %d is not an object" % (label, position))
        name = entry.get("name")
        if not isinstance(name, str) or not name.strip():
            raise RunError("%s: entry %d has no name" % (label, position))
    return models


def _positive_int(name: str):
    def parse_value(value: str) -> int:
        try:
            number = int(value)
        except ValueError:
            raise argparse.ArgumentTypeError("%s must be an integer" % name)
        if number <= 0:
            raise argparse.ArgumentTypeError("%s must be greater than 0" % name)
        return number
    return parse_value


def _non_negative_int(name: str):
    def parse_value(value: str) -> int:
        try:
            number = int(value)
        except ValueError:
            raise argparse.ArgumentTypeError("%s must be an integer" % name)
        if number < 0:
            raise argparse.ArgumentTypeError("%s must be 0 or greater" % name)
        return number
    return parse_value


def _non_negative_float(name: str):
    def parse_value(value: str) -> float:
        try:
            number = float(value)
        except ValueError:
            raise argparse.ArgumentTypeError("%s must be a number" % name)
        if not math.isfinite(number) or number < 0:
            raise argparse.ArgumentTypeError("%s must be 0 or greater" % name)
        return number
    return parse_value


# ---------------------------------------------------------------------------
# Guardrails: catch repetition loops and low-rate streams before the 3h cap
#
# Metrics updated 2026-12-31 after auditing 3-hour-timeout runs (see
# early-warning.txt / early-warning-metrics.json beside this script):
#   * longer rolling tail (12000 chars) so long-period repeated paragraphs,
#     long article cycles and numbered-list loops are still in view;
#   * whole-tail 4-word shingle ratio catches long inline loops whose local
#     60-word window is below threshold;
#   * repeated lines/sentences are gated by the whole-tail shingle ratio so
#     legitimate lists are not aborted;
#   * raw repeated short-unit pattern catches digit/URL loops that digit
#     normalization ("123" -> "#") would otherwise collapse.
# early-warning-metrics.json can override these values without editing code.
# ---------------------------------------------------------------------------

EARLY_METRICS_FILE = Path(__file__).resolve().parent / "early-warning-metrics.json"
DEFAULT_EARLY_METRICS = {
    "loop_tail_keep": 12000,
    "loop_tail_max": 24000,
    "loop_window_words": 60,
    "loop_shingle_size": 4,
    "loop_shingle_threshold": 0.50,
    "loop_tail_shingle_threshold": 0.55,
    "loop_combine_shingle": 0.35,
    "loop_repeat_count": 6,
    "loop_short_unit_min_chars": 60,
}


def load_early_metrics():
    values = dict(DEFAULT_EARLY_METRICS)
    try:
        if EARLY_METRICS_FILE.is_file():
            data = json.loads(EARLY_METRICS_FILE.read_text(encoding="utf-8"))
            metrics = data.get("metrics") if isinstance(data, dict) else None
            if isinstance(metrics, dict):
                for key, default in DEFAULT_EARLY_METRICS.items():
                    if key not in metrics:
                        continue
                    value = metrics[key]
                    if isinstance(default, int):
                        values[key] = int(value)
                    else:
                        values[key] = float(value)
    except (OSError, ValueError, TypeError):
        pass
    return values


_EARLY_METRICS = load_early_metrics()
LOOP_CHECK_EVERY = 20          # tokens between loop checks
LOOP_CONFIRM_CHECKS = 3        # consecutive checks before aborting
LOOP_TAIL_KEEP = _EARLY_METRICS["loop_tail_keep"]       # raw chars kept
LOOP_TAIL_MAX = _EARLY_METRICS["loop_tail_max"]         # trim point
LOOP_WINDOW_WORDS = _EARLY_METRICS["loop_window_words"]
LOOP_SHINGLE_SIZE = _EARLY_METRICS["loop_shingle_size"]
LOOP_SHINGLE_MIN_WORDS = 24
LOOP_SHINGLE_MIN_COUNT = 15
LOOP_SHINGLE_THRESHOLD = _EARLY_METRICS["loop_shingle_threshold"]
LOOP_TAIL_SHINGLE_THRESHOLD = _EARLY_METRICS["loop_tail_shingle_threshold"]
LOOP_COMBINE_SHINGLE = _EARLY_METRICS["loop_combine_shingle"]
LOOP_LINE_MIN_LEN = 20
LOOP_SENTENCE_MIN_LEN = 20
LOOP_REPEAT_COUNT = _EARLY_METRICS["loop_repeat_count"]
LOOP_SHORT_UNIT_MIN_CHARS = _EARLY_METRICS["loop_short_unit_min_chars"]
LOOP_TEMPLATE_COUNT = 6


def normalize_guard_text(raw: str) -> str:
    """Lowercase, turn digit runs into '#', and collapse spaces while keeping lines."""
    text = raw.lower()
    text = re.sub(r"\d+", "#", text)
    return re.sub(r"[^\S\n]+", " ", text)


def _shingle_ratio(words: list) -> float:
    if len(words) < LOOP_SHINGLE_MIN_WORDS:
        return 0.0
    shingles = [" ".join(words[i:i + LOOP_SHINGLE_SIZE])
                for i in range(len(words) - LOOP_SHINGLE_SIZE + 1)]
    if len(shingles) < LOOP_SHINGLE_MIN_COUNT:
        return 0.0
    return 1.0 - (len(set(shingles)) / float(len(shingles)))


def loop_guard_signal(raw_tail: str) -> str:
    """Return a short reason when the recent stream looks like a repetition loop."""
    if len(raw_tail) < 160:
        return ""

    # Raw repeated short unit: catches digit/URL loops that digit normalization
    # would collapse (for example a URL carrying "001001001...").
    if LOOP_SHORT_UNIT_MIN_CHARS > 0:
        unit_match = re.search(r"(?s)(.{2,16})\1{7,}", raw_tail)
        if unit_match and len(unit_match.group(0)) >= LOOP_SHORT_UNIT_MIN_CHARS:
            unit = "".join(ch for ch in unit_match.group(1) if not ch.isspace())
            if len(set(unit)) >= 2:
                return "repeated short unit"

    norm = normalize_guard_text(raw_tail)
    flat = re.sub(r"[^a-z0-9#]+", " ", norm).strip()
    words = flat.split()

    local_words = words[-LOOP_WINDOW_WORDS:]
    if _shingle_ratio(local_words) >= LOOP_SHINGLE_THRESHOLD:
        return "repeated 4-word shingles %.2f" % _shingle_ratio(local_words)

    # Whole-tail ratio catches long-period or inline loops where the last 60
    # words alone are below the local threshold.
    tail_ratio = _shingle_ratio(words)
    if tail_ratio >= LOOP_TAIL_SHINGLE_THRESHOLD:
        return "repeated 4-word tail shingles %.2f" % tail_ratio

    line_counts = {}
    for raw_line in norm.splitlines():
        line = " ".join(raw_line.split())
        if len(line) >= LOOP_LINE_MIN_LEN:
            line_counts[line] = line_counts.get(line, 0) + 1
    if line_counts:
        line, count = max(line_counts.items(), key=lambda item: item[1])
        if count >= LOOP_REPEAT_COUNT and tail_ratio >= LOOP_COMBINE_SHINGLE:
            return "repeated line x%d" % count

    sentence_counts = {}
    for raw_sentence in re.split(r"[.!?\n]+", norm):
        sentence = " ".join(raw_sentence.split())
        if len(sentence) >= LOOP_SENTENCE_MIN_LEN:
            sentence_counts[sentence] = sentence_counts.get(sentence, 0) + 1
    if sentence_counts:
        sentence, count = max(sentence_counts.items(), key=lambda item: item[1])
        if count >= LOOP_REPEAT_COUNT and tail_ratio >= LOOP_COMBINE_SHINGLE:
            return "repeated sentence x%d" % count

    template_tokens = re.findall(r"<\|\s*[a-z0-9_]+\s*\|>", raw_tail.lower())
    if template_tokens:
        counts = {}
        for token in template_tokens:
            counts[token] = counts.get(token, 0) + 1
        if max(counts.values()) >= 4 or len(template_tokens) >= LOOP_TEMPLATE_COUNT:
            return "repeated template tokens x%d" % len(template_tokens)

    if re.search(r"(?:#\s*[-\u2013\u2014,]\s*){4,}#", norm):
        return "repeated number chain"
    return ""


def stream_chat(request_uri: str, body: dict, *, timeout: int, startup_timeout: int,
                idle_timeout: int, progress_interval: int, label: str,
                min_tokens_per_sec: float = 1.0, slow_min_seconds: int = 60,
                slow_min_tokens: int = 5) -> dict:
    """POST with stream=true, returning the final JSON object with the full text merged.

    Three independent limits catch trouble without mistaking a slow model for a dead one:
      * startup_timeout: no stream data at all (model load / first token);
      * idle_timeout: stream went silent after generation started;
      * timeout: total wall clock for the request (runaways still producing tokens).
    Progress goes to stdout only when progress_interval > 0.
    """
    started = time.monotonic()
    total_deadline = started + timeout
    startup_deadline = min(started + startup_timeout, total_deadline)
    is_chat = "messages" in body

    def total_error(tokens: int) -> RunError:
        return RunError("timed out after %ss total; still streaming (%d tokens received)"
                        % (timeout, tokens))

    def startup_error(tokens: int) -> RunError:
        return RunError("startup timeout: no stream data within %ss (%d tokens received)"
                        % (startup_timeout, tokens))

    def idle_error(tokens: int) -> RunError:
        return RunError("stalled: no stream output for %ss after %d tokens"
                        % (idle_timeout, tokens))

    parts = parse.urlsplit(request_uri)
    host = parts.hostname or ""
    port = parts.port
    path = parts.path or "/"
    now = time.monotonic()
    if now >= total_deadline:
        raise total_error(0)
    if now >= startup_deadline:
        raise startup_error(0)
    remaining = max(0.01, min(startup_deadline, total_deadline) - now)
    if parts.scheme.lower() == "https":
        conn = http.client.HTTPSConnection(host, port, timeout=remaining,
                                           context=ssl.create_default_context())
    else:
        conn = http.client.HTTPConnection(host, port, timeout=remaining)
    content_parts = []
    thinking_parts = []
    tokens = 0
    final = None
    got_chunk = False
    last_chunk = started
    last_log = started
    loop_tail = ""
    loop_streak = 0
    loop_reason = ""
    first_token_at = None
    try:
        payload = json.dumps(body).encode("utf-8")
        headers = {"Content-Type": "application/json", "Accept": "application/x-ndjson"}
        try:
            conn.connect()
            now = time.monotonic()
            if now >= total_deadline:
                raise total_error(0)
            if now >= startup_deadline:
                raise startup_error(0)
            if conn.sock:
                conn.sock.settimeout(max(0.01, min(startup_deadline, total_deadline) - now))
            conn.request("POST", path, body=payload, headers=headers)
            now = time.monotonic()
            if now >= total_deadline:
                raise total_error(0)
            if now >= startup_deadline:
                raise startup_error(0)
            if conn.sock:
                conn.sock.settimeout(max(0.01, min(startup_deadline, total_deadline) - now))
            resp = conn.getresponse()
        except socket.timeout:
            now = time.monotonic()
            if total_deadline <= startup_deadline or now >= total_deadline:
                raise total_error(0) from None
            raise startup_error(0) from None
        except (OSError, http.client.HTTPException) as exc:
            raise RunError(str(exc) or exc.__class__.__name__) from None

        if 300 <= resp.status < 400:
            location = resp.getheader("Location") or ""
            raise RunError("HTTP %d redirect to %s refused" % (resp.status, location))
        if resp.status >= 400:
            detail = ""
            try:
                text = resp.read().decode("utf-8", "replace").strip()
            except Exception:
                text = ""
            if text:
                try:
                    detail = str(json.loads(text).get("error") or text)
                except Exception:
                    detail = text
                detail = " ".join(detail.split())[:300]
            head = ("HTTP %s %s" % (resp.status, resp.reason)).strip()
            raise RunError(head + (": " + detail if detail else ""))

        # With Connection: close (or HTTP/1.0) http.client detaches the socket
        # from conn (conn.sock becomes None), so later timeout changes must be
        # applied to the socket held by the response's buffered reader.
        active_sock = getattr(conn, "sock", None)
        if active_sock is None:
            raw = getattr(getattr(resp, "fp", None), "raw", None)
            active_sock = getattr(raw, "_sock", None)

        if progress_interval > 0:
            print("    progress %s: streaming (startup %ss, idle %ss, total %ss)"
                  % (label, startup_timeout, idle_timeout, timeout), flush=True)

        while True:
            now = time.monotonic()
            if now >= total_deadline:
                raise total_error(tokens)
            stage_deadline = (last_chunk + idle_timeout) if got_chunk else startup_deadline
            if now >= stage_deadline:
                raise (idle_error(tokens) if got_chunk else startup_error(tokens))
            wait_s = min(total_deadline - now, stage_deadline - now)
            kind = "total" if total_deadline <= stage_deadline else ("idle" if got_chunk else "startup")
            try:
                if active_sock is not None:
                    active_sock.settimeout(max(0.01, wait_s))
                line = resp.readline()
            except socket.timeout:
                if kind == "total":
                    raise total_error(tokens) from None
                if got_chunk:
                    raise idle_error(tokens) from None
                raise startup_error(tokens) from None
            except (OSError, http.client.HTTPException) as exc:
                raise RunError(str(exc) or exc.__class__.__name__) from None
            if not line:
                raise RunError("stream ended before done=true (%d tokens received)" % tokens)
            text = line.decode("utf-8", "replace").strip()
            if not text:
                continue
            try:
                chunk = json.loads(text)
            except Exception:
                raise RunError("invalid stream JSON from server: %s" % text[:120]) from None
            if not isinstance(chunk, dict):
                raise RunError("invalid stream JSON object from server")
            if chunk.get("error"):
                raise RunError(str(chunk["error"]))
            got_chunk = True
            last_chunk = time.monotonic()
            if is_chat:
                msg = chunk.get("message") or {}
                if not isinstance(msg, dict):
                    raise RunError("invalid stream JSON: message is not an object")
                c = str(msg.get("content") or "")
                t = str(msg.get("thinking") or "")
            else:
                c = str(chunk.get("response") or "")
                t = str(chunk.get("thinking") or "")
            if c:
                content_parts.append(c)
            if t:
                thinking_parts.append(t)
            if c or t:
                tokens += 1
                now = time.monotonic()
                loop_tail += t + c
                if len(loop_tail) > LOOP_TAIL_MAX:
                    loop_tail = loop_tail[-LOOP_TAIL_KEEP:]
                if first_token_at is None:
                    first_token_at = now
                if tokens % LOOP_CHECK_EVERY == 0:
                    reason = loop_guard_signal(loop_tail)
                    if reason:
                        loop_streak += 1
                        loop_reason = reason
                    else:
                        loop_streak = 0
                    if loop_streak >= LOOP_CONFIRM_CHECKS:
                        raise RunError("guardrail: repetition loop detected after %d tokens (%s)"
                                       % (tokens, loop_reason))
                if min_tokens_per_sec > 0:
                    elapsed = now - first_token_at
                    if elapsed >= slow_min_seconds and tokens >= slow_min_tokens:
                        rate = tokens / elapsed if elapsed > 0 else 0.0
                        if rate < min_tokens_per_sec:
                            raise RunError(
                                "guardrail: low output rate %.2f tok/s < %.2f tok/s "
                                "after %d tokens in %.1fs"
                                % (rate, min_tokens_per_sec, tokens, elapsed))
            if chunk.get("done") is True:
                final = chunk
                break
            if progress_interval > 0 and time.monotonic() - last_log >= progress_interval:
                now = time.monotonic()
                elapsed = now - started
                rate = tokens / elapsed if elapsed > 0 else 0.0
                print("    progress %s: %d tokens in %.1fs (%.2f tok/s), %.1fs since last token"
                      % (label, tokens, elapsed, rate, now - last_chunk), flush=True)
                last_log = now

        if final is None:
            raise RunError("stream ended before done=true (%d tokens received)" % tokens)
        if is_chat:
            message = dict(final.get("message") or {})
            message["content"] = "".join(content_parts)
            message["thinking"] = "".join(thinking_parts)
            final["message"] = message
        else:
            final["response"] = "".join(content_parts)
            final["thinking"] = "".join(thinking_parts)
        return final
    finally:
        try:
            conn.close()
        except Exception:
            pass


def installed_models(api: str) -> list:
    # A failed inventory read stops the run. Without it, a name that is not
    # installed would be sent to the server instead of skipped.
    try:
        payload = http_json(api + "/api/tags", timeout=20)
    except RunError as exc:
        raise RunError("Inventory lookup failed at %s/api/tags: %s" % (api, exc)) from None
    try:
        models = validated_model_list(payload, "inventory")
    except RunError as exc:
        raise RunError("Inventory lookup failed at %s/api/tags: %s" % (api, exc)) from None
    return [str(model["name"]) for model in models]


def read_residency(api: str):
    # ok=False means the list could not be read *or could not be understood*.
    # Neither is the same as "nothing is loaded", and neither may be reported as
    # a successful unload.
    try:
        payload = http_json(api + "/api/ps", timeout=10)
        return True, validated_model_list(payload, "residency list"), ""
    except RunError as exc:
        return False, [], str(exc)


def find_loaded(name: str, loaded: list):
    base = name[:-len(":latest")] if name.endswith(":latest") else name
    for entry in loaded:
        entry_name = str(entry.get("name", ""))
        entry_base = (entry_name[:-len(":latest")]
                      if entry_name.endswith(":latest") else entry_name)
        if entry_base.lower() == base.lower():
            return entry
    return None


def unload_model(api: str, name: str, wait_seconds: float = 20.0):
    # Documented unload form: POST the model with keep_alive 0, then confirm via
    # /api/ps. State is gone | still | unknown; 'unknown' means the residency
    # list could not be read, or was not a valid list of named entries, so the
    # unload is unproven. Only an explicit empty list proves 'gone'.
    post_error = ""
    try:
        http_json(api + "/api/generate", method="POST",
                  body={"model": name, "keep_alive": 0}, timeout=120)
    except RunError as exc:
        post_error = str(exc)

    deadline = time.monotonic() + wait_seconds
    last_error = ""
    failures = 0
    while time.monotonic() < deadline:
        ok, loaded, err = read_residency(api)
        if not ok:
            # A single blip or malformed answer should not turn a verified
            # unload into 'unknown'; three in a row means it cannot be proven.
            last_error = err
            failures += 1
            if failures >= 3:
                break
            time.sleep(0.6)
            continue
        failures = 0
        if not find_loaded(name, loaded):
            return "gone", post_error
        time.sleep(0.4)
    if failures >= 3:
        return "unknown", last_error
    return "still", post_error


def processor_label(entry) -> str:
    if not entry:
        return "not loaded"
    try:
        size = float(entry.get("size") or 0)
        vram = float(entry.get("size_vram") or 0)
    except (TypeError, ValueError):
        return "unknown"
    if size <= 0:
        return "unknown"
    pct = int(round(100.0 * vram / size))
    if pct == 100:
        return "100% GPU"
    if pct == 0:
        return "100% CPU"
    return "%d%% GPU / %d%% CPU" % (pct, 100 - pct)


# ---------------------------------------------------------------------------
# arguments
# ---------------------------------------------------------------------------

def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="ollama-bench.py",
        description="Run one prompt across a list of local Ollama models, one at "
                    "a time, and write one verified CSV row per model.",
        epilog="Exit 0 only when every model was reached, every row was written, "
               "every unload was verified and the .done marker was written; 1 "
               "otherwise; 2 for a usage error.")
    parser.add_argument("--prompt", help="Prompt text. Asked for on stdin when omitted.")
    parser.add_argument("--model", action="append", metavar="NAMES",
                        help="Comma/space separated model names. Wins over "
                             "MODELS_OVERRIDE, --list-file and models.txt.")
    parser.add_argument("--list-file", metavar="PATH",
                        help="Model list file, one name per line (# comments). "
                             "Relative paths resolve next to this script.")
    parser.add_argument("--num-ctx", type=int, default=0, metavar="N",
                        help="Pass num_ctx=N to the request (0 = model default).")
    parser.add_argument("--timeout", type=_positive_int("--timeout"), default=10800,
                        metavar="SECONDS",
                        help="Total wall-clock limit for one model request "
                             "(default: %(default)s = 3 hours).")
    parser.add_argument("--startup-timeout", type=_positive_int("--startup-timeout"),
                        default=900, metavar="SECONDS",
                        help="Abort when no stream data arrives at all (model load / "
                             "first token; default: %(default)s).")
    parser.add_argument("--idle-timeout", type=_positive_int("--idle-timeout"),
                        default=180, metavar="SECONDS",
                        help="Abort when streaming stops producing tokens for this long "
                             "(default: %(default)s).")
    parser.add_argument("--progress-interval", type=_non_negative_int("--progress-interval"),
                        default=30, metavar="SECONDS",
                        help="Print a streaming progress line every N seconds "
                             "(default: %(default)s; 0 disables).")
    parser.add_argument("--min-tokens-per-sec", type=_non_negative_float("--min-tokens-per-sec"),
                        default=1.0, metavar="RATE",
                        help="Abort when streaming output stays below this many tokens/sec "
                             "(default: %(default)s; 0 disables the low-rate guardrail).")
    parser.add_argument("--slow-min-seconds", type=_non_negative_int("--slow-min-seconds"),
                        default=60, metavar="SECONDS",
                        help="Only apply the low-rate guardrail after this many seconds of "
                             "generation (default: %(default)s).")
    parser.add_argument("--slow-min-tokens", type=_non_negative_int("--slow-min-tokens"),
                        default=5, metavar="N",
                        help="Only apply the low-rate guardrail after this many tokens "
                             "(default: %(default)s).")
    parser.add_argument("--mode", type=str.lower, choices=("chat", "generate"),
                        default="chat",
                        help="chat (default) posts one user message to /api/chat; "
                             "generate posts the raw prompt to /api/generate.")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Base URL of the Ollama server (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api. Off by default: a "
                             "benchmark is only meaningful on this machine.")
    parser.add_argument("--log-prompt", action="store_true",
                        help="Also store the prompt text in the .done file. The "
                             "prompt is always saved in <outputs>/prompt.txt; the "
                             ".done file otherwise keeps only its length and a "
                             "fingerprint.")
    parser.add_argument("--yes", action="store_true",
                        help="Skip the 'run against all installed models' confirmation.")
    return parser


def ask(prompt: str) -> str:
    try:
        return input(prompt)
    except EOFError:
        return ""


# ---------------------------------------------------------------------------
# main
# ---------------------------------------------------------------------------

def main(argv=None) -> int:
    args = build_parser().parse_args(argv)

    # endpoint, then inventory
    try:
        api = resolve_endpoint(args.api, args.allow_remote)
    except RunError as exc:
        print("error: %s" % exc, file=sys.stderr)
        return 1

    for variable in ("OLLAMA_HOST", "OLLAMA_BASE_URL"):
        # Informational only: this script never calls the Ollama CLI and never
        # lets an environment variable move its traffic.
        if os.environ.get(variable):
            print("warning: %s is set, but every request goes to %s. Pass --api "
                  "to target that host." % (variable, api), file=sys.stderr)

    try:
        http_json(api + "/api/version", timeout=5)
    except RunError:
        print("error: Ollama is not answering on %s. Start it with 'ollama serve' "
              "and try again." % api, file=sys.stderr)
        return 1

    try:
        installed = installed_models(api)
    except RunError as exc:
        print("error: %s" % exc, file=sys.stderr)
        print("Stopping: the model inventory must be readable before any prompt "
              "is sent.", file=sys.stderr)
        return 1
    if not installed:
        print("error: Ollama at %s reported no installed models. Stopping: there "
              "is nothing to run." % api, file=sys.stderr)
        return 1

    prompt = args.prompt
    if prompt is None:
        prompt = ask("Prompt: ")
    if not prompt:
        print("error: No prompt given.", file=sys.stderr)
        return 1

    requested = []
    if args.model:
        requested = split_names(args.model)
    elif os.environ.get("MODELS_OVERRIDE"):
        requested = split_names([os.environ["MODELS_OVERRIDE"]])
    elif args.list_file:
        try:
            requested = read_model_list(args.list_file)
        except RunError as exc:
            print("error: %s" % exc, file=sys.stderr)
            return 1
    else:
        default_list = SCRIPT_DIR / "models.txt"
        if default_list.is_file():
            requested = read_model_list("models.txt")
        else:
            requested = list(installed)
            if not args.yes:
                answer = ask("Run against all %d installed models? [Y/n] " % len(installed))
                if answer.strip().lower() in ("n", "no"):
                    return 0

    plan = []
    for item in requested:
        resolved = resolve_installed(item, installed)
        plan.append({"requested": item, "name": resolved or item,
                     "installed": bool(resolved)})
    if not plan:
        print("error: The model list is empty.", file=sys.stderr)
        return 1

    # Every artifact of a run goes in one results/ subfolder next to the runner,
    # so runs never litter the script folder. A run id, not the prompt, names
    # the files: no prompt text in paths, and a millisecond stamp plus a random
    # suffix so two runs cannot collide.
    results_dir = SCRIPT_DIR / "results"
    try:
        results_dir.mkdir(parents=True, exist_ok=True)
    except OSError as exc:
        print("error: cannot create %s: %s" % (results_dir, exc), file=sys.stderr)
        return 1
    while True:
        stamp = time.strftime("%Y%m%d-%H%M%S")
        millis = int(time.time() * 1000) % 1000
        run_id = "%s%03d-%s" % (stamp, millis, secrets.token_hex(2))
        csv_file = results_dir / ("ollama-run-%s.csv" % run_id)
        failed_file = results_dir / ("ollama-run-%s-failed.txt" % run_id)
        out_dir = results_dir / ("ollama-run-%s-outputs" % run_id)
        done_file = results_dir / ("ollama-run-%s.done" % run_id)
        if not csv_file.exists() and not out_dir.exists():
            break
    out_dir.mkdir(parents=True, exist_ok=False)
    # The prompt is kept with the run's outputs, so a result folder is
    # self-describing. The CSV and the file names still never contain it; the
    # .done marker keeps only the length and a fingerprint unless --log-prompt.
    (out_dir / "prompt.txt").write_text(prompt + "\n", encoding="utf-8")

    prompt_hash = hashlib.sha256(prompt.encode("utf-8")).hexdigest()[:16]
    mode = "Chat" if args.mode == "chat" else "Generate"

    print("")
    print("Run     : %s" % run_id)
    print("Prompt  : %s" % prompt)
    print("Mode    : %s" % mode)
    print("Endpoint: %s" % api)
    print("Models  : %d  (installed: %d)"
          % (len(plan), sum(1 for item in plan if item["installed"])))
    print("CSV     : %s" % csv_file)
    print("Outputs : %s" % out_dir)
    print("")

    index = 0
    succeeded = 0
    failed_runs = skipped = retained = unverified = write_failures = 0
    stop_reason = ""

    def add_failure(text: str) -> None:
        # The failed list is a convenience; a write error there must not end the run.
        # If the results folder vanished during the run, recreate it first so the
        # note still lands beside the other run files.
        try:
            results_dir.mkdir(parents=True, exist_ok=True)
        except OSError:
            pass
        try:
            with failed_file.open("a", encoding="utf-8") as handle:
                handle.write(text + "\n")
        except OSError as exc:
            print("warning: Could not append to %s : %s" % (failed_file, exc),
                  file=sys.stderr)

    for item in plan:
        index += 1
        model_name = item["name"]
        label = "[%d/%d] %s" % (index, len(plan), model_name)

        if not item["installed"]:
            skipped += 1
            print("%s ... NOT_INSTALLED" % label)
            add_failure("%s  [not installed]" % model_name)
            try:
                write_row(csv_file, {
                    "run_id": run_id, "run_index": index,
                    "timestamp": time.strftime("%Y-%m-%dT%H:%M:%S%z"),
                    "model": protect_cell(model_name),
                    "requested_as": protect_cell(item["requested"]),
                    "status": "not_installed", "request_mode": mode,
                    "api_endpoint": protect_cell(api),
                    "prompt_chars": len(prompt),
                    "load_s": "", "total_s": "", "wall_s": "",
                    "prompt_eval_count": "", "prompt_eval_rate": "",
                    "eval_count": "", "eval_rate": "",
                    "size_gib": "", "vram_gib": "", "processor": "",
                    "context_length": "", "parameter_size": "",
                    "quantization": "", "response_chars": "",
                    "thinking_chars": "", "total_chars": "",
                    "chars_per_second": "", "resident_after": "",
                    "output_path": "", "notes": "model not installed",
                })
            except RunError as exc:
                write_failures += 1
                add_failure("%s  [row not written] %s" % (model_name, exc))
                stop_reason = "the row for %s could not be written (%s)" % (model_name, exc)
                break
            continue

        body = {
            "model": model_name,
            "stream": True,
            # long enough to read /api/ps, short enough to never linger
            "keep_alive": 300,
        }
        if args.mode == "chat":
            body["messages"] = [{"role": "user", "content": prompt}]
            request_uri = api + "/api/chat"
        else:
            body["prompt"] = prompt
            request_uri = api + "/api/generate"
        if args.num_ctx > 0:
            body["options"] = {"num_ctx": args.num_ctx}

        started = time.monotonic()
        response = None
        error_text = ""
        try:
            # Streaming with independent startup / idle / total limits: a slow
            # model that keeps producing tokens is not mistaken for a stuck one.
            response = stream_chat(
                request_uri, body, timeout=args.timeout,
                startup_timeout=args.startup_timeout, idle_timeout=args.idle_timeout,
                progress_interval=args.progress_interval, label=label,
                min_tokens_per_sec=args.min_tokens_per_sec,
                slow_min_seconds=args.slow_min_seconds,
                slow_min_tokens=args.slow_min_tokens)
        except RunError as exc:
            error_text = str(exc)
        wall = time.monotonic() - started

        residency_ok, loaded, _ = read_residency(api)
        entry = find_loaded(model_name, loaded) if residency_ok else None
        processor = "unknown" if not residency_ok else processor_label(entry)
        size_gib = vram_gib = context_length = param_size = quant = ""
        if entry:
            try:
                size_gib = fmt_num(float(entry.get("size") or 0) / GB)
                vram_gib = fmt_num(float(entry.get("size_vram") or 0) / GB)
            except (TypeError, ValueError):
                size_gib = vram_gib = ""
            context_length = str(entry.get("context_length", ""))
            details = entry.get("details") or {}
            param_size = str(details.get("parameter_size", ""))
            quant = str(details.get("quantization_level", ""))

        unload_state, unload_error = unload_model(api, model_name)
        resident_value = {"gone": "no", "still": "yes"}.get(unload_state, "unknown")

        # Record a path only when a reply file actually exists. A failed request
        # produces no file, and a path to nothing is a broken reference; the
        # diagnostic belongs in notes instead.
        output_path = ""
        reply_error = ""
        response_chars = thinking_chars = 0
        if response is not None:
            if args.mode == "chat":
                message = response.get("message") or {}
                text = str(message.get("content") or "")
                thinking = str(message.get("thinking") or "")
            else:
                text = str(response.get("response") or "")
                thinking = str(response.get("thinking") or "")
            response_chars = len(text)
            thinking_chars = len(thinking)
            lines = []
            if thinking:
                lines += ["--- thinking ---", thinking, ""]
            if text:
                lines += ["--- response ---", text]
            target = out_dir / ("%d-%s.txt" % (
                index, model_name.replace(":", "_").replace("/", "_").replace("\\", "_")))
            try:
                target.write_text("\n".join(lines) + "\n", encoding="utf-8")
                if target.is_file():
                    output_path = str(target)
                else:
                    reply_error = "reply file not written: %s did not appear" % target
            except OSError as exc:
                reply_error = "reply file not written: %s" % exc

        status = "ok" if response is not None else "error"
        load_s = total_s = prompt_count = prompt_rate = eval_count = eval_rate = ""
        if response is not None and status == "ok":
            try:
                if response.get("done") is not True:
                    raise ValueError("the server did not report done=true (got '%s')"
                                     % response.get("done"))
                load_ns = get_metric(response.get("load_duration"), "load_duration")
                total_ns = get_metric(response.get("total_duration"), "total_duration")
                prompt_ns = get_metric(response.get("prompt_eval_duration"),
                                       "prompt_eval_duration")
                eval_ns = get_metric(response.get("eval_duration"), "eval_duration")
                prompt_tokens = get_metric(response.get("prompt_eval_count"),
                                           "prompt_eval_count")
                eval_tokens = get_metric(response.get("eval_count"), "eval_count")
                load_s = fmt_num(load_ns / 1e9)
                total_s = fmt_num(total_ns / 1e9)
                prompt_count = str(int(prompt_tokens))
                eval_count = str(int(eval_tokens))
                if prompt_ns > 0:
                    prompt_rate = fmt_num(prompt_tokens / (prompt_ns / 1e9))
                if eval_ns > 0:
                    eval_rate = fmt_num(eval_tokens / (eval_ns / 1e9))
            except ValueError as exc:
                # No number is invented to fill the gap: the row says it failed.
                status = "error"
                error_text = "metrics rejected: %s" % exc

        # Total characters produced and the character rate over the server's
        # whole request time. Divided by the stored total_s so the sheet's
        # own numbers reproduce the rate; blank when there is no total_s.
        total_chars = response_chars + thinking_chars
        chars_per_second = ""
        if total_s and status == "ok":
            try:
                seconds = float(total_s)
            except ValueError:
                seconds = 0.0
            if seconds > 0:
                chars_per_second = fmt_num(total_chars / seconds)

        note = ""
        if status != "ok":
            note = error_text
        if reply_error:
            note = (note + " " + reply_error).strip()
        if unload_state == "still":
            note = (note + " still resident after unload").strip()
        elif unload_state == "unknown":
            note = (note + " residency could not be verified: " + unload_error).strip()
        elif unload_error:
            note = (note + " unload request error: " + unload_error).strip()

        if status == "ok":
            print("%s ... ok  load %ss  total %ss  %s tok/s  %s  resident_after=%s"
                  % (label, load_s, total_s, eval_rate, processor, resident_value))
        else:
            # A failed row shows why it failed, not a line of empty measurements.
            print("%s ... %s  %s  resident_after=%s"
                  % (label, status, short_error(error_text), resident_value))

        try:
            write_row(csv_file, {
                "run_id": run_id, "run_index": index,
                "timestamp": time.strftime("%Y-%m-%dT%H:%M:%S%z"),
                "model": protect_cell(model_name),
                "requested_as": protect_cell(item["requested"]),
                "status": status, "request_mode": mode,
                "api_endpoint": protect_cell(api),
                "prompt_chars": len(prompt),
                "load_s": load_s, "total_s": total_s, "wall_s": fmt_num(wall),
                "prompt_eval_count": prompt_count, "prompt_eval_rate": prompt_rate,
                "eval_count": eval_count, "eval_rate": eval_rate,
                "size_gib": size_gib, "vram_gib": vram_gib,
                "processor": protect_cell(processor),
                "context_length": context_length,
                "parameter_size": protect_cell(param_size),
                "quantization": protect_cell(quant),
                "response_chars": response_chars, "thinking_chars": thinking_chars,
                "total_chars": total_chars, "chars_per_second": chars_per_second,
                "resident_after": resident_value,
                "output_path": protect_cell(output_path),
                "notes": protect_cell(note),
            })
        except RunError as exc:
            # A missing row would make a truncated run look complete. Stop here.
            write_failures += 1
            add_failure("%s  [row not written] %s" % (model_name, exc))
            stop_reason = "the row for %s could not be written (%s)" % (model_name, exc)
            break

        if status == "ok":
            succeeded += 1
        else:
            failed_runs += 1
            add_failure("%s  [error] %s" % (model_name, error_text))
        if unload_state == "still":
            retained += 1
            add_failure("%s  [still resident after unload]" % model_name)
        if unload_state == "unknown":
            unverified += 1
            add_failure("%s  [residency unverified] %s" % (model_name, unload_error))

        # A model still in memory would share the machine with the next one, so
        # every following row would be measuring the wrong thing. Stop instead.
        if unload_state != "gone":
            stop_reason = ("%s stayed resident after unload" % model_name
                           if unload_state == "still"
                           else "the unload of %s could not be verified: %s"
                                % (model_name, unload_error))
            break

    stopped = bool(stop_reason)
    rows_written = index - write_failures
    problems = failed_runs + retained + unverified + write_failures

    # Three verdicts, not two. Reaching every model is not the same as every
    # model succeeding, so "finished with errors" gets its own headline. The
    # counts lead, and the same line goes to the console and the .done marker.
    if stopped:
        verdict = "RUN STOPPED EARLY"
    elif problems:
        verdict = "FINISHED WITH ERRORS"
    else:
        verdict = "ALL MODELS COMPLETE"
    headline = "%d succeeded, %d failed, %d skipped - %s" % (
        succeeded, failed_runs, skipped, verdict)

    summary = [
        headline,
        "Verdict: %s" % verdict,
        "Run: %s" % run_id,
        "Endpoint: %s" % api,
        "Request mode: %s" % mode,
        "Prompt chars: %d" % len(prompt),
        "Prompt sha256: %s" % prompt_hash,
        "Spreadsheet: %s" % csv_file,
        "Models in list: %d" % len(plan),
        "Models reached: %d" % index,
        "Rows written: %d" % rows_written,
        "Succeeded: %d" % succeeded,
        "Failed runs: %d" % failed_runs,
        "Still resident: %d" % retained,
        "Residency unverified: %d" % unverified,
        "Rows not written: %d" % write_failures,
        "Skipped, not installed: %d" % skipped,
        "Output folder: %s" % out_dir,
    ]
    if stopped:
        summary.append("Stop reason: %s" % stop_reason)
    if args.log_prompt:
        summary.append("Prompt: %s" % prompt)
    # The .done marker is the proof the run finished. If the results folder vanished
    # during the run, recreate it; if the marker still cannot be written, say so
    # plainly and return 1 rather than crashing with a traceback.
    done_error = ""
    try:
        results_dir.mkdir(parents=True, exist_ok=True)
        done_file.write_text("\n".join(summary) + "\n", encoding="utf-8")
    except OSError as exc:
        done_error = str(exc)
        print("warning: could not write the done marker %s : %s" % (done_file, exc),
              file=sys.stderr)

    print("")
    print(headline)
    print("Run         : %s" % run_id)
    print("Mode        : %s" % mode)
    print("Endpoint    : %s" % api)
    print("Spreadsheet : %s" % csv_file)
    if done_error:
        print("Done marker : NOT WRITTEN (%s)" % done_error)
    else:
        print("Done marker : %s" % done_file)
    print("Reached     : %d of %d" % (index, len(plan)))
    print("Rows written: %d" % rows_written)
    print("Succeeded   : %d" % succeeded)
    print("Failed runs : %d" % failed_runs)
    print("Resident    : %d" % retained)
    print("Unverified  : %d" % unverified)
    print("Not written : %d" % write_failures)
    print("Skipped     : %d" % skipped)
    if stopped:
        print("Stopped     : %s" % stop_reason)
    if not args.log_prompt:
        print("Prompt text : saved in %s (use --log-prompt to also put it in .done)"
              % (out_dir / "prompt.txt"))
    if failed_file.exists():
        print("Failed list : %s" % failed_file)

    # 1 = anything other than a complete, verified run: an inference error, a
    # model still resident, an unverifiable unload, a row that did not reach the
    # CSV, a .done marker that could not be written, or a run cut short for one of
    # those reasons.
    return 1 if (problems > 0 or stopped or done_error) else 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        print("\nInterrupted. Partial results are on disk; the .done file was not "
              "written, so the run is not complete.", file=sys.stderr)
        sys.exit(130)
