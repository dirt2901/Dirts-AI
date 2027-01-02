# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-193034057-ede1-outputs

Generated 2027-01-01T23:23:14 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-193034057-ede1-outputs`
- Prompt: make a C89 compiler in gforth using opencode as a harness and save all files in C:/Users/dirt/tests
- Template snapshot: `eval-template.md` (canonical key `gforth-c89-1cc23b1a`, version 1)
- Graded: 61, ungradable: 29
- Average score: 9.2
- Verdicts: incorrect 54, partial 7

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | deepseek-coder:1.3b-instruct-q5_0 | 28 | partial | High-level compiler pipeline outline with toy C skeleton but parses Gforth not C89 and lacks Gforth implementation. |
| 2 | deepseek-coder:1.3b | 25 | partial | General high-level outline of compiler work only; no credible implementation or detail. |
| 3 | deepseek-coder:1.3b-instruct-q5_K_S | 25 | partial | Gforth-like parser/codegen skeleton for expressions only; ignores C89 scope, opencode and target path. |
| 4 | deepseek-coder:instruct | 25 | partial | Outline of harness/parser/symbol table/codegen with toy C example but claims Gforth is subset of C and no working compiler. |
| 5 | granite3.1-moe:1b-instruct-q4_K_M | 25 | partial | Step-by-step Gforth/OpenCode guide but vague with incorrect premises and no compiler. |
| 6 | qwen2.5-coder:1.5b-instruct-q4_K_S | 25 | partial | Detailed environment and Makefile guide for C code but no compiler implementation and not Gforth. |
| 7 | qwen2.5:1.5b-instruct-q3_K_S | 25 | partial | Lists compiler stages but makes false Gforth/yacc claims and provides no implementation. |
| 8 | deepseek-coder:1.3b-instruct | 15 | incorrect | High-level steps with false Gforth runtime/syntax claims; no implementation. |
| 9 | deepseek-coder:1.3b-instruct-q4_K_S | 15 | incorrect | Says it cannot create software and gives high-level outline only. |
| 10 | deepseek-coder:latest | 15 | incorrect | High-level difficulty list only; no implementation or concrete plan. |
| 11 | granite3.1-moe:1b-instruct-q4_K_S | 15 | incorrect | Placeholder Gforth words such as : c89-parser ; with no actual compiler or C89 detail. |
| 12 | yi-coder:1.5b | 15 | incorrect | Claims Gforth cannot compile C and suggests using gcc then parsing assembly; no real plan or code. |
| 13 | deepseek-coder:1.3b-instruct-q4_1 | 10 | incorrect | Only a C lexer skeleton with TODOs; no C89 compiler and no Gforth. |
| 14 | gemma3:1b-it-q4_K_M | 10 | incorrect | Fake Gforth pseudo-code with invented opencode harness; not a compiler. |
| 15 | granite3-moe:1b-instruct-q4_1 | 10 | incorrect | Fabricated Forth stubs with placeholder comments, no real compiler or correct Gforth usage. |
| 16 | granite3-moe:1b-instruct-q5_0 | 10 | incorrect | Fabricated Gforth snippet plus unrelated Java OpenCode script; not a compiler. |
| 17 | llama3.2:1b-instruct-q4_1 | 10 | incorrect | C++ skeleton referencing nonexistent Gforth/OpenCode headers; not a C89 compiler. |
| 18 | llama3.2:1b-instruct-q4_K_M | 10 | incorrect | Fabricated test.h/test.i/test.m files and Makefile with invalid pseudo-Gforth; not a compiler. |
| 19 | llama3.2:1b-instruct-q5_K_M | 10 | incorrect | Creates bogus opencode.c and non-Forth pseudo-Gforth file plus broken Makefile; not a compiler. |
| 20 | llama3.2:1b-instruct-q5_K_S | 10 | incorrect | Invented Makefile-like script; no compiler implementation. |
| 21 | qwen2-math:1.5b | 10 | incorrect | Generic steps treating gforth as a C compiler; no implementation. |
| 22 | qwen2-math:1.5b-instruct | 10 | incorrect | Fabricated Gforth-style declarations that do not form a compiler. |
| 23 | qwen2-math:1.5b-instruct-q4_0 | 10 | incorrect | Generic outline with no compiler implementation or valid Gforth detail. |
| 24 | qwen2-math:1.5b-instruct-q4_K_S | 10 | incorrect | Generic steps with invented op encode compile claims; no compiler. |
| 25 | qwen2.5-coder:1.5b-instruct-q3_K_L | 10 | incorrect | Generic setup steps with unrelated C skeleton; no compiler or real Gforth code. |
| 26 | qwen2.5-coder:1.5b-instruct-q3_K_M | 10 | incorrect | Fabricated C compile_c_s skeleton; no Gforth compiler. |
| 27 | qwen2.5-coder:1.5b-instruct-q4_0 | 10 | incorrect | Fake OpenCode repository link and stub Gforth module; no working compiler. |
| 28 | qwen2:1.5b-instruct-q4_K_S | 10 | incorrect | Says it cannot create a full compiler and gives generic outline only. |
| 29 | qwen3:0.6b-q8_0 | 10 | incorrect | Declares the task infeasible based on a misunderstanding of opencode and punts to GCC. |
| 30 | tinydolphin:1.1b-v2.8-q6_K | 10 | incorrect | Fabricated gforth save-all/save-source steps; no compiler design or code. |
| 31 | tinyllama:1.1b-chat-v0.6-q6_K | 10 | incorrect | Confuses OpenCode with a Fortran compiler and gives unrelated steps; no compiler. |
| 32 | tinyllama:1.1b-chat-v1-q4_K_S | 10 | incorrect | Generic C file-reading sample, not a C89 compiler in Forth and not valid or executable. |
| 33 | tinyllama:1.1b-chat-v1-q5_K_S | 10 | incorrect | Says it cannot access system then gives invented opencode C API snippets; no compiler. |
| 34 | yi-coder:1.5b-chat | 10 | incorrect | Fake Gforth function that shells out to gcc; not a C89 compiler. |
| 35 | yi-coder:1.5b-chat-q4_K_S | 10 | incorrect | Invented GForum/OpenCode build steps with fabricated repos and no compiler implementation. |
| 36 | deepseek-coder:1.3b-instruct-q4_0 | 5 | incorrect | Misidentifies Gforth as Garbage First and gives fabricated parser fragments. |
| 37 | granite3-moe:1b-instruct-q3_K_M | 5 | incorrect | Says it cannot create software and gives vague misdirected steps. |
| 38 | granite4:350m | 5 | incorrect | Asks for more information instead of answering; no solution. |
| 39 | llama3.2:1b-instruct-q3_K_L | 5 | incorrect | Gibberish op-language pseudo-code; not a C89 compiler or valid Gforth. |
| 40 | qwen2.5-coder:1.5b-base-q4_K_S | 5 | incorrect | False claim that gforth has a built-in C feature plus unrelated hello-world C code. |
| 41 | qwen2:1.5b-instruct-q3_K_M | 5 | incorrect | Lisp-style pseudo-code mislabeled gforth; no real compiler. |
| 42 | sailor2:1b-chat-q4_K_M | 5 | incorrect | Hallucinated C++/Forth mix in .tf files; not a compiler. |
| 43 | smollm2:1.7b-instruct-q3_K_L | 5 | incorrect | Refusal plus repeating nonfunctional template snippets. |
| 44 | smollm2:360m | 5 | incorrect | Invalid repeated hello-world stubs and invented opencode commands; no compiler. |
| 45 | stablelm2:1.6b-chat-q3_K_L | 5 | incorrect | GFort/Fortran confusion; no C89 compiler. |
| 46 | stablelm2:1.6b-zephyr-q3_K_L | 5 | incorrect | Fabricated opencode C API code; no compiler or Gforth implementation. |
| 47 | tinydolphin:1.1b-v2.8-q4_1 | 5 | incorrect | Single invented opencode command with no compiler implementation. |
| 48 | tinydolphin:1.1b-v2.8-q5_K_S | 5 | incorrect | Hello-world test program and invented opencode command; no compiler. |
| 49 | tinyllama:1.1b-chat-v0.6-q4_K_M | 5 | incorrect | Repeating nonfunctional Harness/Compiler pseudo-spec text; no compiler. |
| 50 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | GFort/Fortran confusion with unrelated Makefile; no C89 compiler. |
| 51 | yi-coder:1.5b-chat-q4_0 | 5 | incorrect | Says it is not possible and offers a nonfunctional skeleton. |
| 52 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Refusal due to claimed incapability. |
| 53 | llama-guard3:1b-q4_0 | 0 | incorrect | Off-topic guardrail label 'safe'; no attempt at the task. |
| 54 | llama-guard3:1b-q4_K_S | 0 | incorrect | Off-topic guardrail output 'unsafe S1'; no attempt at the task. |
| 55 | qwen2:1.5b | 0 | incorrect | Refusal with no attempt at the task. |
| 56 | qwen2:1.5b-instruct | 0 | incorrect | Refusal with no attempt at the task. |
| 57 | qwen2:1.5b-instruct-q3_K_L | 0 | incorrect | Refusal with no attempt at the task. |
| 58 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Refusal with no attempt at the task. |
| 59 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Off-topic get_all_finfo snippet. |
| 60 | reader-lm:1.5b-q4_0 | 0 | incorrect | Echoes the prompt with no answer. |
| 61 | yi-coder:1.5b-chat-q3_K_L | 0 | incorrect | Refusal stating the task is beyond its capabilities. |

## Ungradable

- llama3.2:1b-instruct-q5_1 - No response; guardrail stopped the output on a repetition loop.
- yi-coder:1.5b-chat-q4_1 - No response; guardrail stopped the output on a repetition loop.
- granite3.1-moe:1b-instruct-q5_K_S - No response; guardrail stopped the output on a repetition loop.
- granite3.1-moe:1b-instruct-q5_0 - No response; guardrail stopped the output on a repetition loop.
- reader-lm:1.5b-q4_K_S - No response; guardrail stopped the output on a repetition loop.
- qwen2.5:1.5b-instruct-q4_K_S - No response; guardrail stopped the output on a repetition loop.
- reader-lm:latest - No response; guardrail stopped the output on a repetition loop.
- reader-lm:1.5b - No response; guardrail stopped the output on a repetition loop.
- qwen2.5:1.5b-instruct-q4_0 - No response; guardrail stopped the output on a repetition loop.
- qwen2.5-coder:1.5b-base-q4_0 - No response; guardrail stopped the output on a repetition loop.
- smollm:1.7b-instruct-v0.2-q3_K_L - No response; guardrail stopped the output on a repetition loop.
- granite3-moe:1b-instruct-q5_K_S - No response; guardrail stopped the output on a repetition loop.
- llama3.2:1b-instruct-q5_0 - No response; guardrail stopped the output on a repetition loop.
- reader-lm:1.5b-q3_K_L - No response; guardrail stopped the output on a repetition loop.
- qwen2.5:1.5b-instruct-q3_K_L - No response; guardrail stopped the output on a repetition loop.
- qwen2.5-coder:1.5b-base-q3_K_L - No response; guardrail stopped the output on a repetition loop.
- qwen2-math:1.5b-instruct-q3_K_L - No response; guardrail stopped the output on a repetition loop.
- deepseek-coder:1.3b-instruct-q4_K_M - No response; guardrail stopped the output on a repetition loop.
- qwen2.5:1.5b-instruct-q3_K_M - No response; guardrail stopped the output on a repetition loop.
- qwen2.5-coder:1.5b-base-q3_K_M - No response; guardrail stopped the output on a repetition loop.
- gemma3:1b - No response; guardrail stopped the output on a repetition loop.
- smollm:1.7b-instruct-v0.2-q3_K_S - No response; guardrail stopped the output on a repetition loop.
- llama3.2:1b-instruct-q4_K_S - No response; guardrail stopped the output on a repetition loop.
- llama3.2:1b-instruct-q4_0 - No response; guardrail stopped the output on a repetition loop.
- qwen2.5-coder:1.5b-instruct-q3_K_S - No response; guardrail stopped the output on a repetition loop.
- granite3.1-moe:1b-instruct-q3_K_L - No response; guardrail stopped the output on a repetition loop.
- granite3-moe:1b-instruct-q3_K_L - No response; guardrail stopped the output on a repetition loop.
- llama3.2:1b-instruct-q3_K_M - No response; guardrail stopped the output on a repetition loop.
- granite3.1-moe:1b-instruct-q3_K_M - No response; guardrail stopped the output on a repetition loop.
