# `ollama-bench.py` — the Linux/macOS runner

One file, standard library only, Python 3.7+. It is the Unix port of
`enter-prompt-models-spreadsheet-safe.ps1` and implements the same contract,
columns, file names and exit codes.

```bash
python3 ollama-bench.py --help
python3 ollama-bench.py --list-file models-tiny.txt --prompt "Say ok" --yes
```

## Options

| Option | Meaning |
| --- | --- |
| `--prompt "text"` | prompt; asked for on stdin when omitted |
| `--model a,b` | names; wins over `MODELS_OVERRIDE` and `--list-file` |
| `--list-file path` | list file, one name per line, `#` comments allowed |
| `--mode chat\|generate` | `/api/chat` (default) or `/api/generate` |
| `--num-ctx N` | `num_ctx` sent with the request (0 = model default) |
| `--timeout SECONDS` | total wall-clock limit for one request, default `10800` (3 hours) |
| `--startup-timeout SECONDS` | abort when no stream data arrives at all, default `900` |
| `--idle-timeout SECONDS` | abort when the stream goes silent after generation starts, default `180` |
| `--progress-interval SECONDS` | print streaming progress every N seconds, default `30`; `0` disables |
| `--min-tokens-per-sec RATE` | abort sustained output below this rate, default `1.0` tok/s; `0` disables the low-rate guardrail |
| `--slow-min-seconds SECONDS` | generation time before the low-rate guardrail can trigger, default `60` |
| `--slow-min-tokens N` | tokens received before the low-rate guardrail can trigger, default `5` |
| `--api URL` | endpoint, default `http://127.0.0.1:11434` |
| `--allow-remote` | permit a non-loopback endpoint |
| `--log-prompt` | store the prompt text in `.done` |
| `--yes` | skip the all-installed confirmation |

Relative `--list-file` paths resolve next to the script, not to your shell's
working directory, so a launcher and a manual call behave the same.

Model responses stream (`stream=true` NDJSON) and are merged into the final
response object. The startup, idle, and total timeouts above bound one request;
progress lines go to stdout only (never the CSV) every `--progress-interval`
seconds, with `0` disabling them. Before those limits fire, guardrails abort
sustained repetition loops (`guardrail: repetition loop detected...`) and
streams below `--min-tokens-per-sec` (`guardrail: low output rate...`); the
3-hour total timeout remains the safety net.

## Reading the file, in order

1. **`HEADER`** — the 29 column names, in order. Rows are written by looking each
   name up in this list, so a column cannot silently shift; a row missing a field
   is an internal error, not a malformed CSV.
2. **`_NoRedirect` / `OPENER`** — one HTTP opener for the whole run, built with an
   empty `ProxyHandler` (environment proxies are ignored) and a redirect handler
   that raises instead of following. "One explicit endpoint" is enforced here.
3. **`http_json(url, method, body, timeout)`** — helper for the small JSON calls
   (`/api/version`, `/api/tags`, `/api/ps`, unload). **`stream_chat(...)`** does the
   model request with `stream=true`, reads NDJSON chunks line by line, merges the text and
   metrics into the final response object, and enforces the startup, idle and total
   timeouts. Both convert failures into a readable `RunError` (`HTTP 500 Internal Server
   Error: …`, a connection reason, a timeout/stall message, or `the response was not JSON`).
4. **`resolve_endpoint`** — requires a full `http`/`https` base URL with no path,
   query or fragment; detects loopback via `ipaddress` or the name `localhost`;
   refuses anything else unless `--allow-remote`; returns `scheme://host:port`
   (IPv6 hosts keep their brackets).
5. **`protect_cell`** — prefixes `'` when a cell starts with `=`, `+`, `-`, `@`,
   tab, newline or carriage return, so spreadsheets keep it as text (CWE-1236).
6. **`fmt_num` / `short_error`** — two decimals, locale-independent; and a
   one-line flattening of an error, truncated at 110 characters, for a failed
   console row (the full text stays in `notes` and `-failed.txt`).
7. **`get_metric`** — the measurement gate. `None` → "no X in the response";
   a string or bool → "X is not a number"; non-finite or negative → rejected.
   Generated text can never become a number here.
8. **`read_model_list`** — strips `#` comments and blank lines, keeps order and
   duplicates.
9. **`resolve_installed`** — exact case-insensitive match, then `:latest`-
   insensitive match, else `None` (which becomes a `not_installed` row).
10. **`split_names`** — splits `--model` and `MODELS_OVERRIDE` on commas,
    semicolons and whitespace.
11. **`write_row`** — appends the header if the file is new, writes the row,
    `flush()` + `os.fsync()`, then compares the file size before and after. If it
    did not grow, it raises `CSV write failed: the file did not grow`.
12. **`validated_model_list`** — the shape gate for `/api/tags` and `/api/ps`.
    The payload must be a JSON object whose `models` field is a **list**, and
    every entry must be an object with a non-empty string `name`. Missing,
    `null`, a string, an object or a nameless entry raises, so the caller retries
    and then reports `unknown`. An explicit `[]` passes as a verified empty list.
13. **`installed_models`** — `GET /api/tags`, 20 s, then the shape gate. A failure
    becomes `Inventory lookup failed at …` and stops the run before any prompt.
14. **`read_residency`** — `GET /api/ps`, 10 s, then the shape gate. Returns
    `(ok, models, error)`; `ok=False` means unreadable *or* malformed, and is
    never "nothing loaded".
15. **`find_loaded`** — `:latest`-insensitive lookup in the residency list.
16. **`unload_model`** — `POST /api/generate` with `keep_alive: 0`, then poll
    `/api/ps` for up to 20 s. Returns `gone`, `still`, or `unknown` after three
    consecutive unreadable or malformed residency responses. Only an explicit
    empty list yields `gone`.
17. **`processor_label`** — `100% GPU`, `100% CPU`, `N% GPU / M% CPU`,
    `not loaded`, or `unknown` when the size is missing.
18. **`build_parser` / `ask`** — argument definitions and the stdin prompt.
19. **`main`** — the sequence described in [README.md](README.md#what-a-run-does-in-order):
    endpoint → proxies/redirects → version → inventory → prompt → plan → results/
    subfolder + run id →
    per-model request, residency, unload, reply file, metric validation, verified
    row write, stop-on-unverified-unload → verdict headline → `.done` → exit code.
    The headline is `N succeeded, N failed, N skipped - <verdict>` with three
    verdicts (`ALL MODELS COMPLETE`, `FINISHED WITH ERRORS`, `RUN STOPPED EARLY`),
    and the same string goes to the console and the marker.
20. **`KeyboardInterrupt` handler** — Ctrl-C prints that partial results are on
    disk and that no `.done` was written, then exits 130. An interrupted run is
    never marked complete.

## Differences from the PowerShell runner

Only in mechanism, never in result:

| Concern | PowerShell | Python |
| --- | --- | --- |
| HTTP | `Invoke-RestMethod -MaximumRedirection 0`, `DefaultWebProxy = $null` | `urllib` opener with empty `ProxyHandler` and a refusing redirect handler |
| Residency/inventory shape | `Read-ModelListPayload` checks the raw JSON for `"models": [` before `ConvertFrom-Json`, because PowerShell unrolls a one-element array | `validated_model_list` checks `isinstance` on the parsed payload |
| CSV append | `Export-Csv -Append` | `csv.writer` + `flush` + `fsync` |
| Row verification | file size before/after | file size before/after |
| Prompt input | `Read-Host` | `input()` |
| Random suffix | `Get-Random` | `secrets.token_hex(2)` |

Both write CRLF-terminated CSV rows (RFC 4180), UTF-8, with the same header.

## Testing

The runner is exercised by a fake Ollama server (`--tags`, `--ps`, `--metrics`,
`--redirect` switches) covering: non-loopback refusal, dead endpoint, inventory
500, redirect refusal, residency 500, model stays resident, chat metrics,
generate metrics, text-valued timing field, missing timing field, formula-leading
model name, `not_installed` row, prompt privacy, row-write failure, and two real
runs through the `.sh` and `.mac` launchers. Sixteen cases, all passing.

A second suite runs **both** runners against the same fake server to check the
residency contract: explicit `[]`, `{}`, `{"models": null}`, a string, an object,
a nameless entry, one malformed answer followed by a good one, `/api/ps` 500,
a model that stays resident, and `/api/tags` with a missing or null `models`
field. Twenty-four cases (twelve per runner), all passing.

A third suite checks the verdict: three models with one failure, a one-model
control with zero successes, an all-ok run, a skipped name, rejected metrics and
an early stop — asserting the counts headline, that the console and the `.done`
first line are the same string, and that a failed row prints the server's error.
It finishes with a byte-level comparison of the headline and CSV header produced
by both runners, and checks neither file carries a BOM. Thirteen cases, all passing.
