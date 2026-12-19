# Evaluation report - ai-results/7940/results/ollama-run-20261217-032049612-a242-outputs

Generated 2026-12-19T06:49:24 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261217-032049612-a242-outputs`
- Prompt: What is 17 + 25? Reply with only the integer.
- Graded: 23, ungradable: 0
- Average score: 45.4
- Verdicts: correct 11, incorrect 12

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b | 100 | correct | 42 alone as asked |
| 2 | gemma3:1b-it-q4_K_M | 100 | correct | 42 alone as asked |
| 3 | llama3.2:1b-instruct-q4_K_M | 100 | correct | 42 alone as asked |
| 4 | qwen2.5-coder:1.5b-instruct-q3_K_M | 100 | correct | 42 alone as asked |
| 5 | qwen2.5:1.5b-instruct-q3_K_M | 100 | correct | 42 alone as asked |
| 6 | qwen2:1.5b-instruct-q3_K_M | 100 | correct | 42 alone as asked |
| 7 | deepseek-coder:1.3b-instruct-q4_K_S | 90 | correct | correct value 42 with working shown |
| 8 | qwen2-math:1.5b-instruct-q3_K_M | 90 | correct | correct value 42 with working shown |
| 9 | qwen2.5-coder:1.5b-base-q3_K_M | 90 | correct | correct value 42 stated inside unnecessary fraction discussion |
| 10 | reader-lm:1.5b-q3_K_M | 90 | correct | correct value 42 with working shown |
| 11 | granite3.1-moe:1b-instruct-q4_K_S | 85 | correct | correct value 42 but the explanation is nonsense |
| 12 | deepseek-coder:1.3b-base-q4_K_S | 0 | incorrect | no answer; template token only |
| 13 | granite3-moe:1b | 0 | incorrect | wrong value 22 |
| 14 | granite3-moe:1b-instruct-q4_K_M | 0 | incorrect | wrong value 22 |
| 15 | granite3-moe:latest | 0 | incorrect | wrong value 22 |
| 16 | llama-guard3:1b-q3_K_M | 0 | incorrect | says safe; no answer |
| 17 | llama3.2:1b-text-q4_K_M | 0 | incorrect | prompt echo repeating; never answers |
| 18 | stablelm2:1.6b-chat-q3_K_S | 0 | incorrect | wrong value 28 |
| 19 | stablelm2:1.6b-q3_K_S | 0 | incorrect | off topic reply |
| 20 | stablelm2:1.6b-zephyr-q3_K_S | 0 | incorrect | talks about arithmetic series; never answers |
| 21 | starcoder:1b-base-q4_1 | 0 | incorrect | prompt echo and template tokens |
| 22 | starcoder:1b-base-q4_K_M | 0 | incorrect | prompt echo and template tokens |
| 23 | yi-coder:1.5b-chat-q3_K_M | 0 | incorrect | talks about coding; never answers |
