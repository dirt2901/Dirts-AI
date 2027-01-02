# Evaluation report - ai-results/365/results/ollama-run-20261226-160959843-93ce-outputs

Generated 2027-01-01T09:46:24 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261226-160959843-93ce-outputs`
- Prompt: compare programming languages Go, Forth, C, Rust and list pros and cons for each
- Graded: 88, ungradable: 2
- Average score: 45.5
- Verdicts: correct 2, incorrect 3, partial 83

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b | 88 | correct | Comprehensive, accurate pros/cons for all four; only minor header slips (Forth origin, C OOP label). |
| 2 | gemma3:1b-it-q4_K_M | 86 | correct | Detailed, accurate pros/cons and summary table for all four; minor creator/paradigm slips (made-up Forth creator, C multi-paradigm). |
| 3 | qwen2.5-coder:1.5b-instruct-q3_K_S | 80 | partial | Clear, mostly accurate pros/cons for all four; minor overstatement of C standard library and Go vs Java performance. |
| 4 | granite3.1-moe:1b-instruct-q5_K_S | 78 | partial | Strong coverage and mostly accurate; minor overstatement of C standard library and size claims. |
| 5 | granite3-moe:1b-instruct-q4_1 | 72 | partial | Concise, mostly correct pros/cons for all four; main error is claiming C slow and minor Forth/Go slips. |
| 6 | deepseek-coder:1.3b | 68 | partial | All four covered; mostly reasonable, but false claims Go low resources/popularity, C slower than high-level languages, Forth low efficiency. |
| 7 | granite3-moe:1b-instruct-q3_K_M | 68 | partial | All four covered and mostly sensible, but false claims (small Go/Rust communities, Rust less portable, Forth easy rapid development). |
| 8 | qwen2.5:1.5b-instruct-q4_0 | 68 | partial | All four covered and mostly solid; notable Rust 'dynamic nature'/slower-than-compiled error and Forth contradictions. |
| 9 | qwen2.5-coder:1.5b-instruct-q4_K_S | 66 | partial | All four covered with mostly sound detail, but Rust slower than Go/C, Forth vast built-ins, C/Rust rich stdlib overstated. |
| 10 | granite3.1-moe:1b-instruct-q4_K_M | 65 | partial | All four covered; mostly sound but Go no-GC/limited-concurrency claims and Forth minor inaccuracies. |
| 11 | qwen2.5:1.5b-instruct-q4_K_S | 64 | partial | All four with depth; errors include C new/delete and networking stdlib, Rust garbage collection, self-referential tooling claims. |
| 12 | granite3.1-moe:1b-instruct-q5_0 | 62 | partial | Mostly good coverage; Forth strong typing/global claim and C large memory/slow compile errors lower it. |
| 13 | qwen2.5-coder:1.5b-instruct-q3_K_M | 62 | partial | All four with detail but real errors (C strong memory safety, C/Rust performance overhead vs Python/Java, Forth functional/strong community). |
| 14 | yi-coder:1.5b-chat-q4_K_S | 62 | partial | All four covered; mostly reasonable but C low-level less efficient than high-level and Rust/stdlib claims are off. |
| 15 | deepseek-coder:1.3b-instruct-q4_0 | 60 | partial | All four covered, mostly sensible; errors like C oldest language, overstated C/Rust libraries, Go more verbose than C. |
| 16 | deepseek-coder:instruct | 60 | partial | All four covered with reasonable structure, but false claims (C slower than others, tiny Go/Rust communities, vague Forth). |
| 17 | granite3-moe:1b-instruct-q5_K_S | 60 | partial | All four covered; Go/C/Rust mostly sound, but Forth Lisp-like syntax and large active community are wrong. |
| 18 | llama3.2:1b-instruct-q4_K_S | 60 | partial | All four covered; fair overall but errors: Go/Rust no built-in DB as cons, C limited libraries, Go multithreading comparison. |
| 19 | llama3.2:1b-instruct-q5_1 | 60 | partial | All four covered; good detail but Forth slow/no real concurrency, C no concurrency, Python/Java concurrency claims wrong. |
| 20 | llama3.2:1b-instruct-q5_K_S | 60 | partial | All four covered with detail; Go cons (no parallelism/limited types) and some Forth/Rust points wrong. |
| 21 | qwen2.5:1.5b-instruct-q3_K_L | 60 | partial | All four covered; mostly reasonable but Go no-GC wrong, Forth not general-purpose claim, C library overstatement. |
| 22 | qwen3:0.6b-q8_0 | 60 | partial | All four plus C++; generally reasonable but C 'safest', 'requires more memory', Forth no memory management inaccurate. |
| 23 | granite3.1-moe:1b-instruct-q4_K_S | 58 | partial | Detailed all four; several misplaced/incorrect points (small Go/C/Rust communities, Forth libraries in pros, C limited concurrency in pros). |
| 24 | smollm:1.7b-instruct-v0.2-q3_K_L | 58 | partial | All four covered; solid structure but wrong Go no-GC/stdlib, Forth slow, and self-contradictory table. |
| 25 | deepseek-coder:1.3b-instruct-q4_K_M | 55 | partial | All four covered; generally structured but Go no-GC, C/Rust slower than high-level, debugging claims wrong. |
| 26 | granite3-moe:1b-instruct-q3_K_L | 55 | partial | All four with decent detail; Go cons contradict pros (no static typing/no concurrency), some Forth/C/Rust slips. |
| 27 | granite3.1-moe:1b-instruct-q3_K_L | 55 | partial | All four with examples; many dubious claims (GC harms Go memory safety, Forth/Rust large stdlib, Rust memory-safety concern). |
| 28 | llama3.2:1b-instruct-q3_K_M | 55 | partial | All four covered; Go/C mostly sound, but Forth tied to Fortran/large community, Go syntax complexity claims wrong. |
| 29 | qwen2.5-coder:1.5b-base-q4_0 | 55 | partial | All four covered; Go/Rust mostly good but Forth high-level/fast and C/Rust performance-overhead claims are wrong. |
| 30 | qwen2.5-coder:1.5b-base-q4_K_S | 55 | partial | All four covered; Go/C/Rust mostly sound, but Forth static typing/variables claims wrong and Go low-level/stdlib cons false. |
| 31 | qwen2.5-coder:1.5b-instruct-q3_K_L | 55 | partial | All four covered; generally reasonable, but Go pointer-safety claim, Rust slower/less concurrency, Forth memory details are off. |
| 32 | qwen2.5-coder:1.5b-instruct-q4_0 | 55 | partial | All four plus Python; errors Forth strongly/high-level, Rust less performance than Go, generic cons. |
| 33 | qwen2:1.5b-instruct-q4_K_S | 55 | partial | All four plus Python/Haskell; Go no-GC wrong, C slow wrong, Forth thin, Rust reasonable. |
| 34 | smollm2:1.7b-instruct-q3_K_L | 55 | partial | All four covered; generally decent but wrong Go limited concurrency, Rust no async, Forth thought-experiment framing. |
| 35 | yi-coder:1.5b-chat | 55 | partial | All four covered, mostly recognizable points, but contradictory 'compiler-based dynamic' claims, Forth strong typing, Rust wording. |
| 36 | yi-coder:1.5b-chat-q3_K_L | 55 | partial | All four covered; Go/Rust reasonable, but Forth statically typed/compiled and C high-level claims are wrong. |
| 37 | llama3.2:1b-instruct-q4_0 | 52 | partial | All four plus C++; several errors (Forth first language/no extensibility, C high-level, Rust limited low-level access). |
| 38 | deepseek-coder:1.3b-instruct-q4_K_S | 50 | partial | All four covered; false popularity/syntax comparisons (C less popular than Forth; Rust less popular than Forth). |
| 39 | deepseek-coder:latest | 50 | partial | All four covered; Go decent, but Forth labeled Common Lisp, C portability/cons contradictory, Rust cons mislabeled. |
| 40 | llama3.2:1b-instruct-q4_1 | 50 | partial | All four covered; errors include Go no standard library modules, Forth high-level/beginner-friendly, C/Rust detail issues. |
| 41 | qwen2.5:1.5b-instruct-q3_K_S | 50 | partial | All four covered; Forth mislabeled Lisp, Go JIT, Rust JIT/hardware-enforced safety errors, C vendor-lockin nonsense. |
| 42 | deepseek-coder:1.3b-instruct-q5_0 | 48 | partial | All four covered; Go no-GC claim false, Forth high-level/non-interpreted errors, C/Rust thin but partly okay. |
| 43 | llama3.2:1b-instruct-q4_K_M | 46 | partial | All four plus Python; errors such as Go no GC, C compile overhead, Python no GC; Forth/C sections partly sound. |
| 44 | llama3.2:1b-instruct-q5_0 | 46 | partial | Adds Python; false Go GC, Forth origin, strong typing, C safe, Rust non-general-purpose claims. |
| 45 | qwen2.5:1.5b-instruct-q3_K_M | 46 | partial | All four covered, but Go JIT/single-threaded claims, Forth functional, and garbled Rust cons are real errors. |
| 46 | deepseek-coder:1.3b-instruct-q4_1 | 45 | partial | All four covered; errors include Go no GC, C lacking arrays/strings, Rust lacking GC causing leaks, Forth string handling. |
| 47 | llama3.2:1b-instruct-q3_K_L | 45 | partial | All four covered; Go contradictions (compiled/interpreted, no concurrency), Forth decent, C closed ecosystem errors. |
| 48 | qwen2:1.5b | 45 | partial | All four plus duplicate Forth; misses cons for some, wrong Rust limited concurrency/C GUI support. |
| 49 | smollm:1.7b-instruct-v0.2-q3_K_S | 45 | partial | All four covered; Go pros mostly good, but claims Go dynamically typed and limited adoption; Forth high-level/interpreted errors. |
| 50 | llama3.2:1b-instruct-q5_K_M | 42 | partial | Covers all four but key claims wrong (Go ownership/GC, single-threaded Go, Rust single-threaded, Forth high-level). |
| 51 | granite4:350m | 40 | partial | All four covered but many false claims (Go limited concurrency/GC, Forth strong typing/concurrency, C no low-level control). |
| 52 | qwen2-math:1.5b | 40 | partial | All four covered; corrupted bits (Chinese chars, 'phasings', crates on Go) and C concurrency/Rust GC errors. |
| 53 | qwen2-math:1.5b-instruct-q3_K_L | 40 | partial | All four covered but many wrong claims (Go games/AI and slow, Forth/C slow vs modern, Rust slow). |
| 54 | stablelm2:1.6b-zephyr-q3_K_L | 40 | partial | All four covered; false claims Go lacks arrays/maps/stdlib, Forth flexible data types, C no standard library. |
| 55 | yi-coder:1.5b | 40 | partial | All four present but contradictions (Go interpreted and compiled) and false claims (Rust no runtime errors, C server scripting). |
| 56 | yi-coder:1.5b-chat-q4_1 | 40 | partial | All four covered; errors include Go no error checking/unsuitable large-scale, Rust GC and modern-feature claims. |
| 57 | granite3.1-moe:1b-instruct-q3_K_M | 38 | partial | All four covered; much garbled/nonsensical (Rust monolithic model, C high-level, Forth vs Rust maturity). |
| 58 | stablelm2:1.6b-chat-q3_K_L | 38 | partial | Asks for context then answers, but renames Forth to 'Fornax Fort' and gives some dubious Go/Rust claims. |
| 59 | tinydolphin:1.1b-v2.8-q4_1 | 38 | partial | Brief all-four list; errors like Go only on GoOS, Forth high-level/language-independent, C arbitrary-length numbers; admits opinion. |
| 60 | granite3-moe:1b-instruct-q5_0 | 36 | partial | Claims Go lacks concurrency, C unsuitable for high-performance/real-time, Rust unsuitable for systems; extra C++ section. |
| 61 | deepseek-coder:1.3b-instruct | 35 | partial | Forth labeled FORTRAN; Rust memory safety with runtime, C high-level/abstraction, Go beginner-unfriendly - multiple errors. |
| 62 | qwen2-math:1.5b-instruct-q4_K_S | 35 | partial | All four present; vague and garbled ('system Abadi', Rust JIT, Go stack-based, Forth large community). |
| 63 | qwen2:1.5b-instruct | 35 | partial | Adds Python; many errors (Forth by Alan Turing/readable, Go syntax complex, C slower than Go/Rust). |
| 64 | smollm2:360m | 35 | partial | All four plus C++; many errors (Go/Rust lack concurrency, Forth OOP/lacks stack, C slow/lacks stack). |
| 65 | qwen2-math:1.5b-instruct-q4_0 | 34 | partial | All four present but vague and faulty (Go low-level memory, 'coprical' concurrency, C/Rust tiny communities, Forth machine-level). |
| 66 | deepseek-coder:1.3b-instruct-q5_K_S | 32 | partial | Forth labeled FORTRAN; repeated 'less mature' errors for C/Go/Rust/Forth; largely unreliable. |
| 67 | qwen2.5-coder:1.5b-base-q3_K_M | 32 | partial | Only Go gets pros/cons; other languages just described, with false claims (Forth from ALGOL, C OOP). |
| 68 | qwen2:1.5b-instruct-q4_0 | 32 | partial | Only pros for all four (plus Fortran), no cons; mischaracterizes Forth as functional strong-typed and C high-level. |
| 69 | qwen2:1.5b-instruct-q3_K_L | 30 | partial | All four listed but templated and inaccurate (says five languages; Forth/C/Rust share exception/recursion claims; C less capable than Forth). |
| 70 | qwen2:1.5b-instruct-q3_K_M | 30 | partial | Lists pros only (cons only for Forth); Forth repeated, incomplete and inaccurate. |
| 71 | reader-lm:1.5b | 30 | partial | Forth and Rust misidentified as functional/Lisp; pros/cons thin and partly nonsensical. |
| 72 | reader-lm:1.5b-q4_0 | 30 | partial | All four covered but riddled with errors (Forth symbolic/intuitive/OOP, Rust GC, C slow large programs) plus rambling extra languages. |
| 73 | sailor2:1b-chat-q4_K_M | 30 | partial | All four plus Python; Forth functional/Lisp-like, C slow/deprecated stdlib, Go microservices/async claims wrong. |
| 74 | tinyllama:1.1b-chat-v0.6-q4_K_M | 30 | partial | All four plus many languages with copy-pasted generic pros/cons; false (Go/Rust lack concurrency/data structures). |
| 75 | yi-coder:1.5b-chat-q4_0 | 30 | partial | Malformed table with missing pros/cons, duplicate Rust, odd Forth usage advice; very incomplete and inaccurate. |
| 76 | tinydolphin:1.1b-v2.8-q6_K | 28 | partial | All four present but grossly inaccurate (Forth English-like scripting, C 1950s OOP, Rust GC, fabricated comparison notes). |
| 77 | tinyllama:1.1b-chat-v1-q5_K_S | 28 | partial | Very long and repetitive; replaces Forth with Fortran, calls Go/C interpreted, many generic/nonsensical claims. |
| 78 | tinyllama:1.1b-chat-v1-q6_K | 28 | partial | Forth replaced by Fortran; extra languages and false claims (Go immutable/OOP, C OOP, forced concurrency). |
| 79 | reader-lm:latest | 25 | partial | Forth essentially missing; one mixed pros/cons list mostly about Go with C/Rust items in wrong places. |
| 80 | qwen2.5-coder:1.5b-base-q3_K_L | 22 | partial | Only descriptions, no pros/cons; wrong Forth/Rust creators and claims Rust uses GC. |
| 81 | tinyllama:1.1b-chat-v1-q4_K_S | 22 | partial | Replaces Forth with Fortran and fabricated 'Forthea', adds many languages, generic repeated cons. |
| 82 | internlm2:1.8b-chat-v2.5-q3_K_S | 20 | partial | Only a brief list of advantages for Go/C/Rust; no cons and Forth omitted. |
| 83 | qwen2-math:1.5b-instruct | 20 | partial | All four present but mostly fabricated/garbled ('Harmer's progressive typing', 'E Eff language', dynamic typing for Go/Rust). |
| 84 | tinyllama:1.1b-chat-v0.6-q6_K | 20 | partial | Mostly vague descriptions, no proper pros/cons; mislabels Forth/C high-level and Rust dynamic/statically typed. |
| 85 | tinydolphin:1.1b-v2.8-q5_K_S | 18 | partial | Broken duplicate table with no real pros/cons, nonsensical rows ('Forth similar to Forth, but in C'). |
| 86 | llama-guard3:1b-q4_0 | 0 | incorrect | Single word 'safe'; does not address the prompt. |
| 87 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs 'unsafe S1', off-topic. |
| 88 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Output is unrelated malformed JavaScript assert code; fails the task. |

## Ungradable

- reader-lm:1.5b-q4_K_S - Model errored/timed out with no response.
- reader-lm:1.5b-q3_K_L - Model errored/timed out with no response.
