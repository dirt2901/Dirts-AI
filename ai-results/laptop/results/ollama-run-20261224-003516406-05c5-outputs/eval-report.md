# Evaluation report - ai-results/laptop/results/ollama-run-20261224-003516406-05c5-outputs

Generated 2026-12-26T12:27:34 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261224-003516406-05c5-outputs`
- Prompt: make a plan to find the cause of a reboot on windows 11
- Graded: 56, ungradable: 3
- Average score: 54.4
- Verdicts: correct 36, incorrect 20

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_K_S | 92 | correct | 593 words; 7/9 diagnostic areas (event logs, memory, drivers, power/hardware...) |
| 2 | granite3-moe:1b-instruct-q5_K_M | 86 | correct | 340 words; 6/9 diagnostic areas (event logs, drivers, power/hardware, updates...) |
| 3 | llama3.2:1b-instruct-q5_1 | 86 | correct | 708 words; 6/9 diagnostic areas (event logs, crash record, drivers, system files...) |
| 4 | granite3.1-moe:1b-instruct-q5_K_M | 80 | correct | 497 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 5 | llama3.2:1b-instruct-q5_K_S | 80 | correct | 533 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 6 | qwen2.5-coder:1.5b-base | 80 | correct | 595 words; 5/9 diagnostic areas (event logs, drivers, updates, safe mode...) |
| 7 | qwen2.5:1.5b-instruct-q4_0 | 80 | correct | 565 words; 5/9 diagnostic areas (event logs, system files, updates, safe mode...) |
| 8 | qwen2.5:1.5b-instruct-q4_K_S | 80 | correct | 638 words; 5/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 9 | stablelm2:1.6b | 80 | correct | 480 words; 5/9 diagnostic areas (event logs, memory, system files, safe mode...) |
| 10 | stablelm2:1.6b-chat-q3_K_L | 80 | correct | 410 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 11 | stablelm2:latest | 80 | correct | 421 words; 5/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 12 | tinyllama:1.1b-chat-v1-q6_K | 80 | correct | 456 words; 5/9 diagnostic areas (event logs, drivers, power/hardware, updates...) |
| 13 | granite3-moe:1b-instruct-q5_K_S | 74 | correct | 175 words; 4/9 diagnostic areas (event logs, updates, safe mode, general tools) |
| 14 | llama3.2:1b-instruct-q5_0 | 74 | correct | 508 words; 4/9 diagnostic areas (event logs, drivers, system files, safe mode) |
| 15 | qwen2.5-coder:1.5b-base-q4_K_M | 74 | correct | 435 words; 4/9 diagnostic areas (event logs, drivers, system files, updates) |
| 16 | qwen2.5-coder:1.5b-instruct-q4_0 | 74 | correct | 453 words; 4/9 diagnostic areas (event logs, drivers, system files, updates) |
| 17 | qwen2.5-coder:1.5b-instruct-q4_K_S | 74 | correct | 217 words; 4/9 diagnostic areas (event logs, drivers, system files, updates) |
| 18 | qwen2:1.5b-instruct | 74 | correct | 501 words; 4/9 diagnostic areas (event logs, drivers, power/hardware, general tools) |
| 19 | qwen2:1.5b-instruct-q4_0 | 74 | correct | 256 words; 4/9 diagnostic areas (event logs, drivers, power/hardware, updates) |
| 20 | deepseek-coder:1.3b-instruct-q5_K_S | 68 | correct | 343 words; 3/9 diagnostic areas (event logs, drivers, general tools) |
| 21 | qwen:1.8b-chat-q3_K_S | 68 | correct | 317 words; 3/9 diagnostic areas (event logs, power/hardware, general tools) |
| 22 | smollm2:1.7b-instruct-q3_K_L | 68 | correct | 469 words; 3/9 diagnostic areas (event logs, updates, safe mode) |
| 23 | stablelm2:1.6b-zephyr-q4_0 | 68 | correct | 325 words; 3/9 diagnostic areas (event logs, drivers, updates) |
| 24 | stablelm2:chat | 68 | correct | 525 words; 3/9 diagnostic areas (event logs, system files, general tools) |
| 25 | stablelm2:zephyr | 68 | correct | 258 words; 3/9 diagnostic areas (event logs, system files, general tools) |
| 26 | tinyllama:1.1b-chat-v0.6-q6_K | 68 | correct | 445 words; 3/9 diagnostic areas (event logs, power/hardware, general tools) |
| 27 | yi-coder:1.5b-chat-q4_1 | 68 | correct | 248 words; 3/9 diagnostic areas (event logs, updates, general tools) |
| 28 | yi-coder:1.5b-chat-q4_K_S | 68 | correct | 364 words; 3/9 diagnostic areas (event logs, memory, updates) |
| 29 | granite3-moe:1b-instruct-q5_0 | 62 | correct | 355 words; 2/9 diagnostic areas (drivers, general tools) |
| 30 | internlm2:1.8b-chat-v2.5-q3_K_S | 62 | correct | 123 words; 2/9 diagnostic areas (drivers, general tools) |
| 31 | qwen:1.8b-chat-v1.5-q3_K_S | 62 | correct | 416 words; 2/9 diagnostic areas (drivers, general tools) |
| 32 | stablelm2:1.6b-chat | 62 | correct | 531 words; 2/9 diagnostic areas (event logs, general tools) |
| 33 | stablelm2:1.6b-chat-q4_0 | 62 | correct | 545 words; 2/9 diagnostic areas (event logs, general tools) |
| 34 | stablelm2:1.6b-zephyr | 62 | correct | 268 words; 2/9 diagnostic areas (event logs, general tools) |
| 35 | stablelm2:1.6b-zephyr-q3_K_L | 62 | correct | 268 words; 2/9 diagnostic areas (event logs, memory) |
| 36 | tinydolphin:1.1b-v2.8-q6_K | 62 | correct | 178 words; 2/9 diagnostic areas (event logs, system files) |
| 37 | deepseek-coder:1.3b-instruct-q5_0 | 56 | incorrect | 296 words; 1/9 diagnostic areas (event logs) |
| 38 | internlm2:1.8b-chat-v2.5-q3_K_M | 56 | incorrect | 194 words; 1/9 diagnostic areas (event logs) |
| 39 | qwen2-math:1.5b | 56 | incorrect | 328 words; 1/9 diagnostic areas (event logs) |
| 40 | llama3.2:1b-instruct-q5_K_M | 54 | incorrect | 480 words; 4/9 diagnostic areas (event logs, system files, updates, general tools); no step structure |
| 41 | qwen2.5-coder:1.5b-base-q4_K_S | 54 | incorrect | 576 words; 4/9 diagnostic areas (drivers, system files, power/hardware, general tools); no step structure |
| 42 | qwen2-math:1.5b-instruct-q4_K_M | 50 | incorrect | 290 words; 0/9 diagnostic areas () |
| 43 | yi-coder:1.5b-chat-q4_K_M | 50 | incorrect | 214 words; 0/9 diagnostic areas () |
| 44 | qwen2:1.5b-instruct-q4_K_S | 30 | incorrect | 206 words; 0/9 diagnostic areas (); no step structure |
| 45 | reader-lm:1.5b-q4_0 | 30 | incorrect | 135 words; 0/9 diagnostic areas (); no step structure |
| 46 | granite3.1-moe:1b-instruct-q5_0 | 0 | incorrect | degenerate: extreme word repetition |
| 47 | llama-guard3:1b-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 48 | llama-guard3:1b-q4_K_M | 0 | incorrect | off topic: not about diagnosing reboots |
| 49 | llama-guard3:1b-q4_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 50 | qwen2-math:1.5b-instruct | 0 | incorrect | off topic: not about diagnosing reboots |
| 51 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 52 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 53 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 54 | reader-lm:1.5b-q4_K_S | 0 | incorrect | degenerate: echoes the prompt |
| 55 | reader-lm:latest | 0 | incorrect | degenerate: extreme word repetition |
| 56 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | degenerate: extreme word repetition |

## Ungradable

- reader-lm:1.5b - empty response or no output (status=error)
- qwen2:1.5b - empty response or no output (status=error)
- qwen2.5-coder:1.5b-base-q4_0 - empty response or no output (status=error)
