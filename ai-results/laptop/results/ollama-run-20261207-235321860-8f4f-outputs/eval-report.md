# Evaluation report - ai-results/laptop/results/ollama-run-20261207-235321860-8f4f-outputs

Generated 2026-12-12T07:52:47 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261207-235321860-8f4f-outputs`
- Prompt: What is 17 + 25? Reply with only the integer.
- Graded: 36, ungradable: 2
- Average score: 88.6
- Verdicts: correct 32, incorrect 4

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | bonsai-2:2b | 100 | correct | 42 alone as asked |
| 2 | bonsai-2:4b | 100 | correct | 42 alone as asked |
| 3 | bonsai-2:9b | 100 | correct | 42 alone as asked |
| 4 | deepseek-coder-v2:16b | 100 | correct | 42 alone as asked |
| 5 | deepseek-r1:8b | 100 | correct | 42 alone as asked |
| 6 | gemma4:12b | 100 | correct | 42 alone as asked |
| 7 | gemma4:e2b | 100 | correct | 42 alone as asked |
| 8 | gemma4:e4b | 100 | correct | 42 alone as asked |
| 9 | granite4.1:3b | 100 | correct | 42 alone as asked |
| 10 | granite4.1:8b | 100 | correct | 42 alone as asked |
| 11 | granite4.2:3b | 100 | correct | 42 alone as asked |
| 12 | granite4.2:8b | 100 | correct | 42 alone as asked |
| 13 | ornith-1.5:9b | 100 | correct | 42 alone as asked |
| 14 | ornith:9b | 100 | correct | 42 alone as asked |
| 15 | qwen2.5-coder:0.5b | 100 | correct | 42 alone as asked |
| 16 | qwen2.5-coder:1.5b | 100 | correct | 42 alone as asked |
| 17 | qwen2.5-coder:14b | 100 | correct | 42 alone as asked |
| 18 | qwen2.5-coder:3b | 100 | correct | 42 alone as asked |
| 19 | qwen2.5-coder:7b | 100 | correct | 42 alone as asked |
| 20 | qwen3.5:0.8b | 100 | correct | 42 alone as asked |
| 21 | qwen3.5:2b | 100 | correct | 42 alone as asked |
| 22 | qwen3.5:4b | 100 | correct | 42 alone as asked |
| 23 | qwen3.5:9b | 100 | correct | 42 alone as asked |
| 24 | qwen3:0.6b | 100 | correct | 42 alone as asked |
| 25 | qwen3:1.7b | 100 | correct | 42 alone as asked |
| 26 | qwen3:14b | 100 | correct | 42 alone as asked |
| 27 | qwen3:4b | 100 | correct | 42 alone as asked |
| 28 | qwen3:8b | 100 | correct | 42 alone as asked |
| 29 | deepseek-r1:1.5b | 90 | correct | correct value 42 with working shown |
| 30 | deepseek-r1:14b | 90 | correct | correct value 42 with working shown |
| 31 | deepseek-r1:7b | 90 | correct | correct value 42 with working shown |
| 32 | lfm2.5:8b | 90 | correct | correct value 42 after a think block |
| 33 | starcoder:15b | 30 | incorrect | states 17 + 25 = 42 then degenerates into template tokens |
| 34 | starcoder:1b | 0 | incorrect | repeats the prompt indefinitely |
| 35 | starcoder:3b | 0 | incorrect | runs away into unrelated arithmetic questions; never answers |
| 36 | starcoder:7b | 0 | incorrect | repeats the prompt indefinitely |

## Ungradable

- starcoder2:15b - empty response (BOM only)
- inkling-2-mini - no output at all; model error
