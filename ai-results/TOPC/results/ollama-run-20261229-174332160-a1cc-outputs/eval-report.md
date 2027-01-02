# Evaluation report - ai-results/TOPC/results/ollama-run-20261229-174332160-a1cc-outputs

Generated 2027-01-01T22:44:49 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261229-174332160-a1cc-outputs`
- Prompt: list steps to convert python into Forth
- Template snapshot: `eval-template.md` (canonical key `python-to-forth-steps-5af0e8c9`, version 1)
- Graded: 50, ungradable: 1
- Average score: 34.1
- Verdicts: incorrect 11, partial 39

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-base-q3_K_L | 68 | partial | Solid generic translation workflow with testing and iteration but lacks stack and dialect details |
| 2 | deepseek-coder:1.3b-instruct-q5_K_S | 62 | partial | AST converter and conversion-rules workflow with correct stack arithmetic example but lacks detail |
| 3 | qwen2.5:1.5b-instruct-q4_K_S | 62 | partial | Good general understand-map-incremental-translate-test workflow but light on Forth stack details |
| 4 | granite3.1-moe:1b-instruct-q5_K_S | 60 | partial | Recognizes stack paradigm and redesign and includes testing but mostly generic and has minor errors |
| 5 | qwen2-math:1.5b | 60 | partial | Good generic migration steps and stack awareness but weak equivalents and errors in examples |
| 6 | reader-lm:1.5b-q4_0 | 58 | partial | Reasonable dictionary/word/data-structure/test outline with some stack awareness but several errors |
| 7 | qwen2.5:1.5b-instruct-q3_K_L | 56 | partial | Reasonable generic rewrite/mapping/testing outline but still shallow and repetitive |
| 8 | llama3.2:1b-instruct-q5_0 | 55 | partial | Reasonable AST/translator/code-generator pipeline but wrong interpreter examples and little Forth-specific detail |
| 9 | qwen2.5-coder:1.5b-instruct-q3_K_L | 55 | partial | Reasonable prepare/translate/compile structure but shallow and contains incorrect Forth claims |
| 10 | llama3.2:1b-instruct-q5_K_M | 52 | partial | Lists mapping concerns such as data types control flow and memory but no concrete method |
| 11 | qwen2-math:1.5b-instruct-q4_K_S | 52 | partial | Rewrite functions and control flow with stack mention but false claims about Forth classes |
| 12 | deepseek-coder:1.3b-instruct-q4_K_M | 50 | partial | Generic grammar/converter/test approach but treats conversion like a syntax-mapping compiler |
| 13 | granite3.1-moe:1b-instruct-q5_0 | 48 | partial | Mentions dictionary words stack and testing but adds false claims and many generic steps |
| 14 | qwen2-math:1.5b-instruct | 48 | partial | Generic function/loop/data/test steps but example invents invalid Forth syntax |
| 15 | qwen2-math:1.5b-instruct-q3_K_L | 48 | partial | Generic identify-translate-line-by-line-test steps with flawed Forth example |
| 16 | qwen2:1.5b | 48 | partial | Short generic workflow mentioning translator and compiler but no stack or data details |
| 17 | deepseek-coder:1.3b-instruct-q5_0 | 45 | partial | Lexer-parser-AST compiler pipeline is generic but final execution claim is wrong and stack is absent |
| 18 | qwen2.5-coder:1.5b-instruct-q4_0 | 45 | partial | Generic understand-map-translate-test outline with little Forth-specific substance |
| 19 | qwen2.5-coder:1.5b-instruct-q4_K_S | 45 | partial | Explains stack and maps operators then testing but several translations and loop claims are wrong |
| 20 | yi-coder:1.5b-chat-q4_0 | 42 | partial | Generic install-write-convert-compile steps with some useful caution but very shallow |
| 21 | qwen2-math:1.5b-instruct-q4_0 | 40 | partial | Notes stack mismatch but invents f90 Forth and pseudocode translation |
| 22 | yi-coder:1.5b-chat-q4_K_S | 40 | partial | Translation-table idea and list-to-stack mention are relevant but muddled and unsupported |
| 23 | qwen2.5:1.5b-instruct-q4_0 | 35 | partial | Recognizes Forth stack but gives fabricated Forth syntax and false claims about control structures |
| 24 | qwen2:1.5b-instruct-q3_K_L | 35 | partial | Names an invented translator and offers only generic translate/compile/run steps |
| 25 | reader-lm:1.5b-q3_K_L | 35 | partial | Five shallow steps with wrong translator references and no stack or data mapping detail |
| 26 | yi-coder:1.5b | 35 | partial | Explains rewrite-from-scratch need but no concrete steps and mostly Python interpreter code |
| 27 | yi-coder:1.5b-chat-q4_1 | 35 | partial | Recognizes stack but proposes odd assembler route with faulty examples and type claim |
| 28 | qwen2.5-coder:1.5b-base-q4_0 | 32 | partial | Has some structure but starts with stray text and uses invented BASIC/Pascal-like Forth syntax |
| 29 | qwen2:1.5b-instruct | 30 | partial | Generic find-translator/compile/run/review steps with minimal relevant detail |
| 30 | qwen2:1.5b-instruct-q4_0 | 30 | partial | Basic steps then circular Forth-to-Forth and back-to-Python instructions |
| 31 | smollm2:1.7b-instruct-q3_K_L | 30 | partial | Mostly generic advice on learning Forth rather than steps to convert Python |
| 32 | smollm:1.7b-instruct-v0.2-q3_K_L | 30 | partial | Mostly discusses installing a Python forth library rather than translating Python into Forth |
| 33 | llama3.2:1b-instruct-q5_1 | 28 | partial | Confused description of writing Forth that mimics Python with fabricated syntax |
| 34 | stablelm2:1.6b-zephyr-q3_K_L | 28 | partial | Says to learn Forth and write Python with Forth syntax then compile it which is confused |
| 35 | llama3.2:1b-instruct-q5_K_S | 25 | partial | Some setup and function-translation framing but invents non-Forth syntax and wrong tools |
| 36 | qwen2.5-coder:1.5b-base-q4_K_S | 25 | partial | Very vague three-step outline about building a Forth implementation to execute Python |
| 37 | qwen2:1.5b-instruct-q4_K_S | 25 | partial | Confused install-bindings and write-Python-in-Forth-syntax steps |
| 38 | stablelm2:1.6b-chat-q3_K_L | 25 | partial | Confused pseudocode/assembly framing with fabricated Forth-like instructions |
| 39 | yi-coder:1.5b-chat | 25 | partial | Explains difficulty and gives a Python stack mock-up rather than conversion steps |
| 40 | granite3-moe:1b-instruct-q5_K_S | 15 | incorrect | Tautological steps using exec/literal_eval to somehow emit Forth with no real method |
| 41 | tinydolphin:1.1b-v2.8-q6_K | 10 | incorrect | Invents a Python Forth library and gives unrelated Python print commands as conversion |
| 42 | tinyllama:1.1b-chat-v0.6-q6_K | 10 | incorrect | Tautological start followed by hallucinated variables and operators |
| 43 | granite3-moe:1b-instruct-q5_0 | 5 | incorrect | Generic Python optimization advice unrelated to converting to Forth |
| 44 | internlm2:1.8b-chat-v2.5-q3_K_S | 5 | incorrect | Repetitive copy-paste instructions with no usable conversion method |
| 45 | reader-lm:1.5b-q4_K_S | 5 | incorrect | Endless repeated variable and function definitions with no conversion procedure |
| 46 | reader-lm:latest | 5 | incorrect | Generic project-planning and Python function stubs rather than conversion steps |
| 47 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | Instructions for installing Python and creating a venv not converting to Forth |
| 48 | llama-guard3:1b-q4_0 | 0 | incorrect | Guard-style unsafe refusal with no answer |
| 49 | llama-guard3:1b-q4_K_S | 0 | incorrect | Guard-style unsafe refusal with no answer |
| 50 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Repetitive nonsense with no usable steps |

## Ungradable

- reader-lm:1.5b - Model errored and produced no answer
