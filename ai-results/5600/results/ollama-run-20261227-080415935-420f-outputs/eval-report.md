# Evaluation report - ai-results/5600/results/ollama-run-20261227-080415935-420f-outputs

Generated 2027-01-01T10:32:56 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261227-080415935-420f-outputs`
- Prompt: compare programming languages Go, Forth, C, Rust and list pros and cons for each
- Graded: 157, ungradable: 4
- Average score: 55.5
- Verdicts: correct 36, incorrect 22, partial 99

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3-moe:1b-instruct-q4_1 | 88 | correct | Concise and accurate pros/cons for all four languages. |
| 2 | gemma3:1b | 82 | correct | Accurate detailed pros and cons for all four; good structure. |
| 3 | gemma3:1b-it-q4_K_M | 82 | correct | Detailed, well-organized, accurate comparison of all four languages. |
| 4 | gemma3:1b-it-q8_0 | 82 | correct | Detailed, accurate comparison of Go with clear pros/cons for all. |
| 5 | qwen2.5-coder:1.5b-instruct | 82 | correct | Covers all four languages with mostly accurate pros and cons; Go and Forth details solid. |
| 6 | deepseek-coder:1.3b-instruct | 80 | correct | Accurate concise pros/cons for Go and Forth, continuing to others. |
| 7 | deepseek-coder:1.3b-instruct-q5_1 | 80 | correct | Accurate pros/cons for Go, Forth, C, Rust; concise. |
| 8 | gemma3:1b-it-qat | 80 | correct | Accurate, well-structured comparison including Go and Forth. |
| 9 | granite3-moe:1b-instruct-q3_K_L | 80 | correct | Accurate pros/cons for Go, Forth, C, Rust; adds Python harmlessly. |
| 10 | granite3-moe:1b-instruct-q5_K_S | 80 | correct | Accurate comparison of all four with sensible pros and cons. |
| 11 | granite3.1-moe:1b-instruct-q3_K_M | 80 | correct | Accurate detailed comparison of Go and Forth with reasonable cons. |
| 12 | granite3.1-moe:1b-instruct-q4_K_M | 80 | correct | Accurate pros/cons for Go and Forth; solid comparison. |
| 13 | granite3.1-moe:1b-instruct-q4_K_S | 80 | correct | Accurate pros and cons across all four languages. |
| 14 | granite3.1-moe:1b-instruct-q5_1 | 80 | correct | Accurate coverage of all four; good Go and Forth points. |
| 15 | granite3.1-moe:1b-instruct-q5_K_M | 80 | correct | Accurate pros and cons for Go and Forth; well organized. |
| 16 | llama3.2:1b-instruct-q4_1 | 80 | correct | Accurate detailed comparison of Go and Forth; good. |
| 17 | llama3.2:1b-instruct-q4_K_S | 80 | correct | Accurate detailed pros/cons for Go, Forth, C and others. |
| 18 | llama3.2:1b-instruct-q5_K_M | 80 | correct | Accurate pros/cons for Go and Forth; well organized. |
| 19 | llama3.2:1b-instruct-q5_K_S | 80 | correct | Accurate pros/cons for Go and Forth; sensible summary. |
| 20 | qwen2.5-coder:0.5b-instruct-fp16 | 80 | correct | Well-structured comparison of all four with generally accurate pros and cons. |
| 21 | qwen2.5-coder:1.5b-instruct-q3_K_L | 80 | correct | Accurate pros/cons for Go and Forth; good structure. |
| 22 | qwen2.5-coder:1.5b-instruct-q4_0 | 80 | correct | Solid accurate pros and cons for Go, Forth, and others. |
| 23 | qwen2.5-coder:1.5b-instruct-q4_K_S | 80 | correct | Accurate structured pros/cons for Go and subsequent languages. |
| 24 | qwen2.5:1.5b-instruct-q4_0 | 80 | correct | Accurate pros/cons for Go and Forth; clean structure. |
| 25 | qwen2.5:1.5b-instruct-q4_K_M | 80 | correct | Accurate detailed Go pros and cons; consistent with template. |
| 26 | qwen2.5:1.5b-instruct-q4_K_S | 80 | correct | Accurate detailed pros and cons for Go and Forth; sensible. |
| 27 | qwen:1.8b-chat-q3_K_S | 80 | correct | Accurate summary of Go, Forth, C; reasonable coverage. |
| 28 | qwen:1.8b-chat-v1.5-q3_K_M | 80 | correct | Accurate pros/cons for Go with good detail; consistent coverage. |
| 29 | smollm2:1.7b-instruct-q4_0 | 80 | correct | Accurate background and pros/cons for Go and Forth. |
| 30 | smollm2:1.7b-instruct-q4_K_S | 80 | correct | Accurate introduction and pros/cons for Go; consistent coverage. |
| 31 | smollm:latest | 80 | correct | Accurate pros/cons across all four; clear structure. |
| 32 | stablelm2:1.6b-chat | 80 | correct | Accurate pros/cons for Go and Forth; well structured. |
| 33 | stablelm2:1.6b-chat-q3_K_L | 80 | correct | Detailed accurate feature/pros/cons comparison for Go and more. |
| 34 | stablelm2:1.6b-chat-q4_K_S | 80 | correct | Accurate detailed Go and Forth pros/cons; consistent coverage. |
| 35 | stablelm2:1.6b-zephyr | 80 | correct | Accurate pros/cons for Go and Forth with sensible detail. |
| 36 | stablelm2:latest | 80 | correct | Accurate, clear pros and cons for Go and Forth with feature summaries. |
| 37 | llama3.2:1b-instruct-q6_K | 72 | partial | Mostly good but calls Forth a high-level abstraction; otherwise sensible. |
| 38 | deepseek-coder:1.3b-instruct-q5_0 | 68 | partial | Reasonably accurate but some dubious claims about Forth speed/interpretation. |
| 39 | deepseek-coder:1.3b-instruct-q5_K_M | 68 | partial | Mostly good but says Go memory management is manual. |
| 40 | granite3.1-moe:1b-instruct-q3_K_L | 68 | partial | Mostly good but questionable Forth 'zero-cost abstractions' and some vagueness. |
| 41 | qwen2.5:1.5b-instruct | 68 | partial | Good coverage but claims Go is mainly for web development. |
| 42 | qwen2:1.5b | 68 | partial | Reasonable pros/cons but some dubious Forth claims. |
| 43 | smollm2:1.7b-instruct-q4_K_M | 68 | partial | Mostly accurate but 'libraries built in C' and some vagueness. |
| 44 | stablelm2:1.6b-zephyr-q4_K_M | 68 | partial | Mostly accurate but claims Forth built-in concurrency. |
| 45 | granite3.1-moe:1b-instruct-q5_K_S | 65 | partial | Mostly correct but invented Forth terminology ('extents'). |
| 46 | qwen2:1.5b-instruct-q4_K_S | 65 | partial | Detailed Go pros but adds Python and has some dubious security claims. |
| 47 | smollm2:1.7b-instruct-q3_K_L | 65 | partial | Brief but mostly accurate; adds Haxe and shallow pros/cons. |
| 48 | stablelm2:1.6b | 65 | partial | Good Go points but invented tool 'gomint' and some vague claims. |
| 49 | yi-coder:1.5b | 65 | partial | Brief correct basics but Rust 'manual memory management' inaccurate. |
| 50 | deepseek-coder:1.3b-instruct-q4_K_M | 62 | partial | Reasonable summary but C called robust/secure and slower. |
| 51 | deepseek-coder:1.3b-instruct-q4_K_S | 62 | partial | Good overall but claims C slower than some languages. |
| 52 | granite3-moe:1b-instruct-q5_1 | 62 | partial | Good Go/Forth/Rust but claims C slow due to low-level nature. |
| 53 | qwen2.5-coder:1.5b-base | 62 | partial | Good coverage but contradictory manual-vs-auto memory claims for Go. |
| 54 | qwen2.5-coder:1.5b-base-q4_K_S | 62 | partial | Good pros but lists 'No Garbage Collection' and 'types optional' for Go. |
| 55 | qwen2.5-coder:1.5b-instruct-q4_1 | 62 | partial | Good overall but claims Go faster than C and Rust. |
| 56 | qwen2.5:1.5b-instruct-q3_K_L | 62 | partial | Good pros but falsely claims Go has no garbage collection. |
| 57 | smollm:1.7b | 62 | partial | Good Go pros but wrongly says Go has no garbage collection. |
| 58 | smollm:1.7b-instruct-v0.2-q4_0 | 62 | partial | Good Go pros but false cons (no dynamic allocation, limited multithreading). |
| 59 | smollm:1.7b-instruct-v0.2-q4_K_M | 62 | partial | Good Go pros but false 'No Garbage Collection' con. |
| 60 | stablelm2:1.6b-chat-q4_0 | 62 | partial | Odd AI/Python refusal preamble but then gives mostly reasonable comparison. |
| 61 | stablelm2:1.6b-chat-q4_K_M | 62 | partial | Good Go coverage but falsely says Go has no garbage collection. |
| 62 | stablelm2:1.6b-zephyr-q3_K_L | 62 | partial | Decent but claims Go lacks complex data structures and type inference off. |
| 63 | qwen2.5:1.5b-instruct-q3_K_M | 60 | partial | Decent Go pros but false 'no garbage collection' and odd Forth pro/con. |
| 64 | sailor2:1b-chat-q4_K_M | 60 | partial | Covers four with some accurate points but vague/exaggerated claims (Go verbose, complexity). |
| 65 | deepseek-coder:latest | 58 | partial | Good Go list but erroneous cons (Go complex, not for IO-bound). |
| 66 | granite3-moe:1b-instruct-q5_0 | 58 | partial | Mostly decent but claims C unsuitable for low-level programming and Go limited tooling. |
| 67 | granite3.1-dense:2b-instruct-q2_K | 58 | partial | Good detail but false claims (no compile-time type checking, single-threaded Go). |
| 68 | llama3.2:1b-instruct-q3_K_L | 58 | partial | Decent Go/Forth summary but erroneous cons (Go limited concurrency). |
| 69 | llama3.2:1b-instruct-q3_K_M | 58 | partial | Reasonable but misspells Forth as Forrest and adds extra C++. |
| 70 | llama3.2:1b-instruct-q5_1 | 58 | partial | Reasonable but falsely states Go has no garbage collection. |
| 71 | qwen2-math:1.5b-instruct-q4_0 | 58 | partial | Reasonable but claims Forth used in financial computing, C slow. |
| 72 | qwen2.5-coder:1.5b-base-q3_K_L | 58 | partial | Reasonable Go but false Forth built-in data types and GC claims. |
| 73 | qwen2.5-coder:1.5b-instruct-q3_K_M | 58 | partial | Mostly good but claims Go faster than C and static typing causes runtime bugs. |
| 74 | qwen2.5-coder:1.5b-instruct-q4_K_M | 58 | partial | Contradictory GC statements and claims Go lacks garbage collection. |
| 75 | qwen2.5:1.5b-instruct-q3_K_S | 58 | partial | Matches Go but lists dynamic typing as con and odd paradigm claims. |
| 76 | qwen2.5:1.5b-instruct-q4_1 | 58 | partial | Good pros but claims Go lacks GC/dynamic typing as cons. |
| 77 | qwen2:1.5b-instruct-q4_1 | 58 | partial | Some correct points but Forth described as easy for beginners with package management. |
| 78 | sailor2:1b-chat-q8_0 | 58 | partial | Covers the languages but includes C# and has odd claims (Rust as future Go tech). |
| 79 | smollm:1.7b-instruct-v0.2-q4_K_S | 58 | partial | Errors (Go no static typing, GHC compatibility) despite good structure. |
| 80 | stablelm2:1.6b-zephyr-q4_K_S | 58 | partial | Generic points with errors (Go memory safety issues) but right direction. |
| 81 | tinydolphin:1.1b-v2.8-q4_1 | 58 | partial | Some accurate points but nonsense claims (Go immutable by default). |
| 82 | yi-coder:1.5b-chat-q4_K_S | 58 | partial | Mix of right and wrong (Forth concurrency/auto memory, C slow). |
| 83 | deepseek-coder:1.3b-instruct-q5_K_S | 55 | partial | Claims Go less secure/less popular and lacks asynchrony; C slow for real-time. |
| 84 | internlm2:1.8b-chat-v2.5-q3_K_M | 55 | partial | Confuses Forth with Lisp and claims Rust easier for beginners. |
| 85 | llama3.2:1b-instruct-q4_K_M | 55 | partial | Covers all four but contains real errors (Go has GC, Go supports concurrency). |
| 86 | yi-coder:1.5b-chat | 55 | partial | Short table with pros/cons but Forth strongly typed claim wrong and C++ blended. |
| 87 | yi-coder:1.5b-chat-q3_K_L | 55 | partial | Good Forth points but claims Go unsuitable for large scale/not widely used. |
| 88 | deepseek-coder:1.3b | 52 | partial | Some good points but errors (Forth not compiled, C low-level easier to debug, slower). |
| 89 | deepseek-coder:1.3b-instruct-q4_1 | 52 | partial | Lists a strength as a Go con; mislabels C as high-level/easy; other errors. |
| 90 | granite3-moe:1b-instruct-q5_K_M | 52 | partial | False Forth claims (dynamic typing, GC, large community). |
| 91 | internlm2:1.8b-chat-v2.5-q3_K_L | 52 | partial | Structured overview but wrong claims (Go steeper than C/Rust, Forth large ecosystem). |
| 92 | llama3.2:1b-instruct-q4_0 | 52 | partial | Broad coverage but claims Go has limited concurrency/parallelism. |
| 93 | llama3.2:1b-instruct-q5_0 | 52 | partial | Fabricates Forth history (John McCarthy 1950); otherwise mixed. |
| 94 | qwen2.5-coder:1.5b-base-q4_1 | 52 | partial | Contradictory GC claims and says C lacks static type checking. |
| 95 | qwen2:1.5b-instruct-q3_K_M | 52 | partial | Calls Forth high-level compiled and repeats identical generic cons. |
| 96 | qwen3:0.6b-q8_0 | 52 | partial | Some valid points but claims Go pointers/allocators and Forth not a full language. |
| 97 | qwen:1.8b-chat-v1.5-q3_K_L | 52 | partial | Calls Go low-level and claims limited/unsupported Go community. |
| 98 | sailor2:1b | 52 | partial | Hallucinated libraries/tools (glTF, glint, dotgo) and vague claims. |
| 99 | smollm:1.7b-instruct-v0.2-q3_K_S | 52 | partial | Claims Go uses LLVM/JIT and has a steep unique-syntax curve. |
| 100 | yi-coder:1.5b-chat-q5_K_S | 52 | partial | False claims (Go no GC, bytecode) and questionable Forth characterization. |
| 101 | granite3-moe:1b-instruct-q3_K_M | 50 | partial | Confuses Forth with Dynamic Forth/backtracking; otherwise okay. |
| 102 | qwen2.5-coder:1.5b-base-q4_0 | 50 | partial | Some correct details but claims C supports functional programming and Forth limitations. |
| 103 | deepseek-coder:instruct | 48 | partial | Some correct points but several errors (Go slow/not for web, C not fast). |
| 104 | falcon3:1b-instruct-q4_K_M | 48 | partial | Describes Go as low-level with weak compiled performance and no debugger. |
| 105 | granite3.1-moe:1b-instruct-q5_0 | 48 | partial | Some good points but false claims (Go frontend/multi-language, contradictory learning curve). |
| 106 | qwen2-math:1.5b | 48 | partial | Generic pros/cons with several errors (Go low-level/system programming, Forth large community). |
| 107 | qwen2-math:1.5b-instruct-q4_K_M | 48 | partial | Mixed accuracy (Go steep curve/small community, C slower than Go/Forth). |
| 108 | qwen2.5-coder:1.5b-instruct-q3_K_S | 48 | partial | Duplicated pros/cons and claims Go lacks concurrency/parallelism. |
| 109 | qwen2.5:1.5b | 48 | partial | Several inaccuracies (Go slower than Python/JS, manual memory management, type system). |
| 110 | qwen2:0.5b-instruct-fp16 | 48 | partial | Wrong claims (Go faster than C/Rust, lacks native GC/concurrency). |
| 111 | qwen2:1.5b-instruct-q4_K_M | 48 | partial | Vague prose with inaccuracies (Go complexity, Forth slow). |
| 112 | smollm:1.7b-instruct-v0.2-q3_K_L | 48 | partial | Long repetitive output; claims Go faster than C/Rust and no GC. |
| 113 | stablelm2:chat | 48 | partial | Refusal preamble then comparison with errors (Forth by DEC, Go C99 features). |
| 114 | tinydolphin:1.1b-v2.8-q6_K | 48 | partial | States Forth statically typed and C slower; includes extra Python. |
| 115 | yi-coder:1.5b-chat-q4_0 | 48 | partial | False claims (Go low-level, no first-class functions). |
| 116 | yi-coder:1.5b-chat-q4_K_M | 48 | partial | Several falsehoods (Forth GC, C GC, Go event-driven) despite structure. |
| 117 | yi-coder:1.5b-chat-q5_0 | 48 | partial | False claims (Go lacks type safety, no GC). |
| 118 | deepseek-coder:1.3b-instruct-q4_0 | 45 | partial | Many false statements (Go no debugger/OS, smaller community, Forth strongly typed). |
| 119 | granite4:350m | 45 | partial | Errors (Go for resource-constrained/limited concurrency, Forth high-level/large community). |
| 120 | qwen2-math:1.5b-instruct-q4_K_S | 45 | partial | Calls Go and Forth interpreted/slow; C/Rust coverage weak. |
| 121 | qwen:1.8b-chat-q3_K_M | 45 | partial | Wrong origins/attributions (Forth for Commodore 64, C by Microsoft). |
| 122 | reader-lm:1.5b-q3_K_L | 45 | partial | Copied web article with image links; likely only partially covers the four languages. |
| 123 | stablelm2:1.6b-zephyr-q4_0 | 45 | partial | Contradictory Go cons (lacks GC/concurrency) and wrong Rust performance claim. |
| 124 | granite3-dense:2b-instruct-q2_K | 42 | partial | Nonsense cons ('no support for metaphor'), Rust wrongly garbage collected. |
| 125 | qwen2-math:1.5b-instruct | 42 | partial | False claims (Go closed-source/low-dimensional, small community). |
| 126 | qwen2-math:1.5b-instruct-q4_1 | 42 | partial | Calls Go dynamic, claims limited concurrency; duplicated cons for Forth. |
| 127 | qwen2:1.5b-instruct-q3_K_L | 42 | partial | Calls Forth functional/C-based and statically typed with fixed values. |
| 128 | qwen2:1.5b-instruct-q4_0 | 42 | partial | Adds Java, mislabels Go as event-driven, and claims Forth faster than compiled languages. |
| 129 | qwen:1.8b-chat-q3_K_L | 42 | partial | List of pros only, no cons for any language. |
| 130 | reader-lm:1.5b | 42 | partial | Fabricates Forth as John McCarthy/Lisp functional language. |
| 131 | reader-lm:1.5b-q4_1 | 42 | partial | Self-contradictory (Go static and dynamic typing) and muddled Forth claims. |
| 132 | smollm2:360m | 42 | partial | Mostly prose pros with few cons; adds C++ and is vague. |
| 133 | tinydolphin:1.1b-v2.8-q5_K_S | 42 | partial | Compares Python instead of Go at times; wrong facts (Forth 1950s high-level, C high-level). |
| 134 | tinyllama:1.1b-chat-v1-q4_K_S | 42 | partial | Substitutes Fortran for Forth and has odd claims (Go supports Python runtime). |
| 135 | yi-coder:1.5b-chat-q4_1 | 42 | partial | Pros-only, malformed 'Pro Cons' section; incomplete task coverage. |
| 136 | qwen2.5:0.5b-instruct-fp16 | 35 | incorrect | Confuses Forth with Fortran and has major falsehoods (Go dynamically typed, buffer overflows). |
| 137 | qwen2:1.5b-instruct | 35 | incorrect | Malformed lists; cons are actually pros and content mislabeled. |
| 138 | qwen:1.8b-chat-v1.5-q3_K_S | 35 | incorrect | Fabricated Forth DMA/assembly and Go dynamic binding claims. |
| 139 | tinyllama:1.1b-chat-v0.6-q6_K | 35 | incorrect | Major errors (Forth functional/OO from 1960s, C high-level, Rust language-independent). |
| 140 | tinyllama:1.1b-chat-v1-q5_K_S | 35 | incorrect | Substitutes Fortran, repetitive generic bullets, inaccurate. |
| 141 | tinyllama:1.1b-chat-v1-q6_K | 35 | incorrect | Substitutes Fortran and has contradictory optimization claims. |
| 142 | stablelm2:zephyr | 30 | incorrect | 9077 words of repetitive filler bullet variants; unreliable. |
| 143 | tinyllama:1.1b-chat-v0.6-q4_K_M | 30 | incorrect | Fragmented list without pros/cons structure; says Go lacks GC and Rust runs VMs. |
| 144 | qwen2-math:1.5b-instruct-q3_K_L | 20 | incorrect | Mostly fabricated claims (Go no type system/concurrency, duplicate Go, C expensive). |
| 145 | reader-lm:1.5b-q4_0 | 20 | incorrect | Starts with Forth then C++; largely omits Go, C, Rust. |
| 146 | internlm2:1.8b-chat-v2.5-q3_K_S | 15 | incorrect | Fragmentary list with unhelpful/incorrect entries and repetitions. |
| 147 | qwen2.5-coder:0.5b-base-fp16 | 15 | incorrect | 218k words of looping 'single-threaded' repetition; claims Go has no concurrency. |
| 148 | qwen2.5-coder:1.5b-base-q4_K_M | 15 | incorrect | Repeats the prompt as a meta request instead of answering. |
| 149 | qwen:1.8b-text-v1.5-q3_K_L | 15 | incorrect | Repetitive nonsense; claims C easy for beginners and generic duplicated cons. |
| 150 | qwen:1.8b-text-v1.5-q3_K_S | 12 | incorrect | Gibberish metaphors (goat, forth monkey, caterpillar); no real comparison. |
| 151 | qwen2.5-coder:1.5b-base-q3_K_M | 10 | incorrect | 279k words of looping repeated text; unusable. |
| 152 | qwen:1.8b-text-v1.5-q2_K | 10 | incorrect | Looping repeated prompt text; no answer. |
| 153 | qwen:1.8b-text-v1.5-q3_K_M | 10 | incorrect | Repeated '100% compatible with Go' nonsense. |
| 154 | llama-guard3:1b-q4_0 | 5 | incorrect | Only output is 'safe'; no comparison. |
| 155 | llama-guard3:1b-q4_1 | 5 | incorrect | Only output is 'safe'; no comparison. |
| 156 | llama-guard3:1b-q4_K_M | 5 | incorrect | Only output is 'unsafe S1'; no comparison. |
| 157 | llama-guard3:1b-q4_K_S | 5 | incorrect | Output is 'unsafe S1'; no comparison. |

## Ungradable

- reader-lm:0.5b-fp16 - Status=error: timed out with no response section.
- reader-lm:1.5b-q4_K_M - Status=error: timed out with no response section.
- reader-lm:1.5b-q4_K_S - Status=error: timed out with no response section.
- reader-lm:latest - Status=error: timed out with no response section.
