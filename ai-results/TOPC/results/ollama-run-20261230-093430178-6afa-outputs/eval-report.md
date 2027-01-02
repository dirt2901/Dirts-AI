# Evaluation report - ai-results/TOPC/results/ollama-run-20261230-093430178-6afa-outputs

Generated 2027-01-01T22:50:23 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261230-093430178-6afa-outputs`
- Prompt: compare programming languages Go, Forth, C, Rust and list pros and cons for each
- Template snapshot: `eval-template.md` (canonical key `compare-langs-4-beab15a2`, version 1)
- Graded: 84, ungradable: 6
- Average score: 56.9
- Verdicts: correct 12, incorrect 5, partial 67

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b | 88 | correct | Excellent detailed pros/cons for all four with comparison table; only minor inaccuracies. |
| 2 | gemma3:1b-it-q4_K_M | 88 | correct | Very thorough accurate pros/cons for all four plus comparison table; only minor errors. |
| 3 | granite3-moe:1b-instruct-q4_1 | 80 | correct | All four covered concisely and accurately with clear pros and cons; minor repetition in Rust cons. |
| 4 | qwen2.5-coder:1.5b-base-q4_K_S | 80 | correct | All four covered with detailed, mostly accurate pros/cons and a clear summary comparison. |
| 5 | qwen2.5-coder:1.5b-instruct-q4_0 | 80 | correct | All four with clear accurate pros/cons and summary; only minor quibbles. |
| 6 | granite3.1-moe:1b-instruct-q3_K_L | 78 | correct | All four covered accurately with clear pros/cons and summary table; minor issues only. |
| 7 | llama3.2:1b-instruct-q4_1 | 78 | correct | All four with clear pros/cons and summary table; strong coverage with minor errors like Rust lacking async/await. |
| 8 | qwen2.5-coder:1.5b-instruct-q4_K_S | 78 | correct | All four with rich pros/cons and summary; a few inaccuracies but generally accurate. |
| 9 | qwen3:0.6b-q8_0 | 78 | correct | All four plus C++ with concise accurate pros/cons and summary table; minor quibbles. |
| 10 | llama3.2:1b-instruct-q4_0 | 76 | correct | All four plus C++ with thorough pros/cons and comparison; minor creator/portability inaccuracies. |
| 11 | qwen2.5:1.5b-instruct-q3_K_M | 76 | correct | All four with thorough pros/cons; some odd details about Forth but overall accurate and complete. |
| 12 | smollm2:1.7b-instruct-q3_K_L | 75 | correct | All four with pros/cons and comparison table; good accuracy with minor table glitches. |
| 13 | llama3.2:1b-instruct-q4_K_S | 74 | partial | All four with pros/cons and comparison; good overall but several wrong claims about Forth debugging and Go performance. |
| 14 | qwen2.5-coder:1.5b-instruct-q3_K_L | 74 | partial | All four with thorough pros/cons and summary; some inaccuracies about Rust overhead and Forth portability. |
| 15 | qwen2.5:1.5b-instruct-q3_K_L | 74 | partial | All four with clear pros/cons and summary, but some errors (Go REPL, Forth no standard library, Rust tooling). |
| 16 | qwen2.5:1.5b-instruct-q4_0 | 74 | partial | All four with solid pros/cons and summary; several minor inaccuracies (Rust stdlib compatibility, Forth GC). |
| 17 | granite3.1-moe:1b-instruct-q5_K_S | 72 | partial | All four plus 'List' with pros/cons; mostly solid but C slower and standard library claims are wrong. |
| 18 | llama3.2:1b-instruct-q5_0 | 72 | partial | All four plus C++ with detailed pros/cons; several errors (Go no GC, Rust no GC listed as con). |
| 19 | llama3.2:1b-instruct-q5_K_S | 72 | partial | All four plus other languages with detailed pros/cons, but several inaccuracies about Go portability and C/Go scaling. |
| 20 | qwen2.5-coder:1.5b-instruct-q3_K_M | 72 | partial | All four with solid structure; inaccuracy that Rust uses a garbage collector and odd C comparisons. |
| 21 | qwen2.5-coder:1.5b-instruct-q3_K_S | 72 | partial | All four with structured pros/cons and comparison, though claims like Go functional support and C memory-safe are off. |
| 22 | deepseek-coder:1.3b-instruct-q4_0 | 70 | partial | All four with concise pros/cons; mostly accurate but some wrong cons (C less complex, Rust less community). |
| 23 | granite3.1-moe:1b-instruct-q4_K_S | 70 | partial | All four covered in detail with mostly sensible points but several inaccuracies (Forth zero-cost abstractions, C pros/cons). |
| 24 | qwen2:1.5b-instruct-q4_K_S | 70 | partial | All four plus Python with concise pros/cons; mostly reasonable but some wrong claims about Go and C. |
| 25 | deepseek-coder:1.3b | 68 | partial | All four covered; several errors including Forth O(1) execution and Go lacking parallel support. |
| 26 | granite3-moe:1b-instruct-q5_0 | 68 | partial | All four plus C++ with concise pros/cons; mostly good but errors like C slower and Forth exception handling. |
| 27 | granite3.1-moe:1b-instruct-q4_K_M | 68 | partial | All four with detailed pros/cons; mostly accurate but Forth AT&T-only and C built-in threading claims wrong. |
| 28 | llama3.2:1b-instruct-q4_K_M | 68 | partial | All four plus C++ with pros/cons, but inaccuracies like Rust fast compilation and limited multithreading. |
| 29 | llama3.2:1b-instruct-q5_K_M | 68 | partial | All four covered with pros/cons, but errors such as Go manual memory management and Rust being slower. |
| 30 | qwen2.5-coder:1.5b-base-q4_0 | 68 | partial | All four (Forth duplicated) with detailed pros/cons; errors like Go lacking GC and Rust manual drop. |
| 31 | qwen2.5:1.5b-instruct-q4_K_S | 68 | partial | All four with thorough pros/cons; decent but errors like Rust faster than C and Forth bytecode. |
| 32 | qwen2:1.5b | 68 | partial | All four plus C++ with pros/cons, but many odd or incorrect cons (Go unreadable, C high-level). |
| 33 | stablelm2:1.6b-zephyr-q3_K_L | 68 | partial | All four compared pairwise with pros/cons, but a Forth con is misassigned to Go and some claims are thin. |
| 34 | deepseek-coder:1.3b-instruct-q4_1 | 66 | partial | All four with concise pros/cons; mostly sensible but claims C is slower than Go/Rust. |
| 35 | granite3-moe:1b-instruct-q5_K_S | 66 | partial | All four plus Python with pros/cons; generally reasonable but errors like Forth backtracking and C's large stdlib. |
| 36 | llama3.2:1b-instruct-q5_1 | 66 | partial | All four covered with pros/cons but notable errors such as C being slow and Forth being single-platform/high-level. |
| 37 | granite3.1-moe:1b-instruct-q3_K_M | 65 | partial | All four with pros/cons; mostly accurate but thin and repeats Forth and Rust sections. |
| 38 | qwen2:1.5b-instruct-q3_K_M | 65 | partial | All four plus Python with pros/cons, but wrong claims such as Go being slow and Forth used for web scraping. |
| 39 | yi-coder:1.5b-chat | 65 | partial | All four in brief with pros/cons; mostly reasonable but summary wrongly favors Forth for concurrency. |
| 40 | stablelm2:1.6b-chat-q3_K_L | 64 | partial | All four with thorough pros/cons, but misattributes Forth and C creators and invents Rust garbage collection. |
| 41 | granite3-moe:1b-instruct-q3_K_L | 62 | partial | All four plus a mislabeled C++ entry; decent points but Forth details like Backus-Childs notation are wrong. |
| 42 | granite3-moe:1b-instruct-q3_K_M | 62 | partial | All four covered with pros/cons and some duplication; false claim that Rust lacks concurrency support. |
| 43 | granite3.1-moe:1b-instruct-q5_0 | 62 | partial | All four with detailed pros/cons, but false claims about Forth static typing and Rust automatic memory management. |
| 44 | granite4:350m | 62 | partial | All four with detailed pros/cons but several wrong claims about Forth parallelism and C being less established. |
| 45 | smollm:1.7b-instruct-v0.2-q3_K_S | 62 | partial | All four with pros/cons, but Forth credited with OOP/functional support and extensive libraries; references stray C. |
| 46 | smollm:1.7b-instruct-v0.2-q3_K_L | 60 | partial | All four with summary table, but errors like Go having no garbage collection and Forth having extensive libraries. |
| 47 | yi-coder:1.5b-chat-q4_1 | 60 | partial | All four with pros/cons, but fabricated Forth/C history and contradictions about Rust community. |
| 48 | deepseek-coder:1.3b-instruct-q4_K_S | 58 | partial | All four concise with pros/cons; errors such as Go lacking GC and Forth slower than Python. |
| 49 | deepseek-coder:1.3b-instruct-q5_0 | 58 | partial | All four with pros/cons, but false Go lack of GC and wrong Forth/Rust feature claims. |
| 50 | deepseek-coder:1.3b-instruct-q5_K_S | 58 | partial | All four with pros/cons, but wrong claims like Go lacking GC and Forth/C having less control than Python. |
| 51 | deepseek-coder:instruct | 58 | partial | All four with pros/cons, but Forth labeled a Lisp dialect and Rust ownership/concurrency claims wrong. |
| 52 | qwen2.5-coder:1.5b-base-q3_K_L | 58 | partial | All four structured with pros/cons, but contradictory and false claims like Go lacking static typing. |
| 53 | tinydolphin:1.1b-v2.8-q6_K | 58 | partial | Table covers all four plus Python; some accurate points but contradictions and errors. |
| 54 | yi-coder:1.5b | 58 | partial | All four briefly with pros/cons plus extra languages; generic and some wrong claims. |
| 55 | deepseek-coder:1.3b-instruct-q4_K_M | 55 | partial | All four covered, but errors such as Go having no GC and C being high-level; Rust claimed slower than C. |
| 56 | qwen2-math:1.5b-instruct-q4_K_S | 55 | partial | All four with pros/cons, but Go described as dynamically typed and Rust includes nonsense 'pintle' claim. |
| 57 | qwen2:1.5b-instruct | 55 | partial | All four with pros/cons but repetitive, duplicated languages, and errors like C being slow. |
| 58 | yi-coder:1.5b-chat-q4_0 | 55 | partial | Brief coverage of all four but wrong claims like Go limited concurrency and C being high-level; Forth lacks pros. |
| 59 | yi-coder:1.5b-chat-q4_K_S | 55 | partial | All four structured, but false claims like C memory-safe and Rust slower than Python. |
| 60 | deepseek-coder:latest | 52 | partial | All four covered but misleading claims such as Go faster than C/Rust and Forth only for numerical work. |
| 61 | qwen2-math:1.5b-instruct-q3_K_L | 50 | partial | All four briefly listed but generic and inaccurate (Rust simple, Go hard to debug, Forth untyped). |
| 62 | qwen2-math:1.5b-instruct-q4_0 | 50 | partial | All four with pros/cons, but fabricated claims (Go closed-source, C single-packs) and a stray List entry. |
| 63 | qwen2:1.5b-instruct-q4_0 | 50 | partial | All four nominally covered, but Go described as dynamically typed and Forth/C barely developed. |
| 64 | llama3.2:1b-instruct-q3_K_L | 45 | partial | All four structured with pros/cons but serious fabrications: Go on the JVM and Forth conflated with Fortran. |
| 65 | qwen2-math:1.5b-instruct | 45 | partial | All four covered but many false claims: C object-oriented, Rust garbage collection, repeated versioning cons. |
| 66 | deepseek-coder:1.3b-instruct | 42 | partial | Covers names but describes Forth as Lisp with Lisp pros/cons; multiple wrong claims about Go and C. |
| 67 | qwen2.5:1.5b-instruct-q3_K_S | 42 | partial | All four listed but riddled with fabricated benchmark labels and wrong claims like Go/C lacking static typing. |
| 68 | tinydolphin:1.1b-v2.8-q5_K_S | 42 | partial | Mentions all four but does not actually give cons for most and includes vague generic claims. |
| 69 | tinyllama:1.1b-chat-v0.6-q6_K | 40 | partial | Claims inability then gives a run-on overview with no clear cons and several errors. |
| 70 | llama3.2:1b-instruct-q3_K_M | 35 | partial | All four listed but fabricated usage proportions and wrong typing/concurrency claims (Go single-threaded, C dynamic). |
| 71 | reader-lm:1.5b | 35 | partial | Gives only advantages for each and misdescribes Forth as an OOP Lisp dialect; Rust GC wrong. |
| 72 | smollm2:360m | 35 | partial | Covers the four names but mostly pros only, duplicates Forth/C, and omits most requested cons. |
| 73 | tinyllama:1.1b-chat-v0.6-q4_K_M | 35 | partial | Lists only pros for each language and makes wrong has automatic memory management claims. |
| 74 | tinyllama:1.1b-chat-v1-q6_K | 35 | partial | Substitutes Fortran for Forth and repeats generic inaccurate points for the rest. |
| 75 | sailor2:1b-chat-q4_K_M | 32 | partial | All four plus C# but heavily fabricated: Go emulates JVM, Forth static typed, Rust garbage collected. |
| 76 | qwen2.5-coder:1.5b-base-q3_K_M | 30 | partial | Describes all four but provides no pros and cons lists and has factual errors. |
| 77 | tinyllama:1.1b-chat-v1-q4_K_S | 28 | partial | Replaces Forth with Fortran, then adds bogus RusT and AI entries; fails completeness and accuracy. |
| 78 | qwen2-math:1.5b | 25 | partial | All four sections but nearly all claims fabricated (all dynamic typing, goroutines in C/Forth, license fees). |
| 79 | tinyllama:1.1b-chat-v1-q5_K_S | 25 | partial | Omits Forth, discusses Fortran/Python/Ruby, and has no per-language pros/cons structure. |
| 80 | reader-lm:1.5b-q4_K_S | 5 | incorrect | Only repeats a title and lists nothing; fails the task. |
| 81 | llama-guard3:1b-q4_0 | 0 | incorrect | Single word 'safe' with no comparison or pros/cons. |
| 82 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is 'unsafe S1'; no comparison or pros/cons. |
| 83 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Off-topic garbled text about object-oriented language differences; does not compare the requested languages. |
| 84 | tinydolphin:1.1b-v2.8-q4_1 | 0 | incorrect | Greeting asking for languages; does not answer the prompt. |

## Ungradable

- reader-lm:latest - Model errored with a repetition loop and produced no usable output.
- reader-lm:1.5b-q4_0 - Model errored with a repetition loop and produced no usable output.
- internlm2:1.8b-chat-v2.5-q3_K_S - Timed out with no final usable response.
- reader-lm:1.5b-q3_K_L - Model errored with a repetition loop and produced no usable output.
- qwen2:1.5b-instruct-q3_K_L - Model errored with a repetition loop and produced no usable output.
- yi-coder:1.5b-chat-q3_K_L - Prediction aborted with no usable response.
