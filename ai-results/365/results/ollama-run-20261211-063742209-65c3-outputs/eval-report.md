# Evaluation report - ai-results/365/results/ollama-run-20261211-063742209-65c3-outputs

Generated 2026-12-13T18:00:05 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261211-063742209-65c3-outputs`
- Prompt: make a plan to find the cause of a reboot on windows 11
- Graded: 38, ungradable: 0
- Average score: 88.1
- Verdicts: correct 36, incorrect 2

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | deepseek-coder-v2:16b | 98 | correct | 552 words; 8/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 2 | deepseek-r1:70b | 98 | correct | 380 words; 8/8 diagnostic areas (event logs, crash record, drivers, system files...) |
| 3 | deepseek-r1:8b | 98 | correct | 760 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 4 | gemma4:12b | 98 | correct | 764 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 5 | gemma4:e4b | 98 | correct | 1104 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 6 | gpt-oss-safeguard:20b | 98 | correct | 1107 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 7 | gpt-oss:20b | 98 | correct | 1088 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 8 | lfm2.5:24b | 98 | correct | 1022 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 9 | lfm2.5:8b | 98 | correct | 906 words; 8/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 10 | qwen2.5-coder:32b | 98 | correct | 719 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 11 | qwen3-coder-next:latest | 98 | correct | 658 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 12 | qwen3.5:2b | 98 | correct | 925 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 13 | qwen3.5:4b | 98 | correct | 1037 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 14 | qwen3.5:9b | 98 | correct | 826 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 15 | qwen3.8:latest | 98 | correct | 974 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 16 | qwen3:14b | 98 | correct | 662 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 17 | qwen3:30b | 98 | correct | 1148 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 18 | qwen3:32b | 98 | correct | 803 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 19 | qwen3:8b | 98 | correct | 824 words; 9/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 20 | flint:latest | 92 | correct | 857 words; 7/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 21 | gemma4:e2b | 92 | correct | 908 words; 7/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 22 | qwen2.5-coder:7b | 92 | correct | 565 words; 7/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 23 | qwen3:1.7b | 92 | correct | 639 words; 7/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 24 | qwen3:4b | 92 | correct | 925 words; 7/8 diagnostic areas (event logs, memory, drivers, system files...) |
| 25 | deepseek-r1:14b | 86 | correct | 416 words; 6/8 diagnostic areas (event logs, memory, drivers, power/hardware...) |
| 26 | deepseek-r1:32b | 86 | correct | 298 words; 6/8 diagnostic areas (event logs, memory, drivers, power/hardware...) |
| 27 | lfm3:latest | 86 | correct | 1154 words; 6/8 diagnostic areas (event logs, drivers, system files, updates...) |
| 28 | ornith:9b | 86 | correct | 306 words; 6/8 diagnostic areas (event logs, crash record, drivers, power/hardware...) |
| 29 | qwen3.5:0.8b | 86 | correct | 783 words; 6/8 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 30 | qwen3:0.6b | 86 | correct | 340 words; 6/8 diagnostic areas (event logs, drivers, system files, power/hardware...) |
| 31 | nemotron-3.5-bolt:latest | 85 | correct | 1312 words; 8/8 diagnostic areas (event logs, crash record, memory, drivers...) |
| 32 | deepseek-r1:7b | 80 | correct | 424 words; 5/8 diagnostic areas (event logs, drivers, system files, safe mode...) |
| 33 | qwen3-next:latest | 78 | correct | 1443 words; 8/8 diagnostic areas (event logs, crash record, drivers, system files...); no step structure |
| 34 | qwen2.5-coder:14b | 74 | correct | 758 words; 4/8 diagnostic areas (event logs, power/hardware, updates, general tools) |
| 35 | qwen2.5-coder:3b | 74 | correct | 322 words; 4/8 diagnostic areas (event logs, drivers, power/hardware, general tools) |
| 36 | qwen2.5-coder:1.5b | 62 | correct | 236 words; 2/8 diagnostic areas (event logs, drivers) |
| 37 | deepseek-r1:1.5b | 56 | incorrect | 336 words; 1/8 diagnostic areas (power/hardware) |
| 38 | qwen2.5-coder:0.5b | 0 | incorrect | off topic: not about diagnosing reboots |
