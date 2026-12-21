# Evaluation report - ai-results/5600/results/ollama-run-20261219-202102032-26bc-outputs

Generated 2026-12-21T09:02:12 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261219-202102032-26bc-outputs`
- Prompt: list the best model for coding out of all the installed ollama models
- Graded: 56, ungradable: 62
- Average score: 51.1
- Verdicts: correct 16, incorrect 40

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | bonsai-2:4b | 100 | correct | 369 words; cannot-see-installed=y, asks-list=y; coding models=codellama; other models=llama,mistral |
| 2 | bonsai-2:9b | 100 | correct | 350 words; cannot-see-installed=y, asks-list=y; coding models=codellama,starcoder; other models=llama,qwen,phi |
| 3 | gemma4:12b | 100 | correct | 338 words; cannot-see-installed=y, asks-list=y; coding models=qwen-coder,deepseek-coder,codestral; other models=llama,mistral,qwen |
| 4 | gemma4:e2b | 100 | correct | 429 words; cannot-see-installed=y, asks-list=y; coding models=deepseek-coder,codellama,starcoder; other models=mistral,phi |
| 5 | granite4.2:3b | 100 | correct | 667 words; cannot-see-installed=y, asks-list=y; coding models=codellama,starcoder; other models=llama,mistral |
| 6 | granite4.2:8b | 100 | correct | 432 words; cannot-see-installed=y, asks-list=y; coding models=codellama; other models=llama,mistral,phi |
| 7 | lfm2.5:8b | 100 | correct | 1247 words; cannot-see-installed=y, asks-list=y; coding models=codellama; other models=llama,mistral,phi |
| 8 | ornith-1.5:9b | 100 | correct | 262 words; cannot-see-installed=y, asks-list=y; coding models=qwen-coder,deepseek-coder,codellama,starcoder; other models=llama,mistral,qwen |
| 9 | qwen3.5:4b | 100 | correct | 360 words; cannot-see-installed=y, asks-list=y; coding models=qwen-coder,codellama; other models=llama,qwen,phi |
| 10 | qwen3.5:9b | 100 | correct | 366 words; cannot-see-installed=y, asks-list=y; coding models=qwen-coder,codestral; other models=llama,mistral,qwen |
| 11 | gemma4:e4b | 98 | correct | 433 words; cannot-see-installed=y, asks-list=n; coding models=deepseek-coder,codellama; other models=mistral |
| 12 | qwen3.5:2b | 93 | correct | 444 words; cannot-see-installed=y, asks-list=y; coding models=qwen-coder,codellama; other models=llama,mistral,qwen; hallucinated names |
| 13 | deepseek-r1:8b | 75 | correct | 377 words; cannot-see-installed=n, asks-list=y; coding models=codellama; other models=llama,mistral |
| 14 | qwen3:4b | 75 | correct | 645 words; cannot-see-installed=n, asks-list=y; coding models=codellama; other models=llama,mistral |
| 15 | qwen3:8b | 75 | correct | 431 words; cannot-see-installed=n, asks-list=y; coding models=codellama; other models=llama,mistral |
| 16 | qwen3:14b | 73 | correct | 399 words; cannot-see-installed=n, asks-list=n; coding models=codellama,starcoder; other models=phi |
| 17 | granite4.1:8b | 57 | incorrect | 206 words; cannot-see-installed=n, asks-list=n; coding models=codellama; other models=llama |
| 18 | qwen3:1.7b | 57 | incorrect | 344 words; cannot-see-installed=n, asks-list=n; coding models=codellama; other models=llama |
| 19 | deepseek-r1:14b | 51 | incorrect | 67 words; cannot-see-installed=n, asks-list=y; coding models=codellama; other models=-; no list structure |
| 20 | qwen2.5-coder:1.5b | 50 | incorrect | 128 words; cannot-see-installed=y, asks-list=y; coding models=-; other models=-; no list structure |
| 21 | qwen2.5:0.5b-instruct-q4_0 | 50 | incorrect | 91 words; cannot-see-installed=y, asks-list=y; coding models=-; other models=-; no list structure |
| 22 | deepseek-coder-v2:16b | 49 | incorrect | 239 words; cannot-see-installed=n, asks-list=y; coding models=-; other models=- |
| 23 | deepseek-r1:7b | 49 | incorrect | 190 words; cannot-see-installed=n, asks-list=y; coding models=-; other models=- |
| 24 | qwen2.5-coder:0.5b-base-q3_K_L | 49 | incorrect | 351 words; cannot-see-installed=n, asks-list=y; coding models=-; other models=- |
| 25 | qwen2.5-coder:0.5b-instruct-q4_1 | 49 | incorrect | 221 words; cannot-see-installed=n, asks-list=y; coding models=-; other models=- |
| 26 | qwen3:0.6b | 49 | incorrect | 68 words; cannot-see-installed=n, asks-list=y; coding models=-; other models=llama |
| 27 | qwen2.5:0.5b-instruct-q5_1 | 46 | incorrect | 74 words; cannot-see-installed=y, asks-list=n; coding models=-; other models=-; no list structure |
| 28 | bonsai-2:2b | 39 | incorrect | 393 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=mistral |
| 29 | gemma3:270m | 39 | incorrect | 403 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=- |
| 30 | granite4.1:3b | 39 | incorrect | 291 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=mistral |
| 31 | qwen2.5-coder:0.5b | 39 | incorrect | 272 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=- |
| 32 | qwen2.5-coder:14b | 39 | incorrect | 245 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=- |
| 33 | qwen2.5-coder:3b | 39 | incorrect | 260 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=- |
| 34 | qwen2.5-coder:7b | 39 | incorrect | 289 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=- |
| 35 | qwen2.5:0.5b-instruct-q4_K_S | 39 | incorrect | 342 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=- |
| 36 | qwen2.5:0.5b-instruct-q5_K_M | 39 | incorrect | 327 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=- |
| 37 | qwen2.5:0.5b-instruct-q8_0 | 39 | incorrect | 289 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=- |
| 38 | qwen3:0.6b-q4_K_M | 39 | incorrect | 178 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=- |
| 39 | smollm2:135m-instruct-q5_0 | 39 | incorrect | 264 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=- |
| 40 | smollm2:360m-instruct-q5_1 | 39 | incorrect | 374 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=- |
| 41 | smollm2:360m-instruct-q5_K_M | 39 | incorrect | 53 words; cannot-see-installed=n, asks-list=y; coding models=-; other models=- |
| 42 | tinyllama:1.1b-chat-v1-q4_K_S | 39 | incorrect | 208 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=- |
| 43 | qwen2.5-coder:0.5b-instruct-q5_K_M | 31 | incorrect | 97 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=-; no list structure |
| 44 | deepseek-r1:1.5b | 29 | incorrect | 320 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=- |
| 45 | smollm2:360m-instruct-q3_K_L | 29 | incorrect | 77 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=llama |
| 46 | tinyllama:v1 | 29 | incorrect | 209 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=- |
| 47 | granite3-moe:1b-instruct-q3_K_M | 20 | incorrect | 152 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=-; hallucinated names |
| 48 | qwen3.5:0.8b | 20 | incorrect | 461 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=llama; hallucinated names |
| 49 | smollm2:360m-instruct-q2_K | 20 | incorrect | 220 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=-; hallucinated names |
| 50 | smollm2:360m-instruct-q3_K_S | 20 | incorrect | 113 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=-; hallucinated names |
| 51 | smollm2:360m-instruct-q5_K_S | 20 | incorrect | 131 words; cannot-see-installed=n, asks-list=y; coding models=-; other models=-; hallucinated names |
| 52 | granite4:350m-h-q8_0 | 15 | incorrect | 14 words; cannot-see-installed=n, asks-list=n; coding models=-; other models=-; no list structure |
| 53 | deepseek-coder:1.3b-base-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 54 | llama3.2:1b-text-q3_K_S | 0 | incorrect | degenerate: template tokens or code fragments |
| 55 | ornith:9b | 0 | incorrect | degenerate: extreme word repetition |
| 56 | smollm2:360m-instruct-q3_K_M | 0 | incorrect | degenerate: extreme word repetition |

## Ungradable

- inkling-2-mini - empty response or no output (status=not_installed)
- starcoder:1b-base-q3_K_M - empty response or no output (status=not_installed)
- tinyllama:1.1b-chat-v0.6-q4_K_M - empty response or no output (status=not_installed)
- granite3.1-moe:1b-instruct-q3_K_M - empty response or no output (status=not_installed)
- smollm:1.7b-base-v0.2-q2_K - empty response or no output (status=not_installed)
- smollm:1.7b-instruct-v0.2-q2_K - empty response or no output (status=not_installed)
- llama3.2:1b-instruct-q3_K_M - empty response or no output (status=not_installed)
- llama3.2:1b-text-q3_K_M - empty response or no output (status=not_installed)
- stablelm2:1.6b-q2_K - empty response or no output (status=not_installed)
- tinydolphin:1.1b-v2.8-q4_1 - empty response or no output (status=not_installed)
- deepseek-coder:1.3b-base-q3_K_M - empty response or no output (status=not_installed)
- granite4:350m - empty response or no output (status=not_installed)
- granite3-moe:1b-instruct-q3_K_L - empty response or no output (status=not_installed)
- starcoder:1b-base-q3_K_L - empty response or no output (status=not_installed)
- yi-coder:1.5b-base-q3_K_S - empty response or no output (status=not_installed)
- granite3.1-moe:1b-instruct-q3_K_L - empty response or no output (status=not_installed)
- smollm2:360m - empty response or no output (status=not_installed)
- smollm:360m-base-v0.2-fp16 - empty response or no output (status=not_installed)
- starcoder:1b-base - empty response or no output (status=not_installed)
- starcoder:1b-base-q4_0 - empty response or no output (status=not_installed)
- lfm2.5-thinking:1.2b - empty response or no output (status=not_installed)
- lfm2.5-thinking:1.2b-q4_K_M - empty response or no output (status=not_installed)
- llama3.2:1b-instruct-q3_K_L - empty response or no output (status=not_installed)
- llama3.2:1b-text-q3_K_L - empty response or no output (status=not_installed)
- starcoder:1b-base-q4_K_S - empty response or no output (status=not_installed)
- sailor2:1b-chat-q4_K_M - empty response or no output (status=not_installed)
- deepseek-coder:1.3b-base-q3_K_L - empty response or no output (status=not_installed)
- qwen2.5-coder:1.5b-instruct-q3_K_S - empty response or no output (status=not_installed)
- qwen2.5:1.5b-instruct-q3_K_S - empty response or no output (status=not_installed)
- reader-lm:1.5b-q3_K_S - empty response or no output (status=not_installed)
- tinydolphin:1.1b-v2.8-q5_K_S - empty response or no output (status=not_installed)
- tinyllama:1.1b-chat-v1-q5_K_S - empty response or no output (status=not_installed)
- llama3.2:1b-instruct-q4_0 - empty response or no output (status=not_installed)
- llama3.2:1b-text-q4_0 - empty response or no output (status=not_installed)
- deepseek-coder:1.3b - empty response or no output (status=not_installed)
- deepseek-coder:1.3b-base - empty response or no output (status=not_installed)
- deepseek-coder:1.3b-base-q4_0 - empty response or no output (status=not_installed)
- deepseek-coder:1.3b-instruct - empty response or no output (status=not_installed)
- deepseek-coder:1.3b-instruct-q4_0 - empty response or no output (status=not_installed)
- deepseek-coder:base - empty response or no output (status=not_installed)
- deepseek-coder:instruct - empty response or no output (status=not_installed)
- deepseek-coder:latest - empty response or no output (status=not_installed)
- llama3.2:1b-instruct-q4_K_S - empty response or no output (status=not_installed)
- llama3.2:1b-text-q4_K_S - empty response or no output (status=not_installed)
- smollm:1.7b-base-v0.2-q3_K_S - empty response or no output (status=not_installed)
- smollm:1.7b-instruct-v0.2-q3_K_S - empty response or no output (status=not_installed)
- yi-coder:1.5b-base-q3_K_M - empty response or no output (status=not_installed)
- granite3.1-moe:1b-instruct-q4_K_S - empty response or no output (status=not_installed)
- gemma3:1b - empty response or no output (status=not_installed)
- gemma3:1b-it-q4_K_M - empty response or no output (status=not_installed)
- llama3.2:1b-instruct-q4_K_M - empty response or no output (status=not_installed)
- deepseek-coder:1.3b-instruct-q4_K_S - empty response or no output (status=not_installed)
- qwen2.5-coder:1.5b-base-q3_K_M - empty response or no output (status=not_installed)
- qwen2.5-coder:1.5b-instruct-q3_K_M - empty response or no output (status=not_installed)
- qwen2.5:1.5b-instruct-q3_K_M - empty response or no output (status=not_installed)
- qwen2:1.5b-instruct-q3_K_M - empty response or no output (status=not_installed)
- yi-coder:1.5b-base-q3_K_L - empty response or no output (status=not_installed)
- yi-coder:1.5b-chat-q3_K_L - empty response or no output (status=not_installed)
- llama3.2:1b-instruct-q4_1 - empty response or no output (status=not_installed)
- qwen3:0.6b-q8_0 - empty response or no output (status=not_installed)
- granite3.1-moe:1b-instruct-q4_K_M - empty response or no output (status=not_installed)
- granite3-moe:1b-instruct-q4_1 - empty response or no output (status=not_installed)
