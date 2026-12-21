# Dirts-AI — main branch: hardened Ollama benchmark

This is the `main` branch. It holds the base Ollama benchmark runners, launchers,
tier lists, and runner documentation. The other branches build on this base with
grading, model-management, VM, Finder, and results material.

## Repository branches

| Branch | What it holds |
| --- | --- |
| [`main`](https://github.com/dirt2901/Dirts-AI/tree/main) | Hardened Ollama benchmark runners, launchers, tier lists, and runner docs |
| [`AI-Eval`](https://github.com/dirt2901/Dirts-AI/tree/AI-Eval) | Grading workflow (`evaluate-results.py`) plus the shared model-management helpers |
| [`ai-tester`](https://github.com/dirt2901/Dirts-AI/tree/ai-tester) | Full test toolbox: model updates, verification, test planning, grading updates, omit pruning, portable bundle |
| [`ai-vm-framework`](https://github.com/dirt2901/Dirts-AI/tree/ai-vm-framework) | Hypervisor comparison guides and per-hypervisor VM setup guides |
| [`finder`](https://github.com/dirt2901/Dirts-AI/tree/finder) | Draft implementation plan for the Finder local file-index/search tool (planning only) |
| [`results`](https://github.com/dirt2901/Dirts-AI/tree/results) | `ai-results/` benchmark output archive and `grading.txt` model ranking |

Run one prompt across a list of local [Ollama](https://ollama.com) models, one at
a time, and write one row per model to a CSV with the timings and where the model
actually ran (GPU / CPU / split).

Timings are read from the API response's numeric fields (`eval_count`,
`eval_duration`, `total_duration`, …), never scraped from the model's text, so
generated output cannot be mistaken for a measurement.

Each model is unloaded after its row is recorded, so the next model starts with
the whole machine instead of sharing memory with the previous one. If that unload
cannot be verified, the run stops there rather than measure the next model while
the previous one is still loaded.

This set replaces the original `enter-prompt-*-models-spreadsheet-unload.bat`
scripts. The old ones passed the prompt, the model list and `MODELS_OVERRIDE`
through `cmd.exe`, so shell metacharacters in typed text could break a run or
execute commands. Here a shell is only a launcher: it starts the runner and hands
it nothing. The prompt is typed into the runner and sent as a JSON body.

Three platforms, one contract:

| Platform | Launchers | Runner |
| --- | --- | --- |
| Windows | `.bat` | `enter-prompt-models-spreadsheet-safe.ps1` (PowerShell 5.1+) |
| Linux | `.sh` | `ollama-bench.py` (Python 3.7+) |
| macOS | `.mac` | `ollama-bench.py` (Python 3.7+) |

Both runners read the same list files, write the same 27 CSV columns, use the same
file names and the same exit codes. Step-by-step explanations of every file are in
[`docs/README.md`](docs/README.md).

## Files

| File | Role |
| --- | --- |
| `enter-prompt-tiny-models-spreadsheet-unload.bat` | Windows launcher, `< 9B` list (38 entries) |
| `enter-prompt-small-models-spreadsheet-unload.bat` | Windows launcher, adds 12B–16B (46 entries) |
| `enter-prompt-large-models-spreadsheet-unload.bat` | Windows launcher, every list entry (96) |
| `enter-prompt-models-spreadsheet-safe.bat` | Windows launcher, `models.txt` or all installed |
| `enter-prompt-models-spreadsheet-safe.ps1` | the Windows runner |
| `enter-prompt-tiny-models-spreadsheet-unload.sh` | Linux launcher, 38 entries |
| `enter-prompt-small-models-spreadsheet-unload.sh` | Linux launcher, 46 entries |
| `enter-prompt-large-models-spreadsheet-unload.sh` | Linux launcher, 96 entries |
| `enter-prompt-tiny-models-spreadsheet-unload.mac` | macOS launcher, 38 entries |
| `enter-prompt-small-models-spreadsheet-unload.mac` | macOS launcher, 46 entries |
| `enter-prompt-large-models-spreadsheet-unload.mac` | macOS launcher, 96 entries |
| `ollama-bench.py` | the Linux/macOS runner |
| `models-tiny.txt` / `models-small.txt` / `models-large.txt` | model names, one per line, shared by all platforms |
| `docs/` | step-by-step documentation, one page per file group |

Lists keep their original order and their original duplicate entries; duplicates
are run again on purpose, so the CSV has more rows than there are unique names.
There is one runner: a preset is only a list file, not a separate implementation.

## Where traffic goes

Every request — version, inventory, generation, residency, unload — goes to one
explicit endpoint, `-Api` (`--api` on Linux/macOS), default `http://127.0.0.1:11434`.

- The endpoint is printed at start, stored in every CSV row (`api_endpoint`) and
  repeated in the `.done` file, so a result can be traced to a server afterwards.
- A non-loopback endpoint is **refused** unless you pass `-AllowRemote` /
  `--allow-remote`. Timings from another machine are not this machine's numbers.
- **Redirects are refused** and **proxies are disabled** for the run, so neither a
  302 nor `http_proxy`/`https_proxy` can quietly move the traffic elsewhere. A
  refused redirect is recorded as a failed row, not followed.
- The Ollama **CLI is never invoked**, so `OLLAMA_HOST` cannot move a run. If it
  is set to a different host, the script says so and still uses the endpoint you
  gave it.

## What is not promised

"This only talks to localhost" is true of the script, not of every possible
server configuration:

- **No model is ever pulled.** Names missing from `/api/tags` are recorded as
  `not_installed` and skipped. `/api/chat` and `/api/generate` return 404 for an
  unknown model rather than fetching it — pulling is a CLI behaviour this script
  does not use.
- **Inventory failure stops the run.** If `/api/tags` cannot be read, reports no
  models, or answers with a missing/`null`/non-list `models` field, the script
  exits non-zero before sending a prompt. It never guesses at the installed set.
- **Cloud features are the server's business.** If the Ollama server has cloud
  features enabled, cloud-hosted models can be listed by `/api/tags` and running
  one sends the prompt off this machine. Disable them before local-only runs.

### Disabling Ollama cloud features

In `~/.ollama/server.json` (Windows: `C:\Users\<you>\.ollama\server.json`):

```json
{ "disable_ollama_cloud": true }
```

or set the environment variable for the server:

```powershell
$env:OLLAMA_NO_CLOUD = "1"
```

Restart Ollama afterwards. Its log should show `Ollama cloud disabled: true`.
Removing those lines re-enables cloud models and web search.

## Where the numbers come from

One non-streaming request per model: `/api/chat` with a single user message by
default, or `/api/generate` with `-Mode Generate` / `--mode generate`. Nothing is
scraped from the model's reply. `load_s`, `total_s`, `eval_count`, `eval_rate` and the rest are
computed from the API response's own numeric fields — `load_duration`,
`total_duration`, `prompt_eval_duration`, `eval_duration`, `prompt_eval_count`,
`eval_count` — which arrive as separate numbers next to the generated text.

If any required field is missing, non-numeric or negative, the row is recorded as
`error` with `metrics rejected: ...`, the timing columns stay empty, and the run
exits non-zero. A sentence shaped like a timing line in the model's output cannot
become a measurement, because generated text is never read for numbers.

The same prompt repeated across a list can be served from the prompt cache, and
Ollama then reports `prompt_eval_duration = 0`. The row keeps `prompt_eval_count`
and leaves `prompt_eval_rate` empty instead of dividing by zero, so an empty rate
means "not measurable this time", never "instant".

`-Mode Chat` applies the model's chat template; `-Mode Generate` continues the raw
prompt. They are not comparable, so every row records `request_mode` — compare
only rows with the same mode, prompt, context length and endpoint.

## Prompt text, file names and spreadsheet safety

The CSV never contains the prompt. It records `prompt_chars` (a number) and a
`run_id`; nothing else about the text. The prompt is saved once per run in the
outputs folder:

```
ollama-run-<runid>-outputs/prompt.txt
```

so a result folder explains itself later. The `.done` file records the prompt's
length and a 16-character SHA-256 fingerprint, so two runs of the same prompt can
be matched without reading the text. `-LogPrompt` / `--log-prompt` additionally
puts the text in `.done`.

File names use a run id — millisecond timestamp plus a random suffix — never a
prompt slug:

```
ollama-run-20261206-044346826-4710.csv
```

That keeps the prompt out of file names, path listings and backups, and two runs
started in the same second cannot collide (the id is checked against existing
files before use).

Any text cell a spreadsheet could read as a formula — starting with `=`, `+`,
`-`, `@`, or a tab/line break — is written with a leading single quote, so it
stays text even after the CSV is opened and re-saved. Quoting is not enough on
its own: Excel, LibreOffice and Google Sheets all evaluate a quoted cell that
starts with `=`. (CWE-1236, OWASP CSV injection.) Model names and error notes are
the cells this can affect.

## Requirements

- Windows: PowerShell 5.1 or later (built in; nothing to install).
- Linux: `bash` and Python 3.7 or later. No third-party packages.
- macOS: `bash` (ships with macOS) and Python 3.7 or later (`python3` from
  Xcode Command Line Tools, Homebrew or python.org). No third-party packages.
- Ollama running locally, with the models already pulled.
- Time. The large list is 96 runs; on a CPU-only machine a full pass takes hours.

## Usage

### Windows

Double-click a launcher, or run one from a prompt. It asks for the prompt and
then runs the list:

```bat
enter-prompt-tiny-models-spreadsheet-unload.bat
```

### Linux

```bash
bash enter-prompt-tiny-models-spreadsheet-unload.sh
```

Or make it executable once and run it directly:

```bash
chmod +x enter-prompt-*-models-spreadsheet-unload.sh
./enter-prompt-tiny-models-spreadsheet-unload.sh
```

### macOS

The `.mac` files are bash scripts; the extension is a label, not a file type macOS
knows. Run them with bash, which needs no executable bit:

```bash
bash enter-prompt-tiny-models-spreadsheet-unload.mac
```

Or mark them executable and run them directly:

```bash
chmod +x enter-prompt-*-models-spreadsheet-unload.mac
./enter-prompt-tiny-models-spreadsheet-unload.mac
```

Double-clicking a `.mac` file in Finder opens it in an editor rather than running
it. Use a terminal.

### Scripted use (all platforms)

The launchers accept **no arguments** — that is the point. For scripted use, call
the runner directly and pass data as parameters, which no shell re-parses:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\enter-prompt-models-spreadsheet-safe.ps1 `
    -ListFile models-tiny.txt -Prompt "Explain in three short sentences what a hash table is."
```

```bash
python3 ollama-bench.py --list-file models-tiny.txt \
    --prompt "Explain in three short sentences what a hash table is."
```

Test a subset without editing a list — `MODELS_OVERRIDE` wins over the list file
on every platform:

```powershell
$env:MODELS_OVERRIDE = "qwen3:8b,qwen2.5-coder:1.5b"
powershell -NoProfile -ExecutionPolicy Bypass -File .\enter-prompt-models-spreadsheet-safe.ps1 `
    -ListFile models-large.txt -Prompt "Say ok" -Yes
```

```bash
MODELS_OVERRIDE="qwen3:8b,qwen2.5-coder:1.5b" \
    python3 ollama-bench.py --list-file models-large.txt --prompt "Say ok" --yes
```

Parameters, same meaning on both runners:

| Windows | Linux / macOS | Meaning |
| --- | --- | --- |
| `-Prompt "text"` | `--prompt "text"` | prompt; asked for on stdin when omitted |
| `-Model a,b` | `--model a,b` | names, wins over `MODELS_OVERRIDE` and the list |
| `-ListFile path` | `--list-file path` | list file, one name per line |
| `-Mode Chat\|Generate` | `--mode chat\|generate` | request shape, recorded per row |
| `-NumCtx 8192` | `--num-ctx 8192` | context length passed to the request |
| `-Api URL` | `--api URL` | endpoint, loopback by default |
| `-AllowRemote` | `--allow-remote` | permit a non-loopback endpoint |
| `-LogPrompt` | `--log-prompt` | store the prompt text in `.done` |
| `-Yes` | `--yes` | skip the all-installed-models confirmation |

`Generate` is for completion-style models that do not follow a chat template; see
"Where the numbers come from" above.

## Output

Written to the `results/` subfolder next to the script (created on first run):

| File | Contents |
| --- | --- |
| `results/ollama-run-<runid>.csv` | one row per model written |
| `results/ollama-run-<runid>.done` | completion or stop marker, counts, endpoint, prompt length + fingerprint |
| `results/ollama-run-<runid>-failed.txt` | failed runs, models still resident, unverified unloads, rows not written |
| `results/ollama-run-<runid>-outputs/` | `prompt.txt` and the response text per model |

The `.done` file starts with a counts headline, and the console prints the
identical line:

```
2 succeeded, 1 failed, 0 skipped - FINISHED WITH ERRORS
```

Three verdicts, because reaching every model is not the same as every model
succeeding:

| Verdict | Meaning | Exit |
| --- | --- | --- |
| `ALL MODELS COMPLETE` | every model reached, nothing failed | 0 |
| `FINISHED WITH ERRORS` | every model reached, at least one run failed | 1 |
| `RUN STOPPED EARLY` | stopped before the end of the list | 1 |

A skipped `not_installed` name counts as skipped, not failed. Beneath the headline
the marker records `Verdict:`, the endpoint, the prompt fingerprint and the counts:

```
Models in list: 96
Models reached: 37
Rows written: 37
Succeeded: 36
Failed runs: 0
Still resident: 1
Residency unverified: 0
Rows not written: 0
Skipped, not installed: 0
Stop reason: qwen3:32b stayed resident after unload
```

On the console, a successful row shows its measurements; a failed row shows the
server's error instead of empty timings:

```
[1/3] qwen3:8b ... ok  load 1.06s  total 1.20s  124.39 tok/s  100% CPU  resident_after=no
[2/3] other:2b ... error  HTTP 404 Not Found: model "other:2b" not found  resident_after=no
```

## A run only reports success if it was one

Two failure modes used to be invisible: a row that never reached the CSV, and a
model that stayed loaded for the next one.

- **Every append is verified.** After each row is appended (PowerShell
  `Export-Csv -Append`, Python `csv.writer` plus `fsync`) the file size is read
  again. If it did not grow, the row is treated as missing, the run stops, and the
  count appears as `Rows not written`.
- **A failed unload stops the run before the next model.** If `/api/ps` still
  lists the model after the unload window, or the residency list cannot be read
  **or cannot be understood**, the run stops there. Only an explicit
  `{"models": []}` proves an unload: `{}`, `{"models": null}`, a non-list value or
  an entry without a name is an unknown answer, retried and then reported as
  `unknown`. A resident model shares RAM/VRAM with the next one, so every later
  row would silently measure the wrong thing. The last row is still written with
  `resident_after = yes` or `unknown`, and the `.done` file names the model that
  caused the stop.

Exit codes: `0` every model reached, every row written, every unload verified;
`1` anything else — a run failed, a model stayed resident, an unload could not be
verified, a row did not reach the CSV, or the run stopped before starting
(endpoint refused, inventory unreadable).

## CSV columns

- `run_id`, `run_index`, `timestamp`, `model`, `requested_as`, `status`, `request_mode`, `api_endpoint`
- `prompt_chars`, `load_s`, `total_s`, `wall_s`
- `prompt_eval_count`, `prompt_eval_rate`, `eval_count`, `eval_rate`
- `size_gib`, `vram_gib`, `processor`, `context_length`
- `parameter_size`, `quantization`
- `response_chars`, `thinking_chars`, `resident_after`, `output_path`, `notes`

`status` is `ok` or `error` for a run, `not_installed` when the name was absent
from `/api/tags`. `request_mode` is `Chat` or `Generate`. Durations are converted
to seconds from the response's nanosecond fields; rates stay in tokens/second.
`resident_after` is `no`, `yes`, or `unknown` — `unknown` means `/api/ps` could
not be read, or its answer was not a valid list of named entries, so the unload is
not proven; both `yes` and `unknown` stop the run and force exit 1. Rows with
`metrics rejected:` in `notes` are runs whose numeric fields were missing or
malformed; their timing columns are empty by design.

## Reading the results

- Sort by `eval_rate` for generation speed, `load_s` for time-to-usable.
- Compare only runs with the same prompt, context length and `api_endpoint`.
- Thinking models can emit hundreds or thousands of tokens for a "short"
  request, so `total_s` is often output length rather than model speed.

## Notes

- Timings are hardware-specific, and one run per model is indicative, not
  statistically sound.
- No license file is included. Add one if you want others to reuse this.
