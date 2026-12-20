# Evaluation report - ai-results/laptop/results/ollama-run-20261211-062852106-6184-outputs

Generated 2026-12-20T05:45:48 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261211-062852106-6184-outputs`
- Prompt: make a plan to find the cause of a reboot on Windows 11
- Graded: 271, ungradable: 5
- Average score: 35.9
- Verdicts: correct 85, incorrect 186

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | bonsai-2:2b | 98 | correct | 796 words; 8/9 diagnostic areas (event logs, crash record, drivers, system files...) |
| 2 | bonsai-2:4b | 98 | correct | 870 words; 8/9 diagnostic areas (event logs, crash record, memory, drivers...) |
| 3 | bonsai-2:9b | 98 | correct | 971 words; 9/9 diagnostic areas (event logs, crash record, memory, drivers...) |
| 4 | gemma4:e2b | 98 | correct | 983 words; 9/9 diagnostic areas (event logs, crash record, memory, drivers...) |
| 5 | granite4.1:8b | 98 | correct | 575 words; 8/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 6 | lfm2.5:8b | 98 | correct | 1159 words; 8/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 7 | qwen3.5:2b | 98 | correct | 941 words; 9/9 diagnostic areas (event logs, crash record, memory, drivers...) |
| 8 | qwen3.5:9b | 98 | correct | 974 words; 9/9 diagnostic areas (event logs, crash record, memory, drivers...) |
| 9 | qwen3:8b | 98 | correct | 888 words; 9/9 diagnostic areas (event logs, crash record, memory, drivers...) |
| 10 | deepseek-r1:14b | 92 | correct | 286 words; 7/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 11 | gemma4:12b | 92 | correct | 705 words; 7/9 diagnostic areas (event logs, crash record, memory, drivers...) |
| 12 | gemma4:e4b | 92 | correct | 1079 words; 7/9 diagnostic areas (event logs, crash record, memory, drivers...) |
| 13 | granite4.1:3b | 92 | correct | 601 words; 7/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 14 | ornith-1.5:9b | 92 | correct | 524 words; 7/9 diagnostic areas (event logs, crash record, memory, drivers...) |
| 15 | ornith:9b | 92 | correct | 458 words; 7/9 diagnostic areas (event logs, crash record, drivers, system files...) |
| 16 | qwen2.5-coder:3b | 92 | correct | 714 words; 7/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 17 | qwen2.5-coder:7b | 92 | correct | 825 words; 7/9 diagnostic areas (event logs, memory, system files, power/hardware...) |
| 18 | qwen3.5:4b | 92 | correct | 1011 words; 7/9 diagnostic areas (event logs, crash record, memory, drivers...) |
| 19 | qwen3:4b | 92 | correct | 1118 words; 7/9 diagnostic areas (event logs, memory, drivers, power/hardware...) |
| 20 | qwen2.5-coder:0.5b-base-q8_0 | 86 | correct | 352 words; 6/9 diagnostic areas (event logs, memory, system files, power/hardware...) |
| 21 | qwen2.5-coder:14b | 86 | correct | 494 words; 6/9 diagnostic areas (event logs, memory, system files, power/hardware...) |
| 22 | qwen3:0.6b | 86 | correct | 336 words; 6/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 23 | granite4.2:3b | 85 | correct | 1530 words; 8/9 diagnostic areas (event logs, memory, drivers, system files...) |
| 24 | deepseek-coder-v2:16b | 80 | correct | 553 words; 5/9 diagnostic areas (event logs, memory, drivers, updates...) |
| 25 | deepseek-r1:7b | 80 | correct | 340 words; 5/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 26 | qwen2.5-coder:0.5b-base | 80 | correct | 574 words; 5/9 diagnostic areas (event logs, drivers, system files, safe mode...) |
| 27 | qwen2.5-coder:0.5b-instruct-q3_K_M | 80 | correct | 392 words; 5/9 diagnostic areas (event logs, system files, power/hardware, updates...) |
| 28 | qwen2.5-coder:0.5b-instruct-q5_0 | 80 | correct | 446 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 29 | qwen2.5-coder:0.5b-instruct-q5_K_S | 80 | correct | 408 words; 5/9 diagnostic areas (event logs, drivers, system files, updates...) |
| 30 | qwen2.5:0.5b-base-q5_K_S | 80 | correct | 412 words; 5/9 diagnostic areas (event logs, drivers, power/hardware, updates...) |
| 31 | qwen2.5:0.5b-instruct-q5_0 | 80 | correct | 386 words; 5/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 32 | qwen2.5:0.5b-instruct-q5_1 | 80 | correct | 944 words; 5/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 33 | qwen3.5:0.8b | 80 | correct | 991 words; 5/9 diagnostic areas (drivers, system files, power/hardware, updates...) |
| 34 | qwen3:1.7b | 80 | correct | 695 words; 5/9 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 35 | deepseek-r1:8b | 78 | correct | 1706 words; 8/9 diagnostic areas (event logs, crash record, memory, drivers...); no step structure |
| 36 | qwen2.5-coder:0.5b | 74 | correct | 739 words; 4/9 diagnostic areas (event logs, system files, updates, general tools) |
| 37 | qwen2.5-coder:0.5b-instruct-q3_K_L | 74 | correct | 242 words; 4/9 diagnostic areas (event logs, updates, safe mode, general tools) |
| 38 | qwen2.5-coder:0.5b-instruct-q4_1 | 74 | correct | 356 words; 4/9 diagnostic areas (event logs, drivers, system files, general tools) |
| 39 | tinyllama:1.1b-chat-v1-q3_K_L | 74 | correct | 390 words; 4/9 diagnostic areas (event logs, drivers, updates, general tools) |
| 40 | qwen3:14b | 72 | correct | 813 words; 7/9 diagnostic areas (event logs, crash record, memory, drivers...); no step structure |
| 41 | gemma3:270m-it-qat | 68 | correct | 1128 words; 3/9 diagnostic areas (system files, updates, general tools) |
| 42 | granite3.1-moe:1b-instruct-q3_K_S | 68 | correct | 259 words; 3/9 diagnostic areas (event logs, updates, general tools) |
| 43 | qwen2.5-coder:0.5b-base-q3_K_M | 68 | correct | 324 words; 3/9 diagnostic areas (event logs, system files, general tools) |
| 44 | qwen2.5-coder:0.5b-base-q5_K_M | 68 | correct | 373 words; 3/9 diagnostic areas (event logs, power/hardware, general tools) |
| 45 | qwen2.5-coder:0.5b-instruct-q4_0 | 68 | correct | 308 words; 3/9 diagnostic areas (event logs, drivers, general tools) |
| 46 | qwen2.5-coder:0.5b-instruct-q5_K_M | 68 | correct | 385 words; 3/9 diagnostic areas (event logs, system files, general tools) |
| 47 | qwen2.5-coder:1.5b | 68 | correct | 265 words; 3/9 diagnostic areas (event logs, drivers, updates) |
| 48 | qwen2.5:0.5b-base-q5_1 | 68 | correct | 470 words; 3/9 diagnostic areas (event logs, system files, general tools) |
| 49 | qwen2.5:0.5b-instruct-q3_K_L | 68 | correct | 530 words; 3/9 diagnostic areas (event logs, system files, power/hardware) |
| 50 | qwen2.5:0.5b-instruct-q3_K_M | 68 | correct | 447 words; 3/9 diagnostic areas (event logs, updates, general tools) |
| 51 | qwen2.5:0.5b-instruct-q4_K_S | 68 | correct | 481 words; 3/9 diagnostic areas (power/hardware, safe mode, general tools) |
| 52 | qwen2.5:0.5b-instruct-q6_K | 68 | correct | 485 words; 3/9 diagnostic areas (event logs, power/hardware, updates) |
| 53 | qwen2:0.5b | 68 | correct | 357 words; 3/9 diagnostic areas (drivers, power/hardware, general tools) |
| 54 | qwen2:0.5b-instruct-q3_K_M | 68 | correct | 307 words; 3/9 diagnostic areas (drivers, power/hardware, updates) |
| 55 | qwen2:0.5b-instruct-q3_K_S | 68 | correct | 287 words; 3/9 diagnostic areas (crash record, drivers, updates) |
| 56 | qwen2:0.5b-instruct-q4_K_S | 68 | correct | 276 words; 3/9 diagnostic areas (drivers, power/hardware, general tools) |
| 57 | qwen2:0.5b-instruct-q5_0 | 68 | correct | 457 words; 3/9 diagnostic areas (drivers, power/hardware, general tools) |
| 58 | qwen2:0.5b-instruct-q8_0 | 68 | correct | 376 words; 3/9 diagnostic areas (drivers, power/hardware, updates) |
| 59 | smollm2:360m-instruct-q4_K_S | 68 | correct | 206 words; 3/9 diagnostic areas (drivers, power/hardware, updates) |
| 60 | tinyllama:1.1b-chat-v0.6-q3_K_M | 68 | correct | 155 words; 3/9 diagnostic areas (event logs, drivers, general tools) |
| 61 | deepseek-coder:1.3b-instruct-q2_K | 62 | correct | 274 words; 2/9 diagnostic areas (event logs, general tools) |
| 62 | gemma3:270m-it-bf16 | 62 | correct | 924 words; 2/9 diagnostic areas (drivers, safe mode) |
| 63 | granite4:350m-h | 62 | correct | 205 words; 2/9 diagnostic areas (drivers, updates) |
| 64 | granite4:350m-h-q8_0 | 62 | correct | 215 words; 2/9 diagnostic areas (system files, power/hardware) |
| 65 | qwen2.5-coder:0.5b-base-q3_K_L | 62 | correct | 260 words; 2/9 diagnostic areas (event logs, general tools) |
| 66 | qwen2.5-coder:0.5b-base-q4_K_M | 62 | correct | 217 words; 2/9 diagnostic areas (event logs, general tools) |
| 67 | qwen2.5-coder:0.5b-base-q5_0 | 62 | correct | 402 words; 2/9 diagnostic areas (event logs, drivers) |
| 68 | qwen2.5-coder:0.5b-base-q6_K | 62 | correct | 322 words; 2/9 diagnostic areas (event logs, system files) |
| 69 | qwen2.5:0.5b-base-q5_0 | 62 | correct | 297 words; 2/9 diagnostic areas (drivers, updates) |
| 70 | qwen2.5:0.5b-base-q8_0 | 62 | correct | 398 words; 2/9 diagnostic areas (event logs, drivers) |
| 71 | qwen2.5:0.5b-instruct-q4_1 | 62 | correct | 413 words; 2/9 diagnostic areas (drivers, general tools) |
| 72 | qwen2.5:0.5b-instruct-q4_K_M | 62 | correct | 389 words; 2/9 diagnostic areas (event logs, general tools) |
| 73 | qwen2:0.5b-instruct | 62 | correct | 520 words; 2/9 diagnostic areas (event logs, drivers) |
| 74 | qwen2:0.5b-instruct-q2_K | 62 | correct | 392 words; 2/9 diagnostic areas (drivers, updates) |
| 75 | qwen2:0.5b-instruct-q4_K_M | 62 | correct | 266 words; 2/9 diagnostic areas (power/hardware, updates) |
| 76 | qwen2:0.5b-instruct-q5_1 | 62 | correct | 265 words; 2/9 diagnostic areas (updates, general tools) |
| 77 | qwen2:0.5b-instruct-q6_K | 62 | correct | 247 words; 2/9 diagnostic areas (updates, general tools) |
| 78 | qwen:0.5b-chat-v1.5-q3_K_S | 62 | correct | 135 words; 2/9 diagnostic areas (event logs, drivers) |
| 79 | smollm2:135m-instruct-fp16 | 62 | correct | 325 words; 2/9 diagnostic areas (updates, general tools) |
| 80 | smollm2:135m-instruct-q5_0 | 62 | correct | 152 words; 2/9 diagnostic areas (updates, general tools) |
| 81 | smollm2:135m-instruct-q5_K_S | 62 | correct | 328 words; 2/9 diagnostic areas (updates, general tools) |
| 82 | smollm2:360m-instruct-q5_0 | 62 | correct | 187 words; 2/9 diagnostic areas (updates, general tools) |
| 83 | smollm2:360m-instruct-q5_1 | 62 | correct | 268 words; 2/9 diagnostic areas (updates, safe mode) |
| 84 | smollm2:360m-instruct-q5_K_M | 62 | correct | 259 words; 2/9 diagnostic areas (drivers, safe mode) |
| 85 | tinydolphin:1.1b-v2.8-q3_K_L | 62 | correct | 319 words; 2/9 diagnostic areas (event logs, system files) |
| 86 | qwen2.5-coder:0.5b-instruct-q8_0 | 56 | incorrect | 200 words; 1/9 diagnostic areas (event logs) |
| 87 | qwen2.5:0.5b-base-q4_K_M | 56 | incorrect | 326 words; 1/9 diagnostic areas (event logs) |
| 88 | qwen2.5:0.5b-instruct | 56 | incorrect | 251 words; 1/9 diagnostic areas (general tools) |
| 89 | qwen2.5:0.5b-instruct-q8_0 | 56 | incorrect | 403 words; 1/9 diagnostic areas (system files) |
| 90 | qwen2:0.5b-instruct-q4_0 | 56 | incorrect | 468 words; 1/9 diagnostic areas (power/hardware) |
| 91 | qwen:0.5b | 56 | incorrect | 111 words; 1/9 diagnostic areas (power/hardware) |
| 92 | qwen:0.5b-chat-v1.5-q4_1 | 56 | incorrect | 91 words; 1/9 diagnostic areas (updates) |
| 93 | qwen:0.5b-chat-v1.5-q5_0 | 56 | incorrect | 133 words; 1/9 diagnostic areas (updates) |
| 94 | reader-lm:0.5b-q5_1 | 56 | incorrect | 359 words; 1/9 diagnostic areas (power/hardware) |
| 95 | smollm2:135m-instruct-q4_K_S | 56 | incorrect | 318 words; 1/9 diagnostic areas (updates) |
| 96 | smollm2:135m-instruct-q6_K | 56 | incorrect | 258 words; 1/9 diagnostic areas (system files) |
| 97 | smollm2:135m-instruct-q8_0 | 56 | incorrect | 236 words; 1/9 diagnostic areas (updates) |
| 98 | smollm2:360m-instruct-q3_K_L | 56 | incorrect | 204 words; 1/9 diagnostic areas (crash record) |
| 99 | smollm2:360m-instruct-q3_K_M | 56 | incorrect | 289 words; 1/9 diagnostic areas (general tools) |
| 100 | smollm2:360m-instruct-q4_K_M | 56 | incorrect | 143 words; 1/9 diagnostic areas (general tools) |
| 101 | smollm:135m-instruct-v0.2-q2_K | 56 | incorrect | 448 words; 1/9 diagnostic areas (updates) |
| 102 | tinyllama:1.1b-chat-v0.6-q2_K | 56 | incorrect | 535 words; 1/9 diagnostic areas (event logs) |
| 103 | tinyllama:1.1b-chat-v0.6-q3_K_L | 56 | incorrect | 245 words; 1/9 diagnostic areas (safe mode) |
| 104 | tinyllama:1.1b-chat-v1-q3_K_M | 56 | incorrect | 295 words; 1/9 diagnostic areas (system files) |
| 105 | granite3.1-moe:1b-instruct-q2_K | 50 | incorrect | 100 words; 0/9 diagnostic areas () |
| 106 | llama3.2:1b-instruct-q2_K | 50 | incorrect | 208 words; 0/9 diagnostic areas () |
| 107 | qwen2.5:0.5b-instruct-q4_0 | 50 | incorrect | 244 words; 0/9 diagnostic areas () |
| 108 | qwen2.5:0.5b-instruct-q5_K_M | 50 | incorrect | 230 words; 0/9 diagnostic areas () |
| 109 | qwen2:0.5b-instruct-q3_K_L | 50 | incorrect | 257 words; 0/9 diagnostic areas () |
| 110 | qwen2:0.5b-instruct-q5_K_S | 50 | incorrect | 157 words; 0/9 diagnostic areas () |
| 111 | qwen:0.5b-chat | 50 | incorrect | 75 words; 0/9 diagnostic areas () |
| 112 | qwen:0.5b-chat-v1.5-q3_K_M | 50 | incorrect | 134 words; 0/9 diagnostic areas () |
| 113 | qwen:0.5b-chat-v1.5-q4_0 | 50 | incorrect | 153 words; 0/9 diagnostic areas () |
| 114 | qwen:0.5b-chat-v1.5-q4_K_S | 50 | incorrect | 119 words; 0/9 diagnostic areas () |
| 115 | qwen:0.5b-chat-v1.5-q5_1 | 50 | incorrect | 107 words; 0/9 diagnostic areas () |
| 116 | qwen:0.5b-chat-v1.5-q5_K_M | 50 | incorrect | 150 words; 0/9 diagnostic areas () |
| 117 | qwen:0.5b-chat-v1.5-q5_K_S | 50 | incorrect | 135 words; 0/9 diagnostic areas () |
| 118 | qwen:0.5b-chat-v1.5-q6_K | 50 | incorrect | 174 words; 0/9 diagnostic areas () |
| 119 | qwen:0.5b-text-v1.5-q3_K_L | 50 | incorrect | 66 words; 0/9 diagnostic areas () |
| 120 | qwen:0.5b-text-v1.5-q4_K_M | 50 | incorrect | 63 words; 0/9 diagnostic areas () |
| 121 | smollm2:135m | 50 | incorrect | 323 words; 0/9 diagnostic areas () |
| 122 | smollm2:135m-instruct-q3_K_S | 50 | incorrect | 196 words; 0/9 diagnostic areas () |
| 123 | smollm2:135m-instruct-q4_0 | 50 | incorrect | 246 words; 0/9 diagnostic areas () |
| 124 | smollm2:135m-instruct-q5_1 | 50 | incorrect | 223 words; 0/9 diagnostic areas () |
| 125 | smollm2:360m-instruct-q4_0 | 50 | incorrect | 287 words; 0/9 diagnostic areas () |
| 126 | smollm:360m-base-v0.2-q5_0 | 50 | incorrect | 66 words; 0/9 diagnostic areas () |
| 127 | tinydolphin:1.1b-v2.8-q3_K_M | 50 | incorrect | 189 words; 0/9 diagnostic areas () |
| 128 | tinydolphin:1.1b-v2.8-q3_K_S | 50 | incorrect | 308 words; 0/9 diagnostic areas () |
| 129 | tinyllama:1.1b-chat-v0.6-q3_K_S | 50 | incorrect | 195 words; 0/9 diagnostic areas () |
| 130 | qwen2.5-coder:0.5b-base-q5_1 | 48 | incorrect | 429 words; 3/9 diagnostic areas (system files, power/hardware, updates); no step structure |
| 131 | smollm2:360m-instruct-q2_K | 48 | incorrect | 750 words; 3/9 diagnostic areas (drivers, power/hardware, safe mode); no step structure |
| 132 | smollm:360m-instruct-v0.2-q3_K_M | 48 | incorrect | 572 words; 3/9 diagnostic areas (drivers, system files, general tools); no step structure |
| 133 | smollm:360m-instruct-v0.2-q4_0 | 48 | incorrect | 465 words; 3/9 diagnostic areas (event logs, drivers, safe mode); no step structure |
| 134 | reader-lm:0.5b-q4_0 | 42 | incorrect | 152 words; 2/9 diagnostic areas (drivers, power/hardware); no step structure |
| 135 | smollm2:360m-instruct-q6_K | 42 | incorrect | 225 words; 2/9 diagnostic areas (safe mode, general tools); no step structure |
| 136 | smollm:360m | 42 | incorrect | 472 words; 2/9 diagnostic areas (event logs, drivers); no step structure |
| 137 | smollm:360m-instruct-v0.2-q4_K_S | 42 | incorrect | 463 words; 2/9 diagnostic areas (system files, general tools); no step structure |
| 138 | granite4.2:8b | 40 | incorrect | 3352 words; 8/9 diagnostic areas (event logs, crash record, memory, drivers...) |
| 139 | qwen2.5-coder:0.5b-base-q4_1 | 40 | incorrect | 21152 words; 1/9 diagnostic areas (general tools) |
| 140 | qwen:0.5b-text-v1.5-q5_1 | 36 | incorrect | 28 words; 1/9 diagnostic areas (updates); no step structure |
| 141 | smollm2:135m-instruct-q3_K_L | 36 | incorrect | 374 words; 1/9 diagnostic areas (power/hardware); no step structure |
| 142 | smollm:135m-instruct-v0.2-fp16 | 36 | incorrect | 429 words; 1/9 diagnostic areas (updates); no step structure |
| 143 | smollm:135m-instruct-v0.2-q5_K_M | 36 | incorrect | 562 words; 1/9 diagnostic areas (general tools); no step structure |
| 144 | functiongemma:270m-it-fp16 | 30 | incorrect | 41 words; 0/9 diagnostic areas (); no step structure |
| 145 | functiongemma:latest | 30 | incorrect | 56 words; 0/9 diagnostic areas (); no step structure |
| 146 | qwen2.5-coder:0.5b-base-q5_K_S | 30 | incorrect | 101 words; 0/9 diagnostic areas (); no step structure |
| 147 | qwen2.5-coder:0.5b-instruct-q4_K_S | 30 | incorrect | 45 words; 0/9 diagnostic areas (); no step structure |
| 148 | qwen2.5:0.5b-base-q4_0 | 30 | incorrect | 23 words; 0/9 diagnostic areas (); no step structure |
| 149 | qwen:0.5b-text-v1.5-q4_1 | 30 | incorrect | 18 words; 0/9 diagnostic areas (); no step structure |
| 150 | qwen:0.5b-text-v1.5-q4_K_S | 30 | incorrect | 166 words; 0/9 diagnostic areas (); no step structure |
| 151 | qwen:0.5b-text-v1.5-q5_0 | 30 | incorrect | 137 words; 0/9 diagnostic areas (); no step structure |
| 152 | reader-lm:0.5b-q3_K_S | 30 | incorrect | 19 words; 0/9 diagnostic areas (); no step structure |
| 153 | reader-lm:0.5b-q5_K_S | 30 | incorrect | 56 words; 0/9 diagnostic areas (); no step structure |
| 154 | reader-lm:0.5b-q6_K | 30 | incorrect | 47 words; 0/9 diagnostic areas (); no step structure |
| 155 | smollm2:135m-instruct-q3_K_M | 30 | incorrect | 99 words; 0/9 diagnostic areas (); no step structure |
| 156 | smollm2:135m-instruct-q5_K_M | 30 | incorrect | 284 words; 0/9 diagnostic areas (); no step structure |
| 157 | smollm2:360m-instruct-q8_0 | 30 | incorrect | 73 words; 0/9 diagnostic areas (); no step structure |
| 158 | tinydolphin:1.1b-v2.8-q2_K | 30 | incorrect | 318 words; 0/9 diagnostic areas (); no step structure |
| 159 | deepseek-coder:1.3b-base-q2_K | 0 | incorrect | degenerate: template tokens or code fragments |
| 160 | deepseek-r1:1.5b | 0 | incorrect | degenerate: extreme word repetition |
| 161 | functiongemma:270m | 0 | incorrect | off topic: not about diagnosing reboots |
| 162 | functiongemma:270m-it-q8_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 163 | gemma3:270m | 0 | incorrect | degenerate: extreme word repetition |
| 164 | gemma3:270m-it-fp16 | 0 | incorrect | degenerate: extreme word repetition |
| 165 | gemma3:270m-it-q8_0 | 0 | incorrect | degenerate: extreme word repetition |
| 166 | granite3-moe:1b-instruct-q2_K | 0 | incorrect | off topic: not about diagnosing reboots |
| 167 | granite3-moe:1b-instruct-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 168 | qwen2.5-coder:0.5b-base-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 169 | qwen2.5-coder:0.5b-base-q4_0 | 0 | incorrect | degenerate: extreme word repetition |
| 170 | qwen2.5-coder:0.5b-base-q4_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 171 | qwen2.5-coder:0.5b-instruct-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 172 | qwen2.5-coder:0.5b-instruct-q3_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 173 | qwen2.5-coder:0.5b-instruct-q5_1 | 0 | incorrect | off topic: not about diagnosing reboots |
| 174 | qwen2.5-coder:0.5b-instruct-q6_K | 0 | incorrect | degenerate: extreme word repetition |
| 175 | qwen2.5:0.5b | 0 | incorrect | off topic: not about diagnosing reboots |
| 176 | qwen2.5:0.5b-base | 0 | incorrect | degenerate: extreme word repetition |
| 177 | qwen2.5:0.5b-base-q3_K_L | 0 | incorrect | degenerate: extreme word repetition |
| 178 | qwen2.5:0.5b-base-q3_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 179 | qwen2.5:0.5b-base-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 180 | qwen2.5:0.5b-base-q4_1 | 0 | incorrect | degenerate: extreme word repetition |
| 181 | qwen2.5:0.5b-base-q4_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 182 | qwen2.5:0.5b-instruct-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 183 | qwen2.5:0.5b-instruct-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 184 | qwen2:0.5b-instruct-q4_1 | 0 | incorrect | off topic: not about diagnosing reboots |
| 185 | qwen2:0.5b-instruct-q5_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 186 | qwen:0.5b-chat-v1.5-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 187 | qwen:0.5b-chat-v1.5-q3_K_L | 0 | incorrect | degenerate: extreme word repetition |
| 188 | qwen:0.5b-chat-v1.5-q4_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 189 | qwen:0.5b-text | 0 | incorrect | off topic: not about diagnosing reboots |
| 190 | qwen:0.5b-text-v1.5-q2_K | 0 | incorrect | degenerate: echoes the prompt |
| 191 | qwen:0.5b-text-v1.5-q3_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 192 | qwen:0.5b-text-v1.5-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 193 | qwen:0.5b-text-v1.5-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 194 | qwen:0.5b-text-v1.5-q5_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 195 | qwen:0.5b-text-v1.5-q5_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 196 | qwen:0.5b-text-v1.5-q6_K | 0 | incorrect | degenerate: extreme word repetition |
| 197 | reader-lm:0.5b | 0 | incorrect | degenerate: echoes the prompt |
| 198 | reader-lm:0.5b-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 199 | reader-lm:0.5b-q3_K_L | 0 | incorrect | degenerate: echoes the prompt |
| 200 | reader-lm:0.5b-q3_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 201 | reader-lm:0.5b-q4_1 | 0 | incorrect | degenerate: echoes the prompt |
| 202 | reader-lm:0.5b-q4_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 203 | reader-lm:0.5b-q4_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 204 | reader-lm:0.5b-q5_0 | 0 | incorrect | degenerate: extreme word repetition |
| 205 | reader-lm:0.5b-q5_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 206 | reader-lm:0.5b-q8_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 207 | smollm2:135m-instruct-q4_1 | 0 | incorrect | degenerate: extreme word repetition |
| 208 | smollm2:135m-instruct-q4_K_M | 0 | incorrect | off topic: not about diagnosing reboots |
| 209 | smollm2:360m-instruct-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 210 | smollm2:360m-instruct-q4_1 | 0 | incorrect | degenerate: extreme word repetition |
| 211 | smollm2:360m-instruct-q5_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 212 | smollm:135m | 0 | incorrect | degenerate: extreme word repetition |
| 213 | smollm:135m-base-v0.2-fp16 | 0 | incorrect | degenerate: extreme word repetition |
| 214 | smollm:135m-base-v0.2-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 215 | smollm:135m-base-v0.2-q3_K_L | 0 | incorrect | degenerate: extreme word repetition |
| 216 | smollm:135m-base-v0.2-q3_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 217 | smollm:135m-base-v0.2-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 218 | smollm:135m-base-v0.2-q4_0 | 0 | incorrect | degenerate: extreme word repetition |
| 219 | smollm:135m-base-v0.2-q4_1 | 0 | incorrect | degenerate: extreme word repetition |
| 220 | smollm:135m-base-v0.2-q4_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 221 | smollm:135m-base-v0.2-q4_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 222 | smollm:135m-base-v0.2-q5_0 | 0 | incorrect | degenerate: extreme word repetition |
| 223 | smollm:135m-base-v0.2-q5_1 | 0 | incorrect | degenerate: extreme word repetition |
| 224 | smollm:135m-base-v0.2-q5_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 225 | smollm:135m-base-v0.2-q5_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 226 | smollm:135m-base-v0.2-q6_K | 0 | incorrect | degenerate: extreme word repetition |
| 227 | smollm:135m-base-v0.2-q8_0 | 0 | incorrect | degenerate: extreme word repetition |
| 228 | smollm:135m-instruct-v0.2-q3_K_L | 0 | incorrect | degenerate: extreme word repetition |
| 229 | smollm:135m-instruct-v0.2-q3_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 230 | smollm:135m-instruct-v0.2-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 231 | smollm:135m-instruct-v0.2-q4_0 | 0 | incorrect | degenerate: extreme word repetition |
| 232 | smollm:135m-instruct-v0.2-q4_1 | 0 | incorrect | degenerate: extreme word repetition |
| 233 | smollm:135m-instruct-v0.2-q4_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 234 | smollm:135m-instruct-v0.2-q4_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 235 | smollm:135m-instruct-v0.2-q5_0 | 0 | incorrect | degenerate: extreme word repetition |
| 236 | smollm:135m-instruct-v0.2-q5_1 | 0 | incorrect | degenerate: extreme word repetition |
| 237 | smollm:135m-instruct-v0.2-q5_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 238 | smollm:135m-instruct-v0.2-q6_K | 0 | incorrect | degenerate: extreme word repetition |
| 239 | smollm:135m-instruct-v0.2-q8_0 | 0 | incorrect | degenerate: extreme word repetition |
| 240 | smollm:360m-base-v0.2-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 241 | smollm:360m-base-v0.2-q3_K_L | 0 | incorrect | degenerate: extreme word repetition |
| 242 | smollm:360m-base-v0.2-q3_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 243 | smollm:360m-base-v0.2-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 244 | smollm:360m-base-v0.2-q4_0 | 0 | incorrect | degenerate: extreme word repetition |
| 245 | smollm:360m-base-v0.2-q4_1 | 0 | incorrect | degenerate: extreme word repetition |
| 246 | smollm:360m-base-v0.2-q4_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 247 | smollm:360m-base-v0.2-q4_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 248 | smollm:360m-base-v0.2-q5_1 | 0 | incorrect | degenerate: extreme word repetition |
| 249 | smollm:360m-base-v0.2-q5_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 250 | smollm:360m-base-v0.2-q5_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 251 | smollm:360m-base-v0.2-q6_K | 0 | incorrect | degenerate: extreme word repetition |
| 252 | smollm:360m-base-v0.2-q8_0 | 0 | incorrect | degenerate: extreme word repetition |
| 253 | smollm:360m-instruct-v0.2-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 254 | smollm:360m-instruct-v0.2-q3_K_L | 0 | incorrect | degenerate: extreme word repetition |
| 255 | smollm:360m-instruct-v0.2-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 256 | smollm:360m-instruct-v0.2-q4_1 | 0 | incorrect | degenerate: extreme word repetition |
| 257 | smollm:360m-instruct-v0.2-q4_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 258 | smollm:360m-instruct-v0.2-q5_0 | 0 | incorrect | degenerate: extreme word repetition |
| 259 | smollm:360m-instruct-v0.2-q5_1 | 0 | incorrect | degenerate: extreme word repetition |
| 260 | smollm:360m-instruct-v0.2-q5_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 261 | smollm:360m-instruct-v0.2-q5_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 262 | smollm:360m-instruct-v0.2-q6_K | 0 | incorrect | degenerate: extreme word repetition |
| 263 | smollm:360m-instruct-v0.2-q8_0 | 0 | incorrect | degenerate: extreme word repetition |
| 264 | starcoder:15b | 0 | incorrect | degenerate: template tokens or code fragments |
| 265 | starcoder:1b | 0 | incorrect | degenerate: template tokens or code fragments |
| 266 | starcoder:1b-base-q2_K | 0 | incorrect | degenerate: template tokens or code fragments |
| 267 | starcoder:1b-base-q3_K_S | 0 | incorrect | degenerate: template tokens or code fragments |
| 268 | starcoder:3b | 0 | incorrect | degenerate: template tokens or code fragments |
| 269 | starcoder:7b | 0 | incorrect | degenerate: template tokens or code fragments |
| 270 | tinyllama:1.1b-chat-v1-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 271 | tinyllama:1.1b-chat-v1-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |

## Ungradable

- starcoder2:15b - empty response or no output
- inkling-2-mini - empty response or no output (status=not_installed)
- smollm2:135m-instruct-q2_K - empty response or no output (status=error)
- qwen2.5:0.5b-base-q2_K - empty response or no output (status=error)
- llama3.2:1b-text-q2_K - empty response or no output (status=error)
