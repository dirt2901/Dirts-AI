# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-023736684-cdaf-outputs

Generated 2027-01-01T23:04:53 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-023736684-cdaf-outputs`
- Prompt: make a C89 compiler in gforth using opencode as a harness and save all files in C:/Users/dirt/tests
- Template snapshot: `eval-template.md` (canonical key `gforth-c89-1cc23b1a`, version 1)
- Graded: 65, ungradable: 25
- Average score: 12.8
- Verdicts: incorrect 55, partial 10

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_K_S | 45 | partial | Reasonable compiler pipeline outline but no Gforth implementation or concrete C89 detail. |
| 2 | deepseek-coder:1.3b-instruct-q4_1 | 35 | partial | Generic compiler-stage overview mentioning grammar parser codegen and tests but no Gforth implementation. |
| 3 | deepseek-coder:1.3b-instruct-q4_K_S | 35 | partial | Shows a C89 grammar skeleton but no Gforth implementation codegen or tests. |
| 4 | deepseek-coder:1.3b-instruct-q5_0 | 30 | partial | Generic compiler stages with invalid Gforth stubs and no C89 implementation. |
| 5 | deepseek-coder:1.3b-instruct-q5_K_S | 30 | partial | Generic compiler-stage list with errors and no Gforth implementation or tests. |
| 6 | deepseek-coder:latest | 30 | partial | High-level outline of translating C to Gforth with no concrete design or code. |
| 7 | deepseek-coder:1.3b | 25 | partial | Shallow outline with a C file-reading stub mislabeled as a compiler. |
| 8 | deepseek-coder:1.3b-instruct | 25 | partial | High-level compiler-step outline with invented Gforth internals and no code. |
| 9 | deepseek-coder:1.3b-instruct-q4_0 | 25 | partial | High-level Gforth/opcode outline with no C89 details or working code. |
| 10 | gemma3:1b-it-q4_K_M | 25 | partial | Invalid non-runnable Gforth stubs falsely claimed to be a complete compiler. |
| 11 | deepseek-coder:1.3b-instruct-q4_K_M | 20 | incorrect | Provides a small C expression tokenizer not a Gforth C89 compiler. |
| 12 | llama3.2:1b-instruct-q3_K_L | 20 | incorrect | Invalid C/C++ pseudo-harness code with no C89 compiler implementation. |
| 13 | llama3.2:1b-instruct-q5_1 | 20 | incorrect | Fake C opencode API code and invalid gforth commands not a C89 compiler. |
| 14 | qwen2.5-coder:1.5b-base-q4_K_S | 20 | incorrect | Gforth wrappers call undefined compile/link/run and implement no compiler. |
| 15 | qwen2.5-coder:1.5b-instruct-q3_K_S | 20 | incorrect | Supplies C opcode stub and generic steps rather than a Gforth C89 compiler. |
| 16 | qwen2.5:1.5b-instruct-q4_0 | 20 | incorrect | Nonsensical Gforth snippet and C wrapper with no C89 compiler implemented. |
| 17 | granite3-moe:1b-instruct-q5_0 | 15 | incorrect | C fake compiler config and gcc compile of .g not a C89 compiler. |
| 18 | granite3-moe:1b-instruct-q5_K_S | 15 | incorrect | Nonsensical Gforth arithmetic snippets presented as a C89 compiler. |
| 19 | granite3.1-moe:1b-instruct-q4_K_S | 15 | incorrect | Invalid Gforth stubs plus a Hello World C program with no compiler. |
| 20 | qwen2.5-coder:1.5b-instruct-q3_K_L | 15 | incorrect | Builds a Hello World Gforth file with opencode and CMake not a compiler. |
| 21 | qwen2.5-coder:1.5b-instruct-q3_K_M | 15 | incorrect | Shallow steps with trivial Gforth main and invalid Makefile and no compiler. |
| 22 | qwen2.5:1.5b-instruct-q3_K_L | 15 | incorrect | Invalid pseudo-Gforth foreach script that does not compile C89. |
| 23 | qwen3:0.6b-q8_0 | 15 | incorrect | Outlines steps with empty Gforth comment skeleton and no implementation. |
| 24 | sailor2:1b-chat-q4_K_M | 15 | incorrect | Fabricated opencode/gforth commands with no real compiler or plan. |
| 25 | tinyllama:1.1b-chat-v1-q6_K | 15 | incorrect | C++ fake opencode harness unrelated to a C89 compiler in Gforth. |
| 26 | yi-coder:1.5b | 15 | incorrect | Brief steps referencing nonexistent opencode/forth files and no compiler. |
| 27 | yi-coder:1.5b-chat-q4_0 | 15 | incorrect | Gforth-looking skeleton calls gcc via system and is not a compiler. |
| 28 | qwen2.5-coder:1.5b-instruct-q4_K_S | 12 | incorrect | Creates a Hello World C program and mislabels it a Gforth C89 compiler. |
| 29 | deepseek-coder:instruct | 10 | incorrect | Generic Gforth Makefile and vague steps with no compiler design. |
| 30 | gemma3:1b | 10 | incorrect | Refuses full compiler over misuse concerns and gives only vague pseudocode. |
| 31 | granite3-moe:1b-instruct-q3_K_L | 10 | incorrect | Nonsensical Gforth script and commands with no C89 compiler. |
| 32 | granite3-moe:1b-instruct-q4_1 | 10 | incorrect | C Hello World using gforth.h mislabeled as a C89 compiler. |
| 33 | granite3.1-moe:1b-instruct-q3_K_L | 10 | incorrect | Says impossible and gives a shell script calling gforth with invalid options. |
| 34 | granite4:350m | 10 | incorrect | Fake C code including gforth.h that only prints a message. |
| 35 | qwen2.5:1.5b-instruct-q3_K_S | 10 | incorrect | Nonsensical Gforth/fortran snippets and no working compiler. |
| 36 | qwen2:1.5b | 10 | incorrect | Puts C code in a .gforth file and gives invalid gforth build steps. |
| 37 | qwen2:1.5b-instruct-q3_K_L | 10 | incorrect | Toy pseudo-opencode script that only lists files and no compiler. |
| 38 | qwen2:1.5b-instruct-q4_K_S | 10 | incorrect | Install and build command list with no compiler implementation or design. |
| 39 | smollm2:1.7b-instruct-q3_K_L | 10 | incorrect | Generic steps and Windows shortcut instructions with no compiler. |
| 40 | stablelm2:1.6b-chat-q3_K_L | 10 | incorrect | Provides unrelated Go skeleton code and generic statement. |
| 41 | tinydolphin:1.1b-v2.8-q5_K_S | 10 | incorrect | Fabricated opencode command line with random paths and no compiler. |
| 42 | tinyllama:1.1b-chat-v1-q4_K_S | 10 | incorrect | Uses gfortran and opencode build steps instead of a Gforth C89 compiler. |
| 43 | tinyllama:1.1b-chat-v1-q5_K_S | 10 | incorrect | Says cannot in gfortran and gives wrong opencode/GCC build steps. |
| 44 | yi-coder:1.5b-chat | 10 | incorrect | Says request incomplete and provides invalid opencode.g4 snippet. |
| 45 | yi-coder:1.5b-chat-q3_K_L | 10 | incorrect | Generic clone/build guide with nonexistent repos and no design. |
| 46 | yi-coder:1.5b-chat-q4_1 | 10 | incorrect | Says complete compiler impractical and gives nonsense hello.c89 snippet. |
| 47 | internlm2:1.8b-chat-v2.5-q3_K_S | 5 | incorrect | Declines file creation and offers only vague opencode suggestion. |
| 48 | qwen2-math:1.5b | 5 | incorrect | Hallucinates opencpu/op encode commands and no compiler. |
| 49 | qwen2:1.5b-instruct-q3_K_M | 5 | incorrect | Refuses task and shows fabricated opencode interpreter snippet. |
| 50 | smollm2:360m | 5 | incorrect | Irrelevant Arduino-style setup/loop OpenCode code. |
| 51 | stablelm2:1.6b-zephyr-q3_K_L | 5 | incorrect | Invents OpenEdu/typed assembly and gives unrelated pseudocode. |
| 52 | tinydolphin:1.1b-v2.8-q4_1 | 5 | incorrect | Nonsensical Gforth placeholder script with no compiler. |
| 53 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Confuses Gforth and opencode with gfortran and gives invalid harness steps. |
| 54 | tinyllama:1.1b-chat-v0.6-q4_K_M | 5 | incorrect | Invents gforth language server commands and no compiler. |
| 55 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Invents OpenCode GUI actions and no compiler implementation. |
| 56 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | Hallucinates gForum tool and gives Hello World example only. |
| 57 | llama-guard3:1b-q4_0 | 0 | incorrect | Off-topic one-word safe output. |
| 58 | llama-guard3:1b-q4_K_S | 0 | incorrect | Off-topic unsafe S1 output with no answer. |
| 59 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Off-topic Gforth program summing natural numbers not a compiler. |
| 60 | qwen2:1.5b-instruct | 0 | incorrect | Flat refusal with no answer. |
| 61 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Claims task impossible with false description of Gforth. |
| 62 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Off-topic Java Hello World program. |
| 63 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Echoes the prompt without providing an answer. |
| 64 | reader-lm:1.5b-q4_0 | 0 | incorrect | Echoes the prompt without providing an answer. |
| 65 | reader-lm:latest | 0 | incorrect | Retypes prompt with typo and gives no answer. |

## Ungradable

- granite3.1-moe:1b-instruct-q5_0 - Model errored with no usable output.
- reader-lm:1.5b-q4_K_S - Model errored with no usable output.
- qwen2.5:1.5b-instruct-q4_K_S - Model errored with no usable output.
- qwen2-math:1.5b-instruct-q4_K_S - Model errored with no usable output.
- reader-lm:1.5b - Model errored with no usable output.
- qwen2.5-coder:1.5b-instruct-q4_0 - Model errored with no usable output.
- qwen2.5-coder:1.5b-base-q4_0 - Model errored with no usable output.
- qwen2-math:1.5b-instruct - Model errored with no usable output.
- smollm:1.7b-instruct-v0.2-q3_K_L - Model errored with no usable output.
- llama3.2:1b-instruct-q5_K_M - Model errored with no usable output.
- llama3.2:1b-instruct-q5_K_S - Model errored with no usable output.
- llama3.2:1b-instruct-q5_0 - Model errored with no usable output.
- qwen2.5-coder:1.5b-base-q3_K_L - Model errored with no usable output.
- qwen2-math:1.5b-instruct-q3_K_L - Model errored with no usable output.
- granite3.1-moe:1b-instruct-q4_K_M - Model errored with no usable output.
- llama3.2:1b-instruct-q4_1 - Model errored with no usable output.
- qwen2.5:1.5b-instruct-q3_K_M - Model errored with no usable output.
- qwen2.5-coder:1.5b-base-q3_K_M - Model errored with no usable output.
- llama3.2:1b-instruct-q4_K_M - Model errored with no usable output.
- smollm:1.7b-instruct-v0.2-q3_K_S - Model errored with no usable output.
- llama3.2:1b-instruct-q4_K_S - Model errored with no usable output.
- llama3.2:1b-instruct-q4_0 - Model errored with no usable output.
- llama3.2:1b-instruct-q3_K_M - Model errored with no usable output.
- granite3.1-moe:1b-instruct-q3_K_M - Model errored with no usable output.
- granite3-moe:1b-instruct-q3_K_M - Model errored with no usable output.
