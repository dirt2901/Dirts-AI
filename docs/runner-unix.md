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
| `--api URL` | endpoint, default `http://127.0.0.1:11434` |
| `--allow-remote` | permit a non-loopback endpoint |
| `--log-prompt` | store the prompt text in `.done` |
| `--yes` | skip the all-installed confirmation |

Relative `--list-file` paths resolve next to the script, not to your shell's
working directory, so a launcher and a manual call behave the same.

## Reading the file, in order

1. **`HEADER`** — the 27 column names, in order. Rows are written by looking each
   name up in this list, so a column cannot silently shift; a row missing a field
   is an internal error, not a malformed CSV.
2. **`_NoRedirect` / `OPENER`** — one HTTP opener for the whole run, built with an
   empty `ProxyHandler` (environment proxies are ignored) and a redirect handler
   that raises instead of following. "One explicit endpoint" is enforced here.
3. **`http_json(url, method, body, timeout)`** — the only way the script talks to
   the server. Sends JSON, reads JSON, and converts failures into a readable
   `RunError` (`HTTP 500 Internal Server Error: …`, a connection reason, or
   `the response was not JSON`).
4. **`resolve_endpoint`** — requires a full `http`/`https` base URL with no path,
   query or fragment; detects loopback via `ipaddress` or the name `localhost`;
   refuses anything else unless `--allow-remote`; returns `scheme://host:port`
   (IPv6 hosts keep their brackets).
5. **`protect_cell`** — prefixes `'` when a cell starts with `=`, `+`, `-`, `@`,
   tab, newline or carriage return, so spreadsheets keep it as text (CWE-1236).
6. **`fmt_num`** — two decimals, locale-independent.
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
12. **`installed_models`** — `GET /api/tags`, 20 s. A failure becomes
    `Inventory lookup failed at …` and stops the run.
13. **`read_residency`** — `GET /api/ps`, 10 s. Returns `(ok, models, error)`;
    `ok=False` is *not* "nothing loaded".
14. **`find_loaded`** — `:latest`-insensitive lookup in the residency list.
15. **`unload_model`** — `POST /api/generate` with `keep_alive: 0`, then poll
    `/api/ps` for up to 20 s. Returns `gone`, `still`, or `unknown` after three
    consecutive unreadable residency responses.
16. **`processor_label`** — `100% GPU`, `100% CPU`, `N% GPU / M% CPU`,
    `not loaded`, or `unknown` when the size is missing.
17. **`build_parser` / `ask`** — argument definitions and the stdin prompt.
18. **`main`** — the sequence described in [README.md](README.md#what-a-run-does-in-order):
    endpoint → proxies/redirects → version → inventory → prompt → plan → run id →
    per-model request, residency, unload, reply file, metric validation, verified
    row write, stop-on-unverified-unload → `.done` → exit code.
19. **`KeyboardInterrupt` handler** — Ctrl-C prints that partial results are on
    disk and that no `.done` was written, then exits 130. An interrupted run is
    never marked complete.

## Differences from the PowerShell runner

Only in mechanism, never in result:

| Concern | PowerShell | Python |
| --- | --- | --- |
| HTTP | `Invoke-RestMethod -MaximumRedirection 0`, `DefaultWebProxy = $null` | `urllib` opener with empty `ProxyHandler` and a refusing redirect handler |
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
