# Documentation

Step-by-step explanations of every file in this repository: what it is, what it
does in order, how to run it, and what it refuses to do.

## Start here

| Page | What it covers |
| --- | --- |
| [windows.md](windows.md) | the four `.bat` launchers and the PowerShell runner |
| [linux.md](linux.md) | the three `.sh` launchers |
| [macos.md](macos.md) | the three `.mac` launchers, and why the extension is unusual |
| [runner-unix.md](runner-unix.md) | `ollama-bench.py`, the Linux/macOS runner, function by function |
| [model-lists.md](model-lists.md) | `models-tiny.txt`, `models-small.txt`, `models-large.txt` |
| [outputs.md](outputs.md) | the four files a run writes, all 29 CSV columns, exit codes |
| [safety.md](safety.md) | every guarantee, where it is enforced, and how it was tested |
| [evaluate-results.md](evaluate-results.md) | `evaluate-results.py`: pick an ungraded run, prepare it for grading, validate and report the scores |
| [grade-vm-testing.README.md](../grade-vm-testing.README.md) | `grade-vm-testing`: VM execution testing for tests that require compiling, code generation, translation, or running programs off the host (Windows 11 Hyper-V hosts; Win11/Linux/GhostBSD guests) |

## The shape of the set

There are **two runners and ten launchers**. A launcher never contains benchmark
logic; it only starts a runner with one list file. A tier is data, not code.

```
Windows                          Linux / macOS
.bat  ─┐                         .sh / .mac ─┐
       ├─► enter-prompt-models-              ├─► ollama-bench.py
       │   spreadsheet-safe.ps1              │
       └────────────┬────────────────────────┘
                    ▼
        models-tiny.txt / models-small.txt / models-large.txt
                    ▼
        ollama-run-<runid>.csv / .done / -failed.txt / -outputs/
```

Both runners implement the same contract: same endpoint rules, same inventory
check, same numeric-field metrics, same 29 columns, same file names, same exit
codes. A CSV from Windows and a CSV from Linux can be opened side by side.

## What a run does, in order

This sequence is identical in `enter-prompt-models-spreadsheet-safe.ps1` and
`ollama-bench.py`.

1. **Read arguments.** Data arrives as parameters, never as a shell string, so
   quotes, `&`, `|`, `%` and backticks in a prompt are just characters.
2. **Resolve the endpoint.** It must be a full `http`/`https` base URL with no
   path, query or fragment. Non-loopback is refused unless you explicitly allow
   it. The result is normalised to `scheme://host:port`.
3. **Disable proxies and refuse redirects** for the whole run, so neither
   `http_proxy` nor a `302` can move the traffic to another host.
4. **Warn about `OLLAMA_HOST`** (and `OLLAMA_BASE_URL` on Unix) if set. The CLI is
   never called, so those variables cannot redirect the run.
5. **`GET /api/version`** (5 s timeout). No answer → exit 1 with "Ollama is not
   answering on …". Nothing else happens.
6. **`GET /api/tags`** (20 s timeout). A failed read, an answer whose `models`
   field is missing, `null` or not a list of named entries, or an empty inventory,
   stops the run *before any prompt is sent*. The installed set is never guessed.
7. **Get the prompt.** From `-Prompt`/`--prompt`, or typed at the `Prompt:`
   question. An empty prompt is an error.
8. **Choose the model list**, in this precedence:
   `-Model`/`--model` → `MODELS_OVERRIDE` → `-ListFile`/`--list-file` →
   `models.txt` next to the runner → every installed model (with a Y/n
   confirmation unless `-Yes`/`--yes`).
9. **Resolve every name** against the inventory: exact match first, then a
   `:latest`-insensitive match. Anything unresolved is recorded as
   `not_installed` and skipped. **Nothing is ever pulled.**
10. **Create the run id**: millisecond timestamp plus four random hex characters,
    checked against existing files so two runs cannot collide. The prompt never
    appears in a file name. The `results/` subfolder is created next to the
    runner, and the run's `-outputs/` directory inside it, where the prompt is
    saved as `prompt.txt`.
11. **For each model, one streaming request**: `POST /api/chat` with a single user
    message (default), or `POST /api/generate` with the raw prompt in Generate mode.
    `stream=true`, `keep_alive=300`, optional `num_ctx`. NDJSON chunks are read as
    they arrive and merged into the final response object; progress lines print to the
    console every `-ProgressSec` / `--progress-interval` seconds (default 30; 0
    disables). Startup (`-StartupTimeoutSec` / `--startup-timeout`, default 900 s), idle
    (`-IdleTimeoutSec` / `--idle-timeout`, default 180 s), and total (`-TimeoutSec` /
    `--timeout`, default 10800 s = 3 hours) limits bound the request; a timeout becomes
    an ordinary error row. Before those limits fire, guardrails abort sustained
    repetition loops and streams below `-MinTokensPerSec` / `--min-tokens-per-sec`
    (default 1.0 tok/s) after `-SlowMinSeconds` / `--slow-min-seconds` (60) and
    `-SlowMinTokens` / `--slow-min-tokens` (5). Wall time is measured around the call.
12. **`GET /api/ps`** to record where the model actually ran: size, VRAM share,
    processor label, context length, parameter size, quantisation.
13. **Unload**: `POST /api/generate` with `keep_alive: 0`, then poll `/api/ps` for
    up to 20 s. Only an explicit `{"models": []}` proves the model is gone. Three
    consecutive unreadable **or malformed** answers (missing `models`, `null`, not
    a list, an entry without a name) mean `unknown`, not "unloaded".
14. **Save the reply** to `-outputs/<index>-<model>.txt`, with thinking text kept
    separate from the answer. `output_path` is recorded only if that file exists;
    a failed request leaves the cell blank and puts the diagnostic in `notes`.
15. **Validate the metrics.** `done` must be `true`, and `load_duration`,
    `total_duration`, `prompt_eval_duration`, `eval_duration`,
    `prompt_eval_count`, `eval_count` must each be a non-negative number. Anything
    else makes the row an `error` with `metrics rejected: …` and empty timing
    cells. No number is invented, and reply text is never parsed for numbers.
16. **Write the row**, then re-read the file size to prove the append landed. A
    row that did not land stops the run and is counted as `Rows not written`.
17. **Stop if the unload was not verified.** `resident_after = yes` or `unknown`
    ends the run before the next model, because a resident model would share the
    machine and every later row would measure the wrong thing.
18. **Write `.done`** and print the same headline: `N succeeded, N failed, N
    skipped - <verdict>`, where the verdict is `ALL MODELS COMPLETE`,
    `FINISHED WITH ERRORS` (every model reached but something failed) or
    `RUN STOPPED EARLY`. The marker also carries `Verdict:`, the counters and the
    stop reason. Exit `0` only if every model was reached, every row was written
    and every unload was verified.

## Quick start

```bat
:: Windows
enter-prompt-tiny-models-spreadsheet-unload.bat
```

```bash
# Linux
bash enter-prompt-tiny-models-spreadsheet-unload.sh

# macOS
bash enter-prompt-tiny-models-spreadsheet-unload.mac
```

Each asks for the prompt, runs its list one model at a time, and writes the CSV
into the `results/` subfolder next to the scripts. See [outputs.md](outputs.md)
for what you get.
