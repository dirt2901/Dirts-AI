# Evaluation report - ai-results/7940/results/ollama-run-20261211-063742209-65c3-outputs

Generated 2026-12-13T18:00:06 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261211-063742209-65c3-outputs`
- Prompt: make a plan to find the cause of a reboot on windows 11
- Graded: 192, ungradable: 1
- Average score: 57.7
- Verdicts: correct 85, incorrect 107

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | bonsai-2:27b | 98 | correct | 941 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 2 | bonsai-2:4b | 98 | correct | 1030 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 3 | bonsai-2:9b | 98 | correct | 933 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 4 | deepseek-coder-v2:16b | 98 | correct | 552 words; 8/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 5 | deepseek-r1:70b | 98 | correct | 380 words; 8/8 diagnostic areas (event logs, crash record, drivers, system files...) |
| 6 | deepseek-r1:8b | 98 | correct | 760 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 7 | gemma4:12b | 98 | correct | 764 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 8 | gemma4:e4b | 98 | correct | 1104 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 9 | gpt-oss-safeguard:20b | 98 | correct | 1107 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 10 | gpt-oss:20b | 98 | correct | 1088 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 11 | granite4.1:30b | 98 | correct | 750 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 12 | granite4.1:3b | 98 | correct | 588 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 13 | inkling-2-mini:latest | 98 | correct | 652 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 14 | laguna-xs-2.1:latest | 98 | correct | 1075 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 15 | lfm2.5:24b | 98 | correct | 1022 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 16 | lfm2.5:8b | 98 | correct | 906 words; 8/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 17 | mimo-v2.6:latest | 98 | correct | 604 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 18 | muse-glimmer:latest | 98 | correct | 636 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 19 | nemotron-3.5-lightning:latest | 98 | correct | 807 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 20 | ornith-1.5:35b | 98 | correct | 602 words; 8/8 diagnostic areas (event logs, crash record, drivers, system files...) |
| 21 | ornith:35b | 98 | correct | 669 words; 8/8 diagnostic areas (event logs, crash record, drivers, system files...) |
| 22 | qwen2.5-coder:32b | 98 | correct | 719 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 23 | qwen3-coder-next:latest | 98 | correct | 658 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 24 | qwen3.5:27b | 98 | correct | 965 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 25 | qwen3.5:2b | 98 | correct | 925 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 26 | qwen3.5:35b | 98 | correct | 1121 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 27 | qwen3.5:4b | 98 | correct | 1037 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 28 | qwen3.5:9b | 98 | correct | 826 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 29 | qwen3.6:27b | 98 | correct | 1164 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 30 | qwen3.6:35b | 98 | correct | 897 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 31 | qwen3.8:latest | 98 | correct | 974 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 32 | qwen3:14b | 98 | correct | 662 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 33 | qwen3:30b | 98 | correct | 1148 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 34 | qwen3:32b | 98 | correct | 803 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 35 | qwen3:8b | 98 | correct | 824 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 36 | ripple-preview:latest | 98 | correct | 823 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 37 | flint:latest | 92 | correct | 857 words; 7/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 38 | gemma4:e2b | 92 | correct | 908 words; 7/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 39 | granite4.1:8b | 92 | correct | 647 words; 7/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 40 | ornith-1.5:9b | 92 | correct | 481 words; 7/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 41 | qwen2.5-coder:7b | 92 | correct | 565 words; 7/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 42 | qwen3:1.7b | 92 | correct | 639 words; 7/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 43 | qwen3:4b | 92 | correct | 925 words; 7/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 44 | deepseek-r1:14b | 86 | correct | 416 words; 6/8 diagnostic areas (event logs, memory, drivers, power/hardware...) |
| 45 | deepseek-r1:32b | 86 | correct | 298 words; 6/8 diagnostic areas (event logs, memory, drivers, power/hardware...) |
| 46 | glm-4.7-flash:latest | 86 | correct | 793 words; 6/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 47 | lfm3:latest | 86 | correct | 1154 words; 6/8 diagnostic areas (event logs, drivers, system files, updates...) |
| 48 | ornith:9b | 86 | correct | 306 words; 6/8 diagnostic areas (event logs, crash record, drivers, power/hardware...) |
| 49 | qwen2:0.5b-instruct-q3_K_S | 86 | correct | 576 words; 6/8 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 50 | qwen3.5:0.8b | 86 | correct | 783 words; 6/8 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 51 | qwen3:0.6b | 86 | correct | 340 words; 6/8 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 52 | granite4.2:30b | 85 | correct | 1927 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 53 | granite4.2:3b | 85 | correct | 1676 words; 7/8 diagnostic areas (event logs, crash record, drivers, system files...) |
| 54 | granite4.2:8b | 85 | correct | 2092 words; 7/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 55 | nemotron-3.5-bolt:latest | 85 | correct | 1312 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 56 | nemotron-cascade-2:latest | 85 | correct | 2371 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 57 | nemotron3:latest | 85 | correct | 1943 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 58 | north-mini-code-1.0:latest | 85 | correct | 2050 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 59 | bonsai-2:2b | 80 | correct | 729 words; 5/8 diagnostic areas (crash record, drivers, system files, power/hardware...) |
| 60 | deepseek-r1:7b | 80 | correct | 424 words; 5/8 diagnostic areas (event logs, drivers, system files, safe mode...) |
| 61 | gemma3:270m | 80 | correct | 1192 words; 5/8 diagnostic areas (drivers, system files, power/hardware, updates...) |
| 62 | lfm2.5-thinking:latest | 80 | correct | 652 words; 5/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 63 | qwen2.5-coder:0.5b-base-q4_0 | 80 | correct | 311 words; 5/8 diagnostic areas (event logs, drivers, system files, updates...) |
| 64 | qwen2.5:0.5b-instruct-q4_0 | 80 | correct | 856 words; 5/8 diagnostic areas (event logs, system files, updates, safe mode...) |
| 65 | qwen3-next:latest | 78 | correct | 1443 words; 8/8 diagnostic areas (event logs, crash record, drivers, system files...); no step structure |
| 66 | qwen2.5-coder:0.5b-instruct-q3_K_M | 74 | correct | 356 words; 4/8 diagnostic areas (event logs, drivers, system files, general tools) |
| 67 | qwen2.5-coder:14b | 74 | correct | 758 words; 4/8 diagnostic areas (event logs, power/hardware, updates, general tools) |
| 68 | qwen2.5-coder:3b | 74 | correct | 322 words; 4/8 diagnostic areas (event logs, drivers, power/hardware, general tools) |
| 69 | gemma3:270m-it-q8_0 | 68 | correct | 1111 words; 3/8 diagnostic areas (drivers, system files, power/hardware) |
| 70 | qwen2.5-coder:0.5b-base-q3_K_M | 68 | correct | 314 words; 3/8 diagnostic areas (drivers, updates, safe mode) |
| 71 | qwen2.5-coder:0.5b-instruct-q3_K_S | 68 | correct | 417 words; 3/8 diagnostic areas (event logs, drivers, general tools) |
| 72 | qwen2.5:0.5b-base-q2_K | 68 | correct | 288 words; 3/8 diagnostic areas (event logs, drivers, general tools) |
| 73 | gemma3:270m-it-qat | 62 | correct | 1155 words; 2/8 diagnostic areas (updates, general tools) |
| 74 | qwen2.5-coder:0.5b-base-q2_K | 62 | correct | 344 words; 2/8 diagnostic areas (event logs, general tools) |
| 75 | qwen2.5-coder:1.5b | 62 | correct | 236 words; 2/8 diagnostic areas (event logs, drivers) |
| 76 | qwen2.5:0.5b-base-q4_0 | 62 | correct | 450 words; 2/8 diagnostic areas (event logs, general tools) |
| 77 | qwen2:0.5b-instruct | 62 | correct | 406 words; 2/8 diagnostic areas (drivers, updates) |
| 78 | qwen2:0.5b-instruct-q3_K_M | 62 | correct | 248 words; 2/8 diagnostic areas (system files, power/hardware) |
| 79 | qwen2:0.5b-instruct-q4_0 | 62 | correct | 557 words; 2/8 diagnostic areas (drivers, updates) |
| 80 | smollm2:135m-instruct-q8_0 | 62 | correct | 365 words; 2/8 diagnostic areas (drivers, power/hardware) |
| 81 | smollm2:360m-instruct-q2_K | 62 | correct | 461 words; 2/8 diagnostic areas (event logs, system files) |
| 82 | smollm2:360m-instruct-q5_0 | 62 | correct | 371 words; 2/8 diagnostic areas (updates, general tools) |
| 83 | smollm:135m-instruct-v0.2-q5_1 | 62 | correct | 500 words; 2/8 diagnostic areas (system files, general tools) |
| 84 | smollm:360m-instruct-v0.2-q5_0 | 62 | correct | 542 words; 2/8 diagnostic areas (system files, general tools) |
| 85 | smollm:360m-instruct-v0.2-q5_K_S | 62 | correct | 759 words; 2/8 diagnostic areas (event logs, general tools) |
| 86 | deepseek-r1:1.5b | 56 | incorrect | 336 words; 1/8 diagnostic areas (power/hardware) |
| 87 | qwen2.5:0.5b-base-q3_K_S | 56 | incorrect | 126 words; 1/8 diagnostic areas (safe mode) |
| 88 | qwen2:0.5b | 56 | incorrect | 411 words; 1/8 diagnostic areas (drivers) |
| 89 | reader-lm:0.5b | 56 | incorrect | 895 words; 1/8 diagnostic areas (power/hardware) |
| 90 | smollm2:135m-instruct-fp16 | 56 | incorrect | 315 words; 1/8 diagnostic areas (updates) |
| 91 | smollm2:135m-instruct-q3_K_S | 56 | incorrect | 347 words; 1/8 diagnostic areas (general tools) |
| 92 | smollm2:135m-instruct-q4_K_S | 56 | incorrect | 227 words; 1/8 diagnostic areas (drivers) |
| 93 | smollm2:135m-instruct-q5_K_M | 56 | incorrect | 403 words; 1/8 diagnostic areas (general tools) |
| 94 | smollm2:135m-instruct-q5_K_S | 56 | incorrect | 163 words; 1/8 diagnostic areas (drivers) |
| 95 | smollm2:360m-instruct-q3_K_L | 56 | incorrect | 321 words; 1/8 diagnostic areas (general tools) |
| 96 | smollm2:360m-instruct-q4_1 | 56 | incorrect | 255 words; 1/8 diagnostic areas (general tools) |
| 97 | smollm2:360m-instruct-q4_K_M | 56 | incorrect | 129 words; 1/8 diagnostic areas (updates) |
| 98 | smollm2:360m-instruct-q4_K_S | 56 | incorrect | 240 words; 1/8 diagnostic areas (updates) |
| 99 | smollm2:360m-instruct-q5_1 | 56 | incorrect | 259 words; 1/8 diagnostic areas (power/hardware) |
| 100 | smollm2:360m-instruct-q5_K_S | 56 | incorrect | 199 words; 1/8 diagnostic areas (general tools) |
| 101 | smollm:135m-instruct-v0.2-fp16 | 56 | incorrect | 934 words; 1/8 diagnostic areas (general tools) |
| 102 | smollm:135m-instruct-v0.2-q4_K_M | 56 | incorrect | 712 words; 1/8 diagnostic areas (drivers) |
| 103 | smollm:135m-instruct-v0.2-q5_0 | 56 | incorrect | 500 words; 1/8 diagnostic areas (general tools) |
| 104 | smollm:135m-instruct-v0.2-q5_K_M | 56 | incorrect | 848 words; 1/8 diagnostic areas (power/hardware) |
| 105 | smollm:135m-instruct-v0.2-q8_0 | 56 | incorrect | 655 words; 1/8 diagnostic areas (general tools) |
| 106 | smollm:360m-instruct-v0.2-q2_K | 56 | incorrect | 542 words; 1/8 diagnostic areas (safe mode) |
| 107 | smollm:360m-instruct-v0.2-q3_K_L | 56 | incorrect | 587 words; 1/8 diagnostic areas (updates) |
| 108 | smollm:360m-instruct-v0.2-q4_K_S | 56 | incorrect | 480 words; 1/8 diagnostic areas (general tools) |
| 109 | smollm:360m-instruct-v0.2-q5_1 | 56 | incorrect | 740 words; 1/8 diagnostic areas (general tools) |
| 110 | qwen2:0.5b-instruct-q2_K | 50 | incorrect | 331 words; 0/8 diagnostic areas () |
| 111 | qwen:0.5b-chat-v1.5-q2_K | 50 | incorrect | 116 words; 0/8 diagnostic areas () |
| 112 | qwen:0.5b-chat-v1.5-q3_K_M | 50 | incorrect | 138 words; 0/8 diagnostic areas () |
| 113 | qwen:0.5b-chat-v1.5-q3_K_S | 50 | incorrect | 129 words; 0/8 diagnostic areas () |
| 114 | smollm2:135m | 50 | incorrect | 507 words; 0/8 diagnostic areas () |
| 115 | smollm2:135m-instruct-q2_K | 50 | incorrect | 123 words; 0/8 diagnostic areas () |
| 116 | smollm2:135m-instruct-q3_K_L | 50 | incorrect | 332 words; 0/8 diagnostic areas () |
| 117 | smollm2:135m-instruct-q3_K_M | 50 | incorrect | 322 words; 0/8 diagnostic areas () |
| 118 | smollm2:135m-instruct-q4_0 | 50 | incorrect | 125 words; 0/8 diagnostic areas () |
| 119 | smollm2:135m-instruct-q5_0 | 50 | incorrect | 366 words; 0/8 diagnostic areas () |
| 120 | smollm2:360m-instruct-q3_K_S | 50 | incorrect | 781 words; 0/8 diagnostic areas () |
| 121 | smollm2:360m-instruct-q5_K_M | 50 | incorrect | 226 words; 0/8 diagnostic areas () |
| 122 | smollm:135m-instruct-v0.2-q3_K_M | 50 | incorrect | 503 words; 0/8 diagnostic areas () |
| 123 | smollm:135m-instruct-v0.2-q4_0 | 50 | incorrect | 1275 words; 0/8 diagnostic areas () |
| 124 | smollm:135m-instruct-v0.2-q4_1 | 50 | incorrect | 880 words; 0/8 diagnostic areas () |
| 125 | smollm:135m-instruct-v0.2-q6_K | 50 | incorrect | 846 words; 0/8 diagnostic areas () |
| 126 | smollm:360m | 50 | incorrect | 575 words; 0/8 diagnostic areas () |
| 127 | smollm:360m-instruct-v0.2-q3_K_M | 50 | incorrect | 644 words; 0/8 diagnostic areas () |
| 128 | smollm:360m-instruct-v0.2-q4_0 | 50 | incorrect | 645 words; 0/8 diagnostic areas () |
| 129 | smollm2:135m-instruct-q4_K_M | 42 | incorrect | 391 words; 2/8 diagnostic areas (updates, general tools); no step structure |
| 130 | qwen2.5:0.5b-instruct-q3_K_M | 40 | incorrect | 24585 words; 6/8 diagnostic areas (event logs, system files, power/hardware, updates...) |
| 131 | qwen2.5:0.5b-instruct-q3_K_S | 40 | incorrect | 242298 words; 1/8 diagnostic areas (event logs) |
| 132 | qwen:0.5b-text-v1.5-q2_K | 40 | incorrect | 3883 words; 0/8 diagnostic areas () |
| 133 | reader-lm:0.5b-q4_0 | 40 | incorrect | 321968 words; 0/8 diagnostic areas () |
| 134 | smollm2:135m-instruct-q6_K | 40 | incorrect | 10045 words; 2/8 diagnostic areas (updates, general tools) |
| 135 | smollm2:360m-instruct-q4_0 | 40 | incorrect | 42314 words; 2/8 diagnostic areas (safe mode, general tools) |
| 136 | smollm:135m | 40 | incorrect | 13664 words; 0/8 diagnostic areas () |
| 137 | smollm:135m-base-v0.2-q4_1 | 40 | incorrect | 8998 words; 0/8 diagnostic areas () |
| 138 | smollm:135m-instruct-v0.2-q2_K | 40 | incorrect | 16721 words; 0/8 diagnostic areas () |
| 139 | smollm:135m-instruct-v0.2-q3_K_L | 40 | incorrect | 12600 words; 0/8 diagnostic areas () |
| 140 | smollm:135m-instruct-v0.2-q3_K_S | 40 | incorrect | 10942 words; 1/8 diagnostic areas (general tools) |
| 141 | smollm:135m-instruct-v0.2-q4_K_S | 40 | incorrect | 13626 words; 0/8 diagnostic areas () |
| 142 | smollm:135m-instruct-v0.2-q5_K_S | 40 | incorrect | 14406 words; 1/8 diagnostic areas (updates) |
| 143 | smollm:360m-instruct-v0.2-q3_K_S | 40 | incorrect | 14077 words; 2/8 diagnostic areas (system files, general tools) |
| 144 | smollm:360m-instruct-v0.2-q4_1 | 40 | incorrect | 12439 words; 0/8 diagnostic areas () |
| 145 | smollm:360m-instruct-v0.2-q4_K_M | 40 | incorrect | 14282 words; 0/8 diagnostic areas () |
| 146 | smollm:360m-instruct-v0.2-q5_K_M | 40 | incorrect | 12091 words; 1/8 diagnostic areas (updates) |
| 147 | qwen2.5-coder:0.5b-instruct-q4_0 | 30 | incorrect | 56 words; 0/8 diagnostic areas (); no step structure |
| 148 | reader-lm:0.5b-q2_K | 30 | incorrect | 471752 words; 0/8 diagnostic areas (); no step structure |
| 149 | reader-lm:0.5b-q3_K_S | 30 | incorrect | 221265 words; 0/8 diagnostic areas (); no step structure |
| 150 | smollm2:135m-instruct-q4_1 | 30 | incorrect | 18 words; 0/8 diagnostic areas (); no step structure |
| 151 | smollm2:135m-instruct-q5_1 | 30 | incorrect | 65 words; 0/8 diagnostic areas (); no step structure |
| 152 | smollm2:360m-instruct-q3_K_M | 30 | incorrect | 277 words; 0/8 diagnostic areas (); no step structure |
| 153 | smollm:135m-base-v0.2-fp16 | 30 | incorrect | 15916 words; 0/8 diagnostic areas (); no step structure |
| 154 | smollm:135m-base-v0.2-q2_K | 30 | incorrect | 570 words; 0/8 diagnostic areas (); no step structure |
| 155 | smollm:135m-base-v0.2-q3_K_L | 30 | incorrect | 13661 words; 0/8 diagnostic areas (); no step structure |
| 156 | smollm:135m-base-v0.2-q3_K_M | 30 | incorrect | 17066 words; 0/8 diagnostic areas (); no step structure |
| 157 | smollm:135m-base-v0.2-q3_K_S | 30 | incorrect | 15929 words; 0/8 diagnostic areas (); no step structure |
| 158 | smollm:135m-base-v0.2-q4_0 | 30 | incorrect | 14792 words; 0/8 diagnostic areas (); no step structure |
| 159 | smollm:135m-base-v0.2-q4_K_S | 30 | incorrect | 16378 words; 0/8 diagnostic areas (); no step structure |
| 160 | smollm:135m-base-v0.2-q5_0 | 30 | incorrect | 64 words; 0/8 diagnostic areas (); no step structure |
| 161 | smollm:135m-base-v0.2-q5_1 | 30 | incorrect | 12051 words; 0/8 diagnostic areas (); no step structure |
| 162 | smollm:135m-base-v0.2-q5_K_M | 30 | incorrect | 14793 words; 0/8 diagnostic areas (); no step structure |
| 163 | smollm:135m-base-v0.2-q5_K_S | 30 | incorrect | 16492 words; 0/8 diagnostic areas (); no step structure |
| 164 | smollm:135m-base-v0.2-q6_K | 30 | incorrect | 15663 words; 0/8 diagnostic areas (); no step structure |
| 165 | smollm:135m-base-v0.2-q8_0 | 30 | incorrect | 12339 words; 0/8 diagnostic areas (); no step structure |
| 166 | smollm:360m-base-v0.2-q3_K_L | 30 | incorrect | 15663 words; 0/8 diagnostic areas (); no step structure |
| 167 | smollm:360m-base-v0.2-q4_1 | 30 | incorrect | 15662 words; 0/8 diagnostic areas (); no step structure |
| 168 | smollm:360m-base-v0.2-q5_0 | 30 | incorrect | 13133 words; 0/8 diagnostic areas (); no step structure |
| 169 | smollm:360m-base-v0.2-q5_1 | 30 | incorrect | 15663 words; 0/8 diagnostic areas (); no step structure |
| 170 | smollm:360m-base-v0.2-q5_K_M | 30 | incorrect | 12558 words; 0/8 diagnostic areas (); no step structure |
| 171 | smollm:360m-base-v0.2-q5_K_S | 30 | incorrect | 9244 words; 0/8 diagnostic areas (); no step structure |
| 172 | functiongemma:270m | 0 | incorrect | off topic: not about diagnosing reboots |
| 173 | functiongemma:270m-it-q8_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 174 | functiongemma:latest | 0 | incorrect | off topic: not about diagnosing reboots |
| 175 | laguna-xs.2:latest | 0 | incorrect | degenerate: template tokens or code fragments |
| 176 | qwen2.5-coder:0.5b | 0 | incorrect | off topic: not about diagnosing reboots |
| 177 | qwen2.5-coder:0.5b-instruct-q2_K | 0 | incorrect | off topic: not about diagnosing reboots |
| 178 | qwen2.5:0.5b-base-q3_K_M | 0 | incorrect | off topic: not about diagnosing reboots |
| 179 | qwen2.5:0.5b-instruct-q2_K | 0 | incorrect | off topic: not about diagnosing reboots |
| 180 | qwen:0.5b-text-v1.5-q3_K_M | 0 | incorrect | off topic: not about diagnosing reboots |
| 181 | qwen:0.5b-text-v1.5-q3_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 182 | smollm:135m-base-v0.2-q4_K_M | 0 | incorrect | degenerate: echoes the prompt |
| 183 | smollm:360m-base-v0.2-q2_K | 0 | incorrect | off topic: not about diagnosing reboots |
| 184 | smollm:360m-base-v0.2-q3_K_M | 0 | incorrect | off topic: not about diagnosing reboots |
| 185 | smollm:360m-base-v0.2-q3_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 186 | smollm:360m-base-v0.2-q4_0 | 0 | incorrect | off topic: not about diagnosing reboots |
| 187 | smollm:360m-base-v0.2-q4_K_M | 0 | incorrect | off topic: not about diagnosing reboots |
| 188 | smollm:360m-base-v0.2-q4_K_S | 0 | incorrect | off topic: not about diagnosing reboots |
| 189 | starcoder:15b | 0 | incorrect | degenerate: template tokens or code fragments |
| 190 | starcoder:1b | 0 | incorrect | degenerate: template tokens or code fragments |
| 191 | starcoder:3b | 0 | incorrect | degenerate: template tokens or code fragments |
| 192 | starcoder:7b | 0 | incorrect | degenerate: template tokens or code fragments |

## Ungradable

- starcoder2:15b - empty response or no output
