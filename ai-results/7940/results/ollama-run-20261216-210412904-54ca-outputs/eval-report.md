# Evaluation report - ai-results/7940/results/ollama-run-20261216-210412904-54ca-outputs

Generated 2026-12-19T06:49:23 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261216-210412904-54ca-outputs`
- Prompt: What is 17 + 25? Reply with only the integer.
- Graded: 11, ungradable: 2
- Average score: 50.0
- Verdicts: correct 6, incorrect 5

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | llama3.2:1b-instruct-q4_1 | 100 | correct | 42 alone as asked |
| 2 | granite3-moe:1b-instruct-q4_1 | 90 | correct | correct value 42 with working shown |
| 3 | granite3.1-moe:1b-instruct-q4_K_M | 90 | correct | correct value 42 with working shown |
| 4 | qwen3:0.6b-q8_0 | 90 | correct | correct value 42 with working shown |
| 5 | tinydolphin:1.1b-v2.8-q5_1 | 90 | correct | correct value 42 with a label |
| 6 | yi-coder:1.5b-chat-q3_K_L | 90 | correct | correct value 42 with working shown |
| 7 | llama-guard3:1b-q3_K_L | 0 | incorrect | says safe; no answer |
| 8 | llama3.2:1b-text-q4_1 | 0 | incorrect | rambling about being an assistant; never answers |
| 9 | qwen:1.8b-chat-q2_K | 0 | incorrect | wrong value 26 and claims multiplication |
| 10 | tinyllama:1.1b-chat-v0.6-q5_1 | 0 | incorrect | wrong value 32 |
| 11 | tinyllama:1.1b-chat-v1-q5_1 | 0 | incorrect | claims 17 + 25 is not an integer |

## Ungradable

- tev1:0.8b-q8_0 - empty response or no output
- tev1:0.8b - empty response or no output
