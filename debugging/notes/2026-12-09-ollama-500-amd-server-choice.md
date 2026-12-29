---
type: decision
job: decision-partner
observed_at: 2026-12-09T19:10:00-06:00
updated: 2026-12-09
as_of: 2026-12-09
claim_status: draft
outcome: partial
sources:
  - conversation: >-
      Owner: "I'm getting error 500 in ollama what is a better server for the AMD systems?"
  - C:/Users/dirt/AppData/Local/Ollama/server.log (observed 2026-12-09 19:02 -06:00)
  - C:/Users/dirt/AppData/Local/Ollama/server-2.log (rotated; 500s dated 2026-12-06 and 2026-12-08)
  - brain/notes/decisions/2026-12-04-local-ollama-model-evaluation.md (as_of 2026-12-04, draft)
  - brain/state/today.md (as_of 2026-12-09)
  - web: docs.ollama.com/windows and docs.ollama.com/gpu (AMD Windows/ROCm + Vulkan lists)
  - web: ollama/ollama issues #12071 (gfx1103 dropped, Vulkan path) and #14686 (ROCm 500 -> Vulkan works)
  - web: koboldcpp.net/docs/hardware/backends; developersdigest runtime comparison (Oct 2026)
tags: [decision, ollama, amd, local-models, gpu]
---
# Decision: what to do about Ollama HTTP 500 on this AMD (Radeon 780M) host

## Recommendation

**Do not change inference server yet. The 500 is not a server defect — it is a model-load
out-of-memory failure on the CPU backend, because Ollama is silently refusing to use the Radeon
780M in two separate places.** Fix that first (one environment variable plus smaller models), keep
Ollama, and only add a second server if the iGPU path still disappoints.

Two log lines from this host explain everything:

1. `dropping ROCm device - no rocblas support for gfx target  device=ROCm0 gfx_target=gfx1103`
   — the 780M's target (`gfx1103`) is not in Ollama's ROCm build at all.
2. `dropping integrated GPU; to enable, set OLLAMA_IGPU_ENABLE=1  id=0 library=Vulkan
   name=Vulkan0 description="AMD Radeon 780M Graphics"`
   — Vulkan *does* see the GPU, but Ollama discards integrated GPUs by default.

The result is `inference compute ... library=cpu ... total="91.8 GiB"`. Every model then loads on
CPU, and the large ones fail with `ggml_backend_cpu_buffer_type_alloc_buffer` — that surfaced to the
client as HTTP 500 after 1m30s and 3m50s.

**Expected fix (not yet run by Chief, and deliberately not run: it writes outside this folder):**

```powershell
setx OLLAMA_IGPU_ENABLE 1
# then fully quit and restart Ollama, and re-check:
ollama ps      # expect 100% GPU / Vulkan instead of 100% CPU
```

`OLLAMA_VULKAN:true` is already set on this host, so the Vulkan backend is available; only the
integrated-GPU filter is blocking it.

If, after that, the iGPU is still too weak for the work, the best AMD-native additions are
**Lemonade** (AMD-engineered, exposes Ollama-compatible APIs) or **KoboldCpp** (single Vulkan
executable). Switching the *primary* server is the worst-value option, because the owner's toolchain
in `C:\Users\dirt\tests` is Ollama-native end to end.

## Request and owner statements

- Owner request (verbatim, 2026-12-09): "I'm getting error 500 in ollama what is a better server for
  the AMD systems?"
- No owner statement records which machine produced the 500, what model was being run, or whether
  "the AMD systems" means this host or additional machines. Treated as this host, where evidence
  exists; other machines unexamined.

## Facts, source claims and assumptions

- **Owner facts:** coding and documentation work; current focus is evaluating local AI models
  (`brain/me.md`, owner-stated 2026-12-03).
- **Inspected sources (actually opened):**
  - `AppData/Local/Ollama/server.log` (18,202 bytes, current) — GPU discovery and startup config.
  - `AppData/Local/Ollama/server-2.log` (rotated, 20.5 MB) — six HTTP 500 records and the load failure.
  - `server-1.log` (593 KB) — no 500s, no load errors.
  - Prior decision note `2026-12-04-local-ollama-model-evaluation.md`.
- **Independent checks (observed on this host, 2026-12-09):**
  - `ollama --version` = 0.40.21; `ollama ps` = no model resident (empty table).
  - `Get-CimInstance Win32_VideoController` = `AMD Radeon 780M Graphics`, driver `32.0.21030.2001`,
    `AdapterRAM` 4,293,918,720 (~4 GB, shared with system RAM).
  - Server config shows `OLLAMA_VULKAN:true`, `OLLAMA_IGPU_ENABLE:` **empty**, `OLLAMA_NO_CLOUD:true`.
  - Inference compute resolved to `cpu`, total 91.8 GiB / available 84.4 GiB.
- **HTTP 500 evidence (server-2.log):** 6 records, including
  `2026-12-06 11:49:43 | 500 | 1m30s | POST /api/chat`,
  `2026-12-06 14:52:08 | 500 | 3m50s | POST /api/chat`, and
  `2026-12-08 12:29:23 | 500 | 240.73ms | GET /api/tags`.
  The paired load failure is `llama-server process has terminated: exit status 1:
  ggml_backend_cpu_buffer_type_alloc_buffer: f...` — a CPU allocation failure, i.e. the model did not
  fit. The server retried once after evicting other models and failed again.
- **Assumptions / unknowns / contradictions:**
  - The two slow `/api/chat` 500s are attributable to that allocation failure; the fast
    `GET /api/tags` 500 (240 ms) is a **different, unexplained failure** — likely a missing/corrupt
    blob. Not diagnosed.
  - `OLLAMA_IGPU_ENABLE=1` is the documented switch and the log message names it, but it has **not
    been run here**, so the resulting speed and whether Vulkan on a 4 GB shared iGPU actually helps
    are unverified. It may be slower than CPU for larger models.
  - Which model triggered each 500 is not recorded in the log excerpt; the owner's inventory includes
    17–96 GB models and a 33.4B model, so oversize loading is the leading hypothesis, not a proven one.
  - "The AMD systems" plural: only this host was examined.
  - vLLM and SGLang were rejected on documentation grounds (no Windows support; `gfx1103` absent from
    ROCm matrices) — not tested.

## Options and trade-offs

| Option | Pros | Cons / Risks |
|---|---|---|
| **A. Fix the backend: `OLLAMA_IGPU_ENABLE=1` + keep models within RAM** | Free, one setting; keeps Ollama and the whole existing toolchain (runners, `trim-models`, `get-updates`, 75-case suite); Vulkan already enabled | Unverified on this host; iGPU shares ~4 GB system RAM, so large models still cannot load; may be slower than a strong CPU for some shapes |
| **B. Add Lemonade alongside** (AMD-tuned, Ollama-compatible API) | Built with AMD engineer optimizations for Ryzen AI/Radeon; exposes OpenAI/Anthropic/Ollama-compatible APIs, so existing scripts may point at it | Separate install and model store; "Ollama-compatible" likely does not cover `/api/ps`, `/api/tags` semantics or `DELETE /api/delete` that the toolchain relies on; not tested here |
| **C. Add KoboldCpp** (single Vulkan executable, port 5001) | Best-supported single-file Vulkan path for AMD iGPUs; no install, no ROCm; strong AMD guidance is "use Vulkan" | Different API and port; the harness/launchers need a shim; AGPL if ever bundled |
| **D. LM Studio** (Vulkan) | Most battle-tested Vulkan llama.cpp build; GUI model management; good default offload tuning | Closed source; GUI-first, awkward for headless batch runs; not script-friendly for the existing pipeline |
| **E. Migrate to vLLM / SGLang** | High-throughput serving on supported accelerators | **Not viable here**: no Windows support, and `gfx1103` is not a supported ROCm target. Explicitly rejected |
| **F. Replace Ollama as primary server** | Might suit a different machine later | Highest cost: ~30 KB of Ollama-specific runners plus five regression suites would need rewriting; no evidence the server is at fault |

## Owner choice

**Unknown / not yet decided.** The recommendation is not adoption. `claim_status: draft` until the
owner states a choice.

## Next action

In-folder only, and proposed rather than committed: record the iGPU enable + verification steps
above in `brain/state/today.md`, and after the owner runs them, compare `ollama ps` (`100% CPU` vs
GPU) and the eval rate for `qwen2.5-coder:1.5b` against the 2026-12-04 CPU baseline (3.5 s / 46 tok/s).
The owner runs `setx`; Chief does not modify environment variables outside this folder.

## Review trigger

Revisit when: `ollama ps` reports GPU instead of `100% CPU`; a 500 recurs with the
`ggml_backend_cpu_buffer_type_alloc_buffer` error; a model under ~3 GB still 500s after the change;
or the owner names a second AMD machine. Re-examine the unexplained `GET /api/tags` 500 if it repeats.

## Prior-premise comparison

Prior result opened: `brain/notes/decisions/2026-12-04-local-ollama-model-evaluation.md`
(`as_of` 2026-12-04, `claim_status: draft`, outcome partial). Two of its premises are now refined:

- It called this a **"CPU-only host"** and built a speed recommendation on that. That premise is
  **stale in cause, not in effect**: the hardware is not CPU-only, Ollama was configured to ignore the
  iGPU. Its measurements remain valid as CPU baselines.
- It recorded the earlier `laguna-xs.2` 500 as an *"Ollama upgrade/restart (HTTP 500 /
  health-refused)"* infrastructure artifact. That explanation does **not** cover the 2026-12-06 500s,
  whose paired log evidence is a CPU buffer allocation failure. Both explanations can be true of
  different events; the note's blanket framing is superseded for these events.

No prior comparison exists for the server-choice question itself — this is the first record of it.

## Outcome and persistence

Outcome: **partial** — the 500 cause is evidenced on this host and a cheap fix is named, but the fix
is unexecuted and unverified, the `GET /api/tags` 500 is undiagnosed, and the owner has not chosen a
path.

Authoritative path: `brain/notes/decisions/2026-12-09-ollama-500-amd-server-choice.md`.
Persistence: see companion receipt `-recall.md` for exact recall save inputs and actual status.
