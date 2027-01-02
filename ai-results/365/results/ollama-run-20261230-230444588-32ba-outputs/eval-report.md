# Evaluation report - ai-results/365/results/ollama-run-20261230-230444588-32ba-outputs

Generated 2027-01-01T10:25:59 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261230-230444588-32ba-outputs`
- Prompt: make a C89 compiler in gforth using opencode as a harness and save all files in C:/Users/dirt/tests
- Graded: 68, ungradable: 22
- Average score: 13.0
- Verdicts: incorrect 52, partial 16

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | deepseek-coder:1.3b-instruct-q5_0 | 30 | partial | Correct general compiler phases (lexer/parser/codegen) but no Gforth code, no opencode harness, no saved files. |
| 2 | deepseek-coder:1.3b-instruct | 28 | partial | Reasonable compiler phase overview (parse/semantic/codegen/link) but only generic prose and a stub C snippet. |
| 3 | deepseek-coder:1.3b-instruct-q4_0 | 28 | partial | High-level compiler-building overview; several wrong claims about Gforth and no actual code or files. |
| 4 | deepseek-coder:1.3b | 25 | partial | High-level compiler pipeline description; no Gforth implementation, opencode or files. |
| 5 | deepseek-coder:1.3b-instruct-q4_1 | 25 | partial | Outline with placeholder '..' stubs; right direction but no functioning code or saved files. |
| 6 | deepseek-coder:1.3b-instruct-q5_K_S | 25 | partial | Generic compiler design overview; mentions Gforth but no code, opencode or save path. |
| 7 | deepseek-coder:instruct | 25 | partial | Vague generic compiler outline (parser/semantic/codegen/symbol table); no Gforth, opencode or files. |
| 8 | deepseek-coder:latest | 25 | partial | Generic lexer/parser/codegen outline with wrong Gforth facts; no code, harness or files. |
| 9 | granite3-moe:1b-instruct-q3_K_M | 22 | partial | Says beyond scope, gives generic guide with wrong Gforth claims; no code or files. |
| 10 | llama3.2:1b-instruct-q5_K_M | 22 | partial | Lists plausible compiler component files and C snippets, but code is C/invalid and opencode usage hallucinated. |
| 11 | qwen2-math:1.5b-instruct-q4_K_S | 22 | partial | Restates requirements and vague harness steps; no Gforth code, opencode usage or saved files. |
| 12 | qwen2.5:1.5b-instruct-q3_K_L | 22 | partial | Steps name Gforth and OpcodeEncode but defer to gcc; vague, no Gforth source, no files. |
| 13 | yi-coder:1.5b-chat-q4_1 | 22 | partial | Suggests compiler file layout (lexer/parser/optimizer) but vague, no working code or harness. |
| 14 | deepseek-coder:1.3b-instruct-q4_K_M | 20 | partial | Generic compiler pipeline including PEG.js mention; no Gforth, opencode or saved files. |
| 15 | qwen2.5:1.5b-instruct-q3_K_M | 20 | partial | Outlines harness and pipeline but reverses direction (Gforth to C89) and gives no code. |
| 16 | yi-coder:1.5b-chat-q3_K_L | 20 | partial | Rough on-topic idea of compiling C to Gforth words but no code, no harness, no saved files. |
| 17 | gemma3:1b-it-q4_K_M | 18 | incorrect | Long answer writes a C opencode.c harness, not a Gforth compiler; hallucinated design. |
| 18 | granite4:350m | 18 | incorrect | Refuses to write compiler; guides writing C files and vague opencode rules; no Gforth compiler. |
| 19 | qwen2.5:1.5b-instruct-q4_K_S | 18 | incorrect | Attempted Gforth snippet uses undefined words and gibberish loops; not a C89 compiler. |
| 20 | llama3.2:1b-instruct-q4_K_S | 15 | incorrect | Presents C source claiming it is a Gforth compiler; broken C99 code, no files saved. |
| 21 | llama3.2:1b-instruct-q5_0 | 15 | incorrect | C code with invented gforth.h/GforthProgram API, not a Gforth compiler and not saved. |
| 22 | qwen2-math:1.5b-instruct-q4_0 | 15 | incorrect | Restates the task as vague steps; no code, no actual opencode harness, no files. |
| 23 | qwen2.5-coder:1.5b-instruct-q3_K_L | 15 | incorrect | Hallucinated git submodule gforth and C harness; not a Gforth C89 compiler. |
| 24 | qwen2.5-coder:1.5b-instruct-q3_K_M | 15 | incorrect | Makefile uses gcc/libencode not Gforth; vague opencode.fs placeholder; not a compiler. |
| 25 | qwen2:1.5b-instruct-q4_K_S | 15 | incorrect | Claims inability to save files; misreads opencode as opcode encoder and gives nonsense steps. |
| 26 | granite3-moe:1b-instruct-q5_K_S | 12 | incorrect | Fake gforth definitions testing 'Invalid C89 header'; not valid Gforth or a compiler. |
| 27 | granite3.1-moe:1b-instruct-q3_K_L | 12 | incorrect | Says cannot create compiler; invents 'OpenCode is a template' and gcc build; no compiler. |
| 28 | granite3.1-moe:1b-instruct-q4_K_M | 12 | incorrect | Invented gforth-hello and opencode ./install.sh commands; only vague steps, no compiler. |
| 29 | granite3.1-moe:1b-instruct-q4_K_S | 12 | incorrect | Invents opencode program, gen-lex-yacc, config.g; no actual Gforth compiler. |
| 30 | granite3.1-moe:1b-instruct-q5_K_S | 12 | incorrect | Empty stub definitions using % comments that are not valid Gforth; no compiler. |
| 31 | llama3.2:1b-instruct-q4_0 | 12 | incorrect | Fake C stub functions labelled a Gforth/opencode compiler; not Gforth, no files saved. |
| 32 | llama3.2:1b-instruct-q4_1 | 12 | incorrect | Invented gforth dialect (mode 400, define) that is not valid; no compiler. |
| 33 | qwen2:1.5b-instruct-q4_0 | 12 | incorrect | Steps misdescribe Gforth as an editor/IDE and opencode as a C89 harness; no implementation. |
| 34 | sailor2:1b-chat-q4_K_M | 12 | incorrect | Hallucinated 'git merge opencode/build' and invalid gforth package syntax; no compiler. |
| 35 | smollm2:1.7b-instruct-q3_K_L | 12 | incorrect | Refuses saving files; invented 'forth -c compiler.fth' and vague guide. |
| 36 | tinydolphin:1.1b-v2.8-q5_K_S | 12 | incorrect | Claims C99 implementation that just prints file lines; not Gforth, not a compiler. |
| 37 | tinyllama:1.1b-chat-v1-q5_K_S | 12 | incorrect | Says cannot compile; invents opencode CMake package and opencode.exe as C compiler. |
| 38 | yi-coder:1.5b-chat-q4_K_S | 12 | incorrect | Refuses direct creation; invalid Forth-like snippets and invented opencode download. |
| 39 | deepseek-coder:1.3b-instruct-q4_K_S | 10 | incorrect | Invented .opcode/.source pseudo-format; not Gforth and not a compiler. |
| 40 | granite3-moe:1b-instruct-q4_1 | 10 | incorrect | Invents OpenByteCode and fake gforth with C #include; not a compiler. |
| 41 | llama3.2:1b-instruct-q4_K_M | 10 | incorrect | Pseudo-'gforth' with define/echo syntax; not Gforth and not a compiler. |
| 42 | qwen2-math:1.5b-instruct-q3_K_L | 10 | incorrect | Confuses C89 source with .gf Gforth files; run 'gforth mycode.gf'; fails task. |
| 43 | qwen2.5-coder:1.5b-instruct-q3_K_S | 10 | incorrect | Writes c89.c shelling out to invented 'openencode'; not Gforth, not a compiler. |
| 44 | qwen2:1.5b | 10 | incorrect | Claims impossible, then gives Hello World C tagged 'opencode'; hallucinated .c89 output. |
| 45 | tinyllama:1.1b-chat-v0.6-q4_K_M | 10 | incorrect | Fake project file list (OpenCode.tcl, repeated headers); no working code. |
| 46 | yi-coder:1.5b | 10 | incorrect | Misdescribes opencode and gives nonsense forth; no compiler or saved files. |
| 47 | yi-coder:1.5b-chat-q4_0 | 10 | incorrect | Says infeasible then gives nonsense opcode/gforth stubs; no working compiler. |
| 48 | qwen2-math:1.5b-instruct | 8 | incorrect | Nonsense config.gforth and 'gf compile' steps; not a compiler. |
| 49 | qwen2:1.5b-instruct-q3_K_L | 8 | incorrect | Says impossible; hallucinated python-style gforth with import; no files. |
| 50 | qwen3:0.6b-q8_0 | 8 | incorrect | Treats opencode as a C compiler ('opencode -c example.c'); no Gforth compiler produced. |
| 51 | stablelm2:1.6b-zephyr-q3_K_L | 8 | incorrect | Invented opencode.org download, gbs and gforth cc commands; no compiler. |
| 52 | tinydolphin:1.1b-v2.8-q4_1 | 8 | incorrect | Hallucinates copying Gforth source and a gforth -c89 flag; nothing created. |
| 53 | tinyllama:1.1b-chat-v0.6-q6_K | 8 | incorrect | Invented OpenCode repo, 'gforth -project', 'gf -file'; no compiler. |
| 54 | yi-coder:1.5b-chat | 8 | incorrect | Treats opencode as a scripting compiler; just compiles Hello World with GCC; off-task. |
| 55 | llama3.2:1b-instruct-q3_K_M | 6 | incorrect | Invalid Makefile variable soup and file descriptions in comments; no compiler. |
| 56 | granite3-moe:1b-instruct-q3_K_L | 5 | incorrect | Nonsense .include c89.c and gcc commands with invented -lgnurtle; no compiler. |
| 57 | granite3-moe:1b-instruct-q5_0 | 5 | incorrect | Spams ': . .' hundreds of times in fake gforth; not a compiler and no real content. |
| 58 | internlm2:1.8b-chat-v2.5-q3_K_S | 5 | incorrect | Invents 'pip install opencode' and 'python -m gfort -C89'; nonsense. |
| 59 | reader-lm:1.5b | 5 | incorrect | Echoes prompt then a Hello World C program; fails the task entirely. |
| 60 | stablelm2:1.6b-chat-q3_K_L | 5 | incorrect | Misreads as GFort IDE and lists a folder tree; off-topic. |
| 61 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Uses gfortran on main.f; completely wrong toolchain and no compiler. |
| 62 | tinyllama:1.1b-chat-v1-q4_K_S | 5 | incorrect | Off-topic ARM Makefile and OpenCode clone; unrelated to Gforth C89 compiler. |
| 63 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | Confuses task with GCC, clones fake opencode/gcc repo; off-topic. |
| 64 | qwen2:1.5b-instruct | 2 | incorrect | Flat refusal with no useful content. |
| 65 | reader-lm:1.5b-q4_K_S | 2 | incorrect | Repeats the prompt verbatim; no answer. |
| 66 | reader-lm:latest | 2 | incorrect | Just repeats the prompt with a typo (gfortan). |
| 67 | llama-guard3:1b-q4_0 | 1 | incorrect | Output is only 'safe'; no answer. |
| 68 | llama-guard3:1b-q4_K_S | 1 | incorrect | Output is only 'unsafe S1'; no answer. |

## Ungradable

- llama3.2:1b-instruct-q5_1 - status=error guardrail repeated-line loop; no response output.
- granite3.1-moe:1b-instruct-q5_0 - status=error guardrail repetition loop; no response output.
- qwen2.5-coder:1.5b-instruct-q4_K_S - status=error guardrail repetition loop; no response output.
- qwen2.5-coder:1.5b-base-q4_K_S - status=error guardrail repetition loop; no response output.
- reader-lm:1.5b-q4_0 - status=error guardrail repetition loop; no response output.
- qwen2.5:1.5b-instruct-q4_0 - status=error guardrail repeated-line loop; no response output.
- qwen2.5-coder:1.5b-instruct-q4_0 - status=error guardrail repetition loop; no response output.
- qwen2.5-coder:1.5b-base-q4_0 - status=error guardrail repetition loop; no response output.
- qwen2-math:1.5b - status=error guardrail repetition loop; no response output.
- smollm:1.7b-instruct-v0.2-q3_K_L - status=error guardrail repetition loop; no response output.
- llama3.2:1b-instruct-q5_K_S - status=error guardrail repetition loop; no response output.
- reader-lm:1.5b-q3_K_L - status=error guardrail repetition loop; no response output.
- qwen2.5-coder:1.5b-base-q3_K_L - status=error guardrail repetition loop; no response output.
- qwen:1.8b-text-v1.5-q2_K - status=error guardrail repetition loop; no response output.
- qwen2:1.5b-instruct-q3_K_M - status=error guardrail repetition loop; no response output.
- qwen2.5-coder:1.5b-base-q3_K_M - status=error guardrail repetition loop; no response output.
- gemma3:1b - status=error guardrail repetition loop; no response output.
- smollm:1.7b-instruct-v0.2-q3_K_S - status=error guardrail repetition loop; no response output.
- qwen2.5:1.5b-instruct-q3_K_S - status=error guardrail repetition loop; no response output.
- llama3.2:1b-instruct-q3_K_L - status=error guardrail repetition loop; no response output.
- smollm2:360m - status=error guardrail repetition loop; no response output.
- granite3.1-moe:1b-instruct-q3_K_M - status=error guardrail repetition loop; no response output.
