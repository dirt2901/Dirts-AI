# Gforth / Compiler / Fossil Test Plan Using Hyper-V VMs

Date: 2026-12-26
Status: Plan only — nothing in this plan has been executed yet.
Source framework: `C:\Users\dirt\projects\ai-vm-framework` (branch `ai-vm-framework`,
Hyper-V guide and VM notes)
Results tree: `C:\Users\dirt\projects\results\ai-results`
Grading tool: `C:\Users\dirt\projects\AI-Eval\evaluate-results.py`

## 1. Objective

Test the five deferred gforth/compiler-related answer runs by actually executing
their generated artifacts inside the prepared Hyper-V VMs from the
`ai-vm-framework` branch, keeping one isolated folder per individual test.

For **each VM**:
1. take a snapshot before any test activity,
2. run the deferred test corpus one test at a time,
3. copy each test's result back to the host grading/results tree immediately after
   that test finishes and before anything else,
4. when all tests on that VM are done, revert the VM back to the pre-test snapshot.

The existing deferred `eval-grades.csv` / `eval-skip.txt` behavior stays intact;
this plan collects execution evidence so the owner can later replace the
ungradable/deferred verdicts with real test-based grades.

## 2. Deferred runs in scope (source of tests)

All five folders match `C:\Users\dirt\projects\AI-Eval\eval-skip.txt`. The prompts
are model-generated plan/implementation tasks; the saved files are responses, not
finished programs, so each response is an individual candidate test.

| Run folder (under `ai-results`) | Prompt / task | Model answer `.txt` files | Notes |
|---|---|---:|---|
| `5600/results/ollama-run-20261208-005427844-f3be-outputs` | `make a C89 compiler in gforth using opencode as a harness and save all files in C:/Users/dirt/tests` | 45 | 1 model error row; picker currently lists as deferred (`gforth`) |
| `5600/results/ollama-run-20261209-182927373-cc0f-outputs` | `write a plan to make a 6502 emulator in gforth using opencode as a harness saving all files in C:\Users\dirt\tests` | 45 | 1 model not-installed row; picker lists as deferred (`gforth`) |
| `5600/make-a-plan/ollama-make-a-plan-to-build-a-6502-emulator-using-gforth-20261204-220215-outputs` | `make a plan to build a 6502 emulator using gforth` (from `.done`) | 46 | Older format; all 46 files are byte-identical to the 6500 copy below |
| `6500/make-a-plan/ollama-make-a-plan-to-build-a-6502-emulator-using-gforth-20261204-220215-outputs` | same prompt as 5600 make-a-plan | 46 | Duplicate of 5600 outputs; verify hash and reuse the same test result / record alias to both runs |
| `5600/create-using-gforth/ollama-run-20261207-081709470-bfd3-outputs` | Prompt text not saved (`prompt.txt` absent); `.done`: 71 chars, prompt SHA-256 prefix `06b36000528bf93b`. Responses consistently interpret it as using Fossil to create a database/script with all files. | 45 | 1 model error row; recover/confirm exact prompt before grading; still run as the fifth deferred run |

**Unique candidate tests per VM:** 45 + 46 + 45 + 45 = **181**
(46 duplicate make-a-plan files are byte-identical between 5600 and 6500, verified 2026-12-26).
Across three VMs: **up to 543 test executions** (plus no extra execution for the
duplicate make-a-plan copy; map its result to both run paths).

## 3. VMs and preflight facts

From `C:\Users\dirt\projects\ai-vm-framework\vm-guides\hyper-v\vm-resize-notes.txt`
and `guest-windows11.txt` / `guest-linux.txt`:

| VM | Guest | State/known checkpoint (as recorded 2026-12-20) | Gforth |
|---|---|---|---|
| `Win11` | Windows 11 x64 | Off; checkpoint `Resized 2026-12-20`; `C:\VMs\Win11\Win11.vhdx` 160 GB; 8 vCPU; dynamic 4/8/32 GB RAM | 0.7.0 at `C:\Program Files (x86)\gforth\gforth.exe` (not on PATH) |
| `Linux` | LCOS 1.0.2 (Devuan Excalibur/Debian 13), 64-bit | Off; checkpoint `Resized 2026-12-20`; `C:\VMs\Linux\Linux.vhdx` 160 GB; 8 vCPU; dynamic 2/8/32 GB RAM | 1.0.2 (`gforth`) from Gforth Debian repo |
| `GhostBSD` | GhostBSD 26.2 (FreeBSD 15.1), 64-bit | Off; checkpoint `Resized 2026-12-20`; `C:\VMs\GhostBSD\GhostBSD.vhdx` 160 GB; 8 vCPU; static 16 GB RAM | 0.7.3_15 at `/usr/local/bin/gforth` |

Other host/VM constraints:
- Hyper-V cmdlets require an **elevated host PowerShell** (`Get-VM` returns
  "You do not have the required permission" from a normal shell).
- Do not remove/resize the existing `Resized 2026-12-20` checkpoints; do not run
  `Resize-VHD` while checkpoints exist (known checkpoint/differencing-disk trap in
  `vm-resize-notes.txt`). New pre-test checkpoints form a child chain; that is
  expected and reverting the new checkpoint is what restores the pre-test state.
- Guests are offline by default; `Default Switch` is NAT. If networking is needed
  for file transfer, add it deliberately and remember reverting the snapshot
  discards the change. Follow the framework policy: no external switch.
- There is no GPU pass-through and no USB pass-through; terminal/network-based
  tests only.
- The VMs may require an interactive console login/sudo/UAC password. **Never
  write guest passwords, keys, tokens or credentials into this plan or the repo.**
  The owner enters them at the console/prompt when required.

## 4. Safety and isolation rules

1. **Never execute model-generated code on the host.** Only execute inside a
   pre-test-snapshotted VM. Answers are untrusted text (and may contain prompt
   injection or destructive commands); treat them as data.
2. One test = one fresh VM folder. Never reuse or mix artifacts between tests.
3. Never create/modify `C:/Users/dirt/tests` or any host path from inside a guest.
   Rewrite any model commands that mention `C:/Users/dirt/tests` or
   `C:\Users\dirt\tests` to the per-test work folder, and fail the extraction if a
   remaining absolute host path cannot be safely rewritten.
4. Do not attach host drives/shared folders or clipboard to the VM. If network is
   enabled for transfer/control, use the Default Switch only, run as an
   unprivileged guest user where possible, close the transfer listener after each
   copy, and do not expose any host shares.
5. Bound every test: per-command timeout (default 60 seconds; compile/smoke tests
   may use up to 300 seconds), output-size cap, process-tree kill on timeout, disk
   quota in the per-test folder where practical.
6. Save and verify the host copy before anything else. If saving a result fails,
   stop; do not revert the VM until the result is safely on disk.
7. Keep existing deferred runs untouched until the owner approves derived grades.
   The plan only adds VM execution evidence and a manifest.

## 5. Folder conventions

### Inside each VM (fresh per test)

Use a writable per-user root, for example:
- `Win11`: `C:\GforthVmTests\`
- `Linux`: `/home/<guest-user>/gforth-vm-tests/` (or `/tmp/gforth-vm-tests/` if home is read-only; use a normal user-writable folder)
- `GhostBSD`: `/home/<guest-user>/gforth-vm-tests/`

For each test create a fresh directory:

```text
<VM_TEST_ROOT>/<test-id>/
    answer/                 # verbatim extracted model answer (no thinking; response only)
    artifacts/              # files reconstructed from fenced code blocks / explicit file hints
    inputs/                 # fixed fixtures copied from staging (never written by the model)
    work/                   # empty writable directory where the test runs
    commands.sh / commands.ps1   # exact commands run
    stdout.log
    stderr.log
    checks.json             # per-check expected/actual/pass
    result.json             # final structured result (written even when unrunnable)
    done                    # sentinel written only after result.json is complete
```

`test-id` must be filesystem-safe and deterministic, for example:
`<source-machine>-<run-id>-<model-index>-<model-slug>-<vm>` (or a short hash).
Run `pwd` / print the test folder at the start of every log. Never put model
answers directly in a shared folder; copy only that one test's inputs.

### Host staging and saved results

Host staging (not executed by the VM directly):
`C:\Users\dirt\projects\AI-Eval\gforth-vm-test-staging\<test-id>\` containing answer,
extracted artifacts, fixed fixtures and command templates.

After each test, save the VM's result directory back into the results worktree,
next to the original deferred run so it is in the grading pipeline:

```text
C:\Users\dirt\projects\results\ai-results\<source-machine>\<task>\<run-id>-outputs\vm-tests\<vm>\<test-id>\
    result.json
    checks.json
    stdout.log
    stderr.log
    commands.*
    artifacts/...
    sha256.txt
```

This is a subfolder of the existing run folder, not a new top-level `*-outputs`
folder. The evaluator's `collect_models` only reads top-level `*.txt`, so this
does not disturb the existing deferred run state. Also maintain a central,
append-only manifest:

`C:\Users\dirt\projects\results\ai-results\7940\gforth-vm-tests\index.csv`
(columns: timestamp, vm, source_machine, task, run_id, model_file, model, test_id,
status, result_path, result_sha256, snapshot, notes)

For the duplicate 5600/6500 make-a-plan run, write the same result path reference
in both run folders (or copy the small result metadata) and record the alias in
the manifest; do not execute it twice unless needed.

## 6. Execution procedure

### Phase 0 — Host preflight (no VM changes yet)

Run in an **elevated PowerShell**. Append output to a dated log under
`C:\Users\dirt\projects\AI-Eval\gforth-vm-test-logs\`.

1. Record date/time, current results commit and worktree status; confirm
   `C:\Users\dirt\projects\results\ai-results` is readable and writable.
2. Check free space on `C:` (checkpoints + output staging); abort if less than
   ~100 GB free.
3. Inventory VMs and existing checkpoints (read-only):
   ```powershell
   Get-VM -Name Win11,Linux,GhostBSD |
     Select-Object Name,State,ProcessorCount,Generation,MemoryStartup
   Get-VMCheckpoint -VMName Win11 | Select-Object Name,CheckpointType,CreationTime,State
   Get-VMCheckpoint -VMName Linux | Select-Object Name,CheckpointType,CreationTime,State
   Get-VMCheckpoint -VMName GhostBSD | Select-Object Name,CheckpointType,CreationTime,State
   Get-VMHardDiskDrive -VMName Win11,Linux,GhostBSD | Select-Object VMName,Path
   ```
   Confirm all three exist and record the existing `Resized 2026-12-20` checkpoint.
4. Enumerate the five deferred run folders and their numbered `N-*.txt` answers.
   Record file hashes (notably confirm 5600 vs 6500 make-a-plan are identical).
   Skip `prompt.txt`, `eval-grades.csv`, `*-failed.txt`; if a model answer is
   missing/empty, record it as `ungradable` candidate rather than inventing one.
5. Confirm gforth paths/versions and test prerequisites (read-only, can be done
   after snapshot in Phase 2):
   - Win11: `C:\Program Files (x86)\gforth\gforth.exe` 0.7.0
   - Linux: `gforth` 1.0.2
   - GhostBSD: `/usr/local/bin/gforth` 0.7.3
   - Check whether `sqlite3`/`fossil` exist for the `bfd3` Fossil task; record
     `prereq_missing` if a required tool is absent instead of silently passing.
6. Choose and record transport to each guest:
   - Preferred: OpenSSH/SCP over `Default Switch` for Linux/GhostBSD and either
     PowerShell Direct / `Copy-VMFile` (Windows guest service interface) or SSH
     for Win11.
   - Fallback: `vmconnect` console automation helpers (existing helpers in
     `C:\Users\dirt\AppData\Local\Temp\opencode\vm-start-console.ps1` and GUI
     input helpers) for console login/bootstrap if SSH/PowerShell Direct is not
     available. Do not store guest passwords.
   - Add the Default Switch adapter only if needed for transport; never create an
     External switch or touch host network adapters.

### Phase 1 — Snapshot each VM (before any tests)

For each VM (`Win11`, `Linux`, `GhostBSD`), in elevated PowerShell:

1. Confirm the VM is Off. If it is running, stop it cleanly first (guest
   shutdown if possible; `Stop-VM -Name <vm>` as fallback) and confirm State=Off.
2. Create a new checkpoint named consistently with the run date:
   ```powershell
   $snap = "pre-gforth-tests-20261226"
   Checkpoint-VM -Name $vm -CheckpointName $snap
   Start-Sleep -Seconds 2
   Get-VMCheckpoint -VMName $vm |
     Select-Object Name,CheckpointType,CreationTime,State
   ```
   If a checkpoint with that name already exists, stop and ask; do not delete or
   overwrite an existing snapshot.
3. Record `VM name`, `snapshot name`, `CheckpointId`, creation time, VM config,
   and existing parent checkpoint in the manifest/log. Keep all VMs Off until
   their test phase starts.

### Phase 2 — Extract test corpus on the host (no execution)

Before starting a VM, build the deterministic staging tree for all 181 unique
answers:

1. For each numbered answer file:
   - Read only the response part after `--- response ---` when present; fall back
     to stripping known thinking markers. Copy the answer verbatim to
     `staging\<test-id>\answer.txt`.
   - Extract fenced code blocks (````fence```` languages `forth`, `gforth`, `sh`,
     `bash`, `powershell`, `bat`, `cmd`, `python`, and untagged blocks) and any
     explicit `filename` / `save as` / redirected-file instructions into
     `artifacts/` with a manifest. Sanitize names: no drive letters, no `..`, no
     absolute paths, only files under the test folder.
   - Rewrite references to `C:/Users/dirt/tests` / `C:\Users\dirt\tests` /
     `/Users/dirt/tests` to the test's local `work/` or `artifacts/` directory.
     Any unrewritten absolute path that would escape the test folder is flagged
     and the test is marked `extraction_error` / not executed.
   - Classify expected test type by run/prompt:
     - **c89**: C89 compiler in gforth (`f3be`)
     - **6502-plan / 6502**: make-a-plan 6502 emulator and `cc0f` plan
     - **fossil**: `bfd3` create-using-gforth / Fossil database script (confirm
       prompt text first)
2. Build fixed fixtures outside the model artifacts (`staging\fixtures\`):
   - A small set of C89 test programs (e.g. return-constant, arithmetic, if/loop,
     function call) and expected exit/output checks.
   - A minimal 6502 smoke program / memory check inputs for Forth emulator tests.
   - A temporary Fossil/SQLite test workspace for `bfd3` if the prompt is about
     Fossil; include expected database/file check.
   - Do not let a model answer modify fixtures.
3. Mark answers with no runnable code/commands as `not_runnable` candidates;
   they still get a fresh VM test folder/result later, but no model commands are
   executed. Keep all source hashes in the staging manifest.

### Phase 3 — Run tests on each VM (one VM at a time)

For each VM in order (`Win11`, then `Linux`, then `GhostBSD`, or another fixed
order recorded in the manifest):

1. Start only that VM: `Start-VM -Name $vm`; connect via the preflight transport
   and establish the guest test root. Verify gforth:
   - Win11: `& "C:\Program Files (x86)\gforth\gforth.exe" --version`
   - Linux: `gforth --version`
   - GhostBSD: `/usr/local/bin/gforth --version`
   Record exact output/version in the VM run log.
2. Enable guest network/SSH only if needed for transfer; record guest IP and
   adapter state. Do not enable an External switch.
3. For each unique test ID in deterministic order:
   a. **Create a fresh per-test folder** on the host staging and inside the VM.
      Copy `answer.txt`, extracted `artifacts/`, and fixed `inputs/` for that test.
   b. **Run the candidate test** in the VM's per-test folder, using the fixed
      command timeout (60s default; 300s for a compile/smoke test), capturing
      stdout/stderr and every exit code. Never execute a command outside the
      per-test folder; run as the normal guest user (do not disable VM security).
      - If no runnable artifact: write `status: not_runnable` and evidence; no
        execution.
      - Otherwise run extracted Forth/script files through the appropriate gforth
        invocation, compile/test C89 fixtures where the candidate interface is
        executable, or run the Fossil script against the isolated fixture. If
        the interface is ambiguous, run syntax/load checks at minimum and mark
        `partial`/`needs_review`; record exactly what was and was not tested.
      - A pass requires the documented fixed checks to succeed; exit code evidence
        belongs in `checks.json`, not just a model's claim.
   c. Write `result.json` (schema below) and `done` in the VM folder.
   d. **Save result back to the grading workflow immediately**: copy the entire
      per-test result folder from the VM to the host result path, verify hash
      (`sha256.txt` or compare manifest), parse `result.json`, append one row to
      `index.csv`, and update both run-folder result location and manifest. Only
      after the host copy verifies may the next test start.
   e. If copy/verification fails: stop the loop; leave the VM running and do not
      revert until the result is recovered; retry only the copy.
4. After all 181 tests for the VM (including `not_runnable` entries):
   - Confirm every expected test ID has a host result and manifest row.
   - Close the guest session; shut down the guest cleanly if practical
     (`Stop-VM -Name $vm` only as fallback).
   - **Revert to the pre-test snapshot**:
     ```powershell
     Restore-VMCheckpoint -VMName $vm -Name $snap -Confirm:$false
     Start-Sleep -Seconds 3
     Get-VM -Name $vm | Select-Object Name,State
     Get-VMCheckpoint -VMName $vm | Select-Object Name,CheckpointType,CreationTime,State
     ```
     (If the installed module exposes only the alias `Restore-VMSnapshot`, use the
     equivalent cmdlet.)
   - Verify the VM is Off (or return to the same state recorded before snapshot)
     and that the `pre-gforth-tests-20261226` snapshot still exists. Confirm the
     snapshot restore removed the guest test folders on a verification boot if
     required, without running tests.
   - Do not remove the existing `Resized 2026-12-20` checkpoint. Keep the new
     snapshot until the owner approves results; only later remove the temporary
     snapshot (`Remove-VMCheckpoint -VMName $vm -Name $snap -Confirm:$false`) if
     desired and after confirming all results are saved.
5. Move to the next VM only after the previous VM is reverted and verified.

## 7. Per-test `result.json` schema

```json
{
  "test_id": "<vm>-<source-machine>-<run-id>-<model-index>-<model-slug>",
  "vm": "Win11|Linux|GhostBSD",
  "snapshot": "pre-gforth-tests-20261226",
  "source_machine": "5600|6500",
  "task": "results|create-using-gforth|make-a-plan",
  "run_id": "20261208-005427844-f3be",
  "model_file": "1-qwen3_14b.txt",
  "model": "qwen3:14b",
  "prompt_sha256_prefix": "<from done when available>",
  "task_type": "c89|6502|6502-plan|fossil",
  "gforth_version": "<captured output>",
  "started_at": "ISO-8601",
  "finished_at": "ISO-8601",
  "duration_s": 0.0,
  "artifacts": ["artifacts/foo.fs"],
  "commands": [{"cmd": "...", "cwd": "...", "exit_code": 0, "timeout_s": 60}],
  "checks": [{"name": "...", "expected": "...", "actual": "...", "pass": true}],
  "status": "pass|partial|fail|not_runnable|prereq_missing|timeout|extraction_error|infra_error",
  "notes": "short reason and what was not tested"
}
```

Every result folder must include the original answer hash, the exact commands
executed, all stdout/stderr, and the artifact hashes so a later grader can audit
the run. `not_runnable` is not a pass; record it as failed/unscorable evidence
for the owner's grading decision.

## 8. Grading workflow handoff (after each test)

Immediately after each test's host copy is verified:

1. Update the existing run's `vm-tests\<vm>\<test-id>\` result and the central
   `index.csv` manifest under `C:\Users\dirt\projects\results\ai-results\7940\gforth-vm-tests\`.
2. Record the test result summary next to the source answer (do not overwrite
   `eval-grades.csv` or edit `eval-skip.txt` automatically).
3. After all VMs and tests finish, produce a summary CSV per deferred run:
   `run_id, model_file, model, vm, status, checks_passed, checks_total,
   duration_s, result_path` and report pass/partial/fail/not_runnable counts.
4. Owner review / grading:
   - Review execution results and decide grades (`pass`/`partial`/`fail` mapped
     into the grading scale; `not_runnable` is normally not correct).
   - Only after approval, remove/replace the corresponding `eval-skip.txt` line
     for that prompt and write `eval-grades.csv` through the normal AI-Eval
     review/accept flow; then run `update-grades`, `update-test`, and sync the
     portable copies as usual.
   - Never mark a deferred run graded merely because the VM ran; require the
     evidence copy to exist and the owner-approved grade.

## 9. Abort, failure and rollback rules

- If snapshot creation fails or a checkpoint already exists: stop before starting
  any VM; ask the owner. Never delete an existing checkpoint to "make room".
- If the host cannot reach a VM to copy tests/results: stop that VM's run; fall
  back to the console transport; if still blocked, revert that VM from its
  pre-test snapshot after saving whatever results were already copied.
- If the VM hangs or a model command hangs: kill only the test process tree
  inside the guest; if guest is unresponsive, record `timeout`/`infra_error`,
  force-stop the VM, save already completed results, then restore the snapshot.
- If a result copy fails, do not start the next test and do not revert the VM;
  recover/copy the result first.
- If a snapshot restore fails, leave the VM stopped and escalate to the owner;
  do not run more tests on a VM whose restore is unproven.
- Always leave the three VMs in their pre-test snapshot state, Off, with
  `Resized 2026-12-20` intact and the temporary `pre-gforth-tests-20261226`
  snapshot documented in the final report.

## 10. Deliverables / completion checklist

- [ ] `C:\Users\dirt\projects\AI-Eval\gforth-vm-test-logs\` has preflight, per-VM snapshot,
      transport, per-test copy and revert logs.
- [ ] `pre-gforth-tests-20261226` checkpoint recorded for each of `Win11`, `Linux`,
      `GhostBSD` (or per-VM names with the same meaning).
- [ ] All 181 unique tests per VM attempted; every test has a host result folder
      under both the source run's `vm-tests\<vm>\<test-id>\` and the manifest;
      duplicate 5600/6500 make-a-plan results mapped to both run paths.
- [ ] `index.csv` totals match expected counts (181 unique × 3 VMs; plus aliases).
- [ ] All three VMs restored to the pre-test snapshot, Off, existing checkpoint
      intact.
- [ ] Summary CSV and report delivered to owner; no `eval-skip.txt`/`grading.txt`
      changes without owner approval.
