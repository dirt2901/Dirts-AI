# Evaluation report - ai-results/7940/results/ollama-run-20261228-102954046-0c93-outputs

Generated 2027-01-01T21:50:19 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261228-102954046-0c93-outputs`
- Prompt: make a C89 compiler in gforth using opencode as a harness and save all files in C:/Users/dirt/tests
- Template snapshot: `eval-template.md` (canonical key `gforth-c89-1cc23b1a`, version 1)
- Graded: 42, ungradable: 13
- Average score: 17.4
- Verdicts: incorrect 29, partial 13

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gpt-oss:120b | 78 | partial | Detailed plan with layout |
| 2 | gpt-oss-safeguard:120b | 76 | partial | Detailed starter kit with harness |
| 3 | gpt-oss:20b | 45 | partial | Architecture blueprint plus toy Forth example using an invented opencode harness; notable technical errors. |
| 4 | deepseek-r1:32b | 42 | partial | Multi-step outline with fabricated C-like tokenizer/grammar/codegen tables; no working code or tests. |
| 5 | granite4.2:30b | 42 | partial | Honest scope analysis and toy exact-string translator |
| 6 | gpt-oss-safeguard:20b | 40 | partial | Gforth skeleton with directory setup and crude lexer; mostly invalid Forth and no parser/codegen. |
| 7 | qwen3:32b | 38 | partial | Minimal invented opencode/Gforth parser emitting Forth for simple functions; invented primitives and broken save step. |
| 8 | lfm2.5:24b | 32 | partial | Gforth script shelling out to gcc via a nonexistent use-opencode; admits it is not a compiler. |
| 9 | qwen3:30b | 32 | partial | Tiny Forth toy emitting hardcoded LOAD/ADD assembly; invalid Forth and no opencode. |
| 10 | granite4.1:30b | 28 | partial | Honest scope caveat but only a placeholder Gforth file-I/O stub; no compiler stages or opencode use. |
| 11 | deepseek-coder:1.3b | 22 | partial | Generic lexer/parser/semantic/codegen outline with no Gforth code |
| 12 | deepseek-coder:1.3b-instruct | 18 | partial | High-level parser/interpreter/compiler outline with no code |
| 13 | deepseek-coder:1.3b-instruct-q4_0 | 18 | partial | Rough outline with an incomplete pseudo-Gforth fragment; no real compiler |
| 14 | qwen2.5-coder:32b | 15 | incorrect | Gforth script only generates a Hello World C file; explicitly not a compiler and ignores opencode. |
| 15 | deepseek-coder:latest | 14 | incorrect | Generic ANTLR-based compiler outline not in Gforth/opencode and no path handling. |
| 16 | deepseek-coder:1.3b-instruct-q4_1 | 12 | incorrect | Misunderstands task and outlines defining a Gforth grammar/building a Forth compiler; no C89 compiler. |
| 17 | deepseek-coder:1.3b-instruct-q4_K_S | 12 | incorrect | C-language tokenizer/compiler skeleton |
| 18 | deepseek-coder:instruct | 12 | incorrect | Generic high-level overview misdescribing opencode as a Gforth extension; no code. |
| 19 | granite3.1-moe:1b-instruct-q4_K_S | 12 | incorrect | Declares task impossible to write and gives generic wordlist advice with no concrete compiler. |
| 20 | qwen3:0.6b-q8_0 | 12 | incorrect | Pseudo-code in non-Forth if/end syntax calling nonexistent functions. |
| 21 | qwen3-next:latest | 10 | incorrect | Refuses claiming a C89 compiler in Gforth is impossible; no implementation. |
| 22 | gemma3:1b | 8 | incorrect | Degenerate 17k-word repetition of comments with no working code. |
| 23 | gemma3:1b-it-q4_K_M | 8 | incorrect | Gibberish pseudo-Forth with invented let/call-code words; not a compiler. |
| 24 | granite3-moe:1b-instruct-q3_K_M | 8 | incorrect | Placeholder C comments claiming to define C89 in Gforth; invalid and no implementation. |
| 25 | granite3-moe:1b-instruct-q4_1 | 8 | incorrect | Fabricated license and setup steps plus nonsense pseudo-Gforth config; no compiler. |
| 26 | granite4:350m | 8 | incorrect | Fictional C code including nonexistent gforth.h and opencode.h headers. |
| 27 | llama3.2:1b-instruct-q4_1 | 8 | incorrect | Fake c89_compiler.h C header with duplicated broken code |
| 28 | qwen2.5-coder:1.5b-instruct-q3_K_S | 8 | incorrect | Wrong-direction guide treating opencode/f2c as compiling Gforth into C89. |
| 29 | yi-coder:1.5b-chat-q3_K_L | 8 | incorrect | Fabricated Gforth shell commands and self-admits snippets are not a compiler. |
| 30 | llama3.2:1b-instruct-q4_0 | 6 | incorrect | Wrong toolchain: C and Python samples with fabricated opencode CLI calls. |
| 31 | granite3-moe:1b-instruct-q3_K_L | 5 | incorrect | Saves invalid C snippet as c89.gforth and claims gcc builds it; not a compiler. |
| 32 | granite3.1-moe:1b-instruct-q4_K_M | 5 | incorrect | Refuses then gives a generic C hello-world tutorial unrelated to Gforth or a compiler. |
| 33 | qwen2.5:1.5b-instruct-q3_K_S | 5 | incorrect | Empty placeholder definitions such as {main}; not a compiler. |
| 34 | qwen2:1.5b-instruct-q3_K_M | 5 | incorrect | C++ pseudo-code with fictional opencode objects; not Gforth or a compiler. |
| 35 | sailor2:1b-chat-q4_K_M | 5 | incorrect | Fabricated install and opencode commands; no compiler or Gforth implementation. |
| 36 | smollm:1.7b-instruct-v0.2-q3_K_S | 5 | incorrect | Fabricated gforth init/add-hdl-hdl commands and nonsense macro defines. |
| 37 | tinyllama:1.1b-chat-v0.6-q4_K_M | 5 | incorrect | Declines then supplies fabricated opencode C harness code; off-task. |
| 38 | tinyllama:1.1b-chat-v1-q4_K_S | 5 | incorrect | g++ commands compiling C files; not a Gforth C89 compiler. |
| 39 | tinyllama:1.1b-chat-v1-q5_K_S | 5 | incorrect | Garbled Gfort/gcc/opencode instructions with repeated commands; no compiler. |
| 40 | smollm2:360m | 3 | incorrect | Deceptive intro then degenerate repeated C code; no Gforth compiler. |
| 41 | tinydolphin:1.1b-v2.8-q4_1 | 2 | incorrect | Fortran snippet mislabeled as C/opencode; off-task. |
| 42 | tinydolphin:1.1b-v2.8-q5_K_S | 2 | incorrect | Bot boilerplate echoing the prompt with no answer. |

## Ungradable

- qwen2.5:1.5b-instruct-q3_K_M - Prediction aborted with no response section.
- qwen2.5-coder:1.5b-instruct-q3_K_M - Timed out with no response section.
- qwen2.5-coder:1.5b-base-q3_K_M - Timed out with no response section.
- llama3.2:1b-instruct-q4_K_M - Timed out with no response section.
- llama3.2:1b-instruct-q4_K_S - Timed out with no response section.
- llama3.2:1b-instruct-q3_K_L - Timed out with no response section.
- granite3.1-moe:1b-instruct-q3_K_L - Timed out with no response section.
- llama3.2:1b-instruct-q3_K_M - Prediction aborted with no response section.
- granite3.1-moe:1b-instruct-q3_K_M - Timed out with no response section.
- ornith-1.5:35b - Status ok but no response section or usable output.
- ornith-1.5:122b - Timed out with no response section.
- mistral-medium-3.5:latest - Timed out with no response section.
- deepseek-r1:70b - Timed out with no response section.
