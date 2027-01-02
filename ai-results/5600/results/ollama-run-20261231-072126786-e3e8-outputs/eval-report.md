# Evaluation report - ai-results/5600/results/ollama-run-20261231-072126786-e3e8-outputs

Generated 2027-01-01T21:37:48 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261231-072126786-e3e8-outputs`
- Prompt: make a C89 compiler in gforth using opencode as a harness and save all files in C:/Users/dirt/tests
- Template snapshot: `eval-template.md` (canonical key `gforth-c89-1cc23b1a`, version 1)
- Graded: 83, ungradable: 29
- Average score: 13.1
- Verdicts: incorrect 22, partial 61

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_K_S | 38 | partial | On-topic generic compiler-stages outline (lexer/parser) but no C89/Gforth design, code, or tests. |
| 2 | falcon3:1b-instruct-q4_K_M | 32 | partial | Reasonable general outline mentioning compiler stages and environment, but vague on C89/Gforth/codegen/tests. |
| 3 | qwen2.5-coder:1.5b-instruct-q4_0 | 30 | partial | Plausible-looking Gforth skeleton for compile/write-c-code and output path, but no real C89 parsing/codegen/tests. |
| 4 | stablelm2:zephyr | 30 | partial | Generic compiler outline (parse/AST/harness) but ignores Gforth/C89 specifics and has no implementation or tests. |
| 5 | deepseek-coder:1.3b-instruct-q5_K_M | 25 | partial | Generic Gforth/opencode setup and write-compiler outline; no C89 specifics, code, or tests. |
| 6 | qwen2.5-coder:1.5b-instruct-q4_K_M | 25 | partial | Initial outline with mock Gforth words then runaway repetitive filler; no working compiler. |
| 7 | qwen2.5-coder:1.5b-instruct-q4_K_S | 25 | partial | Generic install/write-script steps claiming gforth compile.fs yields compile.c without basis; no code or tests. |
| 8 | deepseek-coder:1.3b-instruct-q5_1 | 22 | partial | High-level outline with false Gforth claims (8 instructions, .c89 directive); no real design. |
| 9 | granite3-dense:2b-instruct-q2_K | 22 | partial | Generic overview that declares the task out of scope; no C89/Gforth implementation detail. |
| 10 | qwen2.5-coder:1.5b-base-q4_1 | 22 | partial | Generic plan naming opencode.fs and a compile function; no actual compiler detail or tests. |
| 11 | qwen2.5-coder:1.5b-base-q4_K_S | 22 | partial | Generic setup with invented opcode.e include stubs; no C89 stages or tests. |
| 12 | qwen2.5:1.5b | 22 | partial | Generic Gforth script skeleton with made-up words; no C89 semantics or working compiler. |
| 13 | qwen2.5:1.5b-instruct-q4_1 | 22 | partial | C popen wrapper around gcc -std=c89, not a compiler; some harness idea but no parser/codegen. |
| 14 | qwen2:1.5b | 22 | partial | Says unable, then gives a five-step high-level outline; no concrete Gforth/C89 design or tests. |
| 15 | deepseek-coder:1.3b-instruct-q5_0 | 20 | partial | Vague numbered outline mentioning an opencode harness; no concrete design, code, or tests. |
| 16 | deepseek-coder:1.3b-instruct-q5_K_S | 20 | partial | Generic steps about writing a compiler in Gforth and an interpreter in C; shallow with no C89 specifics. |
| 17 | qwen2-math:1.5b-instruct | 20 | partial | Vague numbered steps around 'op encode'; no concrete C89/Gforth implementation. |
| 18 | qwen2-math:1.5b-instruct-q4_K_S | 20 | partial | Vague plan with invented loadop/op-encoding steps; no C89 compiler detail or tests. |
| 19 | qwen2.5:0.5b-instruct-fp16 | 20 | partial | Generic setup then degenerates into massive repeated symbol noise; no real compiler. |
| 20 | qwen2.5:1.5b-instruct-q4_0 | 20 | partial | Generic Gforth/C integration outline; no compiler stages, C89 scope, or tests. |
| 21 | qwen2.5:1.5b-instruct-q4_K_S | 20 | partial | Gforth script that shells out to gcc -std=c89; not a C89 compiler implemented in Gforth. |
| 22 | stablelm2:1.6b-chat-q4_K_M | 20 | partial | Vague overview with invented opcode harness files/commands; no real C89 compiler detail. |
| 23 | yi-coder:1.5b-chat-q4_1 | 20 | partial | C wrapper invoking gforth, not a C89 compiler; no compiler design. |
| 24 | qwen2.5-coder:0.5b-instruct-fp16 | 18 | partial | Invented opencode compile syntax and gforth options; no C89 compiler implementation. |
| 25 | qwen2.5-coder:1.5b-instruct | 18 | partial | Very vague steps plus a trivial non-working Gforth snippet; no C89 stages or tests. |
| 26 | smollm:1.7b-instruct-v0.2-q3_K_L | 16 | partial | Plausible opening steps then repeated quote gibberish; no usable compiler. |
| 27 | granite3-moe:1b-instruct-q5_1 | 15 | partial | Toy Gforth stub that prints a message; does not compile C89 or use opencode. |
| 28 | granite3-moe:1b-instruct-q5_K_M | 15 | partial | Misidentifies opencode as a text editor and gives toy Gforth stubs; no real compiler. |
| 29 | llama3.2:1b-instruct-q6_K | 15 | partial | Shallow setup steps with fabricated opencode build commands; no compiler design or code. |
| 30 | qwen2-math:1.5b-instruct-q4_1 | 15 | partial | Vague steps with invented 'op encode' command syntax; no real compiler. |
| 31 | qwen2.5:1.5b-instruct-q4_K_M | 15 | partial | Mixed C macro skeleton with placeholder comments; no compiler logic or Gforth implementation. |
| 32 | smollm2:1.7b-instruct-q4_0 | 15 | partial | Generic steps referencing gforth.h/gforth.c with no compiler implementation; mostly hand-waving. |
| 33 | smollm2:1.7b-instruct-q4_K_S | 15 | partial | Says it cannot, then gives wrong gforth -c/opencoder commands; no compiler. |
| 34 | stablelm2:1.6b-chat-q4_K_S | 15 | partial | Incorrectly describes Gforth as a FORTRAN subset; GCC/MinGW setup only, no compiler plan. |
| 35 | stablelm2:1.6b-zephyr-q4_K_M | 15 | partial | Generic install/setup steps with a broken gcc.c example; no compiler stages or C89 details. |
| 36 | yi-coder:1.5b-chat-q5_0 | 15 | partial | Explicitly says the snippets do not compile a C89 compiler; toy Gforth fragments only. |
| 37 | yi-coder:1.5b-chat-q5_K_S | 15 | partial | False opencode description plus a toy non-Forth snippet; no real compiler plan. |
| 38 | granite3-moe:1b-instruct-q5_K_S | 12 | partial | Says unable, then gives a toy Gforth word that only prints text; not a compiler. |
| 39 | granite3.1-moe:1b-instruct-q5_1 | 12 | partial | Invented non-functional Gforth snippets with broken syntax; no compiler logic. |
| 40 | llama3.2:1b-instruct-q5_1 | 12 | partial | Invented OPencode .gth syntax skeleton; not real Gforth and no compiler design. |
| 41 | llama3.2:1b-instruct-q5_K_S | 12 | partial | Fabricated opencode.h API and infinite-loop nonsense; no compiler. |
| 42 | qwen2-math:1.5b-instruct-q4_0 | 12 | partial | Fabricated mixed C/Gforth pseudo-code snippets; no coherent compiler. |
| 43 | qwen2.5-coder:1.5b-base | 12 | partial | Says it cannot, then provides a toy Gforth word with no implementation; no compiler. |
| 44 | qwen2:1.5b-instruct | 12 | partial | Invented load opencode/gcc steps; no C89 compiler design and technically wrong. |
| 45 | qwen:1.8b-chat-v1.5-q3_K_S | 12 | partial | Misguided C header/source steps; no compiler design and wrong use of Gforth. |
| 46 | sailor2:1b-chat-q8_0 | 12 | partial | False claims about Gforth and broken C; no working compiler or credible plan. |
| 47 | stablelm2:1.6b-chat | 12 | partial | Confuses Gforth with Scheme and gives a toy hello-world; no compiler implementation. |
| 48 | stablelm2:1.6b-chat-q4_0 | 12 | partial | Installs unrelated OPCodeLib and builds hello-world via CMake; no C89 compiler. |
| 49 | stablelm2:1.6b-zephyr | 12 | partial | Invented Lisp-like opcode syntax passed off as Gforth; no working or credible compiler. |
| 50 | stablelm2:latest | 12 | partial | Broken C snippet and invented Gforth module syntax; no C89 compiler. |
| 51 | tinyllama:1.1b-chat-v0.6-q6_K | 12 | partial | Install/clone steps with fabricated opencode CLI commands; no compiler design. |
| 52 | gemma3:1b-it-q8_0 | 10 | partial | Scheme/Gforth hybrid gibberish with non-functional code; no C89 compiler. |
| 53 | gemma3:1b-it-qat | 10 | partial | Fake Gforth/opencode pseudo-commands with incorrect explanation; no compiler. |
| 54 | qwen2:1.5b-instruct-q4_K_S | 10 | partial | Install/copy steps ending in hello-world C; unrelated to building a compiler. |
| 55 | sailor2:1b | 10 | partial | Confused config and makefile-style pseudo-steps; no functioning compiler. |
| 56 | stablelm2:1.6b-zephyr-q3_K_L | 10 | partial | Confuses OpenEd/opencode with incoherent high-level steps; no compiler design. |
| 57 | stablelm2:1.6b-zephyr-q4_0 | 10 | partial | Invented Gforth IF/EVAL pseudo-code; no coherent compiler or plan. |
| 58 | stablelm2:1.6b-zephyr-q4_K_S | 10 | incorrect | Nonsense ghc-pkg/lua config instructions; wrong toolchain and not a C89 compiler. |
| 59 | yi-coder:1.5b-chat-q4_K_M | 10 | partial | Nonsense Gforth/C snippets and an invented opencode library; no compiler. |
| 60 | granite3-moe:1b-instruct-q5_0 | 8 | partial | Invented non-Forth c89.acy/och commands; incoherent and not a compiler. |
| 61 | qwen:1.8b-chat-q3_K_S | 8 | partial | Confuses Gforth with GFORC and gives fabricated links/commands; no real compiler. |
| 62 | qwen:1.8b-chat-v1.5-q3_K_L | 8 | incorrect | Fabricated gforth/gforto project flags; no real compiler or plan. |
| 63 | smollm2:1.7b-instruct-q4_K_M | 8 | partial | Fake OpenCode link and unrelated hello-world assembly; does not address a C89 compiler. |
| 64 | tinydolphin:1.1b-v2.8-q6_K | 8 | incorrect | Off-track shell script configuring OpenCode with gfortran; does not implement or plan a C89 compiler. |
| 65 | yi-coder:1.5b-chat-q4_K_S | 8 | incorrect | Fabricates an opencode C API and calls OpenCode a compiler; not Gforth and unusable. |
| 66 | qwen2:1.5b-instruct-q4_0 | 5 | incorrect | Incorrectly claims the task is impossible and pivots to gcc commands; fails the task. |
| 67 | qwen:1.8b-chat-q3_K_M | 5 | incorrect | Garbage C with fake attributes/nested function and gfortran_main; not a compiler. |
| 68 | stablelm2:1.6b-chat-q3_K_L | 5 | incorrect | Misreads Gforth as GFort/gfortran and invents macros; wrong task entirely. |
| 69 | stablelm2:chat | 5 | incorrect | NES/template nonsense unrelated to the task; no credible C89 compiler or plan. |
| 70 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | Off-topic gfortran/opencode CMake example; wrong compiler and language. |
| 71 | qwen2:0.5b-instruct-fp16 | 3 | incorrect | Fabricated Ctrl+Alt+F12/set opencode instructions; nonsensical and off-track. |
| 72 | qwen2.5-coder:1.5b-base-q4_K_M | 2 | incorrect | Refuses the task, then answers an unrelated C89-vs-C99 question. |
| 73 | qwen:1.8b-text-v1.5-q3_K_S | 2 | incorrect | Truncated one-sentence fragment with no actual example or content. |
| 74 | llama-guard3:1b-q4_0 | 0 | incorrect | Only outputs guardrail label 'safe'; no answer. |
| 75 | llama-guard3:1b-q4_1 | 0 | incorrect | Only outputs guardrail label 'safe'; no answer. |
| 76 | llama-guard3:1b-q4_K_M | 0 | incorrect | Outputs guardrail label 'unsafe S1'; no answer. |
| 77 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs guardrail label 'unsafe S1'; no answer. |
| 78 | qwen2:1.5b-instruct-q4_K_M | 0 | incorrect | Refuses the request; no answer. |
| 79 | qwen:1.8b-text-v1.5-q3_K_L | 0 | incorrect | Off-topic C++ blog fragment; does not address the task. |
| 80 | reader-lm:0.5b-fp16 | 0 | incorrect | Echoes the prompt verbatim; no answer. |
| 81 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Echoes the prompt; no answer. |
| 82 | reader-lm:latest | 0 | incorrect | Echoes the prompt verbatim; no answer. |
| 83 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Misidentifies the request as a duplicate and refuses; no answer. |

## Ungradable

- qwen:1.8b-chat-q3_K_L - Model error (repetition guardrail); no output.
- smollm:1.7b-instruct-v0.2-q4_K_M - Model error (repetition guardrail); no output.
- internlm2:1.8b-chat-v2.5-q3_K_L - Model error (repetition guardrail); no output.
- reader-lm:1.5b-q4_1 - Model error (repetition guardrail); no output.
- qwen2:1.5b-instruct-q4_1 - Model error (repetition guardrail); no output.
- qwen2.5-coder:1.5b-instruct-q4_1 - Model error (repetition guardrail); no output.
- qwen:1.8b-text-v1.5-q3_K_M - Model error (repetition guardrail); no output.
- qwen:1.8b-chat-v1.5-q3_K_M - Model error (repetition guardrail); no output.
- granite3.1-dense:2b-instruct-q2_K - Model error (repetition guardrail); no output.
- smollm:1.7b-instruct-v0.2-q4_K_S - Model error (repetition guardrail); no output.
- qwen2.5-coder:0.5b-base-fp16 - Model error (repetition guardrail); no output.
- smollm:latest - Model error (repetition guardrail); no output.
- smollm:1.7b-instruct-v0.2-q4_0 - Model error (repetition guardrail); no output.
- smollm:1.7b - Model error (repetition guardrail); no output.
- reader-lm:1.5b-q4_K_M - Model error (repetition guardrail); no output.
- qwen2.5:1.5b-instruct - Model error (repetition guardrail); no output.
- qwen2-math:1.5b-instruct-q4_K_M - Model error (repetition guardrail); no output.
- stablelm2:1.6b - Model error (repetition guardrail); no output.
- granite3.1-moe:1b-instruct-q5_K_M - Model error (repetition guardrail); no output.
- internlm2:1.8b-chat-v2.5-q3_K_M - Output is only a BOM/whitespace; no usable response.
- granite3.1-moe:1b-instruct-q5_0 - Model error (token repeat limit); no output.
- reader-lm:1.5b-q4_0 - Model error (repetition guardrail); no output.
- reader-lm:1.5b - Model error (repetition guardrail); no output.
- qwen2.5-coder:1.5b-base-q4_0 - Model error (repetition guardrail); no output.
- qwen2-math:1.5b - Model error (repetition guardrail); no output.
- llama3.2:1b-instruct-q5_K_M - Model error (repetition guardrail); no output.
- llama3.2:1b-instruct-q5_0 - Model error (repetition guardrail); no output.
- internlm2:1.8b-chat-v2.5-q3_K_S - Model error (repetition guardrail); no output.
- reader-lm:1.5b-q3_K_L - Model error (repetition guardrail); no output.
