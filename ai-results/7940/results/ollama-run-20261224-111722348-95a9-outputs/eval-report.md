# Evaluation report - ai-results/7940/results/ollama-run-20261224-111722348-95a9-outputs

Generated 2026-12-26T12:27:30 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261224-111722348-95a9-outputs`
- Prompt: who is Bryan Lunduke
- Graded: 15, ungradable: 0
- Average score: 28.1
- Verdicts: correct 2, incorrect 13

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b | 61 | correct | 373 words; 4/8 biography facts (journalist, video/podcast, author, opinion/controversy) |
| 2 | granite3-moe:1b-instruct-q4_1 | 61 | correct | 64 words; 4/8 biography facts (linux/oss, video/podcast, author, developer) |
| 3 | gemma3:1b-it-q4_K_M | 52 | incorrect | 318 words; 3/8 biography facts (journalist, video/podcast, opinion/controversy) |
| 4 | granite3.1-moe:1b-instruct-q4_K_S | 52 | incorrect | 100 words; 3/8 biography facts (journalist, video/podcast, opinion/controversy) |
| 5 | granite3.1-moe:1b-instruct-q4_K_M | 43 | incorrect | 164 words; 2/8 biography facts (developer, opinion/controversy) |
| 6 | llama3.2:1b-instruct-q4_K_M | 34 | incorrect | 132 words; 1/8 biography facts (author) |
| 7 | qwen2.5:1.5b-instruct-q3_K_M | 34 | incorrect | 172 words; 1/8 biography facts (opinion/controversy) |
| 8 | qwen2:1.5b-instruct-q3_K_M | 34 | incorrect | 71 words; 1/8 biography facts (video/podcast) |
| 9 | deepseek-coder:1.3b-instruct-q4_K_S | 25 | incorrect | says no verified information; no biography given |
| 10 | llama3.2:1b-instruct-q4_1 | 25 | incorrect | says no verified information; no biography given |
| 11 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | does not identify Bryan Lunduke |
| 12 | qwen2.5-coder:1.5b-base-q3_K_M | 0 | incorrect | gives no verifiable facts; appears fabricated or off topic |
| 13 | qwen2.5-coder:1.5b-instruct-q3_K_M | 0 | incorrect | gives no verifiable facts; appears fabricated or off topic |
| 14 | qwen3:0.6b-q8_0 | 0 | incorrect | gives no verifiable facts; appears fabricated or off topic |
| 15 | yi-coder:1.5b-chat-q3_K_L | 0 | incorrect | gives no verifiable facts; appears fabricated or off topic |
