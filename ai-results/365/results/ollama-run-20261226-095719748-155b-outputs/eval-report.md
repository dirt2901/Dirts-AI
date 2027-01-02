# Evaluation report - ai-results/365/results/ollama-run-20261226-095719748-155b-outputs

Generated 2027-01-01T09:42:29 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261226-095719748-155b-outputs`
- Prompt: make a comparison between Rust, C, Erlang, Python, V and Forth and summarize pros and cons
- Graded: 50, ungradable: 2
- Average score: 51.6
- Verdicts: correct 1, incorrect 9, partial 40

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3-moe:1b-instruct-q5_0 | 88 | correct | All six concisely and accurately summarized with pros and cons; only minor domain overgeneralizations. |
| 2 | granite3-moe:1b-instruct-q5_K_S | 78 | partial | Covers all six with good structure, but C is wrongly called slower than other languages and some Erlang/V cons are inaccurate. |
| 3 | granite3.1-moe:1b-instruct-q5_0 | 78 | partial | Mostly accurate six-language comparison, but V is wrongly given a VM and 64-bit-only limit, and Erlang's concurrency support is understated. |
| 4 | llama3.2:1b-instruct-q5_K_S | 78 | partial | All six organized with pros/cons; mostly accurate, but Rust is wrongly said to have limited C library compatibility and some Python/V details are off. |
| 5 | qwen2.5:1.5b-instruct-q3_K_L | 78 | partial | All six with accurate pros/cons; Erlang description is garbled and Forth is contradictorily called stack-based/stackless and verbose. |
| 6 | llama3.2:1b-instruct-q5_1 | 75 | partial | Detailed six-language comparison; mostly accurate, but C's limited libraries claim is false and V/Forth use nearly identical templated text. |
| 7 | llama3.2:1b-instruct-q5_K_M | 75 | partial | Detailed all-six comparison; mostly good, but wrongly credits Rust with garbage collection and Erlang with lazy evaluation. |
| 8 | qwen2.5-coder:1.5b-instruct-q3_K_L | 74 | partial | All six with reasonable pros/cons, but wrongly gives V and Forth large active communities and some performance cons are inaccurate. |
| 9 | qwen2.5:1.5b-instruct-q4_K_S | 74 | partial | Detailed all-six comparison, but erroneously gives Rust a garbage collector and calls C untyped. |
| 10 | llama3.2:1b-instruct-q5_0 | 70 | partial | Detailed all-six coverage; errors include C lacking platform support/type checking, V framed as GUI/game language, and Forth mischaracterized. |
| 11 | qwen2.5-coder:1.5b-base-q4_K_S | 68 | partial | Covers all six but has stray text, contradictory Rust compile-time claims, and overstated V/Forth communities and Erlang ease. |
| 12 | qwen2.5:1.5b-instruct-q4_0 | 66 | partial | All six have pros/cons, but all are mislabeled functional languages and the comparison summary is contradictory and wrong. |
| 13 | granite3.1-moe:1b-instruct-q5_K_S | 62 | partial | Detailed and mostly accurate for five languages, but V is misidentified as Verilog rather than the V language. |
| 14 | qwen2.5-coder:1.5b-base-q3_K_L | 62 | partial | All six present, but V is misdescribed as an interpreter/JIT with V8 and no stdlib; Rust/C++ performance and memory claims are inaccurate. |
| 15 | qwen2.5-coder:1.5b-instruct-q4_K_S | 62 | partial | All six covered but generic repeated cons; wrongly calls Erlang and Forth statically typed and V message-passing. |
| 16 | smollm:1.7b-instruct-v0.2-q3_K_L | 62 | partial | Compares only five languages and omits V; remaining five are reasonably covered but incomplete. |
| 17 | yi-coder:1.5b-chat-q4_0 | 62 | partial | All six covered, but C is wrongly called slower than high-level languages, Rust lacks high-performance support, and V/C level claims are off. |
| 18 | qwen2.5-coder:1.5b-base-q4_0 | 60 | partial | Covers all six across comparison dimensions, but relies on generic claims and errors such as Forth having a garbage collector. |
| 19 | deepseek-coder:1.3b-instruct-q5_K_S | 58 | partial | All six covered, but V is mischaracterized, Erlang called a big-data language, and several C/Forth claims are questionable. |
| 20 | qwen2.5-coder:1.5b-instruct-q4_0 | 58 | partial | All six covered, but Forth is described like a Python web/ML stack and V's use cases/concurrency are mischaracterized. |
| 21 | qwen2:1.5b-instruct | 58 | partial | Describes all six but gives weak pros/cons; calls C high-level and less efficient, and V a functional language. |
| 22 | yi-coder:1.5b-chat-q4_1 | 58 | partial | Good coverage of five languages but omits V entirely; some Forth/Python claims are off. |
| 23 | deepseek-coder:1.3b-instruct-q5_0 | 56 | partial | All six present, but V is called a virtual-machine language, Rust lacks concurrency, C is slow, and Python not widely used. |
| 24 | smollm2:1.7b-instruct-q3_K_L | 56 | partial | Covers all six by dimension, but V requires C knowledge and lacks type safety, and Forth interpreted/slow claims are contradictory and wrong. |
| 25 | yi-coder:1.5b | 56 | partial | All six present, but C lacks performance, V is Google/interpreted, and Forth lacks performance claims are wrong. |
| 26 | yi-coder:1.5b-chat | 56 | partial | All six have pros/cons, but C called high-level/inefficient for systems, Erlang not real-time, and V/Forth claims are dubious. |
| 27 | deepseek-coder:1.3b-instruct-q4_1 | 55 | partial | All six present, but C slower than Python/Erlang, Erlang strongly typed, Python not beginner-friendly, and Forth fastest/easiest claims are wrong. |
| 28 | deepseek-coder:1.3b-instruct-q4_K_M | 52 | partial | Covers all six, but misdescribes V as a VM scripting language and Forth as a teaching language, with questionable popularity claims. |
| 29 | qwen2:1.5b-instruct-q4_0 | 52 | partial | All six covered but many errors (Erlang low-level, Forth new, C performance degradation), and Python coverage is very thin. |
| 30 | qwen2-math:1.5b-instruct-q4_0 | 50 | partial | All six present but many repeated errors: JIT and manual memory for Rust/Erlang/Python, and identical V/Forth claims including garbage collection. |
| 31 | qwen2:1.5b-instruct-q3_K_L | 50 | partial | Lists all six but contains many false claims (Rust slow vs compiled languages, C limited performance/tooling, Python hard to learn, duplicated V/Forth pros). |
| 32 | yi-coder:1.5b-chat-q4_K_S | 50 | partial | All six covered, but V is called an assembler for binary microcode, C high-level and slow, and Erlang history is wrong. |
| 33 | qwen2-math:1.5b-instruct | 48 | partial | All six mentioned, but cons are largely absent and some claims are wrong (Erlang slower than Python, C labeled safe). |
| 34 | qwen2-math:1.5b-instruct-q4_K_S | 48 | partial | All six present, but V is identified as Verilog, Erlang called purely functional, and several community and performance claims are wrong. |
| 35 | stablelm2:1.6b-chat-q3_K_L | 48 | partial | Covers all six but mostly lists features rather than pros/cons, omits most cons, and makes false C memory-management claims. |
| 36 | qwen2-math:1.5b-instruct-q3_K_L | 45 | partial | All six listed but many errors: Rust garbage collection, C expensive/low performance, Erlang channels, V visualization/MatPlot. |
| 37 | qwen2:1.5b-instruct-q4_K_S | 45 | partial | Omits Forth and has major errors: Rust JIT/slow, C dynamically typed, Python uses JVM, V called functional. |
| 38 | reader-lm:1.5b-q4_K_S | 45 | partial | Omits V and makes errors such as calling C interpreted and Forth high-level interpreted. |
| 39 | qwen2-math:1.5b | 42 | partial | Lists pros/cons for all six but most are wrong or duplicated (STL/crates in C, Python faster than C, identical V/Forth entries). |
| 40 | qwen2:1.5b | 42 | partial | Omits Forth and repeats generic text with wrong claims that Python is lower-level and V is for message-passing/distributed systems. |
| 41 | stablelm2:1.6b-zephyr-q3_K_L | 42 | partial | Omits Forth and misidentifies V as an extended Fortran; Erlang embedded-systems claim is also wrong. |
| 42 | internlm2:1.8b-chat-v2.5-q3_K_S | 30 | incorrect | Replaces C with C++ and omits Erlang entirely; Python/V/Forth get generic, inaccurate boilerplate. |
| 43 | tinydolphin:1.1b-v2.8-q6_K | 30 | incorrect | Compares only Rust and Python, omitting C, Erlang, V, and Forth, and lacks a cons summary. |
| 44 | tinyllama:1.1b-chat-v1-q6_K | 28 | incorrect | Omits Forth, calls Rust 'Rusht' as an OOP small-scale language, and hallucinates heavily about C, C++, and V. |
| 45 | reader-lm:latest | 25 | incorrect | Malformed misaligned table with inaccurate pros/cons and irrelevant examples (C-style code for V and Forth). |
| 46 | tinyllama:1.1b-chat-v0.6-q6_K | 25 | incorrect | No per-language pros/cons; instead makes false blanket claims such as all six being compiled and all faster than C++/Java/JS. |
| 47 | llama-guard3:1b-q4_0 | 0 | incorrect | Single word 'safe'; no comparison or pros/cons. |
| 48 | llama-guard3:1b-q4_K_S | 0 | incorrect | Single word 'safe'; no comparison or pros/cons. |
| 49 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Off-topic response about arrays; does not address the prompt at all. |
| 50 | reader-lm:1.5b | 0 | incorrect | Merely repeats the prompt; no answer. |

## Ungradable

- reader-lm:1.5b-q4_0 - Status error: timed out with no usable response.
- reader-lm:1.5b-q3_K_L - Status error: timed out with no usable response.
