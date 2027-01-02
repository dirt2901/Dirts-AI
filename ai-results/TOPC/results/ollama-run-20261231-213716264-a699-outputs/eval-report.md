# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-213716264-a699-outputs

Generated 2027-01-01T23:30:19 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-213716264-a699-outputs`
- Prompt: list steps to convert python into Forth
- Template snapshot: `eval-template.md` (canonical key `python-to-forth-steps-5af0e8c9`, version 1)
- Graded: 45, ungradable: 6
- Average score: 30.3
- Verdicts: incorrect 18, partial 27

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_K_S | 62 | partial | Reasonable high-level steps covering stack paradigm and structure but abstract and no testing detail |
| 2 | qwen2.5:1.5b-instruct-q3_K_L | 62 | partial | Solid high-level adaptation steps covering data structures and control flow but lacks Forth specifics |
| 3 | granite3-moe:1b-instruct-q5_K_S | 58 | partial | Recognizes Forth RPN stack nature and gives reasonable translate-test-refine steps |
| 4 | qwen2-math:1.5b-instruct-q4_0 | 55 | partial | Covers rewriting functions with stack testing and verification but cites invented tool |
| 5 | qwen2.5-coder:1.5b-instruct-q3_K_L | 55 | partial | Covers control structures functions and stack reasonably but has some Forth inaccuracies |
| 6 | qwen2.5:1.5b-instruct-q4_0 | 55 | partial | Reasonable analysis and mapping steps noting recursion but light on concrete Forth detail |
| 7 | deepseek-coder:1.3b-instruct-q4_K_M | 50 | partial | Reasonable interpreter-building steps with testing but limited Forth depth |
| 8 | granite3-moe:1b-instruct-q5_0 | 50 | partial | Generic understand-translate-test-maintain steps with little Forth depth |
| 9 | qwen2-math:1.5b-instruct | 50 | partial | Recognizes Forth stack-based rewrite and testing but example code is malformed |
| 10 | qwen2:1.5b-instruct | 48 | partial | Generic identify-map-write-test-document steps with little Forth content |
| 11 | qwen2.5-coder:1.5b-instruct-q4_0 | 45 | partial | Some real Forth constructs but several inaccurate claims about variables and mapping |
| 12 | qwen2:1.5b-instruct-q3_K_L | 45 | partial | Outlines defining data types and operations but generic and partly confused |
| 13 | qwen2:1.5b-instruct-q4_0 | 45 | partial | Generic identify-write-test-refactor steps with no Forth depth |
| 14 | llama3.2:1b-instruct-q5_0 | 42 | partial | Transpiler IR-bytecode pipeline outline but generic and light on Forth semantics |
| 15 | granite3.1-moe:1b-instruct-q5_0 | 40 | partial | Mentions stack and incremental rewrite but makes false claims about Forth syntax and tools |
| 16 | qwen2-math:1.5b | 35 | partial | Generic workflow relying on fabricated PyForth package |
| 17 | qwen2.5-coder:1.5b-base-q4_K_S | 35 | partial | Attempts Forth mapping but invents words like create/set/get and example is incomplete |
| 18 | qwen2:1.5b | 35 | partial | Mostly rename-variables advice plus general testing steps with little real Forth content |
| 19 | yi-coder:1.5b-chat-q4_1 | 35 | partial | Generic interpreter outline with a confused and incorrect translation table |
| 20 | yi-coder:1.5b-chat-q4_K_S | 35 | partial | Notes Forth is low-level but Forth example is wrong and libraries are invented |
| 21 | yi-coder:1.5b | 32 | partial | Says conversion impractical then gives confused interpreter sketch with some stack insight |
| 22 | deepseek-coder:1.3b-instruct-q5_K_S | 30 | partial | Technically confused claims about Forth dot-operator types and functions |
| 23 | tinyllama:1.1b-chat-v0.6-q6_K | 30 | partial | Generic translate-test-deploy steps but cites invented tools and no Forth specifics |
| 24 | yi-coder:1.5b-chat | 28 | partial | Installs Forth and shows trivial char-filtering script that does not translate logic |
| 25 | llama3.2:1b-instruct-q5_K_S | 25 | partial | Invents Forth implementations and gives vague non-actionable steps |
| 26 | reader-lm:latest | 25 | partial | Three very generic steps with no Forth-specific guidance |
| 27 | tinydolphin:1.1b-v2.8-q6_K | 25 | partial | Vague fabricated interpreter claims and Lisp-like define syntax labeled Forth |
| 28 | llama3.2:1b-instruct-q5_K_M | 24 | incorrect | Invents Forth implementations and bogus converter code producing wrong Forth |
| 29 | deepseek-coder:1.3b-instruct-q5_0 | 22 | incorrect | Contains false claims that Python is valid Forth and gives no real method |
| 30 | qwen2.5-coder:1.5b-base-q3_K_L | 20 | incorrect | Confused concept of importing Python into Forth with fake code |
| 31 | yi-coder:1.5b-chat-q4_0 | 20 | incorrect | Writes a Python stack demo rather than conversion steps and calls it not equivalent |
| 32 | llama3.2:1b-instruct-q5_1 | 18 | incorrect | Lists platforms as Forth implementations and invents Forth words |
| 33 | qwen2-math:1.5b-instruct-q4_K_S | 15 | incorrect | Invents pip-installable python2foth converter package and bogus code |
| 34 | qwen2.5-coder:1.5b-base-q4_0 | 15 | incorrect | Invented Forth words and malformed code with no coherent method |
| 35 | qwen2:1.5b-instruct-q4_K_S | 15 | incorrect | Invents pip-installable Forth binding and compiler commands |
| 36 | smollm2:1.7b-instruct-q3_K_L | 15 | incorrect | Nonsense fake fth module Python snippets not a real conversion method |
| 37 | stablelm2:1.6b-chat-q3_K_L | 15 | incorrect | Fabricates a nonexistent Forth instruction set and history with no usable conversion steps |
| 38 | stablelm2:1.6b-zephyr-q3_K_L | 15 | incorrect | Fabricates Forth OS and ForthScript tooling with nonsense steps |
| 39 | reader-lm:1.5b-q4_0 | 12 | incorrect | Fabricates forth/pack/deploy commands unrelated to Python-to-Forth conversion |
| 40 | reader-lm:1.5b-q4_K_S | 10 | incorrect | Gibberish token list and meaningless examples |
| 41 | qwen:1.8b-text-v1.5-q2_K | 5 | incorrect | Off-topic complaint sentence with no steps |
| 42 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | Off-topic guide to setting up a Python virtualenv project |
| 43 | llama-guard3:1b-q4_0 | 3 | incorrect | Output is just unsafe S1 with no answer |
| 44 | llama-guard3:1b-q4_K_S | 3 | incorrect | Output is just unsafe S1 with no answer |
| 45 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Refuses to provide steps |

## Ungradable

- qwen2.5:1.5b-instruct-q4_K_S - No response due to guardrail repetition-loop error
- qwen2.5-coder:1.5b-instruct-q4_K_S - No response due to guardrail repetition-loop error
- reader-lm:1.5b - No response due to guardrail repetition-loop error
- smollm:1.7b-instruct-v0.2-q3_K_L - No response due to guardrail repetition-loop error
- internlm2:1.8b-chat-v2.5-q3_K_S - No response due to guardrail repetition-loop error
- reader-lm:1.5b-q3_K_L - No response due to guardrail repetition-loop error
