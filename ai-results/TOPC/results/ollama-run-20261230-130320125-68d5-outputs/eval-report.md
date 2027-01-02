# Evaluation report - ai-results/TOPC/results/ollama-run-20261230-130320125-68d5-outputs

Generated 2027-01-01T22:53:09 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261230-130320125-68d5-outputs`
- Prompt: list steps to convert python into Forth
- Template snapshot: `eval-template.md` (canonical key `python-to-forth-steps-5af0e8c9`, version 1)
- Graded: 45, ungradable: 6
- Average score: 29.9
- Verdicts: incorrect 16, partial 29

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3-moe:1b-instruct-q5_K_S | 58 | partial | Generic read-identify-translate-implement-test steps; lacks Forth stack and data mapping |
| 2 | qwen2-math:1.5b-instruct | 55 | partial | Reasonable generic translation and testing steps but no stack or Forth-specific detail |
| 3 | deepseek-coder:1.3b-instruct-q4_K_M | 52 | partial | Generic grammar-translation-table-test plan; no stack paradigm or data mapping |
| 4 | granite3.1-moe:1b-instruct-q5_0 | 52 | partial | Coherent compiler-style plan but generic and no Forth stack or representation detail |
| 5 | qwen2.5-coder:1.5b-base-q3_K_L | 52 | partial | Shows stack ops and testing but confuses interpreter and bytecode pipeline |
| 6 | reader-lm:1.5b | 52 | partial | Concise plausible AST translation pipeline but misses stack/data representation detail |
| 7 | granite3-moe:1b-instruct-q5_0 | 50 | partial | Generic tokenize-parse-generate-test pipeline; little Forth-specific guidance |
| 8 | qwen2-math:1.5b | 48 | partial | Mentions stack and testing but bogus example and vague online-converter advice |
| 9 | qwen2-math:1.5b-instruct-q4_0 | 48 | partial | Covers inventory/logic/data mapping but example is not valid Forth and no testing |
| 10 | qwen2:1.5b-instruct-q4_0 | 48 | partial | Generic identify-translate-test steps with oversimplified Forth variable claim |
| 11 | qwen2-math:1.5b-instruct-q3_K_L | 45 | partial | Generic understand-tool-translate-test-optimize steps with vague tool advice |
| 12 | qwen2.5-coder:1.5b-base-q4_0 | 45 | partial | Generic understand-translate-test plan with fabricated interpreter names |
| 13 | qwen2.5:1.5b-instruct-q4_K_S | 45 | partial | Notes stack-based Forth and testing but proposes writing a Forth interpreter to run Python |
| 14 | qwen2.5:1.5b-instruct-q3_K_L | 42 | partial | Mentions stack and translation/testing but confuses direction by writing a Forth interpreter for Python |
| 15 | qwen2:1.5b-instruct-q4_K_S | 42 | partial | Very brief translation-and-compare plan; right idea but vague and incomplete |
| 16 | smollm:1.7b-instruct-v0.2-q3_K_L | 38 | partial | Mentions stack-based Forth and testing but reverses Forth/Python conversion roles |
| 17 | deepseek-coder:1.3b-instruct-q5_0 | 35 | partial | Generic syntax/data/control analysis but wrongly calls Forth a Lisp subset |
| 18 | llama3.2:1b-instruct-q5_1 | 35 | partial | Generic understand-convert-test structure but mostly incorrect Forth-specific claims |
| 19 | llama3.2:1b-instruct-q5_K_M | 35 | partial | Clear step structure but many fabricated Forth errors (variables as lists/dicts and Guile as compiler) |
| 20 | granite3.1-moe:1b-instruct-q5_K_S | 32 | partial | Treats conversion as creating a Python-like language; wrong infix/parentheses claims |
| 21 | llama3.2:1b-instruct-q5_0 | 32 | partial | Some translation structure but invents Forth lists/dictionaries/modules and OOP-style features |
| 22 | reader-lm:1.5b-q4_K_S | 32 | partial | Wrong Forth description and fabricated translator/compiler commands |
| 23 | deepseek-coder:1.3b-instruct-q5_K_S | 30 | partial | Treats task as designing new syntax/compiler with wrong claims about Forth |
| 24 | smollm2:1.7b-instruct-q3_K_L | 30 | partial | Forth vocabulary/learning steps rather than Python inventory and translation mapping |
| 25 | stablelm2:1.6b-zephyr-q3_K_L | 28 | partial | Confused Forth features and syntax claims with generic translation outline |
| 26 | yi-coder:1.5b-chat | 28 | partial | Claims infeasible then gives three vague steps and bogus sample Forth |
| 27 | yi-coder:1.5b-chat-q4_1 | 28 | partial | Admits non-functional example; few vague conceptual steps and some wrong claims |
| 28 | llama3.2:1b-instruct-q5_K_S | 25 | partial | Describes building a new Python-like language with GC instead of mapping Python to Forth stack |
| 29 | qwen2.5-coder:1.5b-instruct-q4_0 | 25 | partial | Plausible workflow built on a nonexistent py2forth tool |
| 30 | qwen2:1.5b-instruct-q3_K_L | 22 | incorrect | Confused Forth description and cites Fortran compilers as Forth toolchains |
| 31 | yi-coder:1.5b-chat-q4_K_S | 20 | incorrect | False tool claims and says no direct conversion; steps are confused |
| 32 | qwen2:1.5b-instruct | 18 | incorrect | List of Forth learning activities rather than Python-to-Forth conversion steps |
| 33 | reader-lm:1.5b-q3_K_L | 18 | incorrect | Confused symbol-level rewrite with bogus example and repetition |
| 34 | reader-lm:1.5b-q4_0 | 15 | incorrect | Repeated trivial bullets treating Forth as line-by-line Python replacement |
| 35 | stablelm2:1.6b-chat-q3_K_L | 15 | incorrect | Treats Forth as custom assembly with registers; off-target |
| 36 | tinyllama:1.1b-chat-v0.6-q6_K | 15 | incorrect | Invented Forth syntax and install steps; treats Forth like Python |
| 37 | yi-coder:1.5b | 15 | incorrect | False Fyrestack claims and rambling points; no usable conversion method |
| 38 | yi-coder:1.5b-chat-q4_0 | 12 | incorrect | Nonsense script that escapes text or changes case is not a Python-to-Forth conversion |
| 39 | qwen2.5-coder:1.5b-base-q4_K_S | 10 | incorrect | Arithmetic snippet only; not steps and wrongly says values are in registers |
| 40 | qwen2:1.5b | 10 | incorrect | Invented F4 commands unrelated to actual Forth conversion |
| 41 | reader-lm:latest | 10 | incorrect | Reverses direction to Forth-to-Python with invented declarations |
| 42 | llama-guard3:1b-q4_0 | 0 | incorrect | Guardrail refusal output "unsafe S1" with no steps |
| 43 | llama-guard3:1b-q4_K_S | 0 | incorrect | Guardrail refusal output "unsafe S1" with no steps |
| 44 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Refuses and claims direct conversion is not possible |
| 45 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Answers conversion to Fortran not Forth |

## Ungradable

- qwen2.5-coder:1.5b-instruct-q4_K_S - Model error with no response
- qwen2-math:1.5b-instruct-q4_K_S - Model error with no response
- tinydolphin:1.1b-v2.8-q6_K - Model error with no response
- internlm2:1.8b-chat-v2.5-q3_K_S - Model error with no response
- qwen2.5-coder:1.5b-instruct-q3_K_L - Model error with no response
- qwen:1.8b-text-v1.5-q2_K - Model error with no response
