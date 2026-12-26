# Evaluation report - ai-results/365/results/ollama-run-20261220-144437316-c086-outputs

Generated 2026-12-26T12:27:14 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261220-144437316-c086-outputs`
- Prompt: make a plan to find the cause of a reboot on windows 11
- Graded: 89, ungradable: 3
- Average score: 51.6
- Verdicts: correct 53, incorrect 36

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | stablelm2:1.6b-chat-q3_K_L | 98 | correct | 543 words; 8/9 diagnostic areas (event logs, crash record, memory, drivers...) |
| 2 | stablelm2:latest | 98 | correct | 382 words; 8/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 3 | deepseek-coder:1.3b-instruct-q5_K_S | 86 | correct | 337 words; 6/9 diagnostic areas (event logs, system files, power/hardware, updates...) |
| 4 | granite3.1-moe:1b-instruct-q5_K_S | 86 | correct | 452 words; 6/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 5 | llama3.2:1b-instruct-q5_K_M | 86 | correct | 591 words; 6/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 6 | qwen2.5-coder:1.5b-base | 86 | correct | 642 words; 6/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 7 | qwen2.5-coder:1.5b-base-q3_K_L | 86 | correct | 448 words; 6/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 8 | qwen2.5-coder:1.5b-base-q4_K_M | 86 | correct | 567 words; 6/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 9 | qwen2.5:1.5b-instruct-q4_K_M | 86 | correct | 936 words; 6/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 10 | stablelm2:1.6b-chat-q3_K_M | 86 | correct | 564 words; 6/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 11 | stablelm2:1.6b-chat-q4_K_S | 86 | correct | 573 words; 6/9 diagnostic areas (crash record, memory, drivers, system files...) |
| 12 | llama3.2:1b-instruct-q5_1 | 80 | correct | 648 words; 5/9 diagnostic areas (event logs, drivers, system files, safe mode...) |
| 13 | llama3.2:1b-instruct-q5_K_S | 80 | correct | 515 words; 5/9 diagnostic areas (event logs, drivers, system files, safe mode...) |
| 14 | qwen2.5-coder:1.5b-instruct-q4_K_M | 80 | correct | 480 words; 5/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 15 | qwen2.5:1.5b-instruct-q3_K_L | 80 | correct | 808 words; 5/9 diagnostic areas (event logs, drivers, updates, safe mode...) |
| 16 | qwen2.5:1.5b-instruct-q4_0 | 80 | correct | 483 words; 5/9 diagnostic areas (event logs, drivers, system files, safe mode...) |
| 17 | smollm2:1.7b-instruct-q4_0 | 80 | correct | 330 words; 5/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 18 | stablelm2:1.6b-zephyr-q4_K_S | 80 | correct | 343 words; 5/9 diagnostic areas (event logs, memory, system files, updates...) |
| 19 | granite3-moe:1b-instruct-q5_K_M | 74 | correct | 233 words; 4/9 diagnostic areas (event logs, drivers, safe mode, general tools) |
| 20 | granite3-moe:1b-instruct-q5_K_S | 74 | correct | 231 words; 4/9 diagnostic areas (event logs, drivers, power/hardware, safe mode) |
| 21 | llama3.2:1b-instruct-q5_0 | 74 | correct | 491 words; 4/9 diagnostic areas (system files, power/hardware, updates, safe mode) |
| 22 | qwen2.5-coder:1.5b-instruct | 74 | correct | 354 words; 4/9 diagnostic areas (event logs, drivers, system files, updates) |
| 23 | qwen2.5-coder:1.5b-instruct-q4_K_S | 74 | correct | 538 words; 4/9 diagnostic areas (event logs, drivers, updates, general tools) |
| 24 | qwen2:1.5b | 74 | correct | 401 words; 4/9 diagnostic areas (event logs, power/hardware, safe mode, general tools) |
| 25 | stablelm2:1.6b-chat | 74 | correct | 543 words; 4/9 diagnostic areas (event logs, drivers, system files, general tools) |
| 26 | stablelm2:1.6b-chat-q4_0 | 74 | correct | 679 words; 4/9 diagnostic areas (event logs, updates, safe mode, general tools) |
| 27 | stablelm2:1.6b-zephyr-q4_0 | 74 | correct | 298 words; 4/9 diagnostic areas (event logs, drivers, system files, updates) |
| 28 | granite3.1-moe:1b-instruct-q5_0 | 68 | correct | 413 words; 3/9 diagnostic areas (event logs, drivers, safe mode) |
| 29 | qwen2.5-coder:1.5b-base-q4_0 | 68 | correct | 290 words; 3/9 diagnostic areas (drivers, updates, general tools) |
| 30 | qwen2.5-coder:1.5b-instruct-q3_K_L | 68 | correct | 284 words; 3/9 diagnostic areas (event logs, system files, updates) |
| 31 | qwen2:1.5b-instruct-q4_0 | 68 | correct | 540 words; 3/9 diagnostic areas (system files, power/hardware, general tools) |
| 32 | qwen2:1.5b-instruct-q4_K_M | 68 | correct | 344 words; 3/9 diagnostic areas (event logs, updates, general tools) |
| 33 | smollm2:1.7b-instruct-q3_K_M | 68 | correct | 354 words; 3/9 diagnostic areas (event logs, power/hardware, updates) |
| 34 | stablelm2:1.6b-zephyr-q3_K_L | 68 | correct | 257 words; 3/9 diagnostic areas (event logs, updates, general tools) |
| 35 | stablelm2:chat | 68 | correct | 519 words; 3/9 diagnostic areas (drivers, power/hardware, general tools) |
| 36 | stablelm2:zephyr | 68 | correct | 388 words; 3/9 diagnostic areas (event logs, updates, general tools) |
| 37 | deepseek-coder:1.3b-instruct-q5_0 | 62 | correct | 300 words; 2/9 diagnostic areas (event logs, power/hardware) |
| 38 | granite3-moe:1b-instruct-q5_0 | 62 | correct | 251 words; 2/9 diagnostic areas (drivers, power/hardware) |
| 39 | qwen2.5-coder:0.5b-base-fp16 | 62 | correct | 492 words; 2/9 diagnostic areas (event logs, power/hardware) |
| 40 | qwen2.5-coder:1.5b-base-q4_K_S | 62 | correct | 283 words; 2/9 diagnostic areas (system files, safe mode) |
| 41 | qwen2.5-coder:1.5b-instruct-q4_0 | 62 | correct | 110 words; 2/9 diagnostic areas (event logs, power/hardware) |
| 42 | qwen2:1.5b-instruct-q3_K_L | 62 | correct | 383 words; 2/9 diagnostic areas (drivers, power/hardware) |
| 43 | qwen:1.8b-chat-v1.5-q3_K_S | 62 | correct | 233 words; 2/9 diagnostic areas (event logs, general tools) |
| 44 | reader-lm:1.5b-q3_K_L | 62 | correct | 287 words; 2/9 diagnostic areas (drivers, general tools) |
| 45 | smollm2:1.7b-instruct-q3_K_L | 62 | correct | 479 words; 2/9 diagnostic areas (power/hardware, general tools) |
| 46 | smollm:latest | 62 | correct | 540 words; 2/9 diagnostic areas (updates, general tools) |
| 47 | stablelm2:1.6b | 62 | correct | 567 words; 2/9 diagnostic areas (drivers, general tools) |
| 48 | stablelm2:1.6b-zephyr | 62 | correct | 330 words; 2/9 diagnostic areas (event logs, power/hardware) |
| 49 | tinydolphin:1.1b-v2.8-q6_K | 62 | correct | 140 words; 2/9 diagnostic areas (event logs, updates) |
| 50 | tinyllama:1.1b-chat-v1-q6_K | 62 | correct | 314 words; 2/9 diagnostic areas (event logs, drivers) |
| 51 | yi-coder:1.5b-chat | 62 | correct | 236 words; 2/9 diagnostic areas (event logs, updates) |
| 52 | yi-coder:1.5b-chat-q4_1 | 62 | correct | 235 words; 2/9 diagnostic areas (event logs, general tools) |
| 53 | yi-coder:1.5b-chat-q4_K_S | 62 | correct | 240 words; 2/9 diagnostic areas (event logs, general tools) |
| 54 | deepseek-coder:1.3b-instruct-q4_1 | 56 | incorrect | 298 words; 1/9 diagnostic areas (general tools) |
| 55 | deepseek-coder:1.3b-instruct-q4_K_M | 56 | incorrect | 276 words; 1/9 diagnostic areas (event logs) |
| 56 | internlm2:1.8b-chat-v2.5-q3_K_M | 56 | incorrect | 172 words; 1/9 diagnostic areas (drivers) |
| 57 | qwen2-math:1.5b-instruct-q3_K_L | 56 | incorrect | 358 words; 1/9 diagnostic areas (drivers) |
| 58 | qwen:1.8b-chat-q3_K_S | 56 | incorrect | 275 words; 1/9 diagnostic areas (event logs) |
| 59 | tinyllama:1.1b-chat-v0.6-q6_K | 56 | incorrect | 199 words; 1/9 diagnostic areas (event logs) |
| 60 | yi-coder:1.5b-chat-q4_0 | 56 | incorrect | 278 words; 1/9 diagnostic areas (event logs) |
| 61 | yi-coder:1.5b-chat-q4_K_M | 56 | incorrect | 226 words; 1/9 diagnostic areas (updates) |
| 62 | qwen2-math:1.5b-instruct | 50 | incorrect | 204 words; 0/9 diagnostic areas () |
| 63 | qwen2-math:1.5b-instruct-q4_K_M | 50 | incorrect | 273 words; 0/9 diagnostic areas () |
| 64 | qwen:1.8b-text-v1.5-q2_K | 50 | incorrect | 152 words; 0/9 diagnostic areas () |
| 65 | stablelm2:1.6b-zephyr-q3_K_M | 50 | incorrect | 271 words; 0/9 diagnostic areas () |
| 66 | yi-coder:1.5b | 50 | incorrect | 184 words; 0/9 diagnostic areas () |
| 67 | qwen:1.8b-text-v1.5-q3_K_S | 36 | incorrect | 88 words; 1/9 diagnostic areas (power/hardware); no step structure |
| 68 | granite3.1-moe:1b-instruct-q5_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 69 | llama-guard3:1b-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 70 | llama-guard3:1b-q4_K_M | 0 | incorrect | off topic: not about diagnosing reboots |
| 71 | llama-guard3:1b-q4_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 72 | qwen2-math:1.5b | 0 | incorrect | off topic: not about diagnosing reboots |
| 73 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 74 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 75 | qwen2.5-coder:0.5b-instruct-fp16 | 0 | incorrect | off topic: not about diagnosing reboots |
| 76 | qwen2.5:1.5b | 0 | incorrect | degenerate: extreme word repetition |
| 77 | qwen2.5:1.5b-instruct | 0 | incorrect | degenerate: extreme word repetition |
| 78 | qwen2.5:1.5b-instruct-q4_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 79 | qwen2:1.5b-instruct | 0 | incorrect | degenerate: extreme word repetition |
| 80 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 81 | qwen:1.8b-chat-v1.5-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 82 | reader-lm:1.5b | 0 | incorrect | degenerate: echoes the prompt |
| 83 | reader-lm:1.5b-q4_0 | 0 | incorrect | degenerate: echoes the prompt |
| 84 | reader-lm:1.5b-q4_K_S | 0 | incorrect | degenerate: echoes the prompt |
| 85 | reader-lm:latest | 0 | incorrect | degenerate: echoes the prompt |
| 86 | smollm:1.7b | 0 | incorrect | degenerate: extreme word repetition |
| 87 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | degenerate: extreme word repetition |
| 88 | smollm:1.7b-instruct-v0.2-q3_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 89 | smollm:1.7b-instruct-v0.2-q4_0 | 0 | incorrect | degenerate: extreme word repetition |

## Ungradable

- reader-lm:1.5b-q4_K_M - empty response or no output (status=error)
- internlm2:1.8b-chat-v2.5-q3_K_S - empty response or no output (status=error)
- granite3.1-moe:1b-instruct-q4_1 - empty response or no output (status=error)
