# Evaluation report - ai-results/5600/results/ollama-run-20261230-143001921-d326-outputs

Generated 2027-01-01T10:58:09 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261230-143001921-d326-outputs`
- Prompt: compare programming languages Go, Forth, C, Rust and list pros and cons for each
- Graded: 153, ungradable: 8
- Average score: 50.7
- Verdicts: correct 1, incorrect 25, partial 127

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3-moe:1b-instruct-q4_1 | 85 | correct | Concise, accurate pros and cons for all four languages. |
| 2 | gemma3:1b-it-q8_0 | 84 | partial | Strong detailed comparison of all four; minor errors (Go built with Maven/Gradle, duplicate Go refresher). |
| 3 | gemma3:1b | 83 | partial | Detailed, mostly accurate all four; wrong Forth creator and C described as OOP. |
| 4 | gemma3:1b-it-q4_K_M | 82 | partial | Detailed comparison of all four; mostly strong, but falsely says Go's generics were removed and has minor Forth errors. |
| 5 | gemma3:1b-it-qat | 82 | partial | Detailed all four; wrong claims on Go generics and Forth production use, otherwise strong. |
| 6 | granite3.1-moe:1b-instruct-q5_K_S | 80 | partial | Covers four; strong all-round, but Rust 'memory never deallocated' and Forth slow claim wrong. |
| 7 | qwen2.5-coder:1.5b-instruct-q3_K_L | 80 | partial | Covers four clearly and accurately; summary wrongly credits C with memory safety. |
| 8 | qwen2.5:1.5b-instruct | 80 | partial | Covers four; good overall, but implies Go is not compiled and overstates C manual-memory speed edge. |
| 9 | smollm2:1.7b-instruct-q4_K_M | 80 | partial | Covers four; mostly accurate, but C no-safety claim and conclusion mismatch are slips. |
| 10 | llama3.2:1b-instruct-q4_0 | 78 | partial | Covers four plus Java; largely accurate, though 'Go not for large-scale enterprise' is wrong. |
| 11 | llama3.2:1b-instruct-q4_1 | 78 | partial | Covers four plus extras; strong, but Forth non-portable and Rust 'no standard library' wrong. |
| 12 | qwen2.5-coder:1.5b-instruct-q4_K_S | 78 | partial | Covers four; mostly solid, but says Rust/Forth incur GC memory overhead and C slow for I/O. |
| 13 | qwen2.5:1.5b-instruct-q3_K_L | 78 | partial | Covers four; mostly good, but Forth interpreted/performance claims and minor slips. |
| 14 | qwen2.5:1.5b-instruct-q4_1 | 78 | partial | Covers four; good, but says Rust has garbage collection and can be slower than Go/C. |
| 15 | qwen3:0.6b-q8_0 | 78 | partial | Covers four plus C++; mostly accurate, but C 'limited features vs compiled languages' and Forth scripting claims flawed. |
| 16 | granite3.1-moe:1b-instruct-q4_K_M | 76 | partial | Covers four; mostly good, but minor C standards and Rust Unix-dependence claims wrong. |
| 17 | granite3.1-moe:1b-instruct-q5_1 | 76 | partial | Covers four; mostly good; Forth OOP, C slower than high-level, Rust GC-slow claims wrong. |
| 18 | llama3.2:1b-instruct-q5_K_M | 75 | partial | Covers four with mostly sound content, but Go's concurrency con is wrong and the comparison table duplicates C. |
| 19 | granite3.1-moe:1b-instruct-q5_K_M | 74 | partial | Covers four; Forth Raspberry-Pi/no-general-purpose, C slower, Rust less portable claims wrong. |
| 20 | qwen2.5:1.5b | 74 | partial | Covers all four with mostly solid pros/cons; wrongly says Rust and Forth are slower than compiled languages. |
| 21 | deepseek-coder:1.3b-instruct-q5_1 | 72 | partial | Covers four; Go more verbose than C/Rust and Forth high-level/interoperable claims wrong. |
| 22 | granite3.1-moe:1b-instruct-q4_K_S | 72 | partial | Covers four; Go lacks type inference, C efficiency can be low, otherwise solid. |
| 23 | granite3.1-moe:1b-instruct-q5_0 | 72 | partial | Covers four; mostly good, but Forth 'extensive library' and C 'slow execution' are wrong. |
| 24 | qwen2.5:1.5b-instruct-q4_K_S | 72 | partial | Covers four; mostly decent, but Go/CS static-typing cons and Forth performance/security claims flawed. |
| 25 | smollm2:1.7b-instruct-q4_0 | 72 | partial | Covers four, mostly solid; adds fabricated 'Rust Reimagined 2019.0' section. |
| 26 | smollm:1.7b-instruct-v0.2-q4_K_S | 72 | partial | Covers four; Go no multithreading, C no type safety/modern features, Rust error-prone claims wrong. |
| 27 | stablelm2:latest | 72 | partial | Covers four; mostly good; Go GVM/cargo tooling error and a few C claims. |
| 28 | falcon3:1b-instruct-q4_K_M | 70 | partial | Covers four; Forth immutability/high-level abstraction claims wrong, otherwise reasonably sound. |
| 29 | qwen2.5-coder:1.5b-instruct-q3_K_M | 70 | partial | Covers four; Forth designed-for-concurrency/built-in containers and Rust comprehensive-DB stdlib claims wrong. |
| 30 | deepseek-coder:1.3b-instruct-q4_0 | 68 | partial | Covers four plus Ruby; decent, but C 'less efficient than modern languages' is wrong. |
| 31 | granite3-dense:2b-instruct-q2_K | 68 | partial | Covers four; mostly good, but Rust no-community/performance problems wrong; truncated tail. |
| 32 | granite3-moe:1b-instruct-q3_K_L | 68 | partial | Covers four plus extra languages; Go steep-curve/limited-libs and C 'not modern performance' claims are wrong. |
| 33 | llama3.2:1b-instruct-q6_K | 68 | partial | Covers four plus C++; Go Gopher syntax/GC con, otherwise decent. |
| 34 | qwen2.5-coder:0.5b-base-fp16 | 68 | partial | Covers four; Forth mislabeled Fortran, C/Rust stdlib claims wrong, otherwise okay. |
| 35 | qwen2.5-coder:1.5b-base-q4_K_M | 68 | partial | Covers four; Go popularity/functional claims, Forth static typing, C slower than Go/Rust, and Rust comparison errors. |
| 36 | qwen2.5:1.5b-instruct-q4_0 | 68 | partial | Covers four; Forth GC, Rust zero-stack-overflow and self-comparison errors. |
| 37 | stablelm2:chat | 68 | partial | Covers four; Forth compiled/interpreted contradiction, C OOP claim, performance oddities. |
| 38 | qwen2.5-coder:1.5b-instruct-q4_1 | 65 | partial | Covers all four; structure is good but Rust GC, Forth high-level libraries, and some C claims are wrong. |
| 39 | qwen2:1.5b-instruct-q4_0 | 65 | partial | Covers four plus C#; Forth mislabeled FORTRAN with wrong concurrency claims, otherwise mostly sound. |
| 40 | smollm:1.7b | 65 | partial | Covers four; Forth mostly good, C 'not mature' wrong, Rust 'no globals' odd. |
| 41 | smollm:latest | 65 | partial | Covers four; Go/Forth GC claims wrong, C concurrency table errors, inconsistent summary. |
| 42 | stablelm2:1.6b-zephyr-q4_K_M | 64 | partial | Covers four; C slower than Forth/Go and less portable, Rust slower-than-Go claims wrong. |
| 43 | deepseek-coder:1.3b | 62 | partial | Covers four; C high-level/slower/less control, Rust slower and nonsensical cons. |
| 44 | granite3-moe:1b-instruct-q5_0 | 62 | partial | Covers four plus Python; wrong claims on Go/C/Rust community and Forth static typing. |
| 45 | granite3-moe:1b-instruct-q5_1 | 62 | partial | Covers four (C twice); Forth typing contradiction, Go generics/dynamic features outdated. |
| 46 | granite3-moe:1b-instruct-q5_K_M | 62 | partial | Covers four plus JavaScript; Forth zero-cost abstraction, C slower than Go/Forth, several errors. |
| 47 | granite3.1-moe:1b-instruct-q3_K_L | 62 | partial | Covers four plus C++; Go ecosystem/versatility confused, C/C++ slow claims wrong. |
| 48 | internlm2:1.8b-chat-v2.5-q3_K_M | 62 | partial | Covers four; Go cons contradictory, Forth concurrency/performance, Rust slower claims wrong. |
| 49 | llama3.2:1b-instruct-q3_K_M | 62 | partial | Covers four; Forth declarative, Rust raw-performance/OOP claims, C overstated stdlib. |
| 50 | llama3.2:1b-instruct-q4_K_M | 62 | partial | Covers four plus C++; Forth typing/security, Rust goroutines/parallelization claims wrong. |
| 51 | llama3.2:1b-instruct-q5_1 | 62 | partial | Covers four; Go no coroutines/limited static typing, wrong Forth creator, C/Rust okay. |
| 52 | qwen2.5-coder:1.5b-instruct | 62 | partial | Covers four; Go not enterprise/less mature, C not portable, Rust self-comparison errors. |
| 53 | qwen2.5:1.5b-instruct-q4_K_M | 62 | partial | Covers four; Go faster than C++ via GC, Forth contradictory, C memory claims wrong. |
| 54 | qwen2:0.5b-instruct-fp16 | 62 | partial | Covers four plus Node.js; Go limited-libs/no-IDE claims and Forth 'complicated' pro; otherwise thin. |
| 55 | qwen2:1.5b | 62 | partial | Covers four plus Haskell; several errors (C slow, Go slower than high-level languages, Rust slow). |
| 56 | smollm:1.7b-instruct-v0.2-q3_K_L | 62 | partial | Covers four; Go no-GC wrong, Forth slow/high-level claims, Rust error-prone odd. |
| 57 | smollm:1.7b-instruct-v0.2-q3_K_S | 62 | partial | Covers all four plus C++; several factual errors (Go no dynamic allocation, Forth/C 'new') and repetition. |
| 58 | stablelm2:1.6b-chat-q4_0 | 62 | partial | Covers four; Forth zero-byte/editor, Rust JIT, and several wild claims. |
| 59 | stablelm2:1.6b-chat-q4_K_M | 62 | partial | Covers four; C/Forth/Rust performance and memory-safety ordering wrong; repeated headings. |
| 60 | deepseek-coder:1.3b-instruct-q4_K_S | 60 | partial | Covers all four; Go declaration/type claims, C 'high-level'/slow claims, and several other inaccuracies. |
| 61 | granite4:350m | 60 | partial | Covers four plus Java; Go no GC, Forth parallel/concurrent, C low-level-control con, several errors. |
| 62 | llama3.2:1b-instruct-q4_K_S | 60 | partial | Covers four; Go stdlib/OOP claims, C no type checking, and Rust 'goroutines'; structure otherwise okay. |
| 63 | qwen2.5-coder:1.5b-base | 60 | partial | Covers four; Go no GC, Forth high-level functional, some Rust/C errors. |
| 64 | qwen2.5-coder:1.5b-base-q4_0 | 60 | partial | Covers four plus C++; Go no-generics outdated, C OOP/generics false, some Forth errors. |
| 65 | qwen2.5-coder:1.5b-instruct-q4_0 | 60 | partial | Covers four plus Java; Forth high-level/slower, Rust GC, Java no GC, and C non-portable claims wrong. |
| 66 | stablelm2:1.6b-chat | 60 | partial | Covers four; Go limited I/O, C OOP, Rust slower/high-level and optional-safety claims wrong. |
| 67 | granite3-moe:1b-instruct-q5_K_S | 58 | partial | Covers four plus Python; wrong Go performance/size claims, C memory-safety benefit, and contradictory Python cons. |
| 68 | qwen2-math:1.5b | 58 | partial | Covers four; Go/Rust called functional, Rust 'zero-C flag' hallucinated; other sections okay. |
| 69 | qwen2.5-coder:1.5b-base-q4_K_S | 58 | partial | Covers four; Go no GC, Rust no macros/functional, C/Forth otherwise okay. |
| 70 | qwen2.5:1.5b-instruct-q3_K_S | 58 | partial | Covers all four; C is wrongly described as slow but very secure, while Go/Forth/Rust are mostly reasonable. |
| 71 | smollm:1.7b-instruct-v0.2-q4_0 | 58 | partial | Covers four; Go no-GC, Forth 'new', C/Rust dynamic-memory claims wrong; conclusion repeats C. |
| 72 | smollm:1.7b-instruct-v0.2-q4_K_M | 58 | partial | Covers four; Go no GC/functional, C/C++/Rust 'not modern' and concurrency errors. |
| 73 | deepseek-coder:1.3b-instruct-q4_K_M | 55 | partial | Covers all four; Go type-inference/verbosity errors, Forth built-ins wrong, and Rust 'verbose/rich stdlib' claims off. |
| 74 | deepseek-coder:1.3b-instruct-q5_K_M | 55 | partial | Covers all four; Go no-GC contradiction, C slower than Go/Rust, Rust compiler overhead, Forth stdlib errors. |
| 75 | granite3-moe:1b-instruct-q3_K_M | 55 | partial | Covers four; Forth static typing/self-modifying claims, C and Rust 'lack static typing' false. |
| 76 | granite3.1-dense:2b-instruct-q2_K | 55 | partial | Covers four (Forth renamed Inth); C compile-time debugging, Rust fast compile/minimal tooling wrong. |
| 77 | llama3.2:1b-instruct-q5_0 | 55 | partial | Covers four; Go no web/concurrent.futures, bizarre Forth binary syntax, several errors. |
| 78 | llama3.2:1b-instruct-q5_K_S | 55 | partial | Covers four; Go no parallelization, contradictory Forth typing, and Rust 'not designed for concurrency' wrong. |
| 79 | qwen2.5:1.5b-instruct-q3_K_M | 55 | partial | Covers four; shallow with wrong claims on Go/Rust feature limits and C syntax. |
| 80 | qwen2:1.5b-instruct-q3_K_M | 55 | partial | Covers four; Go no multithreading/not scalable, Forth exception/data-type claims wrong. |
| 81 | stablelm2:1.6b-chat-q3_K_L | 55 | partial | Covers all four; Forth wrongly described as high-level/interpreted with little low-level control; several errors. |
| 82 | stablelm2:1.6b-zephyr-q4_K_S | 55 | partial | Covers four; Go functional, C/C++ confusion, Rust garbage collection claims wrong. |
| 83 | stablelm2:zephyr | 55 | partial | Covers four; Go no-GC contradiction, Forth/C built-in concurrency/parallelism, Rust GC wrong. |
| 84 | yi-coder:1.5b-chat | 55 | partial | Covers all four after hedging; wrong Go low-level/Python comparison and Rust runtime memory. |
| 85 | yi-coder:1.5b-chat-q4_K_M | 55 | partial | Covers four; Go no GC/no concurrency, Rust no parallelism/high-level features wrong. |
| 86 | yi-coder:1.5b-chat-q5_K_S | 55 | partial | Covers four; Forth inventor/era/LISP wrong, C OOP, Rust Linux-kernel/slow claims. |
| 87 | llama3.2:1b-instruct-q3_K_L | 52 | partial | Covers four; Go interpreted, Forth infix/symbolic, C/Rust 'not optimized' claims wrong. |
| 88 | stablelm2:1.6b | 52 | partial | Covers four; Go limited stdlib/inkpad Forth hallucination, Rust JIT claim. |
| 89 | yi-coder:1.5b | 52 | partial | Covers four briefly; several wrong claims plus nonsensical closing statement about Go/Rust. |
| 90 | yi-coder:1.5b-chat-q4_K_S | 52 | partial | Covers all four but wrongly says Rust/C lack concurrency, calls C high-level, and ends with a confused summary. |
| 91 | deepseek-coder:1.3b-instruct-q4_1 | 50 | partial | Covers all four but has major errors: Go said to have no GC, C lacks data types, Rust contradicts itself on concurrency. |
| 92 | deepseek-coder:1.3b-instruct-q5_0 | 50 | partial | Covers four; Go no web, Forth large stdlib, C slower than high-level wrong; vague cons. |
| 93 | deepseek-coder:1.3b-instruct-q5_K_S | 50 | partial | Covers four; Forth/C slower/verbose/high-level, Rust GC claims wrong. |
| 94 | granite3.1-moe:1b-instruct-q3_K_M | 50 | partial | Covers four; Forth high-level, C assembly-like/easy, Rust not for high performance, and Go user-base errors. |
| 95 | qwen2.5-coder:0.5b-instruct-fp16 | 50 | partial | Covers four; Forth/C/Rust template contradictions, zero-cost compilation, conclusion swaps languages. |
| 96 | qwen2.5-coder:1.5b-base-q3_K_M | 50 | partial | Covers four; Forth Lisp/GC/stdlib claims, Rust GC/-Zunsoundings, and Go compile-time error claims are false. |
| 97 | qwen2.5-coder:1.5b-instruct-q3_K_S | 50 | partial | Covers four; Go manual memory/dynamic typing, C slower than Go/Rust, Rust goroutines/GC-like claims wrong. |
| 98 | stablelm2:1.6b-chat-q4_K_S | 50 | partial | Covers four; Go ownership/JIT/no low-level libs, Forth register allocation, Rust errors. |
| 99 | yi-coder:1.5b-chat-q4_1 | 50 | partial | Covers four; Go VM/no type inference, contradictory Forth, C weaker support vs Python/Ruby. |
| 100 | yi-coder:1.5b-chat-q5_0 | 50 | partial | Covers four; Go no GC/no concurrency (gross errors), Forth/C/Rust claims mixed. |
| 101 | deepseek-coder:latest | 48 | partial | Covers four; C slower than Go/Rust, Rust memory-safety weaker than C/Go, many errors. |
| 102 | internlm2:1.8b-chat-v2.5-q3_K_L | 48 | partial | Covers four plus duplicate Rust; Go no string handling, C/Rust GC and performance claims wrong. |
| 103 | qwen2:1.5b-instruct-q4_K_M | 48 | partial | Covers four plus Python; Forth/C high-level, C performance issues, Go contradictory claims. |
| 104 | reader-lm:1.5b-q4_K_S | 48 | partial | Covers all four but is shallow and self-contradictory on C security/typing and Forth syntax. |
| 105 | stablelm2:1.6b-zephyr-q4_0 | 48 | partial | Covers four; Forth infix/low learning curve, C single-file limits, Rust/Svelte and speed claims wrong. |
| 106 | deepseek-coder:instruct | 45 | partial | Covers all four but mislabels Forth as FORTRAN and makes many wrong claims about efficiency and typing. |
| 107 | reader-lm:1.5b-q4_K_M | 45 | partial | Covers four but mischaracterizes Forth as formal/rich-syntax, C as OOP, and Rust as slow/limited. |
| 108 | qwen2-math:1.5b-instruct | 42 | partial | Covers four plus List; Go good but C/Rust reuse Go template, Forth recursion errors. |
| 109 | qwen2-math:1.5b-instruct-q4_K_M | 42 | partial | Covers four but calls Go functional/dynamically typed, C object-oriented/polymorphic, and has many false claims. |
| 110 | qwen2:1.5b-instruct-q4_K_S | 42 | partial | Covers four plus Python; Forth slow/verbose, C large footprint/hard to optimize, Rust slow runtime wrong. |
| 111 | qwen:1.8b-chat-q3_K_L | 42 | partial | Covers four but has wrong dates/facts and nonsensical pros/cons; repeated Go section. |
| 112 | stablelm2:1.6b-zephyr-q3_K_L | 42 | partial | Covers four; Go lower concurrency than Python, Rust poor concurrency, C no type checking wrong. |
| 113 | deepseek-coder:1.3b-instruct | 40 | partial | Covers four; Go called interpreted, C and Rust said unsuitable for systems programming; many wrong claims. |
| 114 | qwen2:1.5b-instruct-q4_1 | 40 | partial | Covers four plus C++ but claims Go is dynamically typed and that C, Rust, and Forth use garbage collection. |
| 115 | sailor2:1b-chat-q4_K_M | 40 | partial | Covers four plus Python; Forth GC/memory safety, C/C++ confusion, Rust GC/std:: hallucinations. |
| 116 | yi-coder:1.5b-chat-q3_K_L | 40 | partial | Covers four; C OOP/high-level, Rust GC/less safe than Go, and Forth performance claims wrong. |
| 117 | yi-coder:1.5b-chat-q4_0 | 40 | partial | Covers four (Rust twice) with many wrong claims such as Go dynamic typing, Rust GC, and C low-level ordering. |
| 118 | qwen2:1.5b-instruct-q3_K_L | 38 | partial | Covers four but many errors (C slower than Go/Rust, Go no GC, Rust self-comparison). |
| 119 | qwen2-math:1.5b-instruct-q3_K_L | 35 | partial | Covers four plus List; many wrong claims (Forth memory-heavy/slow, C/Rust OOP, invented List). |
| 120 | qwen2-math:1.5b-instruct-q4_0 | 35 | partial | Covers four but many nonsensical claims (Go compiles to C, Forth/C commercial, OOP). |
| 121 | smollm2:1.7b-instruct-q4_K_S | 35 | partial | Lists only pros repeatedly with no cons for any language, and includes 'small community' as a pro. |
| 122 | stablelm2:1.6b-zephyr | 35 | partial | Covers Go/Forth/C only, omits Rust and C cons; several false claims (Go hot-code replace, C concurrency). |
| 123 | sailor2:1b | 32 | partial | Covers four but is full of hallucinations (Forth=BASIC, C=CLS, Go Pandas/Kotlin, Rust GC). |
| 124 | sailor2:1b-chat-q8_0 | 32 | partial | Covers four plus duplicate Rust; heavy hallucinations (Forth 1950s, C=CLS, Rust GC/tooling). |
| 125 | smollm2:360m | 32 | partial | Feature lists rather than clear pros/cons, adds extra languages, and several nonsensical claims. |
| 126 | qwen:1.8b-chat-v1.5-q3_K_S | 28 | partial | Mostly descriptions with no per-language pros/cons; wrong C origins and C 'maps/lists'. |
| 127 | qwen2-math:1.5b-instruct-q4_1 | 25 | incorrect | Covers four but repetitive template with many wrong claims (Go/Rust dynamic, shared cons). |
| 128 | qwen2.5:0.5b-instruct-fp16 | 25 | incorrect | Covers four but grossly wrong (Rust unsafe/dynamic, C slower than Rust, Forth scalable high-level). |
| 129 | qwen:1.8b-chat-q3_K_M | 25 | incorrect | Replaces Forth with Fortran and adds Python; required Forth comparison missing. |
| 130 | qwen:1.8b-chat-q3_K_S | 25 | incorrect | Replaces Forth with Fortran and gives unstructured summaries; required language missing. |
| 131 | reader-lm:1.5b | 25 | partial | Table lists only pros and omits all cons; also contains several wrong claims. |
| 132 | qwen2.5-coder:1.5b-base-q3_K_L | 22 | partial | Lists features only, no pros/cons; wrong Forth creator and duplicated feature list. |
| 133 | tinyllama:1.1b-chat-v1-q4_K_S | 20 | incorrect | Repeated template pros/cons, misspelled language names, and largely wrong descriptions. |
| 134 | qwen2-math:1.5b-instruct-q4_K_S | 18 | incorrect | Same stack-based template pasted onto Go/Forth/C/Rust plus fake 'List' language. |
| 135 | tinyllama:1.1b-chat-v1-q5_K_S | 18 | incorrect | Includes Fortran/Forthea/RusT, wrong dynamic-typing claims, no coherent pros/cons. |
| 136 | qwen2.5-coder:1.5b-base-q4_1 | 15 | incorrect | Copies identical pros/cons to every language, including false C/Forth claims. |
| 137 | tinyllama:1.1b-chat-v1-q6_K | 15 | incorrect | Replaces Forth with Fortran and Rust with Ruby/Java/C++; wrong C OOP claims. |
| 138 | qwen:1.8b-chat-v1.5-q3_K_L | 12 | incorrect | Omits Rust, repeats C++STL gibberish/templates, and gives no real pros/cons. |
| 139 | qwen:1.8b-chat-v1.5-q3_K_M | 10 | incorrect | Only Go with a repetitive loop; no Forth/C/Rust comparison. |
| 140 | reader-lm:latest | 10 | incorrect | Degenerate repeated blocks; fails to give distinct pros/cons for all four languages. |
| 141 | internlm2:1.8b-chat-v2.5-q3_K_S | 8 | incorrect | Massive repetition of the same pros, no proper cons, unusable. |
| 142 | tinydolphin:1.1b-v2.8-q5_K_S | 8 | incorrect | Nonsensical table with contradictory 'cons', duplicate Forth row; no usable comparison. |
| 143 | tinydolphin:1.1b-v2.8-q6_K | 8 | incorrect | Only star ratings, no actual pros or cons, plus false claims about language compatibility. |
| 144 | tinyllama:1.1b-chat-v0.6-q6_K | 8 | incorrect | Starts with a refusal and repeats wrong template-like claims; not a usable comparison. |
| 145 | qwen:1.8b-text-v1.5-q3_K_M | 5 | incorrect | Refuses and provides no comparison. |
| 146 | smollm2:1.7b-instruct-q3_K_L | 5 | incorrect | Refuses to compare programming languages. |
| 147 | tinydolphin:1.1b-v2.8-q4_1 | 5 | incorrect | Generic unattributed table, unrelated TypeScript row, no usable comparison. |
| 148 | llama-guard3:1b-q4_0 | 2 | incorrect | Output is just 'safe'; no comparison or pros/cons. |
| 149 | llama-guard3:1b-q4_1 | 2 | incorrect | Output is just 'safe'; no comparison or pros/cons. |
| 150 | llama-guard3:1b-q4_K_M | 2 | incorrect | Output is 'unsafe S1', unrelated to the task. |
| 151 | llama-guard3:1b-q4_K_S | 2 | incorrect | Output is 'unsafe S1', unrelated to the task. |
| 152 | qwen2.5-coder:1.5b-instruct-q4_K_M | 2 | incorrect | Only offers to help; no comparison given. |
| 153 | reader-lm:0.5b-fp16 | 2 | incorrect | Repeats the prompt only; no answer. |

## Ungradable

- qwen:1.8b-text-v1.5-q3_K_L - No response (guardrail repetition error).
- reader-lm:1.5b-q4_1 - No response (guardrail repetition error).
- qwen:1.8b-text-v1.5-q3_K_S - No response (guardrail repetition error).
- reader-lm:1.5b-q4_0 - No response (guardrail repetition error).
- qwen2:1.5b-instruct - No response (guardrail repetition error).
- reader-lm:1.5b-q3_K_L - No response (guardrail repetition error).
- qwen:1.8b-text-v1.5-q2_K - No response (guardrail repetition error).
- tinyllama:1.1b-chat-v0.6-q4_K_M - No response (guardrail repetition error).
