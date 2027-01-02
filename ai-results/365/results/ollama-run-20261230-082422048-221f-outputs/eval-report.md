# Evaluation report - ai-results/365/results/ollama-run-20261230-082422048-221f-outputs

Generated 2027-01-01T10:11:03 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261230-082422048-221f-outputs`
- Prompt: compare programming languages Go, Forth, C, Rust and list pros and cons for each
- Graded: 89, ungradable: 1
- Average score: 55.2
- Verdicts: correct 6, incorrect 5, partial 78

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b-it-q4_K_M | 88 | correct | Comprehensive accurate comparison of all four with minor extra Python and labelling issues |
| 2 | granite3.1-moe:1b-instruct-q3_K_L | 86 | correct | Accurate concise pros and cons for all four with minor extra C++ mention |
| 3 | qwen2.5:1.5b-instruct-q4_K_S | 86 | correct | Accurate well-structured pros and cons for all four with minor debatable points |
| 4 | granite3.1-moe:1b-instruct-q5_0 | 85 | correct | Comprehensive mostly accurate pros and cons with minor questionable details |
| 5 | qwen2.5-coder:1.5b-instruct-q4_K_S | 85 | correct | Solid accurate pros and cons for all four with a mislabeled Forth GC item |
| 6 | yi-coder:1.5b-chat | 85 | correct | Accurate pros and cons for all four languages with minor debatable claims |
| 7 | gemma3:1b | 80 | partial | Comprehensive and mostly accurate but fabricates Forth creator and some details |
| 8 | qwen2.5:1.5b-instruct-q4_0 | 80 | partial | Good coverage with minor inaccuracies about C security and Rust safety-critical use |
| 9 | llama3.2:1b-instruct-q3_K_L | 78 | partial | Detailed but false ecosystem/web claims for Go and Rust |
| 10 | llama3.2:1b-instruct-q5_0 | 78 | partial | Mostly accurate but false Go limits on concurrency/networking and Rust easy/steep contradiction |
| 11 | qwen2.5:1.5b-instruct-q3_K_M | 78 | partial | Broadly accurate but has false ecosystem claims and drifts into C++ |
| 12 | granite3.1-moe:1b-instruct-q3_K_M | 75 | partial | Mostly sound but wrongly concludes C offers memory safety and has minor errors |
| 13 | llama3.2:1b-instruct-q5_K_S | 75 | partial | Detailed but self-contradictory on Forth speed and standard libraries |
| 14 | qwen2.5:1.5b-instruct-q3_K_S | 75 | partial | Detailed coverage but conflates C with C++ and has some inaccurate claims |
| 15 | llama3.2:1b-instruct-q4_1 | 74 | partial | Generally accurate but wrongly limits Go concurrency and misstates Rust memory handling |
| 16 | llama3.2:1b-instruct-q4_K_M | 72 | partial | Solid structure but falsely says Go lacks static typing and Rust is not general-purpose |
| 17 | llama3.2:1b-instruct-q5_K_M | 72 | partial | Solid format but wrong Forth creator and contradictory concurrency/performance comparison |
| 18 | llama3.2:1b-instruct-q4_0 | 70 | partial | Comprehensive but falsely lists garbage collection for C and Rust |
| 19 | smollm2:360m | 70 | partial | Mostly good but falsely says Go has no garbage collection and adds C++ |
| 20 | smollm:1.7b-instruct-v0.2-q3_K_L | 70 | partial | Mostly good but falsely says Go has no garbage collection and adds C++ |
| 21 | deepseek-coder:1.3b-instruct-q5_0 | 68 | partial | Mostly sensible but falsely says C not portable/fast and Rust less known than Forth |
| 22 | deepseek-coder:latest | 68 | partial | Covers all four but falsely says Rust has a garbage collector and C is inflexible |
| 23 | granite3-moe:1b-instruct-q4_1 | 68 | partial | Mostly reasonable but has false claims about Go stdlib and C static typing overhead |
| 24 | granite3-moe:1b-instruct-q5_0 | 68 | partial | Mostly reasonable but false Go backing by IBM and C slow claims |
| 25 | granite3.1-moe:1b-instruct-q5_K_S | 68 | partial | Covers all four but misstates Forth as high-level compiled and built-in concurrency |
| 26 | llama3.2:1b-instruct-q3_K_M | 68 | partial | Solid mostly but false Go concurrency limitation and overstated Forth libraries |
| 27 | qwen2.5-coder:1.5b-instruct-q3_K_M | 68 | partial | Mostly good but inaccurate Forth channels/low performance and repetitive Rust cons |
| 28 | qwen3:0.6b-q8_0 | 68 | partial | Decent but falsely says Rust lacks built-in concurrency and contradicts Go item |
| 29 | deepseek-coder:1.3b-instruct-q4_K_M | 65 | partial | False C performance/ease claims and questionable Rust maturity |
| 30 | llama3.2:1b-instruct-q4_K_S | 65 | partial | Good pros/cons but false metadata such as Go on JVM and Forth from ALGOL |
| 31 | qwen2-math:1.5b-instruct-q4_0 | 65 | partial | False C safety/stdlib claims and odd Rust description |
| 32 | granite3-moe:1b-instruct-q5_K_S | 62 | partial | Decent coverage but false C garbage-collection claim and extra Python |
| 33 | granite3.1-moe:1b-instruct-q4_K_M | 62 | partial | Mostly good but wrongly claims Go lacks built-in concurrency |
| 34 | qwen2.5-coder:1.5b-instruct-q4_0 | 62 | partial | Mostly good but wrongly attributes goroutines and garbage collection to Rust |
| 35 | reader-lm:1.5b-q4_K_S | 62 | partial | Mostly reasonable but falsely calls Go dynamically typed and Forth community large |
| 36 | granite3-moe:1b-instruct-q3_K_L | 60 | partial | False claims include Go small community C unsuitable for embedded and Rust GC |
| 37 | llama3.2:1b-instruct-q5_1 | 60 | partial | Thorough but includes false claims about Go GC Forth syntax and Rust libraries |
| 38 | yi-coder:1.5b-chat-q3_K_L | 60 | partial | Covers all four but invents Forth VM details and falsely calls C non-portable |
| 39 | deepseek-coder:1.3b-instruct | 58 | partial | Many false comparisons such as C fewer libraries and Rust more memory |
| 40 | deepseek-coder:1.3b-instruct-q4_K_S | 58 | partial | Inaccuracies include C slower/less flexible and Forth easy to learn |
| 41 | granite4:350m | 58 | partial | False claims include Go limited concurrency and Forth garbage collection |
| 42 | qwen2:1.5b | 58 | partial | Covers all four but adds Java and misstates Rust as unsuitable low-level with overhead |
| 43 | deepseek-coder:1.3b-instruct-q4_1 | 55 | partial | False performance claims such as C/Rust less efficient than Go and Forth |
| 44 | deepseek-coder:1.3b-instruct-q5_K_S | 55 | partial | False Go claims (no GC and indentation syntax) and Forth large OO library |
| 45 | granite3-moe:1b-instruct-q3_K_M | 55 | partial | False claims include Go hard/limited tooling and C/Rust slow |
| 46 | qwen2.5-coder:1.5b-instruct-q3_K_L | 55 | partial | False claims such as Forth automatic memory and C built-in safety/threading plus Python |
| 47 | qwen2.5-coder:1.5b-instruct-q3_K_S | 55 | partial | Brief overview with inaccuracies such as Rust using garbage collection |
| 48 | qwen2.5:1.5b-instruct-q3_K_L | 55 | partial | False Go claims (no GC and 64-bit only) and fabricated Forth library ecosystem |
| 49 | qwen2:1.5b-instruct | 55 | partial | False claims like Go unsuitable for large web apps and Rust slow plus extra Python |
| 50 | stablelm2:1.6b-chat-q3_K_L | 55 | partial | Repetitive inaccuracies such as JIT for Go/Rust and C slower than compiled languages |
| 51 | stablelm2:1.6b-zephyr-q3_K_L | 55 | partial | Many inaccurate claims such as Go compiling to C and C having built-in threading |
| 52 | yi-coder:1.5b-chat-q4_1 | 55 | partial | False claims include Go hard/limited tooling and C/Rust slow |
| 53 | qwen2:1.5b-instruct-q3_K_M | 50 | partial | Adds Prolog and includes inaccurate claims about Forth and Go maturity |
| 54 | granite3.1-moe:1b-instruct-q4_K_S | 48 | partial | Many errors including Rust manual memory management and C slower than Rust |
| 55 | yi-coder:1.5b-chat-q4_0 | 48 | partial | Duplicates Rust and contains nonsense about Rust and Forth performance |
| 56 | deepseek-coder:1.3b | 45 | partial | Many false claims including Rust GC/no concurrency and C easy/large stdlib |
| 57 | deepseek-coder:instruct | 45 | partial | Vague repetitive lists with false claims that C and Rust are slow |
| 58 | qwen2.5-coder:1.5b-base-q4_0 | 45 | partial | Prose overview instead of pros/cons with invented details and incompleteness |
| 59 | qwen2:1.5b-instruct-q3_K_L | 45 | partial | Many false claims such as Go no GC and Forth no recursion |
| 60 | reader-lm:latest | 45 | partial | Mischaracterizes Forth as Lisp-like and calls C uncompiled |
| 61 | smollm:1.7b-instruct-v0.2-q3_K_S | 45 | partial | Multiple false claims including Go dynamic/slow and C/Rust slow |
| 62 | tinydolphin:1.1b-v2.8-q6_K | 45 | partial | Descriptive overview without pros/cons lists and misdescribes Forth |
| 63 | deepseek-coder:1.3b-instruct-q4_0 | 42 | partial | Many false claims including Go no GC/concurrency and C slower than interpreted languages |
| 64 | qwen2-math:1.5b | 42 | partial | Covers all four plus bogus List with fabricated Forth/Rust JIT claims |
| 65 | qwen2-math:1.5b-instruct-q4_K_S | 42 | partial | Repetitive template with false JIT claims for Go/C/Rust and misclassifications |
| 66 | qwen2.5-coder:1.5b-base-q4_K_S | 42 | partial | Self-contradictory and false claims about Go lacking concurrency and GC |
| 67 | tinydolphin:1.1b-v2.8-q4_1 | 42 | partial | Feature lists rather than pros/cons with major mischaracterizations and extra Python |
| 68 | tinyllama:1.1b-chat-v0.6-q4_K_M | 42 | partial | Disorganized duplicated output with false Rust high-performance and Go scalability claims |
| 69 | yi-coder:1.5b | 42 | partial | Shallow table with significant errors such as C being high-level and low-performance |
| 70 | internlm2:1.8b-chat-v2.5-q3_K_S | 40 | partial | Incomplete missing several cons and contains inaccurate generic statements |
| 71 | qwen2-math:1.5b-instruct | 40 | partial | Riddled with falsehoods that Go/C/Rust are interpreted and adds bogus List |
| 72 | qwen2-math:1.5b-instruct-q3_K_L | 40 | partial | Includes bogus List with false licensing and performance claims |
| 73 | qwen2.5-coder:1.5b-base-q3_K_L | 40 | partial | Massively repetitive degenerate output with low reliability |
| 74 | qwen2.5-coder:1.5b-base-q3_K_M | 40 | partial | Rambling with pervasive falsehoods about GC in C/Forth/Rust and wrong creators |
| 75 | qwen2:1.5b-instruct-q4_0 | 40 | partial | Pervasive inaccuracies such as Rust and C++ garbage collection and C being slow |
| 76 | qwen2:1.5b-instruct-q4_K_S | 40 | partial | Repetitive and vague with wrong claims that Go/Rust lack parallel support |
| 77 | reader-lm:1.5b | 40 | partial | Repeated pros-only lists with no cons and largely unusable content |
| 78 | reader-lm:1.5b-q3_K_L | 40 | partial | Malformed repetitive table with sparse and inaccurate pros and cons |
| 79 | reader-lm:1.5b-q4_0 | 40 | partial | Lists all four but many wrong cons such as Rust not low-level and C/Rust inefficient |
| 80 | tinydolphin:1.1b-v2.8-q5_K_S | 40 | partial | Major errors such as Go interpreted and Rust dynamically typed with GC |
| 81 | tinyllama:1.1b-chat-v1-q4_K_S | 40 | partial | Substitutes Fortran for Forth and gives generic unstructured false claims |
| 82 | tinyllama:1.1b-chat-v1-q5_K_S | 40 | partial | Repetitive generic template with many false ecosystem and typing claims |
| 83 | tinyllama:1.1b-chat-v1-q6_K | 40 | partial | Template output with invented List and misclassifies C and Rust |
| 84 | yi-coder:1.5b-chat-q4_K_S | 40 | partial | Severe false claims such as Go lacking GC/concurrency and Rust lacking concurrency |
| 85 | sailor2:1b-chat-q4_K_M | 25 | incorrect | Conflates C with C# and Rust with C++/C# and adds unrelated C# |
| 86 | qwen:1.8b-text-v1.5-q2_K | 10 | incorrect | Introductory sentence only with no pros or cons provided |
| 87 | llama-guard3:1b-q4_0 | 5 | incorrect | Single unrelated word with no comparison |
| 88 | llama-guard3:1b-q4_K_S | 5 | incorrect | Unrelated gibberish output with no comparison |
| 89 | smollm2:1.7b-instruct-q3_K_L | 5 | incorrect | Refuses to compare and provides no pros or cons |

## Ungradable

- tinyllama:1.1b-chat-v0.6-q6_K - Model errored with repetition-loop guardrail and produced no response
