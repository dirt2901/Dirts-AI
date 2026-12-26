# Evaluation report - ai-results/5600/results/ollama-run-20261222-095334932-be47-outputs

Generated 2026-12-26T12:27:23 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261222-095334932-be47-outputs`
- Prompt: make a plan to find the cause of a reboot on windows 11
- Graded: 123, ungradable: 0
- Average score: 56.1
- Verdicts: correct 79, incorrect 44

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b-it-q8_0 | 98 | correct | 802 words; 9/9 diagnostic areas (event logs, crash record, memory, drivers...) |
| 2 | qwen2.5:1.5b-instruct-q4_K_S | 92 | correct | 620 words; 7/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 3 | gemma3:1b-it-qat | 86 | correct | 814 words; 6/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 4 | granite3.1-moe:1b-instruct-q5_K_S | 86 | correct | 582 words; 6/9 diagnostic areas (event logs, system files, power/hardware, updates...) |
| 5 | qwen2.5-coder:1.5b-instruct | 86 | correct | 494 words; 6/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 6 | qwen2.5:1.5b | 86 | correct | 534 words; 6/9 diagnostic areas (drivers, system files, power/hardware, updates...) |
| 7 | qwen2.5:1.5b-instruct-q3_K_L | 86 | correct | 447 words; 6/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 8 | stablelm2:1.6b-chat-q4_K_M | 86 | correct | 570 words; 6/9 diagnostic areas (memory, drivers, system files, updates...) |
| 9 | stablelm2:1.6b-chat-q4_K_S | 86 | correct | 426 words; 6/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 10 | granite3.1-moe:1b-instruct-q5_0 | 80 | correct | 461 words; 5/9 diagnostic areas (event logs, drivers, updates, safe mode...) |
| 11 | granite3.1-moe:1b-instruct-q5_1 | 80 | correct | 467 words; 5/9 diagnostic areas (event logs, memory, updates, safe mode...) |
| 12 | granite3.1-moe:1b-instruct-q5_K_M | 80 | correct | 431 words; 5/9 diagnostic areas (event logs, drivers, power/hardware, updates...) |
| 13 | llama3.2:1b-instruct-q5_0 | 80 | correct | 466 words; 5/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 14 | llama3.2:1b-instruct-q5_1 | 80 | correct | 529 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 15 | llama3.2:1b-instruct-q5_K_M | 80 | correct | 461 words; 5/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 16 | qwen2.5-coder:1.5b-base | 80 | correct | 500 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 17 | qwen2.5-coder:1.5b-base-q3_K_L | 80 | correct | 512 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 18 | qwen2.5:1.5b-instruct | 80 | correct | 862 words; 5/9 diagnostic areas (drivers, system files, power/hardware, safe mode...) |
| 19 | qwen2.5:1.5b-instruct-q4_0 | 80 | correct | 632 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 20 | qwen2.5:1.5b-instruct-q4_1 | 80 | correct | 486 words; 5/9 diagnostic areas (event logs, drivers, system files, safe mode...) |
| 21 | qwen2.5:1.5b-instruct-q4_K_M | 80 | correct | 563 words; 5/9 diagnostic areas (event logs, drivers, system files, safe mode...) |
| 22 | sailor2:1b | 80 | correct | 637 words; 5/9 diagnostic areas (drivers, system files, power/hardware, updates...) |
| 23 | smollm2:1.7b-instruct-q3_K_L | 80 | correct | 499 words; 5/9 diagnostic areas (event logs, drivers, updates, safe mode...) |
| 24 | smollm:1.7b-instruct-v0.2-q3_K_L | 80 | correct | 522 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 25 | stablelm2:1.6b | 80 | correct | 427 words; 5/9 diagnostic areas (event logs, memory, drivers, power/hardware...) |
| 26 | stablelm2:1.6b-chat | 80 | correct | 577 words; 5/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 27 | stablelm2:chat | 80 | correct | 519 words; 5/9 diagnostic areas (event logs, drivers, power/hardware, updates...) |
| 28 | deepseek-coder:1.3b-instruct-q4_K_M | 74 | correct | 274 words; 4/9 diagnostic areas (event logs, drivers, system files, general tools) |
| 29 | deepseek-coder:1.3b-instruct-q5_1 | 74 | correct | 280 words; 4/9 diagnostic areas (drivers, system files, updates, general tools) |
| 30 | falcon3:1b-instruct-q4_K_M | 74 | correct | 431 words; 4/9 diagnostic areas (drivers, system files, power/hardware, general tools) |
| 31 | granite3-moe:1b-instruct-q5_K_S | 74 | correct | 212 words; 4/9 diagnostic areas (event logs, drivers, safe mode, general tools) |
| 32 | llama3.2:1b-instruct-q5_K_S | 74 | correct | 457 words; 4/9 diagnostic areas (event logs, system files, updates, general tools) |
| 33 | llama3.2:1b-instruct-q6_K | 74 | correct | 437 words; 4/9 diagnostic areas (event logs, drivers, system files, general tools) |
| 34 | qwen2.5-coder:1.5b-instruct-q4_0 | 74 | correct | 531 words; 4/9 diagnostic areas (event logs, system files, updates, safe mode) |
| 35 | qwen2.5-coder:1.5b-instruct-q4_K_S | 74 | correct | 622 words; 4/9 diagnostic areas (event logs, drivers, system files, updates) |
| 36 | qwen2:1.5b-instruct | 74 | correct | 387 words; 4/9 diagnostic areas (event logs, drivers, power/hardware, general tools) |
| 37 | qwen2:1.5b-instruct-q4_1 | 74 | correct | 217 words; 4/9 diagnostic areas (event logs, power/hardware, updates, general tools) |
| 38 | smollm2:1.7b-instruct-q4_0 | 74 | correct | 406 words; 4/9 diagnostic areas (drivers, system files, updates, general tools) |
| 39 | smollm2:1.7b-instruct-q4_K_S | 74 | correct | 257 words; 4/9 diagnostic areas (event logs, drivers, system files, general tools) |
| 40 | stablelm2:1.6b-chat-q3_K_L | 74 | correct | 556 words; 4/9 diagnostic areas (event logs, drivers, system files, general tools) |
| 41 | stablelm2:1.6b-chat-q4_0 | 74 | correct | 686 words; 4/9 diagnostic areas (event logs, power/hardware, updates, general tools) |
| 42 | stablelm2:1.6b-zephyr-q4_0 | 74 | correct | 418 words; 4/9 diagnostic areas (event logs, drivers, updates, general tools) |
| 43 | yi-coder:1.5b-chat-q4_K_M | 74 | correct | 209 words; 4/9 diagnostic areas (drivers, updates, safe mode, general tools) |
| 44 | deepseek-coder:1.3b-instruct-q5_0 | 68 | correct | 271 words; 3/9 diagnostic areas (event logs, system files, updates) |
| 45 | deepseek-coder:1.3b-instruct-q5_K_M | 68 | correct | 319 words; 3/9 diagnostic areas (event logs, drivers, safe mode) |
| 46 | granite3-moe:1b-instruct-q5_0 | 68 | correct | 222 words; 3/9 diagnostic areas (event logs, drivers, system files) |
| 47 | granite3-moe:1b-instruct-q5_K_M | 68 | correct | 204 words; 3/9 diagnostic areas (event logs, drivers, general tools) |
| 48 | qwen2.5-coder:0.5b-base-fp16 | 68 | correct | 439 words; 3/9 diagnostic areas (event logs, system files, safe mode) |
| 49 | qwen2.5-coder:0.5b-instruct-fp16 | 68 | correct | 396 words; 3/9 diagnostic areas (event logs, system files, safe mode) |
| 50 | qwen2.5-coder:1.5b-base-q4_K_M | 68 | correct | 560 words; 3/9 diagnostic areas (event logs, power/hardware, updates) |
| 51 | qwen2.5-coder:1.5b-base-q4_K_S | 68 | correct | 254 words; 3/9 diagnostic areas (event logs, drivers, system files) |
| 52 | qwen2.5-coder:1.5b-instruct-q3_K_L | 68 | correct | 277 words; 3/9 diagnostic areas (event logs, drivers, system files) |
| 53 | qwen2.5-coder:1.5b-instruct-q4_1 | 68 | correct | 287 words; 3/9 diagnostic areas (event logs, system files, updates) |
| 54 | qwen2.5-coder:1.5b-instruct-q4_K_M | 68 | correct | 390 words; 3/9 diagnostic areas (event logs, drivers, system files) |
| 55 | qwen2:1.5b-instruct-q4_0 | 68 | correct | 546 words; 3/9 diagnostic areas (event logs, drivers, power/hardware) |
| 56 | qwen2:1.5b-instruct-q4_K_S | 68 | correct | 393 words; 3/9 diagnostic areas (drivers, power/hardware, general tools) |
| 57 | qwen:1.8b-chat-q3_K_L | 68 | correct | 251 words; 3/9 diagnostic areas (event logs, updates, general tools) |
| 58 | qwen:1.8b-chat-v1.5-q3_K_M | 68 | correct | 237 words; 3/9 diagnostic areas (crash record, drivers, updates) |
| 59 | reader-lm:1.5b | 68 | correct | 514 words; 3/9 diagnostic areas (crash record, power/hardware, updates) |
| 60 | smollm:1.7b-instruct-v0.2-q4_0 | 68 | correct | 555 words; 3/9 diagnostic areas (event logs, drivers, updates) |
| 61 | stablelm2:1.6b-zephyr | 68 | correct | 398 words; 3/9 diagnostic areas (event logs, system files, updates) |
| 62 | stablelm2:1.6b-zephyr-q4_K_M | 68 | correct | 337 words; 3/9 diagnostic areas (event logs, drivers, system files) |
| 63 | tinydolphin:1.1b-v2.8-q6_K | 68 | correct | 388 words; 3/9 diagnostic areas (event logs, drivers, power/hardware) |
| 64 | tinyllama:1.1b-chat-v0.6-q6_K | 68 | correct | 396 words; 3/9 diagnostic areas (event logs, power/hardware, general tools) |
| 65 | smollm:1.7b-instruct-v0.2-q4_K_S | 66 | correct | 453 words; 6/9 diagnostic areas (drivers, system files, power/hardware, updates...); no step structure |
| 66 | deepseek-coder:1.3b-instruct-q4_1 | 62 | correct | 311 words; 2/9 diagnostic areas (drivers, power/hardware) |
| 67 | granite3.1-dense:2b-instruct-q2_K | 62 | correct | 386 words; 2/9 diagnostic areas (event logs, general tools) |
| 68 | internlm2:1.8b-chat-v2.5-q3_K_L | 62 | correct | 162 words; 2/9 diagnostic areas (drivers, general tools) |
| 69 | qwen2-math:1.5b-instruct-q4_K_M | 62 | correct | 298 words; 2/9 diagnostic areas (event logs, drivers) |
| 70 | qwen2.5-coder:1.5b-base-q4_0 | 62 | correct | 321 words; 2/9 diagnostic areas (event logs, general tools) |
| 71 | qwen:1.8b-chat-q3_K_S | 62 | correct | 226 words; 2/9 diagnostic areas (memory, updates) |
| 72 | smollm2:1.7b-instruct-q4_K_M | 62 | correct | 360 words; 2/9 diagnostic areas (updates, general tools) |
| 73 | stablelm2:1.6b-zephyr-q3_K_L | 62 | correct | 277 words; 2/9 diagnostic areas (event logs, general tools) |
| 74 | stablelm2:zephyr | 62 | correct | 304 words; 2/9 diagnostic areas (event logs, general tools) |
| 75 | yi-coder:1.5b-chat-q4_0 | 62 | correct | 282 words; 2/9 diagnostic areas (event logs, general tools) |
| 76 | yi-coder:1.5b-chat-q4_1 | 62 | correct | 175 words; 2/9 diagnostic areas (drivers, updates) |
| 77 | yi-coder:1.5b-chat-q4_K_S | 62 | correct | 243 words; 2/9 diagnostic areas (event logs, general tools) |
| 78 | yi-coder:1.5b-chat-q5_K_S | 62 | correct | 230 words; 2/9 diagnostic areas (system files, general tools) |
| 79 | sailor2:1b-chat-q8_0 | 60 | correct | 755 words; 5/9 diagnostic areas (drivers, system files, power/hardware, updates...); no step structure |
| 80 | deepseek-coder:1.3b-instruct-q5_K_S | 56 | incorrect | 275 words; 1/9 diagnostic areas (general tools) |
| 81 | granite3-moe:1b-instruct-q5_1 | 56 | incorrect | 129 words; 1/9 diagnostic areas (general tools) |
| 82 | internlm2:1.8b-chat-v2.5-q3_K_M | 56 | incorrect | 115 words; 1/9 diagnostic areas (event logs) |
| 83 | internlm2:1.8b-chat-v2.5-q3_K_S | 56 | incorrect | 168 words; 1/9 diagnostic areas (event logs) |
| 84 | qwen2-math:1.5b-instruct-q4_K_S | 56 | incorrect | 280 words; 1/9 diagnostic areas (event logs) |
| 85 | qwen2:0.5b-instruct-fp16 | 56 | incorrect | 218 words; 1/9 diagnostic areas (drivers) |
| 86 | qwen2:1.5b | 56 | incorrect | 343 words; 1/9 diagnostic areas (power/hardware) |
| 87 | qwen:1.8b-chat-q3_K_M | 56 | incorrect | 258 words; 1/9 diagnostic areas (drivers) |
| 88 | reader-lm:1.5b-q3_K_L | 56 | incorrect | 301 words; 1/9 diagnostic areas (event logs) |
| 89 | stablelm2:1.6b-zephyr-q4_K_S | 56 | incorrect | 297 words; 1/9 diagnostic areas (drivers) |
| 90 | tinyllama:1.1b-chat-v1-q6_K | 56 | incorrect | 156 words; 1/9 diagnostic areas (event logs) |
| 91 | yi-coder:1.5b | 56 | incorrect | 215 words; 1/9 diagnostic areas (event logs) |
| 92 | yi-coder:1.5b-chat | 56 | incorrect | 241 words; 1/9 diagnostic areas (event logs) |
| 93 | smollm:1.7b | 54 | incorrect | 568 words; 4/9 diagnostic areas (event logs, drivers, updates, general tools); no step structure |
| 94 | smollm:latest | 54 | incorrect | 615 words; 4/9 diagnostic areas (event logs, drivers, updates, general tools); no step structure |
| 95 | qwen2-math:1.5b-instruct-q3_K_L | 50 | incorrect | 495 words; 0/9 diagnostic areas () |
| 96 | qwen2-math:1.5b-instruct-q4_1 | 50 | incorrect | 389 words; 0/9 diagnostic areas () |
| 97 | qwen:1.8b-text-v1.5-q3_K_S | 50 | incorrect | 289 words; 0/9 diagnostic areas () |
| 98 | yi-coder:1.5b-chat-q5_0 | 50 | incorrect | 240 words; 0/9 diagnostic areas () |
| 99 | qwen2-math:1.5b | 30 | incorrect | 51 words; 0/9 diagnostic areas (); no step structure |
| 100 | reader-lm:0.5b-fp16 | 30 | incorrect | 156 words; 0/9 diagnostic areas (); no step structure |
| 101 | reader-lm:latest | 30 | incorrect | 77 words; 0/9 diagnostic areas (); no step structure |
| 102 | granite3-dense:2b-instruct-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 103 | llama-guard3:1b-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 104 | llama-guard3:1b-q4_1 | 0 | incorrect | off topic: not about diagnosing reboots |
| 105 | llama-guard3:1b-q4_K_M | 0 | incorrect | off topic: not about diagnosing reboots |
| 106 | llama-guard3:1b-q4_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 107 | qwen2-math:1.5b-instruct | 0 | incorrect | off topic: not about diagnosing reboots |
| 108 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 109 | qwen2.5-coder:1.5b-base-q4_1 | 0 | incorrect | degenerate: extreme word repetition |
| 110 | qwen2.5:0.5b-instruct-fp16 | 0 | incorrect | degenerate: extreme word repetition |
| 111 | qwen2:1.5b-instruct-q3_K_L | 0 | incorrect | degenerate: extreme word repetition |
| 112 | qwen2:1.5b-instruct-q4_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 113 | qwen:1.8b-chat-v1.5-q3_K_L | 0 | incorrect | degenerate: extreme word repetition |
| 114 | qwen:1.8b-chat-v1.5-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 115 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 116 | qwen:1.8b-text-v1.5-q3_K_L | 0 | incorrect | degenerate: extreme word repetition |
| 117 | qwen:1.8b-text-v1.5-q3_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 118 | reader-lm:1.5b-q4_0 | 0 | incorrect | degenerate: extreme word repetition |
| 119 | reader-lm:1.5b-q4_1 | 0 | incorrect | degenerate: extreme word repetition |
| 120 | reader-lm:1.5b-q4_K_M | 0 | incorrect | degenerate: echoes the prompt |
| 121 | reader-lm:1.5b-q4_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 122 | smollm:1.7b-instruct-v0.2-q4_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 123 | stablelm2:latest | 0 | incorrect | degenerate: extreme word repetition |
