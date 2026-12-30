# Guarantees, and how they are enforced

Each row below is a promise the scripts make, where it is implemented, and how it
was checked. "Windows" means `enter-prompt-models-spreadsheet-safe.ps1`; "Unix"
means `ollama-bench.py`. Both were tested against a fake Ollama server that can
fail on demand, plus real runs against a local server.

## 1. No shell ever re-parses your text

The original `.bat` scripts built command lines out of the prompt and the model
list, so `&`, `|`, `%`, `^` and quotes in typed text could break a run or execute
a command.

- Launchers pass **only** a list-file path. They accept no arguments and forward
  none (`$@` is never used in the shell launchers).
- The prompt is typed into the runner (`Read-Host` / `input()`) or passed as a
  parameter, and travels to Ollama inside a JSON body.
- Checked: prompts containing shell metacharacters run unchanged; the launchers
  contain no argument forwarding.

## 2. One explicit endpoint

- The endpoint must be a full `http`/`https` base URL with no path, query or
  fragment; it is normalised to `scheme://host:port`.
- Non-loopback is refused unless `-AllowRemote` / `--allow-remote` is given.
- **Proxies are disabled** for the run (Windows: `DefaultWebProxy = $null`; Unix:
  an empty `ProxyHandler`), so `http_proxy`/`https_proxy` cannot reroute it.
- **Redirects are refused** (Windows: `-MaximumRedirection 0`; Unix: a redirect
  handler that raises). A 302 becomes a failed row, not a follow.
- The Ollama CLI is never invoked, so `OLLAMA_HOST` cannot move a run; if it is
  set, the runner says so and keeps using your endpoint.
- The endpoint is printed, stored in every row (`api_endpoint`) and repeated in
  `.done`.
- Checked: non-loopback refused with no files created; dead endpoint stops;
  a fake server answering `/api/chat` with a 302 produces an `error` row whose
  notes say the redirect was refused, and exit 1.

## 3. Inventory first, and nothing is pulled

- `GET /api/tags` is read before any prompt is sent. A failed read, or an empty
  inventory, exits non-zero immediately — the installed set is never guessed.
- Names are matched exactly, then `:latest`-insensitively. Unresolved names become
  `not_installed` rows and are skipped.
- No pull, no `ollama run`, no CLI: `/api/chat` and `/api/generate` return 404 for
  an unknown model rather than fetching it.
- Checked: `/api/tags` answering 500 stops the run with no artifacts; an unknown
  name produces a `not_installed` row and does not change the exit code.

## 4. Measurements come from numbers, not from text

- One streaming request per model (`stream=true`); chunks are merged into the full
  reply. Timing columns are computed only from the final response's numeric fields
  `load_duration`, `total_duration`, `prompt_eval_duration`, `eval_duration`,
  `prompt_eval_count`, `eval_count`. Startup, idle and total timeouts bound the request.
  Guardrails abort sustained repetition loops and sustained streams below 1 token/sec
  (configurable) before the 3-hour total ceiling; each stop is an ordinary error row with
  the guardrail reason in `notes`.
- `done` must be `true`. Each field must be a non-negative number; a missing,
  text-valued, boolean or negative field makes the row `error` with
  `metrics rejected: …` and empty timing cells.
- Reply text is written to the outputs folder and never scanned for numbers, so a
  model that prints something shaped like `eval_count: 999` cannot fake a result.
- Checked: a fake response with `"total_duration": "about 2 seconds"` is rejected;
  a response with `eval_count` removed is rejected; both exit 1.

## 5. A row that did not land is not a success

- Every append is followed by a file-size check (Unix also `fsync`s first). If the
  file did not grow, the row counts as `Rows not written`, the run stops, and the
  exit code is 1.
- Checked: with the CSV path forced to an unwritable target, the run reports
  `Rows not written: 1`, creates no CSV, and exits 1. The write helper was also
  exercised directly against a directory and a read-only file.

## 6. An unverified unload stops the run

- After each row, the model is unloaded with `keep_alive: 0` and `/api/ps` is
  polled for up to 20 s.
- **Only an explicit empty list proves an unload.** The answer must be a JSON
  object whose `models` field is a list, and every entry must be an object with a
  non-empty `name`. `{}`, `{"models": null}`, `{"models": "none"}`,
  `{"models": {}}` and `{"models": [{"size": 1}]}` are all *unknown* answers, not
  empty ones, and are never accepted as proof.
- An invalid or unreadable answer is retried; three consecutive failures mean
  `unknown`, not "unloaded". One malformed answer followed by a good one recovers
  and the run continues.
- `resident_after = yes` or `unknown` ends the run **before the next model**, so no
  later row is measured while the previous model still occupies memory. The last
  row is still written, with the truth recorded, and `.done` names the cause.
- The same shape validation guards `/api/tags`: a missing or null `models` field
  stops the run before any prompt is sent, rather than being read as "no models
  installed".
- Checked: `/api/ps` answering 500 → one row, `Residency unverified: 1`, exit 1;
  `/api/ps` always listing the model → one row, `Still resident: 1`, exit 1;
  `{}`, `null`, a string, an object and a nameless entry each → one row,
  `resident_after = unknown`, exit 1, with the specific shape problem in `notes`;
  `{"models": []}` → both models run, exit 0; one malformed answer then a good one
  → both models run, exit 0. Both runners were tested against the same fake
  server (24 cases).

## 7. The prompt stays out of the CSV and out of file names

- The CSV holds `prompt_chars` and `run_id`, never the text.
- The prompt is saved once per run, in the outputs folder as `prompt.txt`, so a
  result folder is self-describing. It is not written anywhere else.
- `.done` holds the length and a 16-character SHA-256 fingerprint, so identical
  prompts can be matched without reading the text. `-LogPrompt` / `--log-prompt`
  adds the text there too.
- File names use the run id, not a prompt slug, and are collision-checked.
- Checked: `.done` contains `Prompt chars:` and `Prompt sha256:` and no prompt
  text; `prompt.txt` contains exactly the prompt that was sent; with the opt-in
  flag the text is in `.done` as well.

## 8. The CSV cannot execute in a spreadsheet

- Cells starting with `=`, `+`, `-`, `@`, tab, newline or carriage return get a
  leading `'` (CWE-1236 / OWASP CSV injection). Quoting alone does not stop Excel,
  LibreOffice or Google Sheets from evaluating a quoted `=…` cell.
- Checked: a model named `=EVIL()+1` is written as `'=EVIL()+1`.

## 9. The verdict and the exit code mean what they say

`0` only when every model was reached, every row was written, every unload was
verified and the `.done` marker was written. `1` for any failure or early stop,
including refusals before the first request, and a `.done` write that still fails
after the runner tries to recreate the results folder.

Reaching every model is not the same as every model succeeding, so there are
**three** verdicts, not two:

| Verdict | When | Exit |
| --- | --- | --- |
| `ALL MODELS COMPLETE` | nothing failed, nothing skipped as a failure | 0 |
| `FINISHED WITH ERRORS` | every model reached, at least one run failed | 1 |
| `RUN STOPPED EARLY` | the loop broke before the end of the list | 1 |

The headline leads with the counts — `2 succeeded, 1 failed, 0 skipped - FINISHED
WITH ERRORS` — and the **same line** is printed to the console and written as the
first line of `.done`, with `Verdict:` and `Succeeded:` recorded beneath it. A
failed console row prints the server's error (flattened, truncated at 110
characters) instead of a line of empty `load s total s tok/s` placeholders.

Both runners write the marker and the CSV as UTF-8 without a BOM, on Windows
PowerShell 5.1, PowerShell 7 and Python alike, so the headline and the first
column name are byte-identical across platforms.

- Checked: three models with one 404 → `2 succeeded, 1 failed, 0 skipped -
  FINISHED WITH ERRORS`, exit 1, console and marker identical, failed row shows
  the Ollama message; a one-model control with zero successes → `0 succeeded, 1
  failed, 0 skipped - FINISHED WITH ERRORS`, exit 1 (it used to print `ALL_DONE`);
  all ok → `ALL MODELS COMPLETE`, exit 0; a skipped name counts as skipped, not
  failed; rejected metrics → `0 succeeded, 2 failed, 0 skipped`; an early stop
  keeps its counts and says `RUN STOPPED EARLY`. Thirteen cases across both
  runners, including a byte-level headline/CSV-header parity check.

## What is not promised

- **Cloud models.** If the Ollama server has cloud features enabled, `/api/tags`
  can list cloud-hosted models and running one sends the prompt off this machine.
  That is server configuration, not something a client script can undo. Disable
  it before local-only runs: in `~/.ollama/server.json`,
  `{ "disable_ollama_cloud": true }`, or `OLLAMA_NO_CLOUD=1` for the server
  process, then restart. The log should show `Ollama cloud disabled: true`.
- **Comparable numbers across machines.** Timings are hardware-specific. Compare
  rows from the same machine, prompt, context length, mode and endpoint.
- **Statistical rigour.** One run per model is indicative. Repeated list entries
  give a second, warm-cache sample.
- **A license.** None is included; add one if you want others to reuse this.

## Test inventory

| Suite | Cases | Result |
| --- | --- | --- |
| Windows runner (`scratch/test-suite.ps1`, fake PowerShell server) | 12 | all pass |
| Unix runner and launchers (`scratch/test_unix.py`, fake Python server) | 16 | all pass |
| Residency/inventory shape, **both** runners against one fake server (`scratch/test_residency_shape.py`) | 24 | all pass |
| Verdict headline, console/marker agreement, failed-row error text, cross-runner byte parity (`scratch/test_verdict.py`) | 13 | all pass |
| `output_path` only for existing reply files, both runners (`scratch/test_output_path.py`) | 8 | all pass |
| Redirect refusal, Windows runner against the Python fake | 1 | pass |

The fake servers and harnesses live in the Chief's working folder, not in this
repository; they are development scaffolding, not part of the shipped set.
