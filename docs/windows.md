# Windows files

Four launchers and one runner. The launchers are `cmd.exe` batch files; all
benchmark logic lives in the PowerShell runner.

## 1. `enter-prompt-tiny-models-spreadsheet-unload.bat`

Runs the **tiny** tier: 38 list entries, models under 9B.

Step by step, what the file does:

1. `@echo off` — do not echo each command.
2. `setlocal` — keep variables local to this script.
3. `set "SCRIPT=%~dp0enter-prompt-models-spreadsheet-safe.ps1"` — the runner next
   to this file (`%~dp0` is this file's directory, with a trailing backslash).
4. `set "LIST=%~dp0models-tiny.txt"` — this tier's list.
5. If the runner is missing: print `Missing script: …`, set `CODE=1`, jump to the
   end. Same for a missing list.
6. `powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%" -ListFile "%LIST%"`
   — start PowerShell with **only** the list path. No prompt, no model names and
   no user text is passed on this command line.
7. `set "CODE=%ERRORLEVEL%"` — keep the runner's exit code.
8. Print `Finished.` or `Exit code: N`, then `pause` so a double-click window stays
   open, and `exit /b %CODE%`.

What it deliberately does **not** do: accept, forward or expand arguments. The
prompt is typed into PowerShell (`Read-Host`) and sent as a JSON body, so nothing
typed can be re-parsed as a Windows command.

Run it:

```bat
enter-prompt-tiny-models-spreadsheet-unload.bat
```

For a scripted run, call the runner instead:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\enter-prompt-models-spreadsheet-safe.ps1 `
    -ListFile models-tiny.txt -Prompt "Say ok" -Yes
```

## 2. `enter-prompt-small-models-spreadsheet-unload.bat`

Identical to the tiny launcher except for step 4: `LIST` points at
`models-small.txt` (46 entries, the tiny list plus the 12B–16B additions).

## 3. `enter-prompt-large-models-spreadsheet-unload.bat`

Identical again, with `models-large.txt` (96 entries, everything). On a CPU-only
machine this is hours of work; the run writes each row as it goes, so a partial
CSV is still usable, and `.done` says how far it got.

## 4. `enter-prompt-models-spreadsheet-safe.bat`

The launcher with **no tier**. Steps 1–2 and 5–8 are the same; it checks only for
the runner and starts it with no `-ListFile`:

```bat
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
```

The runner then uses `models.txt` if that file exists next to it, otherwise every
installed model, after a `Run against all N installed models? [Y/n]` confirmation.

## 5. `enter-prompt-models-spreadsheet-safe.ps1`

The Windows runner. PowerShell 5.1 or later, no modules to install. Read it top to
bottom in this order:

1. **Comment-based help** (`Get-Help .\enter-prompt-models-spreadsheet-safe.ps1 -Full`)
   describing the contract, including "a run is only called complete if it really
   was".
2. **`param(...)`** — `Prompt`, `Model`, `ListFile`, `NumCtx`, `Api`, `Mode`
   (`Chat` default, or `Generate`), `AllowRemote`, `LogPrompt`, `Yes`.
3. **Helpers**
   - `Format-Num` — invariant-culture two-decimal formatting, so a comma-decimal
     locale cannot corrupt the CSV.
   - `Format-ShortError` — flattens an error to one line, truncated at 110
     characters, for a failed console row.
   - `Get-Metric` — accepts only a non-negative number from the response; a
     missing or text value throws, which becomes `metrics rejected: …`.
   - `ConvertTo-Seconds` — nanoseconds to seconds.
   - `Resolve-Endpoint` — validates the URL and refuses non-loopback unless
     allowed.
   - `Get-RequestErrorText` — turns a refused redirect into a readable message
     instead of a generic .NET error, and surfaces Ollama's own error text from
     `ErrorDetails.Message` (the response stream is already consumed by
     `Invoke-RestMethod`), so a failed row says `HTTP 404 Not Found: model … not
     found` rather than just a status code.
   - `Read-ModelListPayload` — the shape gate for `/api/tags` and `/api/ps`. The
     raw JSON must contain `"models": [ … ]` and every entry must have a non-empty
     `name`; missing, `null`, a string, an object or a nameless entry throws. The
     raw-text check is needed because `ConvertFrom-Json` unrolls a one-element
     array, which would otherwise look like `"models": { … }`.
   - `Get-InstalledModel` / `Resolve-InstalledModel` — inventory read (via
     `Invoke-WebRequest`, so the raw shape can be checked) and name matching.
   - `Read-Residency` / `Find-Loaded` / `Unload-Model` — `/api/ps` handling and the
     `gone | still | unknown` unload result. Only an explicit empty list is
     `gone`; an unreadable or malformed answer is retried, then `unknown`.
   - `Protect-Cell` — prefixes `'` to cells a spreadsheet would read as a formula.
   - `Read-ModelList` — reads a list file, stripping `#` comments.
   - `Write-Row` — writes a BOM-free header when the file is new (Windows
     PowerShell 5.1's `Export-Csv -Encoding UTF8` would otherwise add a BOM),
     appends the row, and verifies the file grew.
   - `Get-ProcessorLabel` — `100% GPU`, `100% CPU`, `62% GPU / 38% CPU`,
     `not loaded` or `unknown`.
4. **Endpoint and inventory** — proxies disabled for the process, every request
   uses `-MaximumRedirection 0`, `OLLAMA_HOST` warning, `/api/version`, then
   `/api/tags`. Any failure here exits before a prompt is sent.
5. **Prompt and plan** — `Read-Host` if no prompt was given; precedence
   `-Model` → `MODELS_OVERRIDE` → `-ListFile` → `models.txt` → all installed;
   each name resolved against the inventory.
6. **Run id and files** — `New-RunId` (millisecond stamp + 4 random hex), a
   collision loop, the `results/` subfolder (created if missing) and the
   `-outputs` directory inside it, and the prompt's SHA-256 fingerprint.
7. **The loop** — per model: build the JSON body, one `Invoke-RestMethod` POST,
   read residency, unload, save the reply, validate metrics, `Write-Row`, count
   failures, and `break` if the unload was not verified.
8. **Finish** — build the headline `N succeeded, N failed, N skipped - <verdict>`
   (`ALL MODELS COMPLETE`, `FINISHED WITH ERRORS` or `RUN STOPPED EARLY`), write it
   as the first line of `.done` with `Verdict:` and `Succeeded:` beneath, print the
   identical line to the console, and `exit 1` if anything failed or the run
   stopped, otherwise `exit 0`. Both the marker and the CSV are written as UTF-8
   without a BOM, so they match the Unix runner byte for byte.

Parameters:

| Parameter | Meaning |
| --- | --- |
| `-Prompt "text"` | prompt; asked for when omitted |
| `-Model a,b` | names; wins over `MODELS_OVERRIDE` and `-ListFile` |
| `-ListFile path` | list file, one name per line |
| `-Mode Chat\|Generate` | `/api/chat` (default) or `/api/generate` |
| `-NumCtx 8192` | `num_ctx` sent with the request |
| `-TimeoutSec N` | total wall-clock limit for one request, default `10800` (3 hours) |
| `-StartupTimeoutSec N` | abort when no stream data arrives at all, default `900` |
| `-IdleTimeoutSec N` | abort when the stream goes silent after generation starts, default `180` |
| `-ProgressSec N` | print streaming progress every N seconds, default `30`; `0` disables |
| `-MinTokensPerSec R` | abort sustained output below this rate, default `1.0` tok/s; `0` disables the low-rate guardrail |
| `-SlowMinSeconds N` | generation time before the low-rate guardrail can trigger, default `60` |
| `-SlowMinTokens N` | tokens received before the low-rate guardrail can trigger, default `5` |
| `-Api URL` | endpoint, default `http://127.0.0.1:11434` |
| `-AllowRemote` | permit a non-loopback endpoint |
| `-LogPrompt` | store the prompt text in `.done` |
| `-Yes` | skip the all-installed confirmation |

Text responses stream (`stream=true` NDJSON) and are merged into the final response
object. The three timeout parameters above bound startup, idle, and total request
time; progress lines are console output only and never change the CSV columns.
Before those limits fire, guardrails abort sustained repetition loops
(`guardrail: repetition loop detected...`) and streams below `-MinTokensPerSec`
(`guardrail: low output rate...`); the 3-hour total timeout remains the safety net.

Line endings matter: `.bat` files must stay CRLF. The repository's
`.gitattributes` enforces that (`*.bat text eol=crlf`), so a clone on any platform
checks them out correctly.

## Execution-required tests

Tests that require compiling, code generation, programming-language translation,
or any other requirement for running programs that are not allowed to run on the
host do not run on the local machine and are not graded by reading the text. On
Windows 11, use `grade-vm-testing.bat` (Hyper-V VMs: Windows 11, Linux, GhostBSD);
on Linux/macOS hosts, route those tests to the Windows 11 VM grading workflow
instead of compiling or executing generated programs on the host. See
[`../grade-vm-testing.README.md`](../grade-vm-testing.README.md).
