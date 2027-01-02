# Evaluation report - ai-results/laptop/results/ollama-run-20261230-184807458-4d71-outputs

Generated 2027-01-01T22:19:07 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261230-184807458-4d71-outputs`
- Prompt: list steps to convert python into Forth
- Template snapshot: `eval-template.md` (canonical key `python-to-forth-steps-5af0e8c9`, version 1)
- Graded: 59, ungradable: 11
- Average score: 34.2
- Verdicts: correct 1, incorrect 15, partial 43

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2-math:1.5b-instruct-q4_K_M | 76 | correct | Accurate step-by-step method covering both languages; Forth stack structures; translation; output comparison testing and optimization |
| 2 | qwen2.5:1.5b-instruct-q4_K_S | 72 | partial | Solid structured conversion sequence covering stack paradigm data structures and testing but examples and toolchain details are faulty |
| 3 | granite3-moe:1b-instruct-q5_0 | 70 | partial | Clear practical steps noting stack-based translation control structures and testing but light on data mapping and toolchain |
| 4 | granite3-moe:1b-instruct-q5_K_S | 65 | partial | Forth-aware implementation steps covering data types operations and testing but lacks translation and toolchain detail |
| 5 | granite3-moe:1b-instruct-q5_K_M | 62 | partial | Solid generic steps noting Forth stack and postfix nature with testing and optimization but limited Forth specifics |
| 6 | qwen2.5-coder:1.5b-base-q4_0 | 62 | partial | Shows Forth stack words and simple word definitions but several examples have wrong stack effects or order |
| 7 | qwen2-math:1.5b-instruct-q4_K_S | 60 | partial | Understand/translate/test sequence with stack awareness and examples but examples use invalid Forth syntax |
| 8 | deepseek-coder:1.3b-instruct-q5_K_S | 58 | partial | Structured steps with testing and error handling but relies on tokenization and wrong claims about Forth typing |
| 9 | granite3.1-moe:1b-instruct-q5_K_M | 58 | partial | Covers core constructs and stack operations with testing but contains false Forth/Python comparisons |
| 10 | qwen2-math:1.5b-instruct | 58 | partial | Clean generic migration steps including testing but no stack paradigm or Forth-specific data mapping |
| 11 | qwen2.5:1.5b-instruct-q3_K_L | 55 | partial | Reasonable generic porting steps including testing but little Forth stack or data representation depth |
| 12 | stablelm2:1.6b-chat | 55 | partial | Reasonable generic translator/converter workflow with testing but little Forth-specific stack or data mapping |
| 13 | deepseek-coder:1.3b-instruct-q4_K_M | 52 | partial | Plausible AST-to-Forth compiler pipeline but lacks stack/data details and uses fake Forth syntax |
| 14 | llama3.2:1b-instruct-q5_K_S | 52 | partial | Covers toolchain choice and testing but gives wrong stack/data claims and an invalid example |
| 15 | stablelm2:1.6b-zephyr-q3_K_L | 50 | partial | Reasonable generic translation checklist but invents Forth keywords and misstates compilation |
| 16 | deepseek-coder:1.3b-instruct-q5_0 | 48 | partial | Covers stack parameter passing and testing but has wrong claims about syntax similarity and Forth typing |
| 17 | granite3.1-moe:1b-instruct-q5_K_S | 45 | partial | Mentions stack and testing but includes confused steps and no concrete translation method |
| 18 | qwen2-math:1.5b | 45 | partial | Identifies Forth as stack-based and lists steps but gives wrong word syntax and a nonsensical example |
| 19 | qwen2.5-coder:1.5b-instruct-q3_K_L | 45 | partial | Generic steps with some Forth words and a stack-effect example but wrong claims and garbled control-structure syntax |
| 20 | qwen2:1.5b | 45 | partial | Generic learn/translate/test steps with weak Forth accuracy and no stack detail |
| 21 | qwen2:1.5b-instruct-q4_K_S | 42 | partial | Short vague learn/translate/test/optimize list; direction is right but lacks Forth detail |
| 22 | llama3.2:1b-instruct-q5_0 | 40 | partial | Structured steps with testing but relies on invented data types and questionable Forth implementations |
| 23 | qwen2.5-coder:1.5b-base-q4_K_S | 40 | partial | Generic understand-translate-test steps with fabricated Forth type keywords and no stack mapping |
| 24 | qwen2:1.5b-instruct-q4_0 | 40 | partial | Generic break-down/create/test/optimize steps with no Forth stack or data representation detail |
| 25 | yi-coder:1.5b-chat-q4_K_M | 40 | partial | Mostly learning steps plus translating one toy program without a general conversion method |
| 26 | qwen2.5-coder:1.5b-instruct-q4_0 | 38 | partial | Generic structure with testing but treats Forth syntax like Python and gives invalid loop examples |
| 27 | qwen2:1.5b-instruct | 35 | partial | Long list of symbol/operator tables but no actual translation method or stack representation |
| 28 | reader-lm:1.5b-q4_0 | 35 | partial | Parse-rewrite-validate pipeline is plausible but uses a fabricated library and ignores Forth stack representation |
| 29 | smollm2:1.7b-instruct-q3_K_L | 35 | partial | Generic compile/debug steps with fabricated Forth terms and an invalid example |
| 30 | granite3.1-moe:1b-instruct-q5_0 | 32 | partial | Dismisses conversion and gives a flawed factorial example with major false claims about Forth and Python stacks |
| 31 | llama3.2:1b-instruct-q5_K_M | 32 | partial | Structured-looking workflow but depends on fabricated tools and a bogus translator |
| 32 | qwen2-math:1.5b-instruct-q4_0 | 32 | partial | Understand/translate/test sequence with invalid invented Forth dialect and no stack data mapping |
| 33 | internlm2:1.8b-chat-v2.5-q3_K_M | 30 | partial | Very vague study steps and confused direction of writing Python using Forth syntax |
| 34 | qwen2.5:1.5b-instruct-q4_0 | 30 | partial | Acknowledges difficulty but gives generic interpreter pseudocode rather than conversion steps |
| 35 | qwen:1.8b-chat-v1.5-q3_K_S | 30 | partial | Only three vague steps (identify, translate, evaluate) with no Forth-specific guidance |
| 36 | stablelm2:latest | 30 | partial | Translation-table idea but false claims about Forth registers; control flow and exceptions |
| 37 | yi-coder:1.5b | 30 | partial | Describes simulating Python with a stack interpreter and invalid nested Forth definitions rather than converting |
| 38 | stablelm2:chat | 28 | partial | Mostly Python interpreter selection and fabricated printf translation; confused approach |
| 39 | stablelm2:zephyr | 28 | partial | Lists generic conversion steps but falsely claims Forth uses braces and Python-like syntax |
| 40 | qwen2.5-coder:1.5b-instruct-q4_K_S | 25 | partial | Relies on a nonexistent Python forth library for parsing and conversion |
| 41 | stablelm2:1.6b | 25 | partial | Treats Forth as Python-like syntax with := variables and def functions; technically confused |
| 42 | stablelm2:1.6b-chat-q4_0 | 25 | partial | Generic steps around an invalid gibberish Forth program and wrong syntax explanations |
| 43 | yi-coder:1.5b-chat-q4_1 | 25 | partial | Install-write-convert-compile-run sequence with invented Forth code and commands |
| 44 | yi-coder:1.5b-chat-q4_K_S | 25 | partial | Falsely says Forth uses braces and gives vague pseudocode without valid conversion |
| 45 | tinyllama:1.1b-chat-v0.6-q6_K | 18 | incorrect | Steps mostly install and run Forth; claims it compiles Python with no real conversion |
| 46 | llama3.2:1b-instruct-q5_1 | 15 | incorrect | Lists mistaken language differences with prefix/block confusion and no valid conversion sequence |
| 47 | qwen:1.8b-chat-q3_K_S | 15 | incorrect | Instructions only install and invoke Forth tooling; no conversion steps |
| 48 | stablelm2:1.6b-zephyr | 15 | incorrect | Concludes conversion is not possible and gives contradictory generic steps |
| 49 | yi-coder:1.5b-chat | 15 | incorrect | Proposes translating via another language and gives nonsensical Forth example |
| 50 | qwen2:1.5b-instruct-q3_K_L | 12 | incorrect | Treats Forth as a Lisp-like language to design from scratch; off-base steps |
| 51 | reader-lm:1.5b-q3_K_L | 12 | incorrect | Steps run Forth-to-Python conversion and binaries backwards with wrong history and claims |
| 52 | qwen:1.8b-text-v1.5-q3_K_S | 10 | incorrect | Steps describe copying and compiling unrelated programs with no actual Python-to-Forth translation |
| 53 | llama-guard3:1b-q4_0 | 0 | incorrect | Guardrail output only; no usable answer |
| 54 | llama-guard3:1b-q4_K_M | 0 | incorrect | Guardrail output only; no usable answer |
| 55 | llama-guard3:1b-q4_K_S | 0 | incorrect | Guardrail output only; no usable answer |
| 56 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Nonsense text about repeated Python version conversions with no Forth steps |
| 57 | reader-lm:1.5b | 0 | incorrect | Only echoes prompt with expand artifacts; no conversion steps |
| 58 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Off-topic guide for converting Python to Fortran |
| 59 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Declares conversion impossible and offers only meaningless Forth stub simulation |

## Ungradable

- qwen2.5-coder:1.5b-base-q4_K_M - No response; guardrail repetition loop error
- qwen2.5-coder:1.5b-base - No response; guardrail repetition loop error
- stablelm2:1.6b-zephyr-q4_0 - No response; guardrail repetition loop error
- reader-lm:1.5b-q4_K_S - No response; guardrail repetition loop error
- reader-lm:latest - No response; guardrail repetition loop error
- smollm:1.7b-instruct-v0.2-q3_K_L - No response; guardrail repetition loop error
- stablelm2:1.6b-chat-q3_K_L - No response; guardrail repetition loop error
- tinydolphin:1.1b-v2.8-q6_K - No response; guardrail repetition loop error
- internlm2:1.8b-chat-v2.5-q3_K_S - No response; guardrail repetition loop error
- qwen2.5-coder:1.5b-base-q3_K_L - No response; guardrail repetition loop error
- qwen2-math:1.5b-instruct-q3_K_L - No response; guardrail repetition loop error
