# Evaluation report - 5600/make-a-plan/ollama-make-a-plan-to-build-a-6502-emulator-using-gforth-20261204-220215-outputs

Generated 2026-12-26T17:47:44 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\make-a-plan\ollama-make-a-plan-to-build-a-6502-emulator-using-gforth-20261204-220215-outputs`
- Prompt: make a plan to build a 6502 emulator using gforth
- Graded: 38, ungradable: 0
- Average score: 50.0
- Verdicts: incorrect 38

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | bonsai-2:2b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=fail, GhostBSD=fail); file 43-bonsai-2_2b.txt |
| 2 | bonsai-2:4b | 50 | incorrect | VM smoke test FAIL (Win11=fail, Linux=fail, GhostBSD=fail); file 44-bonsai-2_4b.txt |
| 3 | bonsai-2:9b | 50 | incorrect | VM smoke test FAIL (Win11=fail, Linux=fail, GhostBSD=fail); file 45-bonsai-2_9b.txt |
| 4 | deepseek-coder-v2:16b | 50 | incorrect | VM smoke test FAIL (Win11=fail, Linux=fail, GhostBSD=fail); file 10-deepseek-coder-v2_16b.txt |
| 5 | deepseek-r1:1.5b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 9-deepseek-r1_1.5b.txt |
| 6 | deepseek-r1:14b | 50 | incorrect | VM smoke test FAIL (Win11=fail, Linux=fail, GhostBSD=fail); file 6-deepseek-r1_14b.txt |
| 7 | deepseek-r1:7b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 8-deepseek-r1_7b.txt |
| 8 | deepseek-r1:8b | 50 | incorrect | VM smoke test FAIL (Win11=fail, Linux=fail, GhostBSD=fail); file 7-deepseek-r1_8b.txt |
| 9 | gemma4:12b | 50 | incorrect | VM smoke test FAIL (Win11=fail, Linux=fail, GhostBSD=fail); file 20-gemma4_12b.txt |
| 10 | gemma4:e2b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 22-gemma4_e2b.txt |
| 11 | gemma4:e4b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 21-gemma4_e4b.txt |
| 12 | granite4.1:3b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 33-granite4.1_3b.txt |
| 13 | granite4.1:8b | 50 | incorrect | VM smoke test FAIL (Win11=partial, Linux=partial, GhostBSD=partial); file 32-granite4.1_8b.txt |
| 14 | granite4.2:3b | 50 | incorrect | VM smoke test FAIL (Win11=fail, Linux=fail, GhostBSD=fail); file 40-granite4.2_3b.txt |
| 15 | granite4.2:8b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 39-granite4.2_8b.txt |
| 16 | inkling-2-mini | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 46-inkling-2-mini.txt |
| 17 | lfm2.5:8b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=fail, GhostBSD=fail); file 38-lfm2.5_8b.txt |
| 18 | ornith-1.5:9b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 42-ornith-1.5_9b.txt |
| 19 | ornith:9b | 50 | incorrect | VM smoke test FAIL (Win11=partial, Linux=partial, GhostBSD=partial); file 41-ornith_9b.txt |
| 20 | qwen2.5-coder:0.5b | 50 | incorrect | VM smoke test FAIL (Win11=fail, Linux=fail, GhostBSD=fail); file 15-qwen2.5-coder_0.5b.txt |
| 21 | qwen2.5-coder:1.5b | 50 | incorrect | VM smoke test FAIL (Win11=fail, Linux=fail, GhostBSD=fail); file 14-qwen2.5-coder_1.5b.txt |
| 22 | qwen2.5-coder:14b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 11-qwen2.5-coder_14b.txt |
| 23 | qwen2.5-coder:3b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 13-qwen2.5-coder_3b.txt |
| 24 | qwen2.5-coder:7b | 50 | incorrect | VM smoke test FAIL (Win11=partial, Linux=partial, GhostBSD=partial); file 12-qwen2.5-coder_7b.txt |
| 25 | qwen3.5:0.8b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 37-qwen3.5_0.8b.txt |
| 26 | qwen3.5:2b | 50 | incorrect | VM smoke test FAIL (Win11=fail, Linux=fail, GhostBSD=fail); file 36-qwen3.5_2b.txt |
| 27 | qwen3.5:4b | 50 | incorrect | VM smoke test FAIL (Win11=partial, Linux=fail, GhostBSD=partial); file 35-qwen3.5_4b.txt |
| 28 | qwen3.5:9b | 50 | incorrect | VM smoke test FAIL (Win11=fail, Linux=fail, GhostBSD=fail); file 34-qwen3.5_9b.txt |
| 29 | qwen3:0.6b | 50 | incorrect | VM smoke test FAIL (Win11=fail, Linux=fail, GhostBSD=fail); file 5-qwen3_0.6b.txt |
| 30 | qwen3:1.7b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 4-qwen3_1.7b.txt |
| 31 | qwen3:14b | 50 | incorrect | VM smoke test FAIL (Win11=partial, Linux=partial, GhostBSD=partial); file 1-qwen3_14b.txt |
| 32 | qwen3:4b | 50 | incorrect | VM smoke test FAIL (Win11=partial, Linux=partial, GhostBSD=partial); file 3-qwen3_4b.txt |
| 33 | qwen3:8b | 50 | incorrect | VM smoke test FAIL (Win11=partial, Linux=partial, GhostBSD=partial); file 2-qwen3_8b.txt |
| 34 | starcoder2:15b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 29-starcoder2_15b.txt |
| 35 | starcoder:15b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 25-starcoder_15b.txt |
| 36 | starcoder:1b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 28-starcoder_1b.txt |
| 37 | starcoder:3b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 31-starcoder_3b.txt |
| 38 | starcoder:7b | 50 | incorrect | VM smoke test FAIL (Win11=not_runnable, Linux=not_runnable, GhostBSD=not_runnable); file 30-starcoder_7b.txt |
