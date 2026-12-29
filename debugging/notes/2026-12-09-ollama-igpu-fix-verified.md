---
type: decision
job: decision-partner
observed_at: 2026-12-09T19:14:46-06:00
updated: 2026-12-09
as_of: 2026-12-09
claim_status: current
outcome: done
sources:
  - conversation: owner ran the proposed `setx OLLAMA_IGPU_ENABLE 1`, restarted Ollama, and reported "it's back up"; owner asked for re-check ("yes")
  - prior: brain/notes/decisions/2026-12-09-ollama-500-amd-server-choice.md (as_of 2026-12-09, draft, partial)
  - C:/Users/dirt/AppData/Local/Ollama/server.log (observed 2026-12-09 19:13 -06:00)
  - C:/Users/dirt/AppData/Local/Ollama/server-1.log (observed 2026-12-09 19:13 -06:00)
  - ollama run/ps output captured 2026-12-09 19:13-19:14 -06:00
tags: [decision, ollama, amd, gpu, verification]
---
# Verification: enabling the iGPU fixed the CPU-only backend

## Recommendation

**No further server change is warranted for this host.** The proposed fix worked: Ollama now runs
inference on the Radeon 780M through Vulkan instead of the CPU. Owner adoption of the earlier
recommendation is evidenced by them running the command.

## Request and owner statements

- Owner (verbatim, 2026-12-09): asked how to apply the fix ("where do I put the setx?"), then
  "it's back up", then "yes" to the offer of a re-check.
- Chief did not modify the environment: `setx` and the Ollama restart were the owner's actions.

## Facts, source claims and assumptions

- **Owner facts:** the owner set `OLLAMA_IGPU_ENABLE` and restarted Ollama.
- **Independent checks (observed 2026-12-09 19:13-19:14 -06:00):**
  - `[Environment]::GetEnvironmentVariable('OLLAMA_IGPU_ENABLE','User')` = `1`; machine scope empty
    (correct — per-user is what the tray app inherits).
  - New processes: `ollama app` 19:11:32, `ollama` 19:13:23 — confirming an actual restart, not a
    stale environment block.
  - `server.log` / `server-1.log` now report
    `inference compute id=0 filter_id=0 library=Vulkan ... name=Vulkan0 description="AMD Radeon 780M
    Graphics" ... type=iGPU total="77.4 GiB" available="73.6 GiB"`.
    The former lines `dropping integrated GPU; to enable, set OLLAMA_IGPU_ENABLE=1` and
    `inference compute ... library=cpu` are **absent** from the new startup.
  - `ollama ps` during two runs: `qwen2.5-coder:0.5b  936 MB  100% GPU  32768  llamacpp`.
  - Timings, `qwen2.5-coder:0.5b`, fixed prompts via `--verbose`:
    - short prompt: 34 prompt tokens, eval 2 tokens @ 129.15 tok/s, load 2.315 s.
    - longer prompt (code request): 56 prompt tokens, prompt eval rate 31.47 tok/s,
      eval 222 tokens @ **132.08 tok/s**, load 11.7 ms (already resident).
- **Assumptions / unknowns / contradictions:**
  - Speed comparison is **directionally sound but not a controlled benchmark**: the 2026-12-04 CPU
    baseline for this model was ~103 tok/s under different prompts and unknown output lengths.
    +28% decode is consistent, not exact.
  - **Prompt processing looks weak:** 31.47 tok/s prefill on the iGPU is likely *slower* than CPU
    prefill. Long prompts (large code files, long documents) may feel worse than before even though
    decode is faster. Not measured against a CPU prefill baseline — flagged, not proven.
  - `total="77.4 GiB"` shows the iGPU addresses shared system RAM, so the effective ceiling is far
    above the 4 GB nominal `AdapterRAM`. How large a model actually loads and stays usable on a 780M
    is untested.
  - Despite `OLLAMA_IGPU_ENABLE`, ROCm still logs
    `dropping ROCm device - no rocblas support for gfx target  gfx_target=gfx1103`. Expected and
    harmless: Vulkan is the active backend.
  - The unexplained 240 ms `GET /api/tags` 500 (2026-12-08) is unaffected by this change and still
    undiagnosed.

## Options and trade-offs

| Option | Pros | Cons / Risks |
|---|---|---|
| **A. Stay on the iGPU/Vulkan path (current state)** | Verified working; `100% GPU`; +28% decode on 0.5b; context auto-sized 4096 → 32768; no migration cost; toolchain untouched | Weak prefill on long prompts; iGPU shares RAM with the OS; no ROCm for `gfx1103` |
| B. Add Lemonade/KoboldCpp as a second server | Possibly better Vulkan wiring/autotuning for iGPUs | No longer needed to escape CPU-only; new dependency and API surface |
| C. Return to CPU for long-prompt work | Likely better prefill | Loses the decode gain and the larger context window |

## Owner choice

Owner adopted Option A by action (ran the fix; stated "it's back up"). No statement choosing a server
alternative; server-choice question is therefore answered as "keep Ollama".

## Next action

In-folder, proposed: re-run the 2026-12-04 fixed-prompt benchmark on the same 6 models so CPU and
iGPU numbers are directly comparable, and measure prompt-eval separately to confirm the prefill
concern. Owner runs the commands; Chief does not modify the environment.

## Review trigger

Revisit if: prefill makes long-prompt work feel slower than the CPU baseline; a 500 recurs with
`ggml_backend_cpu_buffer_type_alloc_buffer`; a model that now fits fails to load; or the owner names
another AMD machine.

## Prior-premise comparison

Prior result opened: `brain/notes/decisions/2026-12-09-ollama-500-amd-server-choice.md` (same day,
`draft`, `partial`). Its stated review trigger — "`ollama ps` reports GPU instead of `100% CPU`" —
has fired, and its central proposal is now **verified rather than merely proposed**. Its framing
stands otherwise. The older `2026-12-04` note's "CPU-only host" premise is now superseded in cause:
the host has a usable Vulkan device and was CPU-only by configuration. Its CPU timings remain valid
as the comparison baseline.

## Outcome and persistence

Outcome: **done** for the fix verification. Authoritative path:
`brain/notes/decisions/2026-12-09-ollama-igpu-fix-verified.md`. Semantic recall remains blocked by the
Application Control policy; the companion receipt stays `receipt_state: pending`. See
`chief/capabilities.md` for the exact retry sequence.
