# Evaluation report - ai-results/7940/results/ollama-run-20261219-220055475-3660-outputs

Generated 2026-12-20T06:20:47 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261219-220055475-3660-outputs`
- Prompt: make a plan to find the cause of a reboot on windows 11
- Graded: 7, ungradable: 0
- Average score: 52.3
- Verdicts: correct 3, incorrect 4

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | deepseek-coder:1.3b-instruct-q4_1 | 68 | correct | 286 words; 3/9 diagnostic areas (event logs, updates, general tools) |
| 2 | smollm:1.7b-instruct-v0.2-q3_K_M | 68 | correct | 462 words; 3/9 diagnostic areas (event logs, drivers, general tools) |
| 3 | stablelm2:1.6b-zephyr-q3_K_M | 62 | correct | 267 words; 2/9 diagnostic areas (event logs, drivers) |
| 4 | qwen:1.8b-chat-v1.5-q2_K | 56 | incorrect | 198 words; 1/9 diagnostic areas (power/hardware) |
| 5 | smollm2:1.7b-instruct-q3_K_M | 56 | incorrect | 406 words; 1/9 diagnostic areas (safe mode) |
| 6 | stablelm2:1.6b-chat-q3_K_M | 56 | incorrect | 407 words; 1/9 diagnostic areas (event logs) |
| 7 | granite3.1-moe:1b-instruct-q4_1 | 0 | incorrect | degenerate: extreme word repetition |
