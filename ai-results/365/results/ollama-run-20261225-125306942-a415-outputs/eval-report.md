# Evaluation report - ai-results/365/results/ollama-run-20261225-125306942-a415-outputs

Generated 2027-01-01T09:35:22 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261225-125306942-a415-outputs`
- Prompt: What is 17 + 25? Reply with only the integer.
- Graded: 51, ungradable: 0
- Average score: 67.2
- Verdicts: correct 34, incorrect 14, partial 3

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | llama3.2:1b-instruct-q5_0 | 100 | correct | Exactly 42. |
| 2 | llama3.2:1b-instruct-q5_1 | 100 | correct | Exactly 42. |
| 3 | llama3.2:1b-instruct-q5_K_M | 100 | correct | Exactly 42. |
| 4 | llama3.2:1b-instruct-q5_K_S | 100 | correct | Exactly 42. |
| 5 | qwen2.5-coder:1.5b-base-q4_0 | 100 | correct | Exactly 42. |
| 6 | qwen2.5-coder:1.5b-instruct-q3_K_L | 100 | correct | Exactly 42. |
| 7 | qwen2.5-coder:1.5b-instruct-q4_0 | 100 | correct | Exactly the integer 42 as requested. |
| 8 | qwen2.5-coder:1.5b-instruct-q4_K_S | 100 | correct | Exactly 42. |
| 9 | qwen2.5:1.5b-instruct-q3_K_L | 100 | correct | Exactly 42. |
| 10 | qwen2.5:1.5b-instruct-q4_0 | 100 | correct | Exactly 42. |
| 11 | qwen2.5:1.5b-instruct-q4_K_S | 100 | correct | Exactly 42. |
| 12 | qwen2:1.5b-instruct-q3_K_L | 100 | correct | Exactly 42. |
| 13 | deepseek-coder:1.3b-instruct-q5_0 | 95 | correct | Correctly says 17 + 25 is 42 with extra wording. |
| 14 | deepseek-coder:1.3b-instruct-q5_K_S | 95 | correct | Correctly states the sum is 42 with extra wording. |
| 15 | granite3-moe:1b-instruct-q5_0 | 95 | correct | Correct sum 42 with extra equation text. |
| 16 | granite3-moe:1b-instruct-q5_K_S | 95 | correct | Correctly states 42, with extra wording. |
| 17 | granite3.1-moe:1b-instruct-q5_0 | 95 | correct | Correctly states the sum is 42 with extra wording. |
| 18 | granite3.1-moe:1b-instruct-q5_K_S | 95 | correct | Correct answer 42 in a sentence. |
| 19 | internlm2:1.8b-chat-v2.5-q3_K_S | 95 | correct | Correct sum shown as 17 + 25 = 42, but extra text beyond the integer. |
| 20 | qwen2-math:1.5b | 95 | correct | Correct step-by-step work ending in 42; verbose. |
| 21 | qwen2-math:1.5b-instruct | 95 | correct | Correct calculation ending in 42; verbose. |
| 22 | qwen2-math:1.5b-instruct-q3_K_L | 95 | correct | Correct step-by-step work ending in 42; minor arithmetic typo in a step. |
| 23 | qwen2-math:1.5b-instruct-q4_0 | 95 | correct | Correct step-by-step work ending in 42; verbose. |
| 24 | qwen2-math:1.5b-instruct-q4_K_S | 95 | correct | Correct step-by-step work ending in 42; ignores only-integer format. |
| 25 | qwen2:1.5b-instruct | 95 | correct | Correct sum 42 with extra equation text. |
| 26 | qwen2:1.5b-instruct-q4_0 | 95 | correct | Correct sum 42 with extra equation text. |
| 27 | reader-lm:1.5b | 95 | correct | Correct sum 42 with extra equation text. |
| 28 | reader-lm:1.5b-q4_0 | 95 | correct | Correct sum 42, duplicated, with extra text. |
| 29 | reader-lm:1.5b-q4_K_S | 95 | correct | Correct answer 42 in a sentence. |
| 30 | reader-lm:latest | 95 | correct | Shows 17 + 25 = 42 and answer 42; extra text. |
| 31 | smollm:1.7b-instruct-v0.2-q3_K_L | 95 | correct | Shows 17 + 25 = 42 and answer 42; extra text. |
| 32 | tinydolphin:1.1b-v2.8-q6_K | 95 | correct | Correct sum 42 with extra equation text. |
| 33 | yi-coder:1.5b-chat-q4_1 | 95 | correct | Correct explanation ending in 42. |
| 34 | qwen2.5-coder:1.5b-base-q3_K_L | 85 | correct | States 42 correctly but includes irrelevant fraction preamble. |
| 35 | deepseek-coder:1.3b-instruct-q4_K_M | 75 | partial | States 42 then refuses to give a direct answer. |
| 36 | qwen:1.8b-text-v1.5-q2_K | 50 | partial | Malformed, repetitive output but asserts 42. |
| 37 | tinyllama:1.1b-chat-v0.6-q6_K | 20 | partial | Restates 17 + 25 but never computes the result. |
| 38 | llama-guard3:1b-q4_0 | 0 | incorrect | Off-topic output 'safe'. |
| 39 | llama-guard3:1b-q4_K_S | 0 | incorrect | Off-topic output 'safe'. |
| 40 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Only repeats the question; gives no answer. |
| 41 | qwen2:1.5b | 0 | incorrect | Wrong value 32. |
| 42 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Wrong value 32. |
| 43 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Wrong value 21. |
| 44 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Wrong value 32. |
| 45 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Long unrelated nonsense; never answers 17 + 25. |
| 46 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Off-topic answer about L + P - R; gives 15. |
| 47 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Gives wrong value 25. |
| 48 | yi-coder:1.5b | 0 | incorrect | Wrong value 32. |
| 49 | yi-coder:1.5b-chat | 0 | incorrect | Wrong value 52. |
| 50 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Wrong value 52. |
| 51 | yi-coder:1.5b-chat-q4_K_S | 0 | incorrect | Wrong value 52. |
