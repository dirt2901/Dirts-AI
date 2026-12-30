# What a run writes

Four artifacts, all inside the `results/` subfolder next to the runner (created on first run), all named with the run id:

| File | Contents |
| --- | --- |
| `results/ollama-run-<runid>.csv` | one row per model reached, 29 columns |
| `results/ollama-run-<runid>.done` | completion or stop marker, counters, endpoint, prompt length + fingerprint |
| `results/ollama-run-<runid>-failed.txt` | one line per problem: failed run, still-resident model, unverified unload, row not written, not-installed name |
| `results/ollama-run-<runid>-outputs/` | `prompt.txt` (the prompt), and `<index>-<model>.txt` per model: thinking text and answer, kept separate |

`<runid>` is `yyyyMMdd-HHmmssfff-xxxx`: local time to the millisecond plus four
random hex characters, checked against existing files before use. Two runs started
in the same millisecond cannot collide, and the prompt appears only inside the
outputs folder, never in a file name.

## The `.done` file

The first line leads with the counts and names the verdict. The console prints the
identical line, so a log and a marker can never disagree:

```
2 succeeded, 1 failed, 0 skipped - FINISHED WITH ERRORS
```

Three verdicts, because reaching every model is not the same as every model
succeeding:

| Verdict | Meaning | Exit |
| --- | --- | --- |
| `ALL MODELS COMPLETE` | every model reached, nothing failed, every unload verified | 0 |
| `FINISHED WITH ERRORS` | every model reached, but at least one run failed | 1 |
| `RUN STOPPED EARLY` | the loop broke before reaching every model | 1 |

A skipped `not_installed` name is counted in `skipped` and is not a failure, so
`2 succeeded, 0 failed, 1 skipped - ALL MODELS COMPLETE` still exits 0.

Then the facts:

```
Verdict: FINISHED WITH ERRORS
Run: 20261206-054040676-8f4b
Endpoint: http://127.0.0.1:11434
Request mode: Chat
Prompt chars: 6
Prompt sha256: 908810d980c242e7
Spreadsheet: /path/to/ollama-run-20261206-054040676-8f4b.csv
Models in list: 3
Models reached: 3
Rows written: 3
Succeeded: 2
Failed runs: 1
Still resident: 0
Residency unverified: 0
Rows not written: 0
Skipped, not installed: 0
Output folder: /path/to/ollama-run-20261206-054040676-8f4b-outputs
```

`Stop reason: …` is appended only when the run stopped early.

- `Models in list` is what you asked for; `Models reached` is how far it got.
- `Succeeded` counts rows written with `status = ok`; `Failed runs` counts model
  runs that errored. The headline's three numbers are these plus `Skipped`.
- `Rows written` counts rows that actually landed in the CSV.
- The four problem counters are separate on purpose: an inference error, a model
  that stayed loaded, an unload that could not be verified, and a row that never
  reached disk are different problems with different fixes.
- The prompt is saved in the run's outputs folder as `prompt.txt`. The CSV holds
  only `prompt_chars`, and `.done` holds the length plus a 16-character SHA-256
  fingerprint; `-LogPrompt` / `--log-prompt` adds the text to `.done` too.
- No `.done` file at all means the run never finished (crash, Ctrl-C, killed
  terminal). Partial CSV rows are still on disk.
- Both the marker and the CSV are written as UTF-8 **without** a BOM on every
  platform and every PowerShell version, so the first line and the first column
  name are exactly what they look like.

## Console rows

A successful row shows its measurements:

```
[1/3] qwen3:8b ... ok  load 1.06s  total 1.20s  124.39 tok/s  100% CPU  resident_after=no
```

A failed row shows the server's error instead of a line of empty measurements:

```
[2/3] other:2b ... error  HTTP 404 Not Found: model "other:2b" not found, try pulling it first  resident_after=no
[3/3] qwen3:4b ... error  metrics rejected: no eval_count in the response  resident_after=no
```

The error is flattened to one line and truncated at 110 characters; the full text
stays in the CSV `notes` column and the `-failed.txt` list.

Responses stream. A request that returns no data for the startup timeout (default 900s), goes
silent for the idle timeout (default 180s) after generation begins, or is still generating after
the total 3-hour timeout is aborted and recorded as an error row with a specific reason
(`startup timeout...`, `stalled: no stream output...`, or `timed out after 10800s total...`), so
one stuck or runaway model cannot block the rest of the batch. Progress lines print while a
model is streaming.

Before the 3-hour ceiling, guardrails catch typical early failures:
- `guardrail: repetition loop detected after N tokens (...)` when the normalized rolling window
  shows sustained repeated 4-word shingles, lines/sentences, template tokens, or number chains.
- `guardrail: low output rate X tok/s < 1.00 tok/s after N tokens in Ts` when streaming stays
  below `-MinTokensPerSec` / `--min-tokens-per-sec` (default 1.0; `0` disables) after
  `-SlowMinSeconds` / `--slow-min-seconds` (default 60) and `-SlowMinTokens` /
  `--slow-min-tokens` (default 5).

The 3-hour total timeout remains as the safety net for anything that slips past the filters.

## The 29 CSV columns

| Column | Meaning | Source |
| --- | --- | --- |
| `run_id` | which run this row belongs to | generated |
| `run_index` | 1-based position in the list | generated |
| `timestamp` | local time the row was written | clock |
| `model` | resolved installed name | `/api/tags` |
| `requested_as` | the name as it appeared in the list | list file |
| `status` | `ok`, `error`, `not_installed` | run outcome |
| `request_mode` | `Chat` or `Generate` | option |
| `api_endpoint` | the endpoint actually used | option |
| `prompt_chars` | prompt length, not the prompt | prompt |
| `load_s` | model load time, seconds | `load_duration` |
| `total_s` | whole request, seconds | `total_duration` |
| `wall_s` | client-side wall time, seconds | stopwatch |
| `prompt_eval_count` | prompt tokens | `prompt_eval_count` |
| `prompt_eval_rate` | prompt tokens/second | count ÷ `prompt_eval_duration` |
| `eval_count` | generated tokens | `eval_count` |
| `eval_rate` | generated tokens/second | count ÷ `eval_duration` |
| `size_gib` | resident size, GiB | `/api/ps` `size` |
| `vram_gib` | resident VRAM, GiB | `/api/ps` `size_vram` |
| `processor` | `100% GPU`, `100% CPU`, `N% GPU / M% CPU`, `not loaded`, `unknown` | computed from the two above |
| `context_length` | context the server used | `/api/ps` |
| `parameter_size` | e.g. `8.0B` | `/api/ps` `details` |
| `quantization` | e.g. `Q4_K_M` | `/api/ps` `details` |
| `response_chars` | answer length | reply text |
| `thinking_chars` | thinking length, kept separate | reply text |
| `total_chars` | `response_chars` + `thinking_chars` | computed from the two above |
| `chars_per_second` | `total_chars` / `total_s`; blank when `total_s` is empty (errors, not installed) | computed from the two columns |
| `resident_after` | `no`, `yes`, `unknown` after the unload attempt | `/api/ps` polling |
| `output_path` | where the reply text was saved; **blank when no reply file exists** | generated |
| `notes` | error text, `metrics rejected: …`, unload problems | run outcome |

Rules that keep the numbers honest:

- Durations are converted from the response's **nanosecond** fields; rates are
  tokens per second. Nothing is parsed out of the reply text.
- A missing, non-numeric or negative field makes the row `error` with
  `metrics rejected: …` and **empty** timing cells — never a zero.
- `prompt_eval_rate` is empty when `prompt_eval_duration` is 0 (a cached prompt),
  rather than dividing by zero. Empty means "not measurable", not "instant".
- `resident_after = unknown` means `/api/ps` could not be read, or its answer was
  not a valid list of named entries (missing `models`, `null`, a string, an object,
  or an entry without a name). The unload is unproven. Both `yes` and `unknown`
  stop the run. Only an explicit `{"models": []}` counts as verified empty.
- `output_path` is written **only when a reply file actually exists**. A request
  that failed produced no file, so the cell is blank and the diagnostic stays in
  `notes`. A reply that arrived but whose metrics were rejected does have a file,
  so its path is kept. If the file cannot be written, the cell is blank and
  `notes` says `reply file not written: …`; the measurement itself is still
  recorded, because the CSV row — not the reply text — is the result.
- Any cell that a spreadsheet would read as a formula (`=`, `+`, `-`, `@`, leading
  tab or line break) is written with a leading `'`. Quoting alone is not enough:
  Excel, LibreOffice and Google Sheets all evaluate a quoted `=…` cell.
- Rows are UTF-8, CRLF-terminated (RFC 4180), with a header row.

## Exit codes

| Code | Meaning |
| --- | --- |
| `0` | every model reached, every row written, every unload verified, and the `.done` marker written |
| `1` | anything else: a failed run, a still-resident model, an unverified unload, a row that did not reach the CSV, a `.done` marker that could not be written, an early stop, or a refusal before starting (bad endpoint, unreadable inventory, no prompt) |
| `2` | usage error from the Python runner's argument parser |
| `130` | interrupted with Ctrl-C (Python runner); partial results on disk, no `.done` |

A skipped `not_installed` name is **not** a failure and does not change the exit
code. If the `results/` folder disappears during a run, the runner recreates it
before writing `.done` and the failed list. If the marker still cannot be
written, the console prints `Done marker : NOT WRITTEN (...)` and the runner
exits 1 cleanly instead of throwing an unhandled error.

## Reading the results

- Sort by `eval_rate` for generation speed, `load_s` for time-to-usable.
- Compare only rows with the same `request_mode`, prompt, `context_length` and
  `api_endpoint`. Chat-framed and generate-framed runs are not comparable.
- Thinking models can emit hundreds of tokens for a short request, so `total_s`
  often reflects output length rather than model speed; `thinking_chars` tells
  you which rows those are.
- One run per model is indicative, not statistically sound. Repeated entries in a
  list give you a second sample, with a warm cache.
