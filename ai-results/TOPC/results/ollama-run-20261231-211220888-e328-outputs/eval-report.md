# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-211220888-e328-outputs

Generated 2027-01-01T23:29:03 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-211220888-e328-outputs`
- Prompt: compare programming languages Go, Forth, C, Rust and list pros and cons for each
- Template snapshot: `eval-template.md` (canonical key `compare-langs-4-beab15a2`, version 1)
- Graded: 80, ungradable: 10
- Average score: 57.5
- Verdicts: correct 16, incorrect 2, partial 62

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b | 93 | correct | Thorough, accurate pros/cons for all four with useful comparison table (plus C++). |
| 2 | gemma3:1b-it-q4_K_M | 88 | correct | Detailed accurate pros/cons for all four; minor blemish from an extra spurious RSL section. |
| 3 | qwen2.5-coder:1.5b-base-q3_K_L | 86 | correct | Detailed accurate pros/cons for all four; minor Rust GC and Forth community overstatements. |
| 4 | granite3.1-moe:1b-instruct-q5_K_S | 85 | correct | Strong accurate pros/cons for all four; minor Go template/stdlib and Rust GC imprecisions. |
| 5 | llama3.2:1b-instruct-q5_1 | 85 | correct | Clear pros/cons for all four with summary; minor Rust/C imprecision about checks and libraries. |
| 6 | qwen2.5-coder:1.5b-base-q4_0 | 82 | correct | Clear pros/cons for all four, mostly accurate; minor Go stdlib and C performance slips. |
| 7 | granite3.1-moe:1b-instruct-q5_0 | 80 | correct | All four detailed and mostly accurate; minor Go stdlib and Rust cons errors. |
| 8 | llama3.2:1b-instruct-q5_0 | 80 | correct | All four clear and accurate, with minor table imprecision on C low-level features. |
| 9 | granite3-moe:1b-instruct-q3_K_M | 78 | correct | All four plus Python/C++ covered accurately; minor Go packaging/generics and Rust portability slips. |
| 10 | granite3.1-moe:1b-instruct-q4_K_S | 78 | correct | Clear accurate pros/cons for all four; Rust GC mention and minor C wording slips. |
| 11 | qwen2.5-coder:1.5b-base-q4_K_S | 78 | correct | Accurate pros/cons for all four; minor overstatements on Go functional support and Rust type-check overhead. |
| 12 | qwen2.5-coder:1.5b-instruct-q4_K_S | 78 | correct | Strong pros/cons for all four; notable error claiming Go lacks static typing. |
| 13 | qwen3:0.6b-q8_0 | 78 | correct | All four plus C++ with good pros/cons; one clear error claiming C has automatic memory safety. |
| 14 | deepseek-coder:1.3b-instruct-q5_K_S | 76 | correct | All four concise and mostly accurate; wrongly says Go lacks a garbage collector. |
| 15 | granite3-moe:1b-instruct-q5_0 | 76 | correct | Covers all four plus C++ with accurate pros/cons; minor overstatements about Go and Forth. |
| 16 | llama3.2:1b-instruct-q4_1 | 76 | correct | All four with pros/cons and table; Go limited libraries and duplicated contradictory table rows. |
| 17 | granite4:350m | 73 | partial | All four clear, but Forth-Lisp/high-memory and C high-memory claims wrong; Rust section thin. |
| 18 | qwen2.5-coder:1.5b-instruct-q3_K_S | 73 | partial | All four structured, but Forth interpreted-fast/rich-stdlib and Rust zero-copy claims questionable. |
| 19 | qwen2.5:1.5b-instruct-q4_0 | 73 | partial | Covers all four well but wrongly says Go lacks a static type system and Rust is slower than interpreted languages. |
| 20 | granite3.1-moe:1b-instruct-q3_K_L | 72 | partial | All four decently covered; Rust lacks-native-compiler/slower and C 'modern language' claims wrong. |
| 21 | qwen2:1.5b-instruct | 72 | partial | All four covered, but Forth speed/readability inverted, Rust speed dubious, and Forth is duplicated. |
| 22 | deepseek-coder:1.3b-instruct-q4_K_S | 68 | partial | All four listed but contradictions (Rust stdlib large/small) and wrong Go memory-management claim. |
| 23 | llama3.2:1b-instruct-q4_K_S | 68 | partial | All four with many good points, but Forth libraries and Rust manual-memory/concurrency claims wrong. |
| 24 | qwen2.5-coder:1.5b-instruct-q3_K_M | 68 | partial | All four with solid lists, but Go no closures, Forth vast stdlib, and Rust slower-than-Go errors. |
| 25 | qwen2.5:1.5b-instruct-q3_K_L | 68 | partial | All four covered reasonably, but Rust slower-due-to-safety and Forth compiled-speed claims are wrong. |
| 26 | qwen2:1.5b | 68 | partial | All four plus others covered, but Forth debug/perf and C built-in memory-management claims are wrong. |
| 27 | granite3-moe:1b-instruct-q3_K_L | 65 | partial | All four plus Python/C++ covered concisely, but C high-performance and Go library claims are wrong. |
| 28 | qwen2.5:1.5b-instruct-q4_K_S | 65 | partial | All four covered but multiple errors: Rust GC, Forth speed, C concurrency, Go type inference. |
| 29 | yi-coder:1.5b-chat | 65 | partial | All four concise, but several wrong cons: Go not widely used, C slow, Forth slow and parallel-capable. |
| 30 | deepseek-coder:1.3b-instruct-q4_0 | 64 | partial | All four covered, but Forth arithmetic claims contradict and C slow/not-portable is wrong. |
| 31 | deepseek-coder:1.3b | 62 | partial | All four covered, but Go verbose/weak-GC, C not high-performance, and Rust lacks-GC claims wrong. |
| 32 | deepseek-coder:1.3b-instruct-q4_1 | 62 | partial | All four covered, but C slow/not-real-time and contradictory Rust faster/not-as-fast claims. |
| 33 | llama3.2:1b-instruct-q5_K_S | 62 | partial | All four structured pros/cons, but false claims: Rust no stdlib, C not general-purpose, Go limited parallelism. |
| 34 | qwen2:1.5b-instruct-q3_K_M | 62 | partial | Covers all four plus C++, but C exception handling, C high-performance con, and Rust memory claims are wrong. |
| 35 | smollm2:1.7b-instruct-q3_K_L | 62 | partial | All four plus extras, but Go threading/parallelism and Rust concurrency claims are wrong; repetitive. |
| 36 | stablelm2:1.6b-chat-q3_K_L | 62 | partial | All four with pros/cons, but odd Forth claims and false C built-in concurrency assertion. |
| 37 | yi-coder:1.5b-chat-q4_0 | 62 | partial | All four concise, but Rust garbage-collected and C unsuitable-real-time/embedded claims wrong. |
| 38 | yi-coder:1.5b-chat-q4_K_S | 62 | partial | Table covers all four but thin, with wrong Rust garbage-collector and speed claims. |
| 39 | qwen2.5-coder:1.5b-instruct-q3_K_L | 60 | partial | All four lists, but Go no GC/small stdlib, Rust no parallelism, and C concurrency claims wrong. |
| 40 | deepseek-coder:1.3b-instruct | 58 | partial | All four covered, but claims Go has no GC, C is slow/inflexible, and Rust is slow. |
| 41 | granite3-moe:1b-instruct-q4_1 | 58 | partial | All four covered, but Go limited stdlib/'Tiger' and Rust no package manager/'Tik' claims are wrong. |
| 42 | granite3-moe:1b-instruct-q5_K_S | 58 | partial | All four plus Python, but Forth concurrency, C type system, and Rust systems/compile-speed claims wrong. |
| 43 | granite3.1-moe:1b-instruct-q4_K_M | 58 | partial | All four covered but errors: Go compiles to C/no concurrency, Forth no type system, C memory claims. |
| 44 | llama3.2:1b-instruct-q3_K_L | 58 | partial | All four listed, but claims Go lacks garbage collection and invents Forth concurrency/community strengths. |
| 45 | llama3.2:1b-instruct-q3_K_M | 58 | partial | All four covered, but Go no multithreading, Forth auto-memory, and Rust manual-memory claims wrong. |
| 46 | llama3.2:1b-instruct-q4_0 | 58 | partial | All four plus C++ covered, but Forth author/memory-management and C/C++ feature claims wrong. |
| 47 | qwen2.5-coder:1.5b-instruct-q4_0 | 58 | partial | All four plus Python covered, but claims Go and Rust are unsuitable for systems programming. |
| 48 | qwen2.5:1.5b-instruct-q3_K_M | 58 | partial | All four listed, but self-contradictory Go GC, wrong Forth creator, and Rust built-on-C++ claim. |
| 49 | qwen2:1.5b-instruct-q3_K_L | 58 | partial | All four concise, but major errors: Rust and Go unsuitable for systems, C inflexible. |
| 50 | stablelm2:1.6b-zephyr-q3_K_L | 58 | partial | All four covered, but Go no file I/O, Rust no low-level access, and performance rankings are wrong. |
| 51 | deepseek-coder:1.3b-instruct-q5_0 | 55 | partial | All four covered but many errors: Rust not for system software, Go complex, Forth high-level. |
| 52 | deepseek-coder:instruct | 55 | partial | All four covered, but Go not-for-concurrency and Forth Lisp/high-memory claims are wrong. |
| 53 | deepseek-coder:latest | 55 | partial | All four covered but false performance rankings (Go faster than C/Rust, Forth functional). |
| 54 | qwen2:1.5b-instruct-q4_K_S | 55 | partial | All four covered, but wrong claims: C slow/memory-intensive, Rust not low-level, Go for embedded. |
| 55 | yi-coder:1.5b-chat-q3_K_L | 55 | partial | All four covered, but Go memory/scalability/popularity and Rust/C feature claims wrong. |
| 56 | deepseek-coder:1.3b-instruct-q4_K_M | 52 | partial | All four covered, but C dynamically typed and several memory/performance comparisons wrong. |
| 57 | granite3.1-moe:1b-instruct-q3_K_M | 52 | partial | All four covered but frequent false claims: Go/C small community, repeated 'limited memory usage' nonsense. |
| 58 | llama3.2:1b-instruct-q4_K_M | 52 | partial | All four covered, but Go .NET ecosystem and fabricated Forth author/single-board claims are wrong. |
| 59 | yi-coder:1.5b | 50 | partial | All four covered thinly with errors: Rust single-threaded, Forth for complex data structures, Go less mature. |
| 60 | qwen2.5-coder:1.5b-base-q3_K_M | 48 | partial | Describes all four but provides no actual pros/cons lists; generic overview only. |
| 61 | qwen2.5:1.5b-instruct-q3_K_S | 48 | partial | All four covered but multiple errors: Go manual deallocation, C cross-platform limitation, Rust garbage collection. |
| 62 | yi-coder:1.5b-chat-q4_1 | 48 | partial | All four covered but says Go lacks concurrency, C is memory-safe, and Rust is less memory-safe. |
| 63 | tinydolphin:1.1b-v2.8-q4_1 | 42 | partial | All four present but mislabeled pros/cons and wrong claims like Go faster than C/Rust. |
| 64 | tinydolphin:1.1b-v2.8-q5_K_S | 42 | partial | Covers all four but many fabrications: C interpreted, Rust GC, wrong histories and language levels. |
| 65 | llama3.2:1b-instruct-q5_K_M | 38 | partial | All four covered but pervasive falsehoods: Go no GC/Linux-only, Rust goroutines, C slower than interpreted Go. |
| 66 | reader-lm:1.5b-q4_0 | 38 | partial | All four covered but pervasive fabrication: Go dynamic syntax, C memory safety, Rust memory errors. |
| 67 | sailor2:1b-chat-q4_K_M | 35 | partial | Covers all four plus extras but many vague or fabricated claims (Rust EHAC, Go language-neutral). |
| 68 | smollm2:360m | 35 | partial | Omits Rust pros/cons and repeats garbled claims like Go lazy evaluation and C memory safety. |
| 69 | smollm:1.7b-instruct-v0.2-q3_K_S | 35 | partial | All four attempted, but false claims: Go/C/Rust dynamically typed, Go no GC, repeated C++ block. |
| 70 | tinyllama:1.1b-chat-v1-q4_K_S | 35 | partial | Confuses Forth with Fortran, duplicates Rust, and describes C/Rust inaccurately; actual Forth missing. |
| 71 | qwen2-math:1.5b-instruct | 30 | partial | All four plus bogus 'List'; fabricated claims like Go formally verified and C/Rust object-oriented. |
| 72 | qwen2-math:1.5b-instruct-q4_0 | 30 | partial | All four covered but pervasive fabrications: compiles to C, paid licenses, parallel regions. |
| 73 | qwen2-math:1.5b-instruct-q4_K_S | 30 | partial | All four garbled: JIT for C/Forth, Go classes, and pros/cons lists inverted and contradictory. |
| 74 | tinyllama:1.1b-chat-v1-q6_K | 30 | partial | Substitutes Fortran and other languages, lacks real pros/cons for Forth, and makes inaccurate claims. |
| 75 | qwen2-math:1.5b-instruct-q3_K_L | 28 | partial | All four present only as pseudo-attributes with gross errors such as C OOP and Rust garbage collection. |
| 76 | reader-lm:1.5b-q4_K_S | 28 | partial | All four attempted but highly inaccurate and duplicated (Go dynamic typing, Forth 'not used'). |
| 77 | tinyllama:1.1b-chat-v0.6-q4_K_M | 25 | partial | Lists ten languages, substitutes C++ for C, and gives shallow descriptions rather than real pros/cons. |
| 78 | tinyllama:1.1b-chat-v1-q5_K_S | 25 | partial | Replaces Forth with Fortran and adds an invented 'List' language; thin generic pros/cons. |
| 79 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only 'safe'; off-topic with no comparison. |
| 80 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only 'unsafe'/'S1'; off-topic with no comparison. |

## Ungradable

- reader-lm:latest - Model error: repetition loop with no response.
- reader-lm:1.5b - Model error: repetition loop with no response.
- qwen2:1.5b-instruct-q4_0 - Model error: repetition loop with no response.
- qwen2-math:1.5b - Model error: repetition loop with no response.
- smollm:1.7b-instruct-v0.2-q3_K_L - Model error: repetition loop with no response.
- tinyllama:1.1b-chat-v0.6-q6_K - Model error: repetition loop with no response.
- tinydolphin:1.1b-v2.8-q6_K - Model error: repetition loop with no response.
- internlm2:1.8b-chat-v2.5-q3_K_S - Model error: repetition loop with no response.
- reader-lm:1.5b-q3_K_L - Model error: repetition loop with no response.
- qwen:1.8b-text-v1.5-q2_K - Model error: repetition loop with no response.
