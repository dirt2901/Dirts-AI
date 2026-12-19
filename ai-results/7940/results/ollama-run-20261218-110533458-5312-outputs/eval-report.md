# Evaluation report - ai-results/7940/results/ollama-run-20261218-110533458-5312-outputs

Generated 2026-12-19T06:54:19 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261218-110533458-5312-outputs`
- Prompt: make a plan to find the cause of a reboot on windows 11
- Graded: 4, ungradable: 3
- Average score: 79.8
- Verdicts: correct 4

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | ornith-1.5:122b | 95 | correct | structured 8-section plan, 555 words; covers event logs, crash dumps, Reliability Monitor, updates, hardware/memory, drivers and system files, clean boot; accurate commands and event IDs |
| 2 | gpt-oss-safeguard:120b | 80 | correct | 4-stage structured plan covering all 9 diagnostic areas with accurate commands and event IDs; very long-winded at 1799 words |
| 3 | gpt-oss:120b | 76 | correct | 4-phase structured plan covering 7 diagnostic areas with accurate commands and event IDs; long-winded at 2067 words, no safe mode or general-tools section |
| 4 | qwen2.5-coder:0.5b-base-q3_K_S | 68 | correct | 10 numbered steps; names Event Viewer, drivers and updates but some UI/registry steps are wrong and it misses crash dumps, memory tests and safe mode |

## Ungradable

- tev1:0.8b-q8_0 - empty response or no output (tev1:0.8b-q8_0 HTTP 400, embedding-only model)
- tev1:0.8b - empty response or no output (tev1:0.8b HTTP 400, embedding-only model)
- mistral-medium-3.5:latest - empty response or no output (mistral-medium-3.5 timed out at the 3h ceiling)
