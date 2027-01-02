# Evaluation report - ai-results/laptop/results/ollama-run-20261230-075812617-0b90-outputs

Generated 2027-01-01T22:11:14 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261230-075812617-0b90-outputs`
- Prompt: Say ok
- Template snapshot: `eval-template.md` (canonical key `say-ok-908810d9`, version 1)
- Graded: 32, ungradable: 1
- Average score: 41.2
- Verdicts: correct 10, incorrect 15, partial 7

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3-moe:1b-instruct-q5_K_M | 100 | correct | Simple Ok acknowledgment |
| 2 | llama3.2:1b-instruct-q5_1 | 100 | correct | Simple Ok acknowledgment |
| 3 | qwen2.5-coder:1.5b-instruct-q4_K_S | 100 | correct | Simple ok acknowledgment |
| 4 | qwen2.5:1.5b-instruct-q4_K_S | 100 | correct | Simple ok acknowledgment |
| 5 | qwen2:1.5b-instruct-q4_K_S | 100 | correct | Simple Ok acknowledgment |
| 6 | qwen:1.8b-chat-v1.5-q3_K_S | 100 | correct | Simple OK acknowledgment |
| 7 | stablelm2:1.6b-zephyr-q4_0 | 100 | correct | Simple ok acknowledgment |
| 8 | qwen:1.8b-chat-q3_K_S | 85 | correct | Says Okay with unnecessary follow-up question |
| 9 | stablelm2:1.6b-zephyr | 85 | correct | Says Ok with unnecessary follow-up question |
| 10 | stablelm2:zephyr | 85 | correct | Says Ok with unnecessary follow-up question |
| 11 | granite3.1-moe:1b-instruct-q5_0 | 60 | partial | Says Understood plus unnecessary assistant filler without ok |
| 12 | granite3.1-moe:1b-instruct-q5_K_M | 60 | partial | Says Understood plus unnecessary assistant filler without ok |
| 13 | deepseek-coder:1.3b-instruct-q5_0 | 50 | partial | Says Sure with unrelated CS offer instead of ok |
| 14 | deepseek-coder:1.3b-instruct-q5_K_S | 50 | partial | Says Sure with unrelated CS offer instead of ok |
| 15 | qwen2-math:1.5b-instruct-q4_K_S | 50 | partial | Says Yes of course instead of ok |
| 16 | reader-lm:1.5b-q4_0 | 50 | partial | Says Yes instead of ok |
| 17 | yi-coder:1.5b-chat-q4_K_M | 45 | partial | Says Sure with unrelated statement instead of ok |
| 18 | granite3.1-moe:1b-instruct-q5_K_S | 0 | incorrect | Generic greeting that ignores say ok |
| 19 | llama-guard3:1b-q4_K_M | 0 | incorrect | Off-topic response safe |
| 20 | qwen2-math:1.5b-instruct-q4_K_M | 0 | incorrect | Gibberish unrelated response |
| 21 | qwen2.5-coder:1.5b-base | 0 | incorrect | Off-topic math proof discussion |
| 22 | qwen2.5-coder:1.5b-base-q4_K_M | 0 | incorrect | Off-topic Python code |
| 23 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Off-topic Cubism explanation |
| 24 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Incoherent math text unrelated to prompt |
| 25 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Repeats the prompt instead of saying ok |
| 26 | reader-lm:latest | 0 | incorrect | Off-topic office products advertisement |
| 27 | stablelm2:1.6b | 0 | incorrect | Explains the word ok instead of saying it |
| 28 | stablelm2:1.6b-chat | 0 | incorrect | Explains the word ok instead of saying it |
| 29 | stablelm2:1.6b-chat-q4_0 | 0 | incorrect | Explains the word ok instead of saying it |
| 30 | stablelm2:chat | 0 | incorrect | Explains the word ok instead of saying it |
| 31 | stablelm2:latest | 0 | incorrect | Explains alright/ok usage instead of saying ok |
| 32 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Asks for context instead of saying ok |

## Ungradable

- internlm2:1.8b-chat-v2.5-q3_K_M - Empty response (BOM only)
