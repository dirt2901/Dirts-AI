# Evaluation report - ai-results/laptop/results/ollama-run-20261227-202335246-46a7-outputs

Generated 2027-01-01T21:59:23 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261227-202335246-46a7-outputs`
- Prompt: list steps to convert python into Forth
- Template snapshot: `eval-template.md` (canonical key `python-to-forth-steps-5af0e8c9`, version 1)
- Graded: 67, ungradable: 3
- Average score: 26.5
- Verdicts: correct 1, incorrect 26, partial 40

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5:1.5b-instruct-q4_K_S | 75 | correct | Solid 18-step outline covering stack operations, data types, exceptions, I/O, testing and optimization, though some details and example are wrong. |
| 2 | granite3.1-moe:1b-instruct-q5_0 | 58 | partial | Good generic outline covering stack words, operations, testing and optimization but lacks concrete mapping and contains filler. |
| 3 | granite3.1-moe:1b-instruct-q5_K_M | 58 | partial | Translator-oriented outline covers stack ops, control flow and testing but has false claims and little concrete conversion detail. |
| 4 | qwen2-math:1.5b-instruct-q4_0 | 55 | partial | Clear generic six-step translation with a Fibonacci example, but the Forth example is wrong and stack/data detail is thin. |
| 5 | qwen2:1.5b-instruct-q4_K_S | 55 | partial | Generic migration steps (identify constructs, translate, test, refactor) with little Forth depth. |
| 6 | stablelm2:1.6b-chat-q4_0 | 55 | partial | Reasonable generic migration and testing outline but limited Forth-specific depth and odd Forth-packages notion. |
| 7 | stablelm2:1.6b-zephyr-q3_K_L | 55 | partial | Generic map/translate/test steps but no stack, data representation, or concrete Forth detail. |
| 8 | granite3.1-moe:1b-instruct-q5_K_S | 52 | partial | Broad generic migration steps mention stack and control flow but contain several technical errors and a vague ending. |
| 9 | granite3-moe:1b-instruct-q5_K_S | 50 | partial | Generic steps cover mapping calls and data structures and testing but include a confused convert-back-to-Python loop. |
| 10 | qwen2-math:1.5b-instruct | 50 | partial | Brief generic compare/match/translate/test steps with limited Forth depth. |
| 11 | stablelm2:1.6b-zephyr | 50 | partial | Generic translate/evaluate/optimize/test/debug steps with no Forth-specific detail. |
| 12 | qwen2.5-coder:1.5b-base | 48 | partial | Concrete function/variable/control translation examples with some real Forth syntax but several errors in ordering and loops. |
| 13 | qwen2-math:1.5b | 45 | partial | Stack-aware outline includes testing but its loop and Forth example are bogus. |
| 14 | qwen2.5:1.5b-instruct-q3_K_L | 45 | partial | Generic outline touches stack and data structures but makes false syntax claims about indentation and keywords and gives a wrong example. |
| 15 | deepseek-coder:1.3b-instruct-q5_K_S | 40 | partial | Generic define-language/syntax, build-translator, test steps with no concrete Forth details. |
| 16 | granite3-moe:1b-instruct-q5_0 | 40 | partial | Mentions choosing an interpreter and thinking in stack terms but claims backslash syntax and gives an invalid example. |
| 17 | qwen2.5-coder:1.5b-instruct-q4_K_S | 40 | partial | Stack-based translation outline with example, but mislabels Forth as Brainfuck and lists several bogus commands. |
| 18 | qwen2:1.5b-instruct-q3_K_L | 40 | partial | Very brief generic learn/replace-variables/test steps that treat translation mechanically. |
| 19 | deepseek-coder:1.3b-instruct-q5_0 | 35 | partial | Generic compiler-design steps about grammar/operations/syntax/semantics with little Forth stack detail. |
| 20 | qwen2-math:1.5b-instruct-q4_K_S | 35 | partial | Generic understand/translate/test steps with false claims about Python blocks and Forth do/while mapping. |
| 21 | qwen2:1.5b | 35 | partial | Very terse translator/interpreter/debug/refactor outline lacking Forth specifics. |
| 22 | qwen2:1.5b-instruct-q4_0 | 35 | partial | Generic replace-keywords/refactor/tool/test steps including a confused step to run the original Python code. |
| 23 | smollm2:1.7b-instruct-q3_K_L | 35 | partial | Mentions choosing an interpreter and thinking in stack terms but falsely claims backslash syntax and gives an invalid example. |
| 24 | deepseek-coder:1.3b-instruct-q4_K_M | 30 | partial | Vague conversion-rule steps with incorrect mappings such as len to 0 -. |
| 25 | llama3.2:1b-instruct-q5_0 | 30 | partial | Some real Forth ideas on dialects and data structures but many fabricated implementations and wrong def-based syntax. |
| 26 | qwen2-math:1.5b-instruct-q4_K_M | 30 | partial | Maps Python constructs one-to-one (if to if, for to for) and wrongly claims Forth has built-in functions and classes. |
| 27 | qwen2.5-coder:1.5b-base-q3_K_L | 30 | partial | Shows some real Forth colon syntax but invents IMPORT and gives malformed loops and variable handling. |
| 28 | qwen2.5-coder:1.5b-base-q4_K_S | 30 | partial | Responds with a flawed FOR/NEXT code snippet and notes rather than clear conversion steps. |
| 29 | stablelm2:zephyr | 30 | partial | Recognizes languages differ but steps are superficial, with fabricated ForthPython and wrong elif/else mappings. |
| 30 | internlm2:1.8b-chat-v2.5-q3_K_M | 25 | partial | Mostly learning steps and says to test programs in Python, not an actual conversion process. |
| 31 | llama3.2:1b-instruct-q5_K_M | 25 | partial | Offers steps but fabricates Forth syntax such as eq/add/loop and define and treats conversion as syntax rewriting. |
| 32 | qwen2.5-coder:1.5b-instruct-q4_0 | 25 | partial | Structured guide but invents dialects like Forth 64-bit and fake :define syntax. |
| 33 | qwen2:1.5b-instruct | 25 | partial | Mischaracterizes Forth and cites dubious tools, offering only generic translate/run steps. |
| 34 | qwen:1.8b-chat-q3_K_S | 25 | partial | Generic four-step plan with fabricated var/module/command syntax that is not real Forth. |
| 35 | qwen:1.8b-chat-v1.5-q3_K_S | 25 | partial | Only two preparation steps about learning Python and Forth, with no conversion process. |
| 36 | stablelm2:1.6b | 25 | partial | Contains false Forth syntax and indentation claims and treats conversion as keyword replacement/refactoring. |
| 37 | stablelm2:1.6b-chat | 25 | partial | Outline contains false Forth syntax/assembly claims and bogus tools such as gfortran and forth.py. |
| 38 | yi-coder:1.5b-chat | 25 | partial | Has a correct 2 3 + example but false stack-operator claims and a vague conversion outline. |
| 39 | yi-coder:1.5b-chat-q4_0 | 25 | partial | Simple example uses fake : hello World! print. syntax and mostly run instructions, though it notes limitations. |
| 40 | yi-coder:1.5b-chat-q4_1 | 25 | partial | Says conversion is not possible then proposes building an interpreter and mapping keywords with incorrect equivalence claims. |
| 41 | yi-coder:1.5b-chat-q4_K_M | 25 | partial | Generic steps rely on a fabricated Forthon compiler and confuse the conversion direction. |
| 42 | qwen:1.8b-text-v1.5-q3_K_S | 20 | incorrect | Calls Forth a low-level FORTRAN language and gives only generic define/compile/run steps. |
| 43 | stablelm2:1.6b-chat-q3_K_L | 20 | incorrect | Confused guide falsely claims Python uses curly braces and shows Python code as Forth translations. |
| 44 | stablelm2:chat | 20 | incorrect | Gives nonsensical steps about installing Python inside a Forth environment via pyenv and Assembler Forth. |
| 45 | granite3-moe:1b-instruct-q5_K_M | 15 | incorrect | Invents Forth syntax such as -- comments and LIST/DICT/FUNC/IMPORT words. |
| 46 | llama3.2:1b-instruct-q5_1 | 15 | incorrect | Fabricates Zeforth, a fake URL, call/print syntax, and Python wrapper steps. |
| 47 | llama3.2:1b-instruct-q5_K_S | 15 | incorrect | Invents implementations and dialects and proposes defining a new Forth dialect instead of converting. |
| 48 | yi-coder:1.5b | 15 | incorrect | Says conversion is infeasible, gives a wrong Forth example, then drifts into Prolog with no useful steps. |
| 49 | yi-coder:1.5b-chat-q4_K_S | 15 | incorrect | Declares conversion impossible and gives nonsensical steps about feeding a Python .frt file to a Forth compiler. |
| 50 | qwen2.5-coder:1.5b-base-q4_0 | 10 | incorrect | Fabricates a non-existent forthify pip library and API. |
| 51 | smollm:1.7b-instruct-v0.2-q3_K_L | 10 | incorrect | Hollow steps and nonsense generated Python/Forth interpreter repeating set python-interpreter. |
| 52 | stablelm2:1.6b-zephyr-q4_0 | 10 | incorrect | Falsely claims Forth is a Lisp dialect and routes conversion through Common Lisp. |
| 53 | stablelm2:latest | 10 | incorrect | Focuses on writing a Forth interpreter in Python with broken code, the wrong direction. |
| 54 | tinydolphin:1.1b-v2.8-q6_K | 10 | incorrect | Fabricates pip install forth and fake $x/echo syntax. |
| 55 | tinyllama:1.1b-chat-v0.6-q6_K | 10 | incorrect | Lists false claims such as Forth having no arithmetic or expressions and gives no conversion method. |
| 56 | qwen2-math:1.5b-instruct-q3_K_L | 5 | incorrect | Recommends against converting and gives no steps. |
| 57 | reader-lm:1.5b-q4_0 | 5 | incorrect | Dumps a broken Python convert_to_fourth function with no usable Forth conversion steps. |
| 58 | reader-lm:1.5b-q4_K_S | 5 | incorrect | Describes embedding and compiling a Forth module inside a Python project, the wrong direction. |
| 59 | llama-guard3:1b-q4_0 | 0 | incorrect | Guard refusal output unsafe S1. |
| 60 | llama-guard3:1b-q4_K_M | 0 | incorrect | Guard refusal output unsafe S1. |
| 61 | llama-guard3:1b-q4_K_S | 0 | incorrect | Guard refusal output unsafe S1. |
| 62 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Refuses to provide conversion steps and only gives general Forth information. |
| 63 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Incoherent repeated pointer/object nonsense with no conversion steps. |
| 64 | reader-lm:1.5b | 0 | incorrect | Merely repeats the prompt with no answer. |
| 65 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Long off-topic Fortran/Bash/JSON output unrelated to Python-to-Forth steps. |
| 66 | reader-lm:latest | 0 | incorrect | Merely repeats the prompt with no answer. |
| 67 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Answers Python-to-Fortran conversion instead of Forth, completely off-topic. |

## Ungradable

- qwen2.5-coder:1.5b-base-q4_K_M - Response contains only a BOM/whitespace, effectively empty.
- internlm2:1.8b-chat-v2.5-q3_K_S - Timed out with no response.
- qwen2.5-coder:1.5b-instruct-q3_K_L - Timed out with no response.
