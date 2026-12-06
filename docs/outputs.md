# What a run writes

Four artifacts, all next to the runner, all named with the run id — never with the
prompt:

| File | Contents |
| --- | --- |
| `ollama-run-<runid>.csv` | one row per model reached, 27 columns |
| `ollama-run-<runid>.done` | completion or stop marker, counters, endpoint, prompt length + fingerprint |
| `ollama-run-<runid>-failed.txt` | one line per problem: failed run, still-resident model, unverified unload, row not written, not-installed name |
| `ollama-run-<runid>-outputs/` | `<index>-<model>.txt` per model: thinking text and answer, kept separate |

`<runid>` is `yyyyMMdd-HHmmssfff-xxxx`: local time to the millisecond plus four
random hex characters, checked against existing files before use. Two runs started
in the same millisecond cannot collide, and no part of the prompt appears in a
path, a listing or a backup.

## The `.done` file

First line is the verdict:

```
ALL MODELS COMPLETE
```

or

```
RUN STOPPED EARLY
```

Then the facts:

```
Run: 20261206-054040676-8f4b
Endpoint: http://127.0.0.1:11434
Request mode: Chat
Prompt chars: 6
Prompt sha256: 908810d980c242e7
Spreadsheet: /path/to/ollama-run-20261206-054040676-8f4b.csv
Models in list: 96
Models reached: 37
Rows written: 37
Failed runs: 0
Still resident: 1
Residency unverified: 0
Rows not written: 0
Skipped, not installed: 0
Output folder: /path/to/ollama-run-20261206-054040676-8f4b-outputs
Stop reason: qwen3:32b stayed resident after unload
```

- `Models in list` is what you asked for; `Models reached` is how far it got.
- `Rows written` counts rows that actually landed in the CSV.
- The four problem counters are separate on purpose: an inference error, a model
  that stayed loaded, an unload that could not be verified, and a row that never
  reached disk are different problems with different fixes.
- `Stop reason` appears only when the run stopped early.
- The prompt itself is **not** stored. `Prompt chars` plus a 16-character SHA-256
  fingerprint let you match two runs of the same prompt without keeping the text.
  Add `-LogPrompt` / `--log-prompt` to archive it deliberately.
- No `.done` file at all means the run never finished (crash, Ctrl-C, killed
  terminal). Partial CSV rows are still on disk.

## The 27 CSV columns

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
| `resident_after` | `no`, `yes`, `unknown` after the unload attempt | `/api/ps` polling |
| `output_path` | where the reply text was saved | generated |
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
- Any cell that a spreadsheet would read as a formula (`=`, `+`, `-`, `@`, leading
  tab or line break) is written with a leading `'`. Quoting alone is not enough:
  Excel, LibreOffice and Google Sheets all evaluate a quoted `=…` cell.
- Rows are UTF-8, CRLF-terminated (RFC 4180), with a header row.

## Exit codes

| Code | Meaning |
| --- | --- |
| `0` | every model reached, every row written, every unload verified |
| `1` | anything else: a failed run, a still-resident model, an unverified unload, a row that did not reach the CSV, an early stop, or a refusal before starting (bad endpoint, unreadable inventory, no prompt) |
| `2` | usage error from the Python runner's argument parser |
| `130` | interrupted with Ctrl-C (Python runner); partial results on disk, no `.done` |

A skipped `not_installed` name is **not** a failure and does not change the exit
code.

## Reading the results

- Sort by `eval_rate` for generation speed, `load_s` for time-to-usable.
- Compare only rows with the same `request_mode`, prompt, `context_length` and
  `api_endpoint`. Chat-framed and generate-framed runs are not comparable.
- Thinking models can emit hundreds of tokens for a short request, so `total_s`
  often reflects output length rather than model speed; `thinking_chars` tells
  you which rows those are.
- One run per model is indicative, not statistically sound. Repeated entries in a
  list give you a second sample, with a warm cache.
