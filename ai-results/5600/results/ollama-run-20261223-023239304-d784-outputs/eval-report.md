# Evaluation report - ai-results/5600/results/ollama-run-20261223-023239304-d784-outputs

Generated 2026-12-26T12:27:25 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261223-023239304-d784-outputs`
- Prompt: make a plan to find the cause of a reboot on windows 11
- Graded: 120, ungradable: 2
- Average score: 55.2
- Verdicts: correct 75, incorrect 45

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_1 | 92 | correct | 453 words; 7/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 2 | llama3.2:1b-instruct-q6_K | 92 | correct | 640 words; 7/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 3 | gemma3:1b-it-q8_0 | 86 | correct | 791 words; 6/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 4 | granite3.1-moe:1b-instruct-q5_K_M | 86 | correct | 704 words; 6/9 diagnostic areas (event logs, drivers, power/hardware, updates...) |
| 5 | llama3.2:1b-instruct-q5_1 | 86 | correct | 529 words; 6/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 6 | llama3.2:1b-instruct-q5_K_M | 86 | correct | 493 words; 6/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 7 | llama3.2:1b-instruct-q5_K_S | 86 | correct | 632 words; 6/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 8 | qwen2.5-coder:1.5b-base-q4_0 | 86 | correct | 408 words; 6/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 9 | qwen2.5:0.5b-instruct-fp16 | 86 | correct | 538 words; 6/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 10 | stablelm2:1.6b-chat-q3_K_L | 86 | correct | 386 words; 6/9 diagnostic areas (event logs, crash record, memory, drivers...) |
| 11 | gemma3:1b-it-qat | 80 | correct | 823 words; 5/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 12 | granite3.1-moe:1b-instruct-q5_0 | 80 | correct | 406 words; 5/9 diagnostic areas (drivers, power/hardware, updates, safe mode...) |
| 13 | qwen2.5-coder:1.5b-instruct | 80 | correct | 650 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 14 | qwen2.5-coder:1.5b-instruct-q4_0 | 80 | correct | 533 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 15 | qwen2.5-coder:1.5b-instruct-q4_K_M | 80 | correct | 370 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 16 | qwen2.5:1.5b | 80 | correct | 528 words; 5/9 diagnostic areas (crash record, drivers, system files, updates...) |
| 17 | qwen2.5:1.5b-instruct-q3_K_L | 80 | correct | 483 words; 5/9 diagnostic areas (event logs, drivers, power/hardware, updates...) |
| 18 | qwen2.5:1.5b-instruct-q4_0 | 80 | correct | 711 words; 5/9 diagnostic areas (event logs, system files, updates, safe mode...) |
| 19 | sailor2:1b | 80 | correct | 716 words; 5/9 diagnostic areas (drivers, system files, power/hardware, updates...) |
| 20 | stablelm2:1.6b-zephyr-q4_0 | 80 | correct | 386 words; 5/9 diagnostic areas (event logs, memory, drivers, updates...) |
| 21 | stablelm2:1.6b-zephyr-q4_K_S | 80 | correct | 382 words; 5/9 diagnostic areas (crash record, memory, drivers, system files...) |
| 22 | deepseek-coder:1.3b-instruct-q5_0 | 74 | correct | 335 words; 4/9 diagnostic areas (event logs, system files, power/hardware, general tools) |
| 23 | deepseek-coder:1.3b-instruct-q5_1 | 74 | correct | 311 words; 4/9 diagnostic areas (event logs, drivers, safe mode, general tools) |
| 24 | granite3-moe:1b-instruct-q5_0 | 74 | correct | 182 words; 4/9 diagnostic areas (event logs, drivers, system files, power/hardware) |
| 25 | granite3-moe:1b-instruct-q5_K_S | 74 | correct | 240 words; 4/9 diagnostic areas (event logs, drivers, safe mode, general tools) |
| 26 | granite3.1-dense:2b-instruct-q2_K | 74 | correct | 451 words; 4/9 diagnostic areas (event logs, drivers, power/hardware, updates) |
| 27 | granite3.1-moe:1b-instruct-q5_K_S | 74 | correct | 364 words; 4/9 diagnostic areas (event logs, drivers, system files, updates) |
| 28 | qwen2.5-coder:0.5b-instruct-fp16 | 74 | correct | 342 words; 4/9 diagnostic areas (event logs, drivers, system files, updates) |
| 29 | qwen2.5-coder:1.5b-instruct-q4_1 | 74 | correct | 371 words; 4/9 diagnostic areas (event logs, drivers, system files, general tools) |
| 30 | qwen2.5:1.5b-instruct | 74 | correct | 493 words; 4/9 diagnostic areas (memory, system files, updates, safe mode) |
| 31 | qwen2.5:1.5b-instruct-q4_K_M | 74 | correct | 634 words; 4/9 diagnostic areas (drivers, system files, updates, safe mode) |
| 32 | qwen2.5:1.5b-instruct-q4_K_S | 74 | correct | 452 words; 4/9 diagnostic areas (drivers, system files, power/hardware, general tools) |
| 33 | qwen2:1.5b-instruct-q4_1 | 74 | correct | 477 words; 4/9 diagnostic areas (drivers, power/hardware, updates, general tools) |
| 34 | qwen:1.8b-chat-q3_K_L | 74 | correct | 218 words; 4/9 diagnostic areas (drivers, power/hardware, updates, general tools) |
| 35 | qwen:1.8b-chat-q3_K_S | 74 | correct | 258 words; 4/9 diagnostic areas (event logs, power/hardware, updates, general tools) |
| 36 | qwen:1.8b-chat-v1.5-q3_K_S | 74 | correct | 234 words; 4/9 diagnostic areas (event logs, crash record, updates, general tools) |
| 37 | sailor2:1b-chat-q8_0 | 74 | correct | 716 words; 4/9 diagnostic areas (event logs, drivers, updates, general tools) |
| 38 | stablelm2:1.6b | 74 | correct | 443 words; 4/9 diagnostic areas (memory, system files, power/hardware, general tools) |
| 39 | stablelm2:1.6b-chat-q4_K_M | 74 | correct | 647 words; 4/9 diagnostic areas (event logs, system files, updates, general tools) |
| 40 | stablelm2:1.6b-zephyr-q4_K_M | 74 | correct | 267 words; 4/9 diagnostic areas (event logs, memory, drivers, system files) |
| 41 | tinydolphin:1.1b-v2.8-q6_K | 74 | correct | 314 words; 4/9 diagnostic areas (event logs, drivers, updates, general tools) |
| 42 | granite3-moe:1b-instruct-q5_K_M | 68 | correct | 188 words; 3/9 diagnostic areas (event logs, drivers, general tools) |
| 43 | internlm2:1.8b-chat-v2.5-q3_K_M | 68 | correct | 252 words; 3/9 diagnostic areas (event logs, drivers, general tools) |
| 44 | qwen2.5-coder:0.5b-base-fp16 | 68 | correct | 331 words; 3/9 diagnostic areas (event logs, drivers, general tools) |
| 45 | qwen2.5-coder:1.5b-base-q4_K_M | 68 | correct | 297 words; 3/9 diagnostic areas (system files, power/hardware, updates) |
| 46 | qwen2.5-coder:1.5b-base-q4_K_S | 68 | correct | 258 words; 3/9 diagnostic areas (drivers, updates, safe mode) |
| 47 | qwen2.5-coder:1.5b-instruct-q3_K_L | 68 | correct | 300 words; 3/9 diagnostic areas (event logs, drivers, updates) |
| 48 | qwen2.5:1.5b-instruct-q4_1 | 68 | correct | 250 words; 3/9 diagnostic areas (drivers, system files, updates) |
| 49 | qwen2:1.5b-instruct | 68 | correct | 392 words; 3/9 diagnostic areas (event logs, power/hardware, updates) |
| 50 | qwen2:1.5b-instruct-q3_K_L | 68 | correct | 344 words; 3/9 diagnostic areas (drivers, power/hardware, general tools) |
| 51 | smollm2:1.7b-instruct-q4_0 | 68 | correct | 610 words; 3/9 diagnostic areas (drivers, system files, power/hardware) |
| 52 | smollm:1.7b-instruct-v0.2-q3_K_L | 68 | correct | 566 words; 3/9 diagnostic areas (event logs, system files, safe mode) |
| 53 | stablelm2:1.6b-chat | 68 | correct | 482 words; 3/9 diagnostic areas (event logs, power/hardware, general tools) |
| 54 | stablelm2:1.6b-chat-q4_K_S | 68 | correct | 442 words; 3/9 diagnostic areas (event logs, drivers, power/hardware) |
| 55 | stablelm2:1.6b-zephyr | 68 | correct | 302 words; 3/9 diagnostic areas (event logs, drivers, general tools) |
| 56 | stablelm2:chat | 68 | correct | 526 words; 3/9 diagnostic areas (event logs, updates, general tools) |
| 57 | stablelm2:latest | 68 | correct | 535 words; 3/9 diagnostic areas (event logs, drivers, updates) |
| 58 | tinyllama:1.1b-chat-v1-q6_K | 68 | correct | 228 words; 3/9 diagnostic areas (event logs, safe mode, general tools) |
| 59 | yi-coder:1.5b-chat | 68 | correct | 309 words; 3/9 diagnostic areas (event logs, drivers, general tools) |
| 60 | deepseek-coder:1.3b-instruct-q5_K_M | 62 | correct | 242 words; 2/9 diagnostic areas (event logs, general tools) |
| 61 | deepseek-coder:1.3b-instruct-q5_K_S | 62 | correct | 238 words; 2/9 diagnostic areas (power/hardware, general tools) |
| 62 | granite3-moe:1b-instruct-q5_1 | 62 | correct | 234 words; 2/9 diagnostic areas (event logs, general tools) |
| 63 | internlm2:1.8b-chat-v2.5-q3_K_L | 62 | correct | 89 words; 2/9 diagnostic areas (event logs, updates) |
| 64 | qwen2.5-coder:1.5b-base-q3_K_L | 62 | correct | 281 words; 2/9 diagnostic areas (drivers, system files) |
| 65 | qwen2:0.5b-instruct-fp16 | 62 | correct | 352 words; 2/9 diagnostic areas (drivers, power/hardware) |
| 66 | qwen2:1.5b-instruct-q4_0 | 62 | correct | 409 words; 2/9 diagnostic areas (power/hardware, safe mode) |
| 67 | qwen:1.8b-chat-q3_K_M | 62 | correct | 213 words; 2/9 diagnostic areas (event logs, drivers) |
| 68 | smollm2:1.7b-instruct-q3_K_L | 62 | correct | 346 words; 2/9 diagnostic areas (drivers, power/hardware) |
| 69 | smollm2:1.7b-instruct-q4_K_M | 62 | correct | 316 words; 2/9 diagnostic areas (memory, general tools) |
| 70 | smollm2:1.7b-instruct-q4_K_S | 62 | correct | 266 words; 2/9 diagnostic areas (event logs, updates) |
| 71 | stablelm2:zephyr | 62 | correct | 336 words; 2/9 diagnostic areas (event logs, general tools) |
| 72 | yi-coder:1.5b-chat-q4_0 | 62 | correct | 199 words; 2/9 diagnostic areas (event logs, general tools) |
| 73 | yi-coder:1.5b-chat-q4_K_M | 62 | correct | 294 words; 2/9 diagnostic areas (event logs, general tools) |
| 74 | yi-coder:1.5b-chat-q5_K_S | 62 | correct | 262 words; 2/9 diagnostic areas (event logs, general tools) |
| 75 | smollm:1.7b-instruct-v0.2-q4_K_S | 60 | correct | 514 words; 5/9 diagnostic areas (event logs, drivers, system files, power/hardware...); no step structure |
| 76 | deepseek-coder:1.3b-instruct-q4_K_M | 56 | incorrect | 231 words; 1/9 diagnostic areas (safe mode) |
| 77 | qwen2-math:1.5b-instruct-q4_1 | 56 | incorrect | 233 words; 1/9 diagnostic areas (general tools) |
| 78 | qwen2:1.5b | 56 | incorrect | 227 words; 1/9 diagnostic areas (power/hardware) |
| 79 | qwen2:1.5b-instruct-q4_K_M | 56 | incorrect | 212 words; 1/9 diagnostic areas (power/hardware) |
| 80 | qwen:1.8b-text-v1.5-q3_K_S | 56 | incorrect | 118 words; 1/9 diagnostic areas (safe mode) |
| 81 | reader-lm:1.5b-q3_K_L | 56 | incorrect | 457 words; 1/9 diagnostic areas (updates) |
| 82 | reader-lm:1.5b-q4_0 | 56 | incorrect | 418 words; 1/9 diagnostic areas (drivers) |
| 83 | stablelm2:1.6b-chat-q4_0 | 56 | incorrect | 453 words; 1/9 diagnostic areas (general tools) |
| 84 | stablelm2:1.6b-zephyr-q3_K_L | 56 | incorrect | 273 words; 1/9 diagnostic areas (power/hardware) |
| 85 | yi-coder:1.5b-chat-q4_K_S | 56 | incorrect | 291 words; 1/9 diagnostic areas (updates) |
| 86 | yi-coder:1.5b-chat-q5_0 | 56 | incorrect | 298 words; 1/9 diagnostic areas (event logs) |
| 87 | llama3.2:1b-instruct-q5_0 | 54 | incorrect | 426 words; 4/9 diagnostic areas (event logs, drivers, system files, general tools); no step structure |
| 88 | falcon3:1b-instruct-q4_K_M | 50 | incorrect | 258 words; 0/9 diagnostic areas () |
| 89 | qwen2-math:1.5b-instruct | 50 | incorrect | 266 words; 0/9 diagnostic areas () |
| 90 | qwen2-math:1.5b-instruct-q4_0 | 50 | incorrect | 258 words; 0/9 diagnostic areas () |
| 91 | qwen2-math:1.5b-instruct-q4_K_S | 50 | incorrect | 410 words; 0/9 diagnostic areas () |
| 92 | qwen:1.8b-chat-v1.5-q3_K_M | 50 | incorrect | 261 words; 0/9 diagnostic areas () |
| 93 | yi-coder:1.5b | 50 | incorrect | 197 words; 0/9 diagnostic areas () |
| 94 | yi-coder:1.5b-chat-q4_1 | 50 | incorrect | 229 words; 0/9 diagnostic areas () |
| 95 | smollm:1.7b | 42 | incorrect | 482 words; 2/9 diagnostic areas (drivers, updates); no step structure |
| 96 | qwen2-math:1.5b-instruct-q4_K_M | 30 | incorrect | 102 words; 0/9 diagnostic areas (); no step structure |
| 97 | qwen2.5-coder:1.5b-base | 30 | incorrect | 302 words; 0/9 diagnostic areas (); no step structure |
| 98 | qwen:1.8b-text-v1.5-q2_K | 30 | incorrect | 84 words; 0/9 diagnostic areas (); no step structure |
| 99 | reader-lm:1.5b-q4_K_M | 30 | incorrect | 124 words; 0/9 diagnostic areas (); no step structure |
| 100 | granite3-dense:2b-instruct-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 101 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 102 | llama-guard3:1b-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 103 | llama-guard3:1b-q4_1 | 0 | incorrect | off topic: not about diagnosing reboots |
| 104 | llama-guard3:1b-q4_K_M | 0 | incorrect | off topic: not about diagnosing reboots |
| 105 | llama-guard3:1b-q4_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 106 | qwen2-math:1.5b | 0 | incorrect | off topic: not about diagnosing reboots |
| 107 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | off topic: not about diagnosing reboots |
| 108 | qwen2.5-coder:1.5b-base-q4_1 | 0 | incorrect | degenerate: extreme word repetition |
| 109 | qwen2.5-coder:1.5b-instruct-q4_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 110 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 111 | qwen:1.8b-chat-v1.5-q3_K_L | 0 | incorrect | degenerate: extreme word repetition |
| 112 | qwen:1.8b-text-v1.5-q3_K_L | 0 | incorrect | degenerate: extreme word repetition |
| 113 | qwen:1.8b-text-v1.5-q3_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 114 | reader-lm:0.5b-fp16 | 0 | incorrect | degenerate: extreme word repetition |
| 115 | reader-lm:1.5b | 0 | incorrect | degenerate: extreme word repetition |
| 116 | reader-lm:1.5b-q4_K_S | 0 | incorrect | degenerate: echoes the prompt |
| 117 | smollm:1.7b-instruct-v0.2-q4_0 | 0 | incorrect | degenerate: extreme word repetition |
| 118 | smollm:1.7b-instruct-v0.2-q4_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 119 | smollm:latest | 0 | incorrect | degenerate: extreme word repetition |
| 120 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | degenerate: extreme word repetition |

## Ungradable

- reader-lm:1.5b-q4_1 - empty response or no output (status=error)
- reader-lm:latest - empty response or no output (status=error)
