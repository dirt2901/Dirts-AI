# Evaluation report - ai-results/5600/results/ollama-run-20261211-063845014-01d8-outputs

Generated 2026-12-13T18:00:07 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261211-063845014-01d8-outputs`
- Prompt: make a plan to find the cause of a reboot on windows 11
- Graded: 291, ungradable: 130
- Average score: 47.8
- Verdicts: correct 95, incorrect 196

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | bonsai-2:2b | 98 | correct | 760 words; 8/8 diagnostic areas (event logs, crash record, drivers, system files...) |
| 2 | bonsai-2:4b | 98 | correct | 1054 words; 8/8 diagnostic areas (event logs, crash record, drivers, system files...) |
| 3 | bonsai-2:9b | 98 | correct | 1058 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 4 | deepseek-r1:8b | 98 | correct | 651 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 5 | granite4.1:3b | 98 | correct | 683 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 6 | granite4.1:8b | 98 | correct | 612 words; 8/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 7 | lfm2.5:8b | 98 | correct | 928 words; 8/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 8 | qwen3.5:4b | 98 | correct | 956 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 9 | qwen3.5:9b | 98 | correct | 1033 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 10 | qwen3:14b | 98 | correct | 839 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 11 | qwen3:4b | 98 | correct | 1056 words; 8/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 12 | qwen3:8b | 98 | correct | 762 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 13 | deepseek-r1:14b | 92 | correct | 243 words; 7/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 14 | gemma4:12b | 92 | correct | 674 words; 7/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 15 | gemma4:e2b | 92 | correct | 1112 words; 7/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 16 | gemma4:e4b | 92 | correct | 957 words; 7/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 17 | qwen3.5:2b | 92 | correct | 948 words; 7/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 18 | qwen3:1.7b | 92 | correct | 602 words; 7/8 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 19 | deepseek-coder-v2:16b | 86 | correct | 547 words; 6/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 20 | ornith:9b | 86 | correct | 332 words; 6/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 21 | qwen2.5-coder:14b | 86 | correct | 598 words; 6/8 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 22 | qwen2.5-coder:7b | 86 | correct | 556 words; 6/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 23 | qwen3.5:0.8b | 86 | correct | 774 words; 6/8 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 24 | granite4.2:3b | 85 | correct | 1773 words; 8/8 diagnostic areas (event logs, crash record, drivers, system files...) |
| 25 | granite4.2:8b | 85 | correct | 2134 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 26 | gemma3:270m-it-bf16 | 80 | correct | 1111 words; 5/8 diagnostic areas (drivers, power/hardware, updates, safe mode...) |
| 27 | ornith-1.5:9b | 80 | correct | 449 words; 5/8 diagnostic areas (event logs, crash record, drivers, power/hardware...) |
| 28 | qwen2.5-coder:0.5b-instruct-q8_0 | 80 | correct | 291 words; 5/8 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 29 | qwen2.5-coder:3b | 80 | correct | 645 words; 5/8 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 30 | qwen2.5:0.5b-instruct-q5_K_M | 80 | correct | 642 words; 5/8 diagnostic areas (system files, power/hardware, updates, safe mode...) |
| 31 | qwen3:0.6b | 80 | correct | 459 words; 5/8 diagnostic areas (crash record, drivers, system files, power/hardware...) |
| 32 | qwen3:0.6b-q4_K_M | 80 | correct | 275 words; 5/8 diagnostic areas (event logs, drivers, power/hardware, updates...) |
| 33 | deepseek-r1:7b | 74 | correct | 331 words; 4/8 diagnostic areas (event logs, drivers, safe mode, general tools) |
| 34 | granite4:350m-h-q8_0 | 74 | correct | 366 words; 4/8 diagnostic areas (event logs, drivers, system files, updates) |
| 35 | qwen2.5-coder:0.5b | 74 | correct | 370 words; 4/8 diagnostic areas (event logs, system files, updates, general tools) |
| 36 | qwen2.5-coder:0.5b-base-q3_K_L | 74 | correct | 348 words; 4/8 diagnostic areas (event logs, drivers, system files, power/hardware) |
| 37 | qwen2.5-coder:0.5b-base-q5_0 | 74 | correct | 301 words; 4/8 diagnostic areas (event logs, drivers, power/hardware, general tools) |
| 38 | qwen2.5-coder:0.5b-base-q8_0 | 74 | correct | 390 words; 4/8 diagnostic areas (drivers, system files, power/hardware, general tools) |
| 39 | qwen2.5-coder:0.5b-instruct | 74 | correct | 813 words; 4/8 diagnostic areas (event logs, drivers, system files, updates) |
| 40 | qwen2.5-coder:0.5b-instruct-q3_K_M | 74 | correct | 316 words; 4/8 diagnostic areas (event logs, drivers, updates, general tools) |
| 41 | qwen2.5-coder:0.5b-instruct-q4_1 | 74 | correct | 487 words; 4/8 diagnostic areas (event logs, drivers, system files, general tools) |
| 42 | qwen2.5-coder:0.5b-instruct-q4_K_M | 74 | correct | 358 words; 4/8 diagnostic areas (event logs, drivers, system files, general tools) |
| 43 | qwen2.5-coder:0.5b-instruct-q5_K_M | 74 | correct | 384 words; 4/8 diagnostic areas (event logs, system files, updates, general tools) |
| 44 | qwen2.5-coder:1.5b | 74 | correct | 435 words; 4/8 diagnostic areas (event logs, drivers, system files, updates) |
| 45 | qwen2.5:0.5b-instruct-q3_K_M | 74 | correct | 612 words; 4/8 diagnostic areas (drivers, system files, updates, general tools) |
| 46 | qwen2.5:0.5b-instruct-q4_0 | 74 | correct | 601 words; 4/8 diagnostic areas (event logs, drivers, system files, power/hardware) |
| 47 | qwen2.5:0.5b-instruct-q4_K_S | 74 | correct | 633 words; 4/8 diagnostic areas (drivers, system files, updates, general tools) |
| 48 | qwen2.5:0.5b-instruct-q5_1 | 74 | correct | 429 words; 4/8 diagnostic areas (event logs, drivers, power/hardware, general tools) |
| 49 | qwen2.5:0.5b-instruct-q8_0 | 74 | correct | 422 words; 4/8 diagnostic areas (event logs, drivers, system files, general tools) |
| 50 | smollm:360m | 74 | correct | 552 words; 4/8 diagnostic areas (drivers, system files, updates, general tools) |
| 51 | tinyllama:latest | 74 | correct | 209 words; 4/8 diagnostic areas (event logs, drivers, power/hardware, general tools) |
| 52 | qwen2.5-coder:0.5b-base-q6_K | 68 | correct | 243 words; 3/8 diagnostic areas (event logs, updates, general tools) |
| 53 | qwen2.5-coder:0.5b-instruct-q3_K_L | 68 | correct | 162 words; 3/8 diagnostic areas (event logs, updates, general tools) |
| 54 | qwen2.5-coder:0.5b-instruct-q5_1 | 68 | correct | 483 words; 3/8 diagnostic areas (event logs, drivers, updates) |
| 55 | qwen2.5:0.5b-instruct-q3_K_L | 68 | correct | 429 words; 3/8 diagnostic areas (drivers, updates, general tools) |
| 56 | qwen2.5:0.5b-instruct-q3_K_S | 68 | correct | 312 words; 3/8 diagnostic areas (event logs, power/hardware, general tools) |
| 57 | qwen2:0.5b-instruct-q3_K_L | 68 | correct | 252 words; 3/8 diagnostic areas (power/hardware, updates, general tools) |
| 58 | smollm2:360m-instruct-q8_0 | 68 | correct | 369 words; 3/8 diagnostic areas (drivers, power/hardware, general tools) |
| 59 | smollm:360m-instruct-v0.2-q5_K_M | 68 | correct | 540 words; 3/8 diagnostic areas (system files, updates, general tools) |
| 60 | smollm:360m-instruct-v0.2-q8_0 | 68 | correct | 522 words; 3/8 diagnostic areas (drivers, system files, general tools) |
| 61 | gemma3:270m | 62 | correct | 855 words; 2/8 diagnostic areas (drivers, updates) |
| 62 | gemma3:270m-it-q8_0 | 62 | correct | 813 words; 2/8 diagnostic areas (drivers, general tools) |
| 63 | granite3-moe:1b-instruct-q3_K_S | 62 | correct | 2880 words; 2/8 diagnostic areas (event logs, updates) |
| 64 | granite3.1-moe:1b-instruct-q3_K_S | 62 | correct | 310 words; 2/8 diagnostic areas (event logs, general tools) |
| 65 | granite4:350m-h | 62 | correct | 233 words; 2/8 diagnostic areas (drivers, power/hardware) |
| 66 | qwen2.5-coder:0.5b-base-q4_K_S | 62 | correct | 386 words; 2/8 diagnostic areas (event logs, updates) |
| 67 | qwen2.5-coder:0.5b-base-q5_1 | 62 | correct | 279 words; 2/8 diagnostic areas (drivers, power/hardware) |
| 68 | qwen2.5-coder:0.5b-base-q5_K_M | 62 | correct | 258 words; 2/8 diagnostic areas (event logs, drivers) |
| 69 | qwen2.5-coder:0.5b-instruct-q3_K_S | 62 | correct | 442 words; 2/8 diagnostic areas (drivers, updates) |
| 70 | qwen2.5:0.5b-base-q3_K_M | 62 | correct | 285 words; 2/8 diagnostic areas (drivers, system files) |
| 71 | qwen2.5:0.5b-base-q8_0 | 62 | correct | 369 words; 2/8 diagnostic areas (crash record, general tools) |
| 72 | qwen2.5:0.5b-instruct-q5_0 | 62 | correct | 756 words; 2/8 diagnostic areas (safe mode, general tools) |
| 73 | qwen2.5:0.5b-instruct-q5_K_S | 62 | correct | 685 words; 2/8 diagnostic areas (system files, general tools) |
| 74 | qwen2.5:0.5b-instruct-q6_K | 62 | correct | 563 words; 2/8 diagnostic areas (event logs, system files) |
| 75 | qwen2:0.5b-instruct-q3_K_S | 62 | correct | 269 words; 2/8 diagnostic areas (drivers, general tools) |
| 76 | qwen2:0.5b-instruct-q4_0 | 62 | correct | 389 words; 2/8 diagnostic areas (drivers, updates) |
| 77 | qwen2:0.5b-instruct-q5_1 | 62 | correct | 240 words; 2/8 diagnostic areas (drivers, power/hardware) |
| 78 | qwen:0.5b-chat-v1.5-q3_K_S | 62 | correct | 164 words; 2/8 diagnostic areas (power/hardware, general tools) |
| 79 | qwen:0.5b-chat-v1.5-q4_1 | 62 | correct | 64 words; 2/8 diagnostic areas (drivers, power/hardware) |
| 80 | qwen:0.5b-chat-v1.5-q4_K_M | 62 | correct | 171 words; 2/8 diagnostic areas (drivers, power/hardware) |
| 81 | smollm2:135m-instruct-q5_K_M | 62 | correct | 283 words; 2/8 diagnostic areas (event logs, general tools) |
| 82 | smollm2:360m-instruct-q3_K_L | 62 | correct | 395 words; 2/8 diagnostic areas (drivers, updates) |
| 83 | smollm2:360m-instruct-q4_0 | 62 | correct | 303 words; 2/8 diagnostic areas (drivers, safe mode) |
| 84 | smollm2:360m-instruct-q6_K | 62 | correct | 203 words; 2/8 diagnostic areas (drivers, general tools) |
| 85 | smollm:135m-instruct-v0.2-q5_K_M | 62 | correct | 773 words; 2/8 diagnostic areas (system files, general tools) |
| 86 | smollm:360m-instruct-v0.2-q3_K_L | 62 | correct | 747 words; 2/8 diagnostic areas (system files, updates) |
| 87 | smollm:360m-instruct-v0.2-q5_0 | 62 | correct | 509 words; 2/8 diagnostic areas (system files, general tools) |
| 88 | smollm:360m-instruct-v0.2-q5_1 | 62 | correct | 739 words; 2/8 diagnostic areas (drivers, updates) |
| 89 | tinydolphin:1.1b-v2.8-q4_0 | 62 | correct | 260 words; 2/8 diagnostic areas (event logs, general tools) |
| 90 | tinyllama:1.1b-chat | 62 | correct | 309 words; 2/8 diagnostic areas (event logs, drivers) |
| 91 | tinyllama:1.1b-chat-v0.6-q2_K | 62 | correct | 139 words; 2/8 diagnostic areas (event logs, general tools) |
| 92 | tinyllama:1.1b-chat-v0.6-q3_K_L | 62 | correct | 312 words; 2/8 diagnostic areas (power/hardware, general tools) |
| 93 | tinyllama:1.1b-chat-v0.6-q3_K_S | 62 | correct | 374 words; 2/8 diagnostic areas (event logs, safe mode) |
| 94 | tinyllama:1.1b-chat-v0.6-q4_0 | 62 | correct | 316 words; 2/8 diagnostic areas (drivers, power/hardware) |
| 95 | tinyllama:chat | 62 | correct | 210 words; 2/8 diagnostic areas (event logs, power/hardware) |
| 96 | deepseek-coder:1.3b-instruct-q2_K | 56 | incorrect | 269 words; 1/8 diagnostic areas (event logs) |
| 97 | gemma3:270m-it-fp16 | 56 | incorrect | 751 words; 1/8 diagnostic areas (event logs) |
| 98 | qwen2.5-coder:0.5b-base | 56 | incorrect | 346 words; 1/8 diagnostic areas (power/hardware) |
| 99 | qwen2.5-coder:0.5b-base-q4_1 | 56 | incorrect | 191 words; 1/8 diagnostic areas (drivers) |
| 100 | qwen2.5-coder:0.5b-base-q4_K_M | 56 | incorrect | 118 words; 1/8 diagnostic areas (safe mode) |
| 101 | qwen2.5-coder:0.5b-base-q5_K_S | 56 | incorrect | 333 words; 1/8 diagnostic areas (safe mode) |
| 102 | qwen2.5:0.5b-base-q5_0 | 56 | incorrect | 88 words; 1/8 diagnostic areas (general tools) |
| 103 | qwen2.5:0.5b-base-q5_1 | 56 | incorrect | 2494 words; 1/8 diagnostic areas (general tools) |
| 104 | qwen2.5:0.5b-instruct | 56 | incorrect | 252 words; 1/8 diagnostic areas (general tools) |
| 105 | qwen2.5:0.5b-instruct-q4_K_M | 56 | incorrect | 378 words; 1/8 diagnostic areas (drivers) |
| 106 | qwen2:0.5b | 56 | incorrect | 236 words; 1/8 diagnostic areas (drivers) |
| 107 | qwen2:0.5b-instruct-q2_K | 56 | incorrect | 398 words; 1/8 diagnostic areas (power/hardware) |
| 108 | qwen2:0.5b-instruct-q4_1 | 56 | incorrect | 208 words; 1/8 diagnostic areas (drivers) |
| 109 | qwen2:0.5b-instruct-q4_K_M | 56 | incorrect | 279 words; 1/8 diagnostic areas (power/hardware) |
| 110 | qwen2:0.5b-instruct-q4_K_S | 56 | incorrect | 192 words; 1/8 diagnostic areas (drivers) |
| 111 | qwen2:0.5b-instruct-q5_K_S | 56 | incorrect | 214 words; 1/8 diagnostic areas (general tools) |
| 112 | qwen2:0.5b-instruct-q6_K | 56 | incorrect | 250 words; 1/8 diagnostic areas (power/hardware) |
| 113 | qwen2:0.5b-instruct-q8_0 | 56 | incorrect | 202 words; 1/8 diagnostic areas (updates) |
| 114 | qwen:0.5b-chat | 56 | incorrect | 120 words; 1/8 diagnostic areas (drivers) |
| 115 | qwen:0.5b-chat-v1.5-q3_K_L | 56 | incorrect | 198 words; 1/8 diagnostic areas (power/hardware) |
| 116 | qwen:0.5b-chat-v1.5-q5_1 | 56 | incorrect | 128 words; 1/8 diagnostic areas (power/hardware) |
| 117 | qwen:0.5b-chat-v1.5-q6_K | 56 | incorrect | 142 words; 1/8 diagnostic areas (updates) |
| 118 | qwen:0.5b-text-v1.5-q5_0 | 56 | incorrect | 108 words; 1/8 diagnostic areas (event logs) |
| 119 | qwen:0.5b-text-v1.5-q5_K_M | 56 | incorrect | 92 words; 1/8 diagnostic areas (power/hardware) |
| 120 | smollm2:135m-instruct-fp16 | 56 | incorrect | 165 words; 1/8 diagnostic areas (updates) |
| 121 | smollm2:135m-instruct-q4_K_M | 56 | incorrect | 326 words; 1/8 diagnostic areas (general tools) |
| 122 | smollm2:135m-instruct-q5_1 | 56 | incorrect | 222 words; 1/8 diagnostic areas (event logs) |
| 123 | smollm2:135m-instruct-q8_0 | 56 | incorrect | 291 words; 1/8 diagnostic areas (updates) |
| 124 | smollm2:360m-instruct-q3_K_M | 56 | incorrect | 233 words; 1/8 diagnostic areas (general tools) |
| 125 | smollm2:360m-instruct-q5_K_M | 56 | incorrect | 115 words; 1/8 diagnostic areas (updates) |
| 126 | smollm2:360m-instruct-q5_K_S | 56 | incorrect | 243 words; 1/8 diagnostic areas (general tools) |
| 127 | smollm:135m-base-v0.2-q6_K | 56 | incorrect | 1138 words; 1/8 diagnostic areas (drivers) |
| 128 | smollm:135m-instruct-v0.2-fp16 | 56 | incorrect | 527 words; 1/8 diagnostic areas (general tools) |
| 129 | smollm:135m-instruct-v0.2-q2_K | 56 | incorrect | 629 words; 1/8 diagnostic areas (drivers) |
| 130 | smollm:135m-instruct-v0.2-q3_K_L | 56 | incorrect | 523 words; 1/8 diagnostic areas (updates) |
| 131 | smollm:135m-instruct-v0.2-q5_0 | 56 | incorrect | 545 words; 1/8 diagnostic areas (drivers) |
| 132 | smollm:360m-instruct-v0.2-q4_K_S | 56 | incorrect | 446 words; 1/8 diagnostic areas (updates) |
| 133 | smollm:360m-instruct-v0.2-q6_K | 56 | incorrect | 1050 words; 1/8 diagnostic areas (updates) |
| 134 | tinydolphin:1.1b | 56 | incorrect | 211 words; 1/8 diagnostic areas (event logs) |
| 135 | tinydolphin:1.1b-v2.8-q3_K_L | 56 | incorrect | 169 words; 1/8 diagnostic areas (event logs) |
| 136 | tinydolphin:v2.8 | 56 | incorrect | 217 words; 1/8 diagnostic areas (general tools) |
| 137 | tinyllama:1.1b | 56 | incorrect | 173 words; 1/8 diagnostic areas (safe mode) |
| 138 | tinyllama:1.1b-chat-v1-q2_K | 56 | incorrect | 181 words; 1/8 diagnostic areas (general tools) |
| 139 | tinyllama:1.1b-chat-v1-q3_K_L | 56 | incorrect | 176 words; 1/8 diagnostic areas (general tools) |
| 140 | tinyllama:1.1b-chat-v1-q4_0 | 56 | incorrect | 270 words; 1/8 diagnostic areas (safe mode) |
| 141 | deepseek-r1:1.5b | 50 | incorrect | 193 words; 0/8 diagnostic areas () |
| 142 | gemma3:270m-it-qat | 50 | incorrect | 1097 words; 0/8 diagnostic areas () |
| 143 | granite3.1-moe:1b-instruct-q2_K | 50 | incorrect | 82 words; 0/8 diagnostic areas () |
| 144 | llama3.2:1b-instruct-q2_K | 50 | incorrect | 1596 words; 0/8 diagnostic areas () |
| 145 | qwen2.5:0.5b-base-q2_K | 50 | incorrect | 80 words; 0/8 diagnostic areas () |
| 146 | qwen2.5:0.5b-instruct-q2_K | 50 | incorrect | 125 words; 0/8 diagnostic areas () |
| 147 | qwen2:0.5b-instruct-q3_K_M | 50 | incorrect | 237 words; 0/8 diagnostic areas () |
| 148 | qwen2:0.5b-instruct-q5_0 | 50 | incorrect | 192 words; 0/8 diagnostic areas () |
| 149 | qwen2:0.5b-instruct-q5_K_M | 50 | incorrect | 214 words; 0/8 diagnostic areas () |
| 150 | qwen:0.5b-chat-v1.5-q3_K_M | 50 | incorrect | 178 words; 0/8 diagnostic areas () |
| 151 | qwen:0.5b-chat-v1.5-q4_0 | 50 | incorrect | 171 words; 0/8 diagnostic areas () |
| 152 | qwen:0.5b-chat-v1.5-q4_K_S | 50 | incorrect | 90 words; 0/8 diagnostic areas () |
| 153 | qwen:0.5b-chat-v1.5-q5_0 | 50 | incorrect | 147 words; 0/8 diagnostic areas () |
| 154 | qwen:0.5b-chat-v1.5-q5_K_M | 50 | incorrect | 122 words; 0/8 diagnostic areas () |
| 155 | qwen:0.5b-text-v1.5-q4_1 | 50 | incorrect | 86 words; 0/8 diagnostic areas () |
| 156 | smollm2:135m | 50 | incorrect | 293 words; 0/8 diagnostic areas () |
| 157 | smollm2:135m-instruct-q3_K_M | 50 | incorrect | 279 words; 0/8 diagnostic areas () |
| 158 | smollm2:135m-instruct-q3_K_S | 50 | incorrect | 325 words; 0/8 diagnostic areas () |
| 159 | smollm2:135m-instruct-q4_0 | 50 | incorrect | 135 words; 0/8 diagnostic areas () |
| 160 | smollm2:135m-instruct-q4_K_S | 50 | incorrect | 293 words; 0/8 diagnostic areas () |
| 161 | smollm2:135m-instruct-q5_0 | 50 | incorrect | 331 words; 0/8 diagnostic areas () |
| 162 | smollm2:135m-instruct-q5_K_S | 50 | incorrect | 374 words; 0/8 diagnostic areas () |
| 163 | smollm2:360m-instruct-q4_K_S | 50 | incorrect | 452 words; 0/8 diagnostic areas () |
| 164 | smollm2:360m-instruct-q5_0 | 50 | incorrect | 109 words; 0/8 diagnostic areas () |
| 165 | smollm:135m-instruct-v0.2-q3_K_M | 50 | incorrect | 595 words; 0/8 diagnostic areas () |
| 166 | smollm:135m-instruct-v0.2-q3_K_S | 50 | incorrect | 2270 words; 0/8 diagnostic areas () |
| 167 | smollm:135m-instruct-v0.2-q5_1 | 50 | incorrect | 536 words; 0/8 diagnostic areas () |
| 168 | smollm:360m-base-v0.2-q4_K_S | 50 | incorrect | 2196 words; 0/8 diagnostic areas () |
| 169 | smollm:360m-instruct-v0.2-q4_0 | 50 | incorrect | 439 words; 0/8 diagnostic areas () |
| 170 | tinydolphin:1.1b-v2.8-q3_K_M | 50 | incorrect | 120 words; 0/8 diagnostic areas () |
| 171 | tinydolphin:1.1b-v2.8-q3_K_S | 50 | incorrect | 101 words; 0/8 diagnostic areas () |
| 172 | tinydolphin:latest | 50 | incorrect | 138 words; 0/8 diagnostic areas () |
| 173 | tinyllama:1.1b-chat-v1-q3_K_M | 50 | incorrect | 271 words; 0/8 diagnostic areas () |
| 174 | tinyllama:1.1b-chat-v1-q3_K_S | 50 | incorrect | 291 words; 0/8 diagnostic areas () |
| 175 | yi-coder:1.5b-chat-q2_K | 50 | incorrect | 260 words; 0/8 diagnostic areas () |
| 176 | qwen2.5:0.5b-base-q3_K_S | 45 | incorrect | 55 words; 0/8 diagnostic areas () |
| 177 | qwen:0.5b-text-v1.5-q6_K | 45 | incorrect | 49 words; 0/8 diagnostic areas () |
| 178 | smollm2:360m-instruct-q5_1 | 42 | incorrect | 266 words; 2/8 diagnostic areas (event logs, general tools); no step structure |
| 179 | qwen2.5-coder:0.5b-base-q2_K | 40 | incorrect | 234057 words; 0/8 diagnostic areas () |
| 180 | qwen2.5-coder:0.5b-base-q4_0 | 40 | incorrect | 148121 words; 2/8 diagnostic areas (event logs, general tools) |
| 181 | qwen2.5-coder:0.5b-instruct-q5_0 | 40 | incorrect | 82012 words; 2/8 diagnostic areas (drivers, system files) |
| 182 | qwen2.5:0.5b-base | 40 | incorrect | 198010 words; 2/8 diagnostic areas (event logs, general tools) |
| 183 | qwen2.5:0.5b-base-q4_0 | 40 | incorrect | 163944 words; 2/8 diagnostic areas (event logs, drivers) |
| 184 | qwen2.5:0.5b-base-q4_1 | 40 | incorrect | 163927 words; 1/8 diagnostic areas (power/hardware) |
| 185 | qwen2.5:0.5b-base-q4_K_M | 40 | incorrect | 101726 words; 0/8 diagnostic areas () |
| 186 | qwen2.5:0.5b-base-q4_K_S | 40 | incorrect | 65593 words; 0/8 diagnostic areas () |
| 187 | qwen2:0.5b-instruct | 40 | incorrect | 277568 words; 1/8 diagnostic areas (general tools) |
| 188 | qwen:0.5b | 40 | incorrect | 3399 words; 0/8 diagnostic areas () |
| 189 | qwen:0.5b-text-v1.5-q4_K_M | 40 | incorrect | 4831 words; 0/8 diagnostic areas () |
| 190 | reader-lm:0.5b-q2_K | 40 | incorrect | 262205 words; 0/8 diagnostic areas () |
| 191 | reader-lm:0.5b-q5_1 | 40 | incorrect | 436920 words; 1/8 diagnostic areas (drivers) |
| 192 | smollm2:360m-instruct-q2_K | 40 | incorrect | 58503 words; 2/8 diagnostic areas (system files, power/hardware) |
| 193 | smollm2:360m-instruct-q3_K_S | 40 | incorrect | 61202 words; 1/8 diagnostic areas (drivers) |
| 194 | smollm2:360m-instruct-q4_1 | 40 | incorrect | 6413 words; 1/8 diagnostic areas (general tools) |
| 195 | smollm:135m | 40 | incorrect | 7544 words; 0/8 diagnostic areas () |
| 196 | smollm:135m-base-v0.2-q2_K | 40 | incorrect | 3112 words; 0/8 diagnostic areas () |
| 197 | smollm:135m-base-v0.2-q5_K_M | 40 | incorrect | 11382 words; 0/8 diagnostic areas () |
| 198 | smollm:135m-instruct-v0.2-q4_1 | 40 | incorrect | 15710 words; 2/8 diagnostic areas (drivers, updates) |
| 199 | smollm:135m-instruct-v0.2-q4_K_M | 40 | incorrect | 10292 words; 0/8 diagnostic areas () |
| 200 | smollm:135m-instruct-v0.2-q4_K_S | 40 | incorrect | 13333 words; 0/8 diagnostic areas () |
| 201 | smollm:135m-instruct-v0.2-q5_K_S | 40 | incorrect | 14000 words; 0/8 diagnostic areas () |
| 202 | smollm:135m-instruct-v0.2-q6_K | 40 | incorrect | 11505 words; 3/8 diagnostic areas (drivers, updates, general tools) |
| 203 | smollm:135m-instruct-v0.2-q8_0 | 40 | incorrect | 14108 words; 1/8 diagnostic areas (general tools) |
| 204 | smollm:360m-base-v0.2-q4_1 | 40 | incorrect | 13788 words; 0/8 diagnostic areas () |
| 205 | smollm:360m-instruct-v0.2-q2_K | 40 | incorrect | 13485 words; 1/8 diagnostic areas (updates) |
| 206 | smollm:360m-instruct-v0.2-q3_K_M | 40 | incorrect | 11576 words; 2/8 diagnostic areas (updates, general tools) |
| 207 | smollm:360m-instruct-v0.2-q3_K_S | 40 | incorrect | 12942 words; 2/8 diagnostic areas (system files, updates) |
| 208 | smollm:360m-instruct-v0.2-q4_1 | 40 | incorrect | 12352 words; 2/8 diagnostic areas (system files, updates) |
| 209 | smollm:360m-instruct-v0.2-q4_K_M | 40 | incorrect | 15018 words; 1/8 diagnostic areas (drivers) |
| 210 | smollm:360m-instruct-v0.2-q5_K_S | 40 | incorrect | 12068 words; 0/8 diagnostic areas () |
| 211 | tinyllama:1.1b-chat-v0.6-q3_K_M | 40 | incorrect | 14759 words; 2/8 diagnostic areas (drivers, power/hardware) |
| 212 | smollm2:135m-instruct-q4_1 | 36 | incorrect | 106 words; 1/8 diagnostic areas (updates); no step structure |
| 213 | functiongemma:270m-it-q8_0 | 30 | incorrect | 42 words; 0/8 diagnostic areas (); no step structure |
| 214 | functiongemma:latest | 30 | incorrect | 50 words; 0/8 diagnostic areas (); no step structure |
| 215 | qwen2.5-coder:0.5b-base-q3_K_M | 30 | incorrect | 27 words; 0/8 diagnostic areas (); no step structure |
| 216 | qwen2.5:0.5b-base-q5_K_S | 30 | incorrect | 250578 words; 0/8 diagnostic areas (); no step structure |
| 217 | qwen:0.5b-chat-v1.5-q5_K_S | 30 | incorrect | 53 words; 0/8 diagnostic areas (); no step structure |
| 218 | qwen:0.5b-text-v1.5-q2_K | 30 | incorrect | 1265 words; 0/8 diagnostic areas (); no step structure |
| 219 | qwen:0.5b-text-v1.5-q4_K_S | 30 | incorrect | 77 words; 0/8 diagnostic areas (); no step structure |
| 220 | qwen:0.5b-text-v1.5-q5_K_S | 30 | incorrect | 7170 words; 0/8 diagnostic areas (); no step structure |
| 221 | reader-lm:0.5b-q3_K_L | 30 | incorrect | 1031 words; 0/8 diagnostic areas (); no step structure |
| 222 | reader-lm:0.5b-q3_K_S | 30 | incorrect | 560217 words; 0/8 diagnostic areas (); no step structure |
| 223 | reader-lm:0.5b-q4_1 | 30 | incorrect | 4904 words; 0/8 diagnostic areas (); no step structure |
| 224 | reader-lm:0.5b-q4_K_S | 30 | incorrect | 91 words; 0/8 diagnostic areas (); no step structure |
| 225 | reader-lm:0.5b-q5_0 | 30 | incorrect | 15 words; 0/8 diagnostic areas (); no step structure |
| 226 | reader-lm:0.5b-q5_K_M | 30 | incorrect | 342199 words; 0/8 diagnostic areas (); no step structure |
| 227 | reader-lm:0.5b-q6_K | 30 | incorrect | 152488 words; 0/8 diagnostic areas (); no step structure |
| 228 | smollm2:135m-instruct-q3_K_L | 30 | incorrect | 328 words; 0/8 diagnostic areas (); no step structure |
| 229 | smollm2:135m-instruct-q6_K | 30 | incorrect | 80 words; 0/8 diagnostic areas (); no step structure |
| 230 | smollm:135m-base-v0.2-fp16 | 30 | incorrect | 14014 words; 0/8 diagnostic areas (); no step structure |
| 231 | smollm:135m-base-v0.2-q3_K_L | 30 | incorrect | 15663 words; 0/8 diagnostic areas (); no step structure |
| 232 | smollm:135m-base-v0.2-q3_K_M | 30 | incorrect | 6834 words; 0/8 diagnostic areas (); no step structure |
| 233 | smollm:135m-base-v0.2-q3_K_S | 30 | incorrect | 16387 words; 0/8 diagnostic areas (); no step structure |
| 234 | smollm:135m-base-v0.2-q4_0 | 30 | incorrect | 15665 words; 0/8 diagnostic areas (); no step structure |
| 235 | smollm:135m-base-v0.2-q4_1 | 30 | incorrect | 14793 words; 0/8 diagnostic areas (); no step structure |
| 236 | smollm:135m-base-v0.2-q4_K_M | 30 | incorrect | 16866 words; 0/8 diagnostic areas (); no step structure |
| 237 | smollm:135m-base-v0.2-q4_K_S | 30 | incorrect | 16031 words; 0/8 diagnostic areas (); no step structure |
| 238 | smollm:135m-base-v0.2-q5_0 | 30 | incorrect | 15753 words; 0/8 diagnostic areas (); no step structure |
| 239 | smollm:135m-base-v0.2-q5_1 | 30 | incorrect | 11947 words; 0/8 diagnostic areas (); no step structure |
| 240 | smollm:135m-base-v0.2-q8_0 | 30 | incorrect | 13312 words; 0/8 diagnostic areas (); no step structure |
| 241 | smollm:135m-instruct-v0.2-q4_0 | 30 | incorrect | 16117 words; 0/8 diagnostic areas (); no step structure |
| 242 | smollm:360m-base-v0.2-q3_K_L | 30 | incorrect | 15360 words; 0/8 diagnostic areas (); no step structure |
| 243 | smollm:360m-base-v0.2-q3_K_S | 30 | incorrect | 15823 words; 0/8 diagnostic areas (); no step structure |
| 244 | smollm:360m-base-v0.2-q5_0 | 30 | incorrect | 17811 words; 0/8 diagnostic areas (); no step structure |
| 245 | smollm:360m-base-v0.2-q5_1 | 30 | incorrect | 13813 words; 0/8 diagnostic areas (); no step structure |
| 246 | smollm:360m-base-v0.2-q5_K_M | 30 | incorrect | 2928 words; 0/8 diagnostic areas (); no step structure |
| 247 | smollm:360m-base-v0.2-q5_K_S | 30 | incorrect | 27 words; 0/8 diagnostic areas (); no step structure |
| 248 | smollm:360m-base-v0.2-q6_K | 30 | incorrect | 15092 words; 0/8 diagnostic areas (); no step structure |
| 249 | deepseek-coder:1.3b-base-q2_K | 0 | incorrect | degenerate: template tokens or code fragments |
| 250 | functiongemma:270m | 0 | incorrect | off topic: not about diagnosing reboots |
| 251 | functiongemma:270m-it-fp16 | 0 | incorrect | off topic: not about diagnosing reboots |
| 252 | granite3-moe:1b-instruct-q2_K | 0 | incorrect | off topic: not about diagnosing reboots |
| 253 | llama3.2:1b-text-q2_K | 0 | incorrect | degenerate: template tokens or code fragments |
| 254 | qwen2.5-coder:0.5b-instruct-q2_K | 0 | incorrect | off topic: not about diagnosing reboots |
| 255 | qwen2.5-coder:0.5b-instruct-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 256 | qwen2.5-coder:0.5b-instruct-q4_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 257 | qwen2.5-coder:0.5b-instruct-q5_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 258 | qwen2.5-coder:0.5b-instruct-q6_K | 0 | incorrect | off topic: not about diagnosing reboots |
| 259 | qwen2.5:0.5b | 0 | incorrect | off topic: not about diagnosing reboots |
| 260 | qwen2.5:0.5b-base-q3_K_L | 0 | incorrect | off topic: not about diagnosing reboots |
| 261 | qwen2.5:0.5b-instruct-q4_1 | 0 | incorrect | off topic: not about diagnosing reboots |
| 262 | qwen:0.5b-chat-v1.5-q2_K | 0 | incorrect | off topic: not about diagnosing reboots |
| 263 | qwen:0.5b-text | 0 | incorrect | off topic: not about diagnosing reboots |
| 264 | qwen:0.5b-text-v1.5-q3_K_L | 0 | incorrect | off topic: not about diagnosing reboots |
| 265 | qwen:0.5b-text-v1.5-q3_K_M | 0 | incorrect | off topic: not about diagnosing reboots |
| 266 | qwen:0.5b-text-v1.5-q3_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 267 | qwen:0.5b-text-v1.5-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 268 | qwen:0.5b-text-v1.5-q5_1 | 0 | incorrect | off topic: not about diagnosing reboots |
| 269 | reader-lm:0.5b | 0 | incorrect | degenerate: echoes the prompt |
| 270 | reader-lm:0.5b-q3_K_M | 0 | incorrect | off topic: not about diagnosing reboots |
| 271 | reader-lm:0.5b-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 272 | reader-lm:0.5b-q4_K_M | 0 | incorrect | degenerate: echoes the prompt |
| 273 | reader-lm:0.5b-q5_K_S | 0 | incorrect | degenerate: echoes the prompt |
| 274 | reader-lm:0.5b-q8_0 | 0 | incorrect | degenerate: echoes the prompt |
| 275 | smollm2:135m-instruct-q2_K | 0 | incorrect | off topic: not about diagnosing reboots |
| 276 | smollm2:360m-instruct-q4_K_M | 0 | incorrect | off topic: not about diagnosing reboots |
| 277 | smollm:135m-base-v0.2-q5_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 278 | smollm:360m-base-v0.2-q2_K | 0 | incorrect | off topic: not about diagnosing reboots |
| 279 | smollm:360m-base-v0.2-q3_K_M | 0 | incorrect | off topic: not about diagnosing reboots |
| 280 | smollm:360m-base-v0.2-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 281 | smollm:360m-base-v0.2-q4_K_M | 0 | incorrect | off topic: not about diagnosing reboots |
| 282 | smollm:360m-base-v0.2-q8_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 283 | starcoder2:15b | 0 | incorrect | off topic: not about diagnosing reboots |
| 284 | starcoder:15b | 0 | incorrect | degenerate: template tokens or code fragments |
| 285 | starcoder:1b | 0 | incorrect | degenerate: template tokens or code fragments |
| 286 | starcoder:1b-base-q2_K | 0 | incorrect | degenerate: template tokens or code fragments |
| 287 | starcoder:1b-base-q3_K_S | 0 | incorrect | degenerate: template tokens or code fragments |
| 288 | starcoder:3b | 0 | incorrect | degenerate: template tokens or code fragments |
| 289 | starcoder:7b | 0 | incorrect | degenerate: template tokens or code fragments |
| 290 | tinydolphin:1.1b-v2.8-q2_K | 0 | incorrect | off topic: not about diagnosing reboots |
| 291 | yi-coder:1.5b-base-q2_K | 0 | incorrect | degenerate: template tokens or code fragments |

## Ungradable

- inkling-2-mini - empty response or no output
- tinyllama:v0.6 - empty response or no output
- tinyllama:v1 - empty response or no output
- tinydolphin:1.1b-v2.8-q4_K_S - empty response or no output
- llama3.2:1b-instruct-q3_K_S - empty response or no output
- llama3.2:1b-text-q3_K_S - empty response or no output
- tinyllama:1.1b-chat-v0.6-q4_K_S - empty response or no output
- tinyllama:1.1b-chat-v1-q4_K_S - empty response or no output
- deepseek-coder:1.3b-base-q3_K_S - empty response or no output
- deepseek-coder:1.3b-instruct-q3_K_S - empty response or no output
- granite3-moe:1b-instruct-q3_K_M - empty response or no output
- starcoder:1b-base-q3_K_M - empty response or no output
- qwen:0.5b-chat-v1.5-q8_0 - empty response or no output
- qwen:0.5b-text-v1.5-q8_0 - empty response or no output
- llama-guard3:1b-q2_K - empty response or no output
- tinydolphin:1.1b-v2.8-q4_K_M - empty response or no output
- tinyllama:1.1b-chat-v0.6-q4_K_M - empty response or no output
- tinyllama:1.1b-chat-v1-q4_K_M - empty response or no output
- granite3.1-moe:1b-instruct-q3_K_M - empty response or no output
- smollm2:1.7b-instruct-q2_K - empty response or no output
- smollm:1.7b-base-v0.2-q2_K - empty response or no output
- smollm:1.7b-instruct-v0.2-q2_K - empty response or no output
- qwen2-math:1.5b-instruct-q2_K - empty response or no output
- qwen2.5-coder:1.5b-base-q2_K - empty response or no output
- qwen2.5-coder:1.5b-instruct-q2_K - empty response or no output
- qwen2.5:1.5b-instruct-q2_K - empty response or no output
- qwen2:1.5b-instruct-q2_K - empty response or no output
- reader-lm:1.5b-q2_K - empty response or no output
- llama3.2:1b-instruct-q3_K_M - empty response or no output
- llama3.2:1b-text-q3_K_M - empty response or no output
- stablelm2:1.6b-chat-q2_K - empty response or no output
- stablelm2:1.6b-q2_K - empty response or no output
- stablelm2:1.6b-zephyr-q2_K - empty response or no output
- tinydolphin:1.1b-v2.8-q4_1 - empty response or no output
- tinyllama:1.1b-chat-v0.6-q4_1 - empty response or no output
- tinyllama:1.1b-chat-v1-q4_1 - empty response or no output
- deepseek-coder:1.3b-base-q3_K_M - empty response or no output
- deepseek-coder:1.3b-instruct-q3_K_M - empty response or no output
- granite4:350m - empty response or no output
- granite4:350m-bf16 - empty response or no output
- granite3-moe:1b-instruct-q3_K_L - empty response or no output
- starcoder:1b-base-q3_K_L - empty response or no output
- yi-coder:1.5b-base-q3_K_S - empty response or no output
- yi-coder:1.5b-chat-q3_K_S - empty response or no output
- granite3.1-moe:1b-instruct-q3_K_L - empty response or no output
- smollm2:360m - empty response or no output
- smollm2:360m-instruct-fp16 - empty response or no output
- smollm:360m-base-v0.2-fp16 - empty response or no output
- smollm:360m-instruct-v0.2-fp16 - empty response or no output
- starcoder:1b-base - empty response or no output
- starcoder:1b-base-q4_0 - empty response or no output
- lfm2.5-thinking:1.2b - empty response or no output
- lfm2.5-thinking:1.2b-q4_K_M - empty response or no output
- llama3.2:1b-instruct-q3_K_L - empty response or no output
- llama3.2:1b-text-q3_K_L - empty response or no output
- starcoder:1b-base-q4_K_S - empty response or no output
- sailor2:1b-chat-q4_K_M - empty response or no output
- deepseek-coder:1.3b-base-q3_K_L - empty response or no output
- deepseek-coder:1.3b-instruct-q3_K_L - empty response or no output
- llama-guard3:1b-q3_K_S - empty response or no output
- qwen2-math:1.5b-instruct-q3_K_S - empty response or no output
- qwen2.5-coder:1.5b-base-q3_K_S - empty response or no output
- qwen2.5-coder:1.5b-instruct-q3_K_S - empty response or no output
- qwen2.5:1.5b-instruct-q3_K_S - empty response or no output
- qwen2:1.5b-instruct-q3_K_S - empty response or no output
- reader-lm:1.5b-q3_K_S - empty response or no output
- tinydolphin:1.1b-v2.8-q5_0 - empty response or no output
- tinydolphin:1.1b-v2.8-q5_K_S - empty response or no output
- tinyllama:1.1b-chat-v0.6-q5_0 - empty response or no output
- tinyllama:1.1b-chat-v0.6-q5_K_S - empty response or no output
- tinyllama:1.1b-chat-v1-q5_0 - empty response or no output
- tinyllama:1.1b-chat-v1-q5_K_S - empty response or no output
- granite3-moe:1b-instruct-q4_0 - empty response or no output
- llama3.2:1b-instruct-q4_0 - empty response or no output
- llama3.2:1b-text-q4_0 - empty response or no output
- internlm2:1.8b-chat-v2.5-q2_K - empty response or no output
- granite3-moe:1b-instruct-q4_K_S - empty response or no output
- deepseek-coder:1.3b - empty response or no output
- deepseek-coder:1.3b-base - empty response or no output
- deepseek-coder:1.3b-base-q4_0 - empty response or no output
- deepseek-coder:1.3b-instruct - empty response or no output
- deepseek-coder:1.3b-instruct-q4_0 - empty response or no output
- deepseek-coder:base - empty response or no output
- deepseek-coder:instruct - empty response or no output
- deepseek-coder:latest - empty response or no output
- llama3.2:1b-instruct-q4_K_S - empty response or no output
- llama3.2:1b-text-q4_K_S - empty response or no output
- smollm2:1.7b-instruct-q3_K_S - empty response or no output
- smollm:1.7b-base-v0.2-q3_K_S - empty response or no output
- smollm:1.7b-instruct-v0.2-q3_K_S - empty response or no output
- granite3.1-moe:1b-instruct-q4_0 - empty response or no output
- tinydolphin:1.1b-v2.8-q5_K_M - empty response or no output
- tinyllama:1.1b-chat-v0.6-q5_K_M - empty response or no output
- tinyllama:1.1b-chat-v1-q5_K_M - empty response or no output
- yi-coder:1.5b-base-q3_K_M - empty response or no output
- yi-coder:1.5b-chat-q3_K_M - empty response or no output
- granite3.1-moe:1b-instruct-q4_K_S - empty response or no output
- stablelm2:1.6b-chat-q3_K_S - empty response or no output
- stablelm2:1.6b-q3_K_S - empty response or no output
- stablelm2:1.6b-zephyr-q3_K_S - empty response or no output
- starcoder:1b-base-q4_K_M - empty response or no output
- starcoder:1b-base-q4_1 - empty response or no output
- llama-guard3:1b-q3_K_M - empty response or no output
- gemma3:1b - empty response or no output
- gemma3:1b-it-q4_K_M - empty response or no output
- llama3.2:1b-instruct-q4_K_M - empty response or no output
- llama3.2:1b-text-q4_K_M - empty response or no output
- deepseek-coder:1.3b-base-q4_K_S - empty response or no output
- deepseek-coder:1.3b-instruct-q4_K_S - empty response or no output
- granite3-moe:1b - empty response or no output
- granite3-moe:1b-instruct-q4_K_M - empty response or no output
- granite3-moe:latest - empty response or no output
- qwen2-math:1.5b-instruct-q3_K_M - empty response or no output
- qwen2.5-coder:1.5b-base-q3_K_M - empty response or no output
- qwen2.5-coder:1.5b-instruct-q3_K_M - empty response or no output
- qwen2.5:1.5b-instruct-q3_K_M - empty response or no output
- qwen2:1.5b-instruct-q3_K_M - empty response or no output
- reader-lm:1.5b-q3_K_M - empty response or no output
- yi-coder:1.5b-base-q3_K_L - empty response or no output
- yi-coder:1.5b-chat-q3_K_L - empty response or no output
- tinydolphin:1.1b-v2.8-q5_1 - empty response or no output
- llama3.2:1b-instruct-q4_1 - empty response or no output
- llama3.2:1b-text-q4_1 - empty response or no output
- qwen3:0.6b-q8_0 - empty response or no output
- tinyllama:1.1b-chat-v0.6-q5_1 - empty response or no output
- tinyllama:1.1b-chat-v1-q5_1 - empty response or no output
- granite3.1-moe:1b-instruct-q4_K_M - empty response or no output
- llama-guard3:1b-q3_K_L - empty response or no output
- granite3-moe:1b-instruct-q4_1 - empty response or no output
- qwen:1.8b-chat-q2_K - empty response or no output
