# Evaluation report - ai-results/365/results/ollama-run-20261221-173206543-dd36-outputs

Generated 2026-12-26T12:27:17 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261221-173206543-dd36-outputs`
- Prompt: make a plan to find the cause of a reboot on windows 11
- Graded: 79, ungradable: 6
- Average score: 56.7
- Verdicts: correct 51, incorrect 28

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5:1.5b-instruct-q3_K_L | 92 | correct | 476 words; 7/9 diagnostic areas (event logs, crash record, drivers, system files...) |
| 2 | llama3.2:1b-instruct-q5_K_S | 86 | correct | 564 words; 6/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 3 | qwen2.5-coder:1.5b-base-q3_K_L | 86 | correct | 780 words; 6/9 diagnostic areas (event logs, drivers, power/hardware, updates...) |
| 4 | qwen2.5-coder:1.5b-instruct | 86 | correct | 536 words; 6/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 5 | qwen2.5-coder:1.5b-instruct-q4_0 | 86 | correct | 646 words; 6/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 6 | qwen2.5:1.5b-instruct-q4_K_S | 86 | correct | 829 words; 6/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 7 | smollm:latest | 86 | correct | 622 words; 6/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 8 | stablelm2:1.6b | 86 | correct | 466 words; 6/9 diagnostic areas (event logs, memory, system files, power/hardware...) |
| 9 | granite3.1-moe:1b-instruct-q5_0 | 80 | correct | 667 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 10 | llama3.2:1b-instruct-q5_0 | 80 | correct | 597 words; 5/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 11 | qwen2.5-coder:0.5b-instruct-fp16 | 80 | correct | 287 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 12 | qwen2.5-coder:1.5b-instruct-q4_K_M | 80 | correct | 481 words; 5/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 13 | stablelm2:1.6b-chat-q4_K_S | 80 | correct | 696 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 14 | stablelm2:chat | 80 | correct | 511 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 15 | deepseek-coder:1.3b-instruct-q5_0 | 74 | correct | 274 words; 4/9 diagnostic areas (drivers, system files, updates, general tools) |
| 16 | granite3-moe:1b-instruct-q5_K_M | 74 | correct | 241 words; 4/9 diagnostic areas (event logs, drivers, safe mode, general tools) |
| 17 | llama3.2:1b-instruct-q5_1 | 74 | correct | 466 words; 4/9 diagnostic areas (event logs, drivers, system files, general tools) |
| 18 | qwen2.5-coder:1.5b-base-q4_K_M | 74 | correct | 269 words; 4/9 diagnostic areas (drivers, updates, safe mode, general tools) |
| 19 | qwen2.5:1.5b-instruct | 74 | correct | 592 words; 4/9 diagnostic areas (event logs, drivers, system files, power/hardware) |
| 20 | qwen2.5:1.5b-instruct-q4_0 | 74 | correct | 584 words; 4/9 diagnostic areas (event logs, drivers, system files, general tools) |
| 21 | smollm2:1.7b-instruct-q4_0 | 74 | correct | 388 words; 4/9 diagnostic areas (drivers, updates, safe mode, general tools) |
| 22 | smollm:1.7b-instruct-v0.2-q3_K_L | 74 | correct | 500 words; 4/9 diagnostic areas (event logs, drivers, updates, general tools) |
| 23 | stablelm2:1.6b-chat-q4_0 | 74 | correct | 489 words; 4/9 diagnostic areas (memory, system files, updates, general tools) |
| 24 | stablelm2:1.6b-zephyr | 74 | correct | 363 words; 4/9 diagnostic areas (event logs, power/hardware, updates, general tools) |
| 25 | stablelm2:1.6b-zephyr-q4_0 | 74 | correct | 326 words; 4/9 diagnostic areas (event logs, power/hardware, updates, general tools) |
| 26 | stablelm2:1.6b-zephyr-q4_K_S | 74 | correct | 315 words; 4/9 diagnostic areas (event logs, memory, power/hardware, general tools) |
| 27 | yi-coder:1.5b-chat-q4_K_M | 74 | correct | 239 words; 4/9 diagnostic areas (event logs, memory, power/hardware, updates) |
| 28 | granite3-moe:1b-instruct-q5_0 | 68 | correct | 238 words; 3/9 diagnostic areas (event logs, drivers, power/hardware) |
| 29 | internlm2:1.8b-chat-v2.5-q3_K_M | 68 | correct | 276 words; 3/9 diagnostic areas (drivers, power/hardware, updates) |
| 30 | llama3.2:1b-instruct-q5_K_M | 68 | correct | 514 words; 3/9 diagnostic areas (event logs, system files, general tools) |
| 31 | qwen2.5-coder:1.5b-base | 68 | correct | 258 words; 3/9 diagnostic areas (event logs, drivers, general tools) |
| 32 | qwen2.5-coder:1.5b-instruct-q3_K_L | 68 | correct | 307 words; 3/9 diagnostic areas (event logs, drivers, updates) |
| 33 | qwen2.5-coder:1.5b-instruct-q4_K_S | 68 | correct | 286 words; 3/9 diagnostic areas (event logs, drivers, general tools) |
| 34 | qwen2:1.5b-instruct | 68 | correct | 377 words; 3/9 diagnostic areas (event logs, drivers, power/hardware) |
| 35 | qwen2:1.5b-instruct-q3_K_L | 68 | correct | 350 words; 3/9 diagnostic areas (power/hardware, updates, general tools) |
| 36 | qwen2:1.5b-instruct-q4_K_M | 68 | correct | 173 words; 3/9 diagnostic areas (event logs, drivers, updates) |
| 37 | stablelm2:1.6b-chat-q3_K_L | 68 | correct | 528 words; 3/9 diagnostic areas (event logs, drivers, general tools) |
| 38 | stablelm2:latest | 68 | correct | 326 words; 3/9 diagnostic areas (system files, power/hardware, general tools) |
| 39 | tinyllama:1.1b-chat-v1-q6_K | 68 | correct | 309 words; 3/9 diagnostic areas (drivers, power/hardware, general tools) |
| 40 | deepseek-coder:1.3b-instruct-q4_K_M | 62 | correct | 271 words; 2/9 diagnostic areas (event logs, safe mode) |
| 41 | granite3-moe:1b-instruct-q5_K_S | 62 | correct | 213 words; 2/9 diagnostic areas (drivers, updates) |
| 42 | granite3.1-moe:1b-instruct-q5_K_S | 62 | correct | 401 words; 2/9 diagnostic areas (event logs, general tools) |
| 43 | qwen2.5-coder:0.5b-base-fp16 | 62 | correct | 309 words; 2/9 diagnostic areas (event logs, general tools) |
| 44 | qwen2:1.5b-instruct-q4_K_S | 62 | correct | 255 words; 2/9 diagnostic areas (drivers, power/hardware) |
| 45 | qwen:1.8b-chat-q3_K_S | 62 | correct | 286 words; 2/9 diagnostic areas (event logs, drivers) |
| 46 | reader-lm:latest | 62 | correct | 571 words; 2/9 diagnostic areas (drivers, system files) |
| 47 | smollm2:1.7b-instruct-q3_K_L | 62 | correct | 275 words; 2/9 diagnostic areas (drivers, power/hardware) |
| 48 | stablelm2:1.6b-chat | 62 | correct | 321 words; 2/9 diagnostic areas (power/hardware, updates) |
| 49 | stablelm2:1.6b-zephyr-q3_K_L | 62 | correct | 255 words; 2/9 diagnostic areas (event logs, power/hardware) |
| 50 | stablelm2:zephyr | 62 | correct | 313 words; 2/9 diagnostic areas (event logs, updates) |
| 51 | yi-coder:1.5b-chat-q4_1 | 62 | correct | 211 words; 2/9 diagnostic areas (event logs, general tools) |
| 52 | deepseek-coder:1.3b-instruct-q5_K_S | 56 | incorrect | 272 words; 1/9 diagnostic areas (event logs) |
| 53 | qwen2-math:1.5b-instruct-q4_K_S | 56 | incorrect | 356 words; 1/9 diagnostic areas (general tools) |
| 54 | qwen2.5-coder:1.5b-base-q4_0 | 56 | incorrect | 451 words; 1/9 diagnostic areas (event logs) |
| 55 | qwen2.5-coder:1.5b-base-q4_K_S | 56 | incorrect | 173 words; 1/9 diagnostic areas (event logs) |
| 56 | qwen2:1.5b | 56 | incorrect | 280 words; 1/9 diagnostic areas (power/hardware) |
| 57 | qwen:1.8b-text-v1.5-q3_K_S | 56 | incorrect | 190 words; 1/9 diagnostic areas (event logs) |
| 58 | tinyllama:1.1b-chat-v0.6-q6_K | 56 | incorrect | 411 words; 1/9 diagnostic areas (drivers) |
| 59 | yi-coder:1.5b | 56 | incorrect | 131 words; 1/9 diagnostic areas (event logs) |
| 60 | yi-coder:1.5b-chat | 56 | incorrect | 178 words; 1/9 diagnostic areas (drivers) |
| 61 | yi-coder:1.5b-chat-q4_0 | 56 | incorrect | 179 words; 1/9 diagnostic areas (event logs) |
| 62 | yi-coder:1.5b-chat-q4_K_S | 56 | incorrect | 234 words; 1/9 diagnostic areas (updates) |
| 63 | qwen2-math:1.5b | 50 | incorrect | 247 words; 0/9 diagnostic areas () |
| 64 | qwen2-math:1.5b-instruct-q3_K_L | 50 | incorrect | 212 words; 0/9 diagnostic areas () |
| 65 | tinydolphin:1.1b-v2.8-q6_K | 36 | incorrect | 92 words; 1/9 diagnostic areas (event logs); no step structure |
| 66 | qwen2-math:1.5b-instruct-q4_K_M | 30 | incorrect | 49 words; 0/9 diagnostic areas (); no step structure |
| 67 | granite3.1-moe:1b-instruct-q5_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 68 | llama-guard3:1b-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 69 | llama-guard3:1b-q4_K_M | 0 | incorrect | off topic: not about diagnosing reboots |
| 70 | llama-guard3:1b-q4_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 71 | qwen2-math:1.5b-instruct | 0 | incorrect | off topic: not about diagnosing reboots |
| 72 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 73 | qwen2.5:1.5b-instruct-q4_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 74 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | degenerate: extreme word repetition |
| 75 | qwen:1.8b-chat-v1.5-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 76 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 77 | reader-lm:1.5b-q4_0 | 0 | incorrect | degenerate: extreme word repetition |
| 78 | smollm:1.7b | 0 | incorrect | degenerate: extreme word repetition |
| 79 | smollm:1.7b-instruct-v0.2-q4_0 | 0 | incorrect | degenerate: extreme word repetition |

## Ungradable

- reader-lm:1.5b-q4_K_M - empty response or no output (status=error)
- qwen2.5:1.5b - empty response or no output (status=error)
- reader-lm:1.5b-q4_K_S - empty response or no output (status=error)
- reader-lm:1.5b - empty response or no output (status=error)
- internlm2:1.8b-chat-v2.5-q3_K_S - empty response or no output (status=error)
- reader-lm:1.5b-q3_K_L - empty response or no output (status=error)
