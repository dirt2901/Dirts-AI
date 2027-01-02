# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-225335720-ba1c-outputs

Generated 2027-01-01T23:41:32 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-225335720-ba1c-outputs`
- Prompt: make a C89 compiler in gforth using opencode as a harness and save all files in C:/Users/dirt/tests
- Template snapshot: `eval-template.md` (canonical key `gforth-c89-1cc23b1a`, version 1)
- Graded: 63, ungradable: 27
- Average score: 13.2
- Verdicts: incorrect 48, partial 15

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-instruct-q4_K_S | 40 | partial | Generic lexer/parser/codegen/interpreter outline with tests but no C89 or Gforth detail |
| 2 | deepseek-coder:1.3b-instruct-q4_1 | 30 | partial | Generic compiler-stage overview with invalid pseudo-Gforth; no implementation |
| 3 | deepseek-coder:1.3b-instruct-q4_K_S | 30 | partial | High-level outline with false Gforth syntax claims and no implementation |
| 4 | deepseek-coder:1.3b-instruct-q5_K_S | 30 | partial | High-level parsing/codegen outline with no real Gforth implementation |
| 5 | deepseek-coder:1.3b | 25 | partial | Vague overview with incorrect opencode claims and no code |
| 6 | deepseek-coder:1.3b-instruct-q4_0 | 25 | partial | General guideline with wrong claims about opencode; no implementation |
| 7 | deepseek-coder:latest | 25 | partial | Shallow overview with wrong claims about Gforth and opencode |
| 8 | granite3-moe:1b-instruct-q4_1 | 25 | partial | Fake Gforth skeleton with nonexistent include files and build command; no compiler |
| 9 | llama3.2:1b-instruct-q4_K_M | 25 | partial | Pseudo-language code blocks masquerading as Gforth; nonfunctional |
| 10 | qwen2.5:1.5b-instruct-q3_K_M | 25 | partial | Generic environment guide with invented opencode command; no compiler implemented |
| 11 | qwen2.5:1.5b-instruct-q4_0 | 25 | partial | Lists placeholder files and admits no real compiler is provided |
| 12 | qwen3:0.6b-q8_0 | 25 | partial | Fabricated Gforth script calling opencode as a command; not a compiler |
| 13 | stablelm2:1.6b-chat-q3_K_L | 25 | partial | Invalid C program placed in a .gf file; not a C89 compiler in Gforth |
| 14 | yi-coder:1.5b-chat-q3_K_L | 25 | partial | Fabricated Gforth words and false filesystem claims; no compiler |
| 15 | yi-coder:1.5b-chat-q4_K_S | 25 | partial | Invalid pseudo-Gforth skeleton with placeholder comments only |
| 16 | deepseek-coder:1.3b-instruct | 15 | incorrect | Mixed invalid C/Gforth template with no real compiler logic |
| 17 | deepseek-coder:1.3b-instruct-q5_0 | 15 | incorrect | Abstract opcode/emulator discussion with no implementation |
| 18 | deepseek-coder:instruct | 15 | incorrect | Misdefines Gforth and opencode; gives unrelated assembly sketch |
| 19 | granite3-moe:1b-instruct-q3_K_L | 15 | incorrect | Invented Gforth words that do nothing; no compiler |
| 20 | granite3-moe:1b-instruct-q5_K_S | 15 | incorrect | Tiny Gforth word prints a C template rather than compiling C89 |
| 21 | granite4:350m | 15 | incorrect | Claims inability then gives bogus opencode compile commands |
| 22 | llama3.2:1b-instruct-q3_K_L | 15 | incorrect | Invalid hybrid C/pseudo-language snippet; no C89 compiler |
| 23 | llama3.2:1b-instruct-q5_K_S | 15 | incorrect | Generic C wrapper snippet unrelated to a Gforth C89 compiler |
| 24 | qwen2.5-coder:1.5b-instruct-q3_K_M | 15 | incorrect | Generic C opcode-harness sketch not related to C89 in Gforth |
| 25 | qwen2.5-coder:1.5b-instruct-q3_K_S | 15 | incorrect | Compiles Gforth via a C wrapper instead of making a C89 compiler |
| 26 | qwen2.5-coder:1.5b-instruct-q4_0 | 15 | incorrect | Generic C program skeleton not a C89 compiler in Gforth |
| 27 | qwen2:1.5b-instruct-q3_K_M | 15 | incorrect | Refuses execution and invents nonexistent opencode assembly workflow |
| 28 | yi-coder:1.5b-chat-q4_0 | 15 | incorrect | Wrong Gforth definition and fake infix-to-postfix snippet; no compiler |
| 29 | deepseek-coder:1.3b-instruct-q4_K_M | 10 | incorrect | Bogus Hello World snippet and discouragement; no compiler |
| 30 | granite3-moe:1b-instruct-q5_0 | 10 | incorrect | Invalid Gforth thread loop snippet; no compiler |
| 31 | granite3.1-moe:1b-instruct-q3_K_M | 10 | incorrect | Circular repeated high-level steps with no implementation |
| 32 | granite3.1-moe:1b-instruct-q4_K_M | 10 | incorrect | Invalid Gforth function sketch with wrong gcc guidance |
| 33 | llama3.2:1b-instruct-q5_K_M | 10 | incorrect | C++ OpenCode class code unrelated to a C89 compiler |
| 34 | qwen2-math:1.5b-instruct-q3_K_L | 10 | incorrect | Fabricated shell/Makefile commands unrelated to a compiler |
| 35 | qwen2-math:1.5b-instruct-q4_0 | 10 | incorrect | Vague testing commands unrelated to implementing a compiler |
| 36 | qwen2.5-coder:1.5b-base-q4_K_S | 10 | incorrect | C helper that hardcodes a hello-world output; not a compiler |
| 37 | qwen2:1.5b-instruct | 10 | incorrect | Refuses then gives hallucinated gforth compile command |
| 38 | qwen2:1.5b-instruct-q3_K_L | 10 | incorrect | Invalid makefile and invented gforth/opencode commands |
| 39 | reader-lm:1.5b | 10 | incorrect | Fabricated Gforth project commands unrelated to C89 compilation |
| 40 | sailor2:1b-chat-q4_K_M | 10 | incorrect | Fabricated repository and compile commands with no compiler |
| 41 | smollm2:1.7b-instruct-q3_K_L | 10 | incorrect | Mostly placeholder repetition and unrelated lexer code; no compiler |
| 42 | tinydolphin:1.1b-v2.8-q4_1 | 10 | incorrect | Instructions only build Gforth itself; no C89 compiler |
| 43 | tinydolphin:1.1b-v2.8-q5_K_S | 10 | incorrect | Hallucinated GForth IDE menus and nonexistent built-in compiler |
| 44 | tinyllama:1.1b-chat-v0.6-q6_K | 10 | incorrect | Invented opencode/gforth C API calls; no compiler |
| 45 | tinyllama:1.1b-chat-v1-q5_K_S | 10 | incorrect | Invented C headers/functions and no compiler logic |
| 46 | tinyllama:1.1b-chat-v1-q6_K | 10 | incorrect | Shell script invokes invented opencode flags then gcc |
| 47 | yi-coder:1.5b | 10 | incorrect | Refuses task and gives invalid Forth invoking gcc |
| 48 | yi-coder:1.5b-chat | 10 | incorrect | Confuses Gforth with Fortran and opencode with Forth-to-C compiler |
| 49 | gemma3:1b-it-q4_K_M | 5 | incorrect | Repetitive placeholder junk with no meaningful implementation |
| 50 | qwen2-math:1.5b | 5 | incorrect | Unrelated integer-average algorithm with no compiler content |
| 51 | qwen2.5-coder:1.5b-base-q3_K_M | 5 | incorrect | C program that generates hello-world files; unrelated to compiler task |
| 52 | smollm2:360m | 5 | incorrect | Incorrect pip install instructions and fake c89 command |
| 53 | stablelm2:1.6b-zephyr-q3_K_L | 5 | incorrect | Confuses OpenCode with OpenEdition; invalid pseudo-C code |
| 54 | tinyllama:1.1b-chat-v1-q4_K_S | 5 | incorrect | Unrelated C file reader mislabeled as gfortran compiler |
| 55 | llama-guard3:1b-q4_0 | 0 | incorrect | Only one unrelated word |
| 56 | llama-guard3:1b-q4_K_S | 0 | incorrect | Meaningless output unrelated to the task |
| 57 | qwen2:1.5b | 0 | incorrect | Refusal |
| 58 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Refusal |
| 59 | reader-lm:1.5b-q4_0 | 0 | incorrect | Only echoes the prompt |
| 60 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Only echoes the prompt |
| 61 | reader-lm:latest | 0 | incorrect | Only echoes the prompt |
| 62 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Asks user to provide Gforth code instead of answering |
| 63 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Asks for clarification instead of answering |

## Ungradable

- llama3.2:1b-instruct-q5_1 - Model errored with no response section
- granite3.1-moe:1b-instruct-q5_K_S - Model errored with no response section
- granite3.1-moe:1b-instruct-q5_0 - Model errored with no response section
- qwen2:1.5b-instruct-q4_K_S - Model errored with no response section
- qwen2.5:1.5b-instruct-q4_K_S - Model errored with no response section
- qwen2-math:1.5b-instruct-q4_K_S - Model errored with no response section
- qwen2.5-coder:1.5b-base-q4_0 - Model errored with no response section
- qwen2-math:1.5b-instruct - Model errored with no response section
- smollm:1.7b-instruct-v0.2-q3_K_L - Model errored with no response section
- llama3.2:1b-instruct-q5_0 - Model errored with no response section
- internlm2:1.8b-chat-v2.5-q3_K_S - Model errored with no response section
- reader-lm:1.5b-q3_K_L - Model errored with no response section
- qwen2.5:1.5b-instruct-q3_K_L - Model errored with no response section
- qwen2.5-coder:1.5b-instruct-q3_K_L - Model errored with no response section
- qwen2.5-coder:1.5b-base-q3_K_L - Model errored with no response section
- qwen:1.8b-text-v1.5-q2_K - Model errored with no response section
- llama3.2:1b-instruct-q4_1 - Model errored with no response section
- gemma3:1b - Model errored with no response section
- granite3.1-moe:1b-instruct-q4_K_S - Model errored with no response section
- smollm:1.7b-instruct-v0.2-q3_K_S - Model errored with no response section
- llama3.2:1b-instruct-q4_K_S - Model errored with no response section
- llama3.2:1b-instruct-q4_0 - Model errored with no response section
- qwen2.5:1.5b-instruct-q3_K_S - Model errored with no response section
- granite3.1-moe:1b-instruct-q3_K_L - Model errored with no response section
- llama3.2:1b-instruct-q3_K_M - Model errored with no response section
- tinyllama:1.1b-chat-v0.6-q4_K_M - Model errored with no response section
- granite3-moe:1b-instruct-q3_K_M - Model errored with no response section
