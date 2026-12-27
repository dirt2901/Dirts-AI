# grade-vm-testing

Script: `C:\Users\dirt\projects\AI-Eval\grade-vm-testing.ps1`  
Plan: `C:\Users\dirt\projects\AI-Eval\2026-12-26-gforth-compiler-vm-test-plan.md`

## Modes

Run from Windows PowerShell 5.1 or later:

```powershell
# 1. Safe dry run: eligibility + inventory + extraction only; no VM/results writes.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\grade-vm-testing.ps1 -Mode DryRun

# 2. Local mechanics check: synthetic answers + fake gforth + grade replacement;
#    no Hyper-V and no real results tree writes.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\grade-vm-testing.ps1 -Mode SelfTest

# 3. Real Hyper-V run (must be an elevated/Administrator PowerShell).
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\grade-vm-testing.ps1 -Mode Run

# 4. Re-run only the verified-results -> grades -> workflow step (no VMs).
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\grade-vm-testing.ps1 -Mode ApplyGrades
```

## Only untested/ungraded runs

Before staging, the script now filters the deferred source list:

- A run is **eligible** only when it has no `eval-grades.csv` yet, or its
  existing `eval-grades.csv` contains **only ungradable rows** (the old
  deferred state).
- A run with any scored row (`correct`/`partial`/`incorrect` + numeric score)
  is skipped and logged as `SKIP ... already has N scored grade row(s)`.
- On a resumed `Run`, an individual test whose host result folder has a
  verified `result.json`/`sha256.txt` and a matching manifest row is skipped
  instead of re-executed.
- `DryRun` uses the same eligibility check, so currently it finds only the
  ungraded/deferred gforth/compiler runs: **181 cases from 4 sources**
  (`f3be` 45, `cc0f` 45, `6502plan` 46 with the byte-identical 6500 alias,
  `bfd3` 45).

## What `Run` does (using `ai-vm-framework` Hyper-V guidance)

1. Validates the built-in VMs (`Win11`, `Linux`, `GhostBSD`) are `Off`; refuses to touch them otherwise.
2. Discovers the host Default Switch IP and starts `step-3-server.py` bound to it with the restricted `VM-Grading-HTTP-8765` firewall rule.
3. For each VM:
   - attaches/connects the `Default Switch` network adapter if needed, runs `Start-VM`;
   - opens `vmconnect.exe localhost <vm>` through an interactive scheduled task
     (framework note: VMConnect launched from a script can die with its parent
     shell; non-elevated input is blocked by UIPI);
   - **pauses at a login prompt**. Log into the guest, confirm its network/desktop
     is ready, then press **Enter** to continue. Type `abort` to stop.
     `-SkipLoginPrompt` bypasses the pause for unattended reuse;
   - builds a full Step-6 payload for the VM's pending tests and types ONLY the
     short bootstrap command into the guest terminal, e.g. Win11:
     `iex (iwr http://<ip>:8765/boot.ps1 -UseBasicParsing).Content`;
   - the guest downloads `payload.tgz` over HTTP, runs all pending tests, and
     POSTs each result back as soon as each test finishes;
   - host polls `http-server\incoming`, verifies and saves each result under the
     results tree (`result.json`, `checks.json`, recursive `sha256.txt`), appends
     the manifest row, and handles the 6500 alias copy;
   - stops the VM, restores the checkpoint (`Restore-VMCheckpoint`), verifies
     `State=Off` and the snapshot exists.
4. Stops the HTTP server and removes the temporary firewall rule in a `finally` block.
5. Writes `summary.csv` centrally and beside each deferred run.
6. After all VMs finish and every result verifies, updates grades and refreshes
   the grading workflow (see below). `-SkipGradeUpdate` disables this.

Per-test result path:
`C:\Users\dirt\projects\results\ai-results\<run-folder>\vm-tests\<vm>\<test-id>\`  
Manifest: `C:\Users\dirt\projects\results\ai-results\7940\gforth-vm-tests\index.csv`  
Logs: `C:\Users\dirt\projects\AI-Eval\gforth-vm-testing-work\logs\`

## Grading replacement (pass/fail smoke test)

`Update-VmGrades` runs only after every expected test result exists, has a
valid `result.json` with status other than `infra_error`, and its `sha256.txt`
matches the file; otherwise it throws and leaves `eval-grades.csv` untouched.

Scoring per unique model in each run (same unique-model/answer selection as
`evaluate-results.py collect_models`, i.e. the highest-index duplicate answer
file when a model appears twice):

| Outcome | Score | Verdict |
|---|---:|---|
| All configured VMs returned status `pass` (exit-code smoke test) | `75` | `partial` |
| Any VM returned `fail`, `partial`, `timeout`, `not_runnable`, etc. | `50` | `incorrect` |
| No model answer output (error/not-installed row) | `50` | `incorrect` |

Written for every eligible primary run and its alias copy (`6500` make-a-plan):

- replaces `eval-grades.csv` with scored 75/50 rows;
- keeps the prior file, if any, at `vm-tests\eval-grades.before-vm.csv`;
- writes missing `prompt.txt` only for runs with recorded prompt metadata
  (`make-a-plan` prompt is recorded in its `.done`/CSV); the `bfd3` prompt is
  unrecoverable and is not invented;
- then refreshes the workflow:
  - removes `eval-skip.txt` patterns that matched the completed runs
    (currently `gforth`, `compiler`, `6502-emulator`) so they are no longer deferred;
  - runs `evaluate-results.py --root ... --run <folder> --check --report` for
    each updated run;
  - runs `update-grades.py` (updates `results\grading.txt`, copies
    `tests\grading.txt` and the `Z:` portable copy);
  - runs `update-test.py` and copies `catalogs\tested-matrix.csv` to
    `Z:\ai-test-scripts\catalogs\tested-matrix.csv` when present.

No commits are made by the script.

## Run-mode prerequisites

1. **Elevated PowerShell** (Hyper-V/firewall cmdlets fail in a normal shell).
2. **No SSH or VM config required for Run.** The built-in VM list
   (`Win11`, `Linux`, `GhostBSD`) and Default Switch networking are used.
   `VmConfigPath` is retained only as a legacy compatibility parameter.
3. Guests must have working Default Switch networking/desktop login after the
   owner logs in. HTTP traffic is restricted to the Default Switch subnet via
   the temporary firewall rule; no credentials are stored or typed by the script.
4. The Step-3 endpoint (`step-3-server.py`) and Step-5 builder
   (`step-5-build.ps1`) must exist beside the script; the full-run payload builder
   is embedded in `grade-vm-testing.ps1`.

## Safety limits

- Only `gforth` code, `sh` scripts, PowerShell scripts, and Python scripts are
  executed inside the guest; other artifact kinds are skipped.
- Model answers are never executed on the host. Extracted artifacts run only
  inside the snapshotted VM in the per-test folder, with host paths rewritten.
- Every command has a timeout (60s default, 300s for c89 task type); the guest
  Windows runner kills the process tree on timeout.
- Fixed C89 / 6502 / Fossil fixtures are copied into each test's `inputs/` for
  review; the automated verdict is an exit-code smoke check per executed
  artifact. A `pass` means the artifact loaded/ran and exited 0; it is not proof
  of full compiler/emulator correctness. Review `checks.json`, stdout/stderr,
  and artifacts as needed.
- A result-download failure stops the run with the VM left running for recovery
  instead of reverting. Snapshot failures/name collisions stop before tests.
- `Run`/`ApplyGrades` modify the results/AI-Eval/tests trees only after all
  results verify; `DryRun`/`SelfTest` never touch the real results tree.

## Verified on 2026-12-26 (script self-tests)

- `DryRun`: eligibility found 4 eligible sources / 181 unique cases; 543
  planned test folders across 3 VMs.
- `SelfTest`: 3 synthetic cases (2 pass, 1 fail); replaced prior ungradable
  `eval-grades.csv` with 75/75/50 scores, backed up old grades, wrote
  `summary.csv`, manifest, checks; `evaluate-results.py --check --report`
  validated the synthetic grades (`Graded 3, ungradable 0, average 66.7`).
- POSIX runner under Git Bash: pass/partial/timeout statuses correct.
- Windows timeout runner: timeout status after ~1.6s.
- `Run` Step-6 integration unit checks (non-elevated):
  - full payload builder for all 181 cases: `manifest.tsv`/`manifest.json`
    rows=181, tar archive valid, 3,975 entries, 233,114 bytes; generated
    `boot.ps1`/`run-all.ps1` parse cleanly and `boot.sh`/`run-all.sh` pass `sh -n`.
  - host receiver unit: two simulated incoming uploads were saved with
    verified `result.json`/`checks.json`/`sha256.txt`, manifest rows appended,
    and `incoming` drained.
- `ApplyGrades` now uses the same built-in VM names and needs no config.
- `DryRun` / `SelfTest` still pass after Step-6 integration.
- Real `Run` has not yet been executed end-to-end; it requires elevated
  PowerShell and owner login at each VMConnect prompt.
