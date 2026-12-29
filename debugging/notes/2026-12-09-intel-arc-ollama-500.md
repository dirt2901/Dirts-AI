---
type: advice
job: advisor
observed_at: 2026-12-09T19:30:00-06:00
updated: 2026-12-09
as_of: 2026-12-09
claim_status: draft
outcome: partial
sources:
  - conversation: >-
      Owner: "I'm having the same 500 problem on a Gigabyte Brix 5 system, does this apply to Intel AI chips too?"
  - prior: brain/notes/decisions/2026-12-09-ollama-igpu-fix-verified.md (as_of 2026-12-09, current)
  - C:/Users/dirt/tests/steps.txt (written 2026-12-09)
  - web: gigabyte.com GB-BRU5-225H specification page (Core Ultra 5 225H, Intel Arc 130T, NPU 13 TOPS, up to 96 GB DDR5)
  - web: docs.ollama.com/gpu (Vulkan support, enabled by default; GGML_VK_VISIBLE_DEVICES guidance)
  - web: ollama/ollama issue #19158 (Intel Arc 130V iGPU, Vulkan `device lost` -> HTTP 500)
  - web: arthurbrugiere.fr 2026-08-16 (Intel Iris Xe hits the same "dropping integrated GPU" line)
  - web: dev.to 2026-10-26 (Intel Arc 140T needed both OLLAMA_VULKAN=1 and OLLAMA_IGPU_ENABLE=1)
  - web: forgepc.co.uk 2026-12-07 (OpenArc vs Ollama on Intel Arc; NPU not covered by Ollama)
tags: [advice, ollama, intel, arc, gpu, npu]
---
# Advice: does the AMD iGPU fix apply to Intel Arc / Intel AI chips?

## Recommendation

**Partly — and do not copy it across without diagnosing first.** The switch is not AMD-specific:
`OLLAMA_IGPU_ENABLE` is Ollama's generic "do not ignore integrated GPUs" flag, and Intel iGPUs are
dropped by the same line of code. But three things differ on Intel, and one of them can **cause** the
500 rather than fix it:

1. **You probably need two variables, not one.** On Intel, the working configuration reported in the
   field is `OLLAMA_VULKAN=1` **and** `OLLAMA_IGPU_ENABLE=1`. On the owner's AMD host `OLLAMA_VULKAN`
   was already `true`; on a fresh Intel install it may not be effectively on.
2. **Enabling the Intel iGPU is itself a known 500 source.** ollama/ollama issue #19158: Intel Arc
   130V (Lunar Lake) with both variables set dies with `ggml_vulkan: device lost on Vulkan0` and
   returns HTTP 500 (`exit status 0xe06d7363`). It worked on 0.34.4 and broke across the 0.40.x line.
   The reporter found `LLAMA_ARG_MMPROJ_OFFLOAD=0` avoided the crash for some models, not all.
3. **The NPU is not used by Ollama at all.** The Brix ships an Intel AI Boost NPU (13 TOPS); Ollama's
   documented backends are CUDA, ROCm and Vulkan. An NPU needs a different runtime.

So the first move on that machine is to read the log and identify *which* 500 it is, not to apply the
AMD fix.

## Request and owner statements

- Owner (verbatim, 2026-12-09): "I'm having the same 500 problem on a Gigabyte Brix 5 system, does
  this apply to Intel AI chips too?"
- Owner did not state: the exact Brix model, the GPU reported by Windows, the model triggering the
  500, or the log text. All inferred or unknown below.

## Facts, source claims and assumptions

- **Owner facts:** a second machine is failing with the same visible symptom (HTTP 500 in Ollama);
  the owner believes it is a "Gigabyte Brix 5".
- **Hardware (vendor spec, not observed on the owner's unit):** Gigabyte BRIX GB-BRU5 series =
  Intel Core Ultra 5 225H (14C, 28W), **Intel Arc 130T integrated graphics** (Xe-LPG+, up to 8 Xe
  cores), **Intel AI Boost NPU up to 13 TOPS**, 2 x SO-DIMM DDR5 up to 96 GB, Windows 11.
  "Brix 5" most plausibly means the Core Ultra 5 model of this series; the line also includes a
  Core Ultra 7 (BRU7-255H) and, from 2026, Panther Lake BRU5-322/BRU7-355/BRU9-386H variants.
- **Independent checks:** none on the Brix itself — it was not accessible from this session, and no
  remote access exists. Everything about that machine is vendor documentation plus field reports.
- **Sourced claims:**
  - Ollama's iGPU filter is vendor-agnostic: an Intel host logs
    `dropping integrated GPU; to enable, set OLLAMA_IGPU_ENABLE=1 ... description="Intel(R) Iris(R) Xe
    Graphics (TGL GT2)"` — the same message as the owner's Radeon 780M.
  - Vulkan is Ollama's Intel path (no ROCm equivalent exists for Intel); Vulkan ships enabled by
    default in current builds.
  - `GGML_VK_VISIBLE_DEVICES` is the documented way to pin a discrete GPU when integrated graphics
    cause trouble.
  - IPEX-LLM, the old Intel-specific Ollama fork, was archived January 2026 and is not a route to
    recommend; SYCL is now described as slower than Vulkan and effectively unsupported.
  - Ollama does not expose NPU execution; OpenArc (OpenVINO) does, at the cost of a source build and
    a separate model format.
- **Assumptions / unknowns / contradictions:**
  - **Unverified whether the Brix 500 is even a backend problem.** It could equally be a model too
    big for the RAM installed (barebone units ship with no memory; a 16 GB build would fail on the
    same large models that failed here).
  - The Brix is an integrated-GPU system, so the "dropping integrated GPU" line is expected; but on
    Intel the *fix* for that line has a documented crash mode, which is the opposite risk profile from
    AMD.
  - `device lost` is reported for Arc 130V (Lunar Lake). Whether the 130T (Arrow Lake-H) behaves the
    same is **not established** — same Xe-LPG+ family, different die.
  - No performance numbers for Arc 130T under Ollama Vulkan were found or measured.

## Options and trade-offs

| Option | Pros | Cons / Risks |
|---|---|---|
| **A. Diagnose first (log + `ollama ps`), then apply the matching branch** | Costs one minute; distinguishes "model too big" from "iGPU bug"; avoids making the 500 worse | Needs the owner to run four commands on that machine |
| B. Set `OLLAMA_VULKAN=1` + `OLLAMA_IGPU_ENABLE=1` straight away | Worked for an Arc 140T report; simple | Can itself produce `device lost` 500s on 0.40.x Intel iGPUs; risks turning a working CPU setup into a crashing GPU one |
| C. Leave the Brix on CPU, size models to fit | Zero risk; still fine for small coding models | Wastes the Arc 130T; slow for anything larger |
| D. OpenArc (OpenVINO) on the Brix | The only route that uses the NPU and Intel's own stack; built-in benchmark | Source build, separate model formats, smaller project, no Ollama API compatibility |
| E. Reuse the AMD steps verbatim | Fast | **Wrong for Intel**: no ROCm equivalent, needs the second variable, and ignores the documented crash mode |

## Next action

Proposed, on the Brix, before changing anything: run steps 1-2 of `C:\Users\dirt\tests\steps.txt`
there and capture (a) `ollama ps` PROCESSOR, (b) the `inference compute` line, (c) the log line paired
with the 500. Then distinguish:

- `ggml_backend_cpu_buffer_type_alloc_buffer` -> model too big for installed RAM; shrink models, no
  GPU change needed.
- `ggml_vulkan: device lost on Vulkan0` / `exit status 0xe06d7363` -> the Intel Vulkan regression;
  either stay on CPU or try `LLAMA_ARG_MMPROJ_OFFLOAD=0` and a different Ollama version.
- `dropping integrated GPU ...` -> the iGPU is simply off; the AMD fix is the right shape, but apply
  both variables.

## Review trigger

Revisit when the owner reports the Brix model and log lines, when a 500 persists after enabling the
iGPU there, or when Ollama ships a release that changes Intel iGPU handling.

## Prior-premise comparison

Prior result opened: `brain/notes/decisions/2026-12-09-ollama-igpu-fix-verified.md` (2026-12-09,
`current`). Its fix is confirmed for AMD/Vulkan and remains valid there. This note does **not**
supersede it; it qualifies its portability. `C:\Users\dirt\tests\steps.txt` (2026-12-09) is currently
AMD-specific in its framing — its Step 2 log decoder and Steps 4-5 transfer directly, but its Step 3
branching does not cover Intel, and its title says "AMD GPU".

**Update 2026-12-09 (same session):** owner asked for the Intel branch and `steps.txt` was rewritten
(18,194 bytes, 462 lines). Step 3 is now split into `3-AMD` and `3-INTEL` subsections, so the
"AMD-specific framing" limitation above is resolved. The file still states that its Intel branch is
researched but not verified on an Intel machine.

## Outcome and persistence

Outcome: **partial** — the flag's vendor-agnostic behaviour is sourced and the Intel-specific risks
are identified, but nothing was verified on the owner's Brix.
Semantic recall remains blocked (`bin/sqlite-mem.exe` denied by Application Control), so this note is
not indexed; retry sequence in `chief/capabilities.md`.
