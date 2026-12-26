# Evaluation report - ai-results/5600/results/ollama-run-20261221-104825857-9682-outputs

Generated 2026-12-26T12:27:20 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261221-104825857-9682-outputs`
- Prompt: make a plan to find the cause of a reboot on windows 11
- Graded: 49, ungradable: 1
- Average score: 47.1
- Verdicts: correct 28, incorrect 21

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | llama3.2:1b-instruct-q5_0 | 86 | correct | 486 words; 6/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 2 | llama3.2:1b-instruct-q5_K_S | 80 | correct | 435 words; 5/9 diagnostic areas (event logs, drivers, system files, safe mode...) |
| 3 | qwen2.5-coder:1.5b-instruct-q3_K_L | 80 | correct | 264 words; 5/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 4 | qwen2.5:1.5b-instruct-q3_K_L | 80 | correct | 461 words; 5/9 diagnostic areas (event logs, drivers, power/hardware, safe mode...) |
| 5 | qwen2.5:1.5b-instruct-q4_0 | 80 | correct | 686 words; 5/9 diagnostic areas (event logs, drivers, system files, safe mode...) |
| 6 | stablelm2:1.6b-chat-q3_K_L | 80 | correct | 407 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 7 | granite3.1-moe:1b-instruct-q4_1 | 74 | correct | 635 words; 4/9 diagnostic areas (event logs, crash record, updates, general tools) |
| 8 | qwen2.5-coder:1.5b-base-q4_K_S | 74 | correct | 275 words; 4/9 diagnostic areas (event logs, drivers, power/hardware, general tools) |
| 9 | qwen2.5-coder:1.5b-instruct-q4_0 | 74 | correct | 635 words; 4/9 diagnostic areas (event logs, drivers, system files, updates) |
| 10 | qwen2.5-coder:1.5b-instruct-q4_K_S | 74 | correct | 355 words; 4/9 diagnostic areas (event logs, drivers, system files, updates) |
| 11 | stablelm2:1.6b-chat-q3_K_M | 74 | correct | 586 words; 4/9 diagnostic areas (event logs, drivers, updates, safe mode) |
| 12 | deepseek-coder:1.3b-instruct-q5_0 | 68 | correct | 286 words; 3/9 diagnostic areas (event logs, drivers, general tools) |
| 13 | granite3-moe:1b-instruct-q5_K_S | 68 | correct | 226 words; 3/9 diagnostic areas (event logs, updates, general tools) |
| 14 | llama3.2:1b-instruct-q5_K_M | 68 | correct | 465 words; 3/9 diagnostic areas (event logs, drivers, general tools) |
| 15 | qwen2.5-coder:1.5b-base-q4_0 | 68 | correct | 465 words; 3/9 diagnostic areas (event logs, system files, updates) |
| 16 | smollm:1.7b-instruct-v0.2-q3_K_M | 68 | correct | 508 words; 3/9 diagnostic areas (event logs, drivers, updates) |
| 17 | stablelm2:1.6b-zephyr-q3_K_L | 68 | correct | 387 words; 3/9 diagnostic areas (event logs, system files, general tools) |
| 18 | stablelm2:1.6b-zephyr-q3_K_M | 68 | correct | 263 words; 3/9 diagnostic areas (event logs, drivers, updates) |
| 19 | deepseek-coder:1.3b-instruct-q4_1 | 62 | correct | 290 words; 2/9 diagnostic areas (event logs, general tools) |
| 20 | deepseek-coder:1.3b-instruct-q4_K_M | 62 | correct | 325 words; 2/9 diagnostic areas (drivers, safe mode) |
| 21 | granite3-moe:1b-instruct-q5_0 | 62 | correct | 151 words; 2/9 diagnostic areas (event logs, general tools) |
| 22 | qwen2:1.5b | 62 | correct | 306 words; 2/9 diagnostic areas (event logs, power/hardware) |
| 23 | smollm2:1.7b-instruct-q3_K_M | 62 | correct | 387 words; 2/9 diagnostic areas (event logs, drivers) |
| 24 | smollm:1.7b-instruct-v0.2-q3_K_L | 62 | correct | 611 words; 2/9 diagnostic areas (event logs, system files) |
| 25 | tinydolphin:1.1b-v2.8-q6_K | 62 | correct | 143 words; 2/9 diagnostic areas (event logs, general tools) |
| 26 | yi-coder:1.5b | 62 | correct | 232 words; 2/9 diagnostic areas (drivers, general tools) |
| 27 | yi-coder:1.5b-chat-q4_0 | 62 | correct | 197 words; 2/9 diagnostic areas (drivers, system files) |
| 28 | yi-coder:1.5b-chat-q4_K_S | 62 | correct | 197 words; 2/9 diagnostic areas (event logs, system files) |
| 29 | internlm2:1.8b-chat-v2.5-q3_K_S | 56 | incorrect | 135 words; 1/9 diagnostic areas (drivers) |
| 30 | qwen2.5-coder:1.5b-base-q3_K_L | 56 | incorrect | 147 words; 1/9 diagnostic areas (system files) |
| 31 | smollm2:1.7b-instruct-q3_K_L | 56 | incorrect | 331 words; 1/9 diagnostic areas (drivers) |
| 32 | tinyllama:1.1b-chat-v1-q6_K | 56 | incorrect | 228 words; 1/9 diagnostic areas (event logs) |
| 33 | qwen2-math:1.5b-instruct-q3_K_L | 50 | incorrect | 274 words; 0/9 diagnostic areas () |
| 34 | qwen2-math:1.5b-instruct-q4_0 | 50 | incorrect | 437 words; 0/9 diagnostic areas () |
| 35 | qwen2-math:1.5b | 30 | incorrect | 90 words; 0/9 diagnostic areas (); no step structure |
| 36 | llama-guard3:1b-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 37 | llama-guard3:1b-q4_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 38 | qwen2-math:1.5b-instruct | 0 | incorrect | off topic: not about diagnosing reboots |
| 39 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 40 | qwen2:1.5b-instruct | 0 | incorrect | off topic: not about diagnosing reboots |
| 41 | qwen2:1.5b-instruct-q3_K_L | 0 | incorrect | degenerate: extreme word repetition |
| 42 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | degenerate: extreme word repetition |
| 43 | qwen:1.8b-chat-v1.5-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 44 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 45 | reader-lm:1.5b | 0 | incorrect | degenerate: echoes the prompt |
| 46 | reader-lm:1.5b-q4_0 | 0 | incorrect | degenerate: echoes the prompt |
| 47 | reader-lm:latest | 0 | incorrect | degenerate: echoes the prompt |
| 48 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | degenerate: extreme word repetition |
| 49 | yi-coder:1.5b-chat | 0 | incorrect | degenerate: template tokens or code fragments |

## Ungradable

- reader-lm:1.5b-q3_K_L - empty response or no output (status=error)
