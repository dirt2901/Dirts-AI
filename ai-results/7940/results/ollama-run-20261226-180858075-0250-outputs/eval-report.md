# Evaluation report - ai-results/7940/results/ollama-run-20261226-180858075-0250-outputs

Generated 2027-01-01T21:40:22 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261226-180858075-0250-outputs`
- Prompt: make a comparison between Rust, C, Erlang, Python, V and Forth and summarize pros and cons
- Template snapshot: `eval-template.md` (canonical key `compare-langs-6-519d1f4d`, version 1)
- Graded: 16, ungradable: 1
- Average score: 85.4
- Verdicts: correct 14, partial 2

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite4.2:30b | 97 | correct | Comprehensive matrix and detailed per-language pros/cons; accurate across all six with clear trade-offs and recommendations. |
| 2 | gpt-oss:120b | 96 | correct | Excellent multi-dimension comparison with accurate pros/cons and grounded practical recommendations for all six. |
| 3 | ornith-1.5:35b | 95 | correct | Excellent comparison table, accurate balanced pros/cons and practical guidance covering all six. |
| 4 | ornith-1.5:122b | 94 | correct | Concise accurate quick-reference table and balanced pros/cons with clear bottom-line guidance for all six. |
| 5 | gpt-oss-safeguard:120b | 93 | correct | Strong comparison table plus accurate pros/cons for all six; only small overstatement on V memory model. |
| 6 | gpt-oss-safeguard:20b | 93 | correct | Thorough per-language pros/cons tables and comparative scoreboard; accurate with minor simplifications. |
| 7 | qwen3:30b | 91 | correct | Rich comparison matrix and recommendations for all six; accurate overall with some strong opinions and minor glitches. |
| 8 | gpt-oss:20b | 89 | correct | Detailed attribute tables and per-language pros/cons; a few typing-table inaccuracies but broadly accurate and comparative. |
| 9 | qwen3:32b | 89 | correct | Well-structured category tables and pros/cons summary for all six; minor inaccuracy claiming V lacks native concurrency. |
| 10 | qwen3-next:latest | 87 | correct | Concise accurate pros/cons and decision guide for all six; a couple errors (Erlang single-threaded VM, V no GC). |
| 11 | granite4.1:30b | 86 | correct | Balanced pros/cons and summary for all six; mostly accurate though somewhat shallow in places. |
| 12 | lfm2.5:24b | 86 | correct | Detailed, accurate comparison grouped by paradigm with pros/cons for all six; minor misplaced claim about Rust concurrency. |
| 13 | qwen2.5-coder:32b | 84 | correct | Clear pros/cons and summary for all six; mostly accurate but generic and a few weaker points on Forth and V. |
| 14 | deepseek-r1:70b | 82 | correct | Accurate pros/cons and comparison table for all six; solid but terse and some table ratings debatable. |
| 15 | deepseek-r1:32b | 77 | partial | Covers all six with categories and summaries but shallow and has inaccuracies on V's concurrency, memory management and use cases. |
| 16 | deepseek-coder:1.3b-instruct-q4_1 | 28 | partial | Covers all six with pros/cons but multiple factual errors (Rust no heap allocation, V as teaching language, Forth easy to learn) and repetitive vague claims. |

## Ungradable

- mistral-medium-3.5:latest - Model errored (timed out) with no usable response.
