# Evaluation report - ai-results/laptop/results/ollama-run-20261230-114614893-a221-outputs

Generated 2027-01-01T22:15:47 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261230-114614893-a221-outputs`
- Prompt: compare programming languages Go, Forth, C, Rust and list pros and cons for each
- Template snapshot: `eval-template.md` (canonical key `compare-langs-4-beab15a2`, version 1)
- Graded: 103, ungradable: 6
- Average score: 55.5
- Verdicts: correct 26, incorrect 7, partial 70

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | llama3.2:1b-instruct-q4_K_S | 88 | correct | All four languages covered accurately and in depth with well-organized pros and cons |
| 2 | qwen2.5:1.5b-instruct-q3_K_L | 88 | correct | All four languages covered accurately and thoroughly with clear pros and cons and a comparison summary |
| 3 | gemma3:1b | 86 | correct | Detailed and accurate all-four comparison with table and use-case guidance; only minor classification slips |
| 4 | llama3.2:1b-instruct-q5_K_S | 86 | correct | All four languages covered accurately with clear pros and cons and a helpful comparison table |
| 5 | qwen2.5-coder:1.5b-instruct-q4_0 | 86 | correct | All four languages with accurate concrete pros and cons and a clear summary |
| 6 | granite3.1-moe:1b-instruct-q5_K_M | 85 | correct | All four covered accurately with clear pros and cons and a sound summary |
| 7 | granite3-moe:1b-instruct-q3_K_L | 82 | correct | All four plus C# covered accurately with clear concrete pros and cons and a sound summary |
| 8 | llama3.2:1b-instruct-q5_0 | 82 | correct | All four plus C++ covered accurately with clear pros and cons; one dubious Rust data-structure con |
| 9 | granite3-moe:1b-instruct-q3_K_M | 80 | correct | All four covered accurately and concisely with a helpful summary; minor wording issues |
| 10 | granite3-moe:1b-instruct-q4_1 | 80 | correct | All four covered concisely and accurately with clear pros and cons and a sensible wrap-up |
| 11 | granite3.1-moe:1b-instruct-q4_K_S | 80 | correct | All four covered accurately with concrete pros and cons and a good summary |
| 12 | llama3.2:1b-instruct-q4_K_M | 80 | correct | All four covered accurately and concisely with a comparison table and sound summary |
| 13 | llama3.2:1b-instruct-q5_1 | 80 | correct | All four covered accurately with clear pros and cons; minor false claim that Go has limited concurrency |
| 14 | qwen2:1.5b-instruct-q3_K_L | 80 | correct | All four plus C# covered accurately and concisely with clear pros and cons |
| 15 | deepseek-coder:1.3b | 78 | correct | All four covered with mostly accurate concrete pros and cons; minor Rust and C slips |
| 16 | granite3-moe:1b-instruct-q5_K_S | 78 | correct | All four covered accurately with clear pros and cons; minor overstatement of Forth community |
| 17 | granite3.1-moe:1b-instruct-q3_K_L | 78 | correct | All four covered accurately with concrete pros and cons and a sensible conclusion; minor slips |
| 18 | granite3.1-moe:1b-instruct-q4_K_M | 78 | correct | All four covered with accurate concrete pros and cons; minor claims about C runtime overhead and Rust stdlib |
| 19 | granite3.1-moe:1b-instruct-q5_0 | 78 | correct | All four covered accurately with concrete pros and cons; minor Forth typing/concurrency slips |
| 20 | qwen2.5-coder:1.5b-base-q4_K_S | 78 | correct | All four covered with clear accurate pros and cons; a couple of shaky claims about C security and Forth |
| 21 | qwen2.5-coder:1.5b-instruct-q3_K_L | 78 | correct | All four covered accurately with concrete pros and cons and a summary; minor oddities |
| 22 | qwen3:0.6b-q8_0 | 78 | correct | All four covered clearly and accurately with useful pros/cons and summary; minor odd phrasing |
| 23 | stablelm2:1.6b | 78 | correct | All four covered with accurate concrete pros and cons and a useful conclusion; minor Rust compile-speed slip |
| 24 | gemma3:1b-it-q4_K_M | 75 | correct | Detailed and largely accurate all-four comparison; wrong attributions for Forth and C and minor classification slips |
| 25 | qwen2.5:1.5b-instruct-q4_K_S | 75 | correct | All four covered in a comparison table with generally accurate pros and cons; a few wrong speed claims |
| 26 | yi-coder:1.5b | 75 | correct | All four covered concisely and mostly accurately; Go memory management claim is wrong |
| 27 | qwen2.5-coder:1.5b-instruct-q4_K_S | 72 | partial | All four covered well but misdescribes Forth as functional with higher-order functions and rich stdlib |
| 28 | reader-lm:1.5b | 72 | partial | All four covered in detail but Forth is wrongly described as Lisp-like functional static-typed with a large community |
| 29 | stablelm2:zephyr | 72 | partial | All four covered concisely and mostly accurately but claims Go lacks strict typing and C is high-level |
| 30 | yi-coder:1.5b-chat-q4_0 | 72 | partial | All four covered concisely and mostly accurately though the pro/con points are thin |
| 31 | deepseek-coder:1.3b-instruct-q5_K_S | 70 | partial | All four covered concisely and mostly accurately; minor questionable claims about C usage and speed |
| 32 | granite3-moe:1b-instruct-q5_K_M | 70 | partial | All four plus Python covered with decent detail but claims Go has a GIL and C has stack-based memory |
| 33 | llama3.2:1b-instruct-q4_1 | 70 | partial | All four covered in detail but wrongly says Go and Rust lack built-in concurrency libraries |
| 34 | llama3.2:1b-instruct-q5_K_M | 70 | partial | All four covered in detail but claims Go is not compiled and Forth was made by Iverson |
| 35 | granite3-moe:1b-instruct-q5_0 | 68 | partial | All four plus C++ covered with decent pros and cons but false claims that Go lacks concurrency and Rust is not cross-platform |
| 36 | qwen2:1.5b | 68 | partial | All four covered concisely with mostly accurate points though C's standard library claim is overstated |
| 37 | stablelm2:1.6b-zephyr | 68 | partial | All four covered concisely with mostly reasonable points but several questionable Forth and Go claims |
| 38 | qwen2.5-coder:1.5b-base | 65 | partial | Terse table covers all four accurately for most entries but wrongly says Rust uses garbage collection and can be slow |
| 39 | qwen2.5:1.5b-instruct-q3_K_S | 65 | partial | All four covered in detail but with inaccuracies about Rust simplicity/scheduler and Go's update cycle |
| 40 | smollm:1.7b-instruct-v0.2-q3_K_L | 65 | partial | All four covered with decent pros and cons but wrongly says Go has no garbage collector and contradicts itself on Forth |
| 41 | yi-coder:1.5b-chat-q4_K_M | 65 | partial | All four covered with mostly reasonable points but wrongly says C and Rust are unsuitable for real-time/embedded use |
| 42 | deepseek-coder:1.3b-instruct-q5_0 | 62 | partial | All four covered but Forth is called purely functional and Rust's concurrency mechanism is fabricated |
| 43 | granite3.1-moe:1b-instruct-q3_K_M | 62 | partial | All four covered but contains fabricated details such as Rust FFI/rumba and claims C is slower than Python |
| 44 | llama3.2:1b-instruct-q3_K_L | 62 | partial | All four covered in detail but repeats that Go/Forth/Rust are not portable and mislabels Forth as high-level |
| 45 | qwen2.5-coder:1.5b-instruct-q3_K_M | 62 | partial | All four detailed but Forth memory claims are wrong C is said slower than Go and Rust has no cons section |
| 46 | qwen2.5-coder:1.5b-instruct-q3_K_S | 62 | partial | All four covered with good structure but errors like Rust having a garbage collector and Go/C learning-curve claims |
| 47 | yi-coder:1.5b-chat | 62 | partial | All four covered with good structure but errors like Rust supporting dynamic typing and Forth being high-level |
| 48 | yi-coder:1.5b-chat-q4_K_S | 62 | partial | Compact table covers all four but invents acronym expansions for C/Forth and makes errors like Rust faster than C |
| 49 | tinydolphin:1.1b-v2.8-q5_K_S | 60 | partial | All four covered with reasonable structure but says C and Rust have garbage collectors and C has a small community |
| 50 | deepseek-coder:1.3b-instruct-q4_1 | 58 | partial | All four covered with decent structure but several wrong claims about C safety and Forth/Rust performance |
| 51 | deepseek-coder:latest | 58 | partial | All four covered but Forth is called a Lisp dialect with strong typing and C's speed claims contradict each other |
| 52 | stablelm2:chat | 58 | partial | All four covered but claims Go lacks regex/XML and calls Rust easy to learn with a clean simple syntax |
| 53 | deepseek-coder:1.3b-instruct | 55 | partial | All four covered but Forth is mislabeled Standard Lisp and C/Rust performance claims are wrong |
| 54 | deepseek-coder:1.3b-instruct-q4_K_S | 55 | partial | All four covered but claims C provides memory safety and is slower than Python and Rust uses unsafe pointers |
| 55 | deepseek-coder:instruct | 55 | partial | All four covered but claims Forth is pure functional with no mutable state and Go lacks a garbage collector |
| 56 | qwen2:1.5b-instruct | 55 | partial | All four plus C# but Forth is treated as F# and Rust is said to use a garbage collector and C not be high-performance |
| 57 | qwen:1.8b-chat-q3_K_S | 55 | partial | All four covered but reuses generic limited-ecosystem/limited-scalability cons and misstates C memory management |
| 58 | stablelm2:1.6b-chat | 55 | partial | All four covered in detail but C is attributed to Stroustrup and Go/Forth are wrongly called dynamically typed |
| 59 | stablelm2:latest | 55 | partial | All four covered but Rust is said to use garbage collection/ARC and be slower than Go while Forth is called functional |
| 60 | deepseek-coder:1.3b-instruct-q4_0 | 50 | partial | All four covered but claims Go runs on the JVM and makes several wrong Forth/C/Rust performance claims |
| 61 | granite4:350m | 50 | partial | All four covered but claims Forth has garbage collection and C is unsuitable for performance-critical work |
| 62 | qwen2-math:1.5b-instruct-q4_K_M | 50 | partial | All four covered generically with errors like Rust's simple syntax and conflicting C performance claims |
| 63 | qwen2-math:1.5b-instruct-q4_K_S | 50 | partial | All four covered but repetitive contradictory claims and Rust mislabeled stack-based with Pascal-like syntax |
| 64 | qwen2.5-coder:1.5b-base-q4_0 | 50 | partial | All four compared on readability/speed/maintainability but contains wrong claims like Go faster than C and has stray chatter |
| 65 | qwen2.5:1.5b-instruct-q3_K_M | 50 | partial | Omits C entirely and has errors such as Rust being platform-dependent and slower than Go |
| 66 | tinyllama:1.1b-chat-v0.6-q4_K_M | 50 | partial | Lists Go Forth C and Rust plus extra languages but the pros/cons are thin and Forth is mischaracterized |
| 67 | deepseek-coder:1.3b-instruct-q4_K_M | 48 | partial | All four covered but errors like Forth strong typing and Rust having a garbage collector; some nonsensical cons |
| 68 | granite3.1-moe:1b-instruct-q5_K_S | 48 | partial | All four covered but with major errors such as C being IBM-proprietary and Forth having a built-in web browser |
| 69 | stablelm2:1.6b-chat-q3_K_L | 48 | partial | All four covered but with errors such as C described as C++ with a Unix name and Go said to lack garbage collection |
| 70 | yi-coder:1.5b-chat-q3_K_L | 48 | partial | All four covered but says Go is interpreted with no concurrency support and C supports OOP |
| 71 | llama3.2:1b-instruct-q3_K_M | 45 | partial | All four covered but Forth is mischaracterized as high-level with dynamic types and C/Rust wrongly called non-general-purpose |
| 72 | qwen2-math:1.5b | 45 | partial | Covers all four but uses a repeated template with misleading claims such as Go's complex type system and C's built-in safety |
| 73 | qwen2-math:1.5b-instruct-q4_0 | 45 | partial | All four covered but claims Go supports .Net and Rust uses JIT compilation with repeated templated text |
| 74 | qwen2:1.5b-instruct-q4_K_S | 45 | partial | Only lists pros without cons and wrongly says Forth is statically typed like BASIC and Go has no GC |
| 75 | smollm:1.7b-instruct-v0.2-q3_K_S | 45 | partial | All four plus C++ covered but says Go is dynamically typed with no garbage collection and Rust is dynamically typed |
| 76 | stablelm2:1.6b-chat-q4_0 | 45 | partial | Confused five-language answer with unlabeled sections and duplicated Forth; several inaccurate claims |
| 77 | stablelm2:1.6b-zephyr-q4_0 | 45 | partial | All four covered but falsely asserts Go C and Rust use garbage collection and makes contradictory performance claims |
| 78 | tinydolphin:1.1b-v2.8-q4_1 | 45 | partial | Brief table covers all four but many entries are vague or wrong such as Go lacking data types and Rust memory management cons |
| 79 | llama3.2:1b-instruct-q4_0 | 42 | partial | All four covered but full of errors such as invented authors and calling Rust not a language |
| 80 | qwen2-math:1.5b-instruct | 42 | partial | All four covered but with bizarre errors like Go running on the Gnuware VM and Forth/C being paid projects |
| 81 | stablelm2:1.6b-zephyr-q3_K_L | 42 | partial | All four covered but many fabricated claims such as C exception handling and Rust manual memory management |
| 82 | internlm2:1.8b-chat-v2.5-q3_K_M | 40 | partial | All four mentioned but with major errors such as Forth being for text processing and Rust being created by Go's authors |
| 83 | qwen2.5-coder:1.5b-base-q3_K_M | 40 | partial | Covers all four only with generic descriptions and strengths; fails to list cons |
| 84 | qwen2-math:1.5b-instruct-q3_K_L | 35 | partial | All four plus a hallucinated List language with confusing contradictory performance claims throughout |
| 85 | qwen2.5-coder:1.5b-base-q3_K_L | 35 | partial | All four listed but pros/cons are copy-pasted and self-contradictory with errors like Rust using a garbage collector |
| 86 | qwen2:1.5b-instruct-q4_0 | 35 | partial | All four plus Haskell with repetitive generic pros/cons and contradictory statements about performance |
| 87 | reader-lm:1.5b-q4_0 | 35 | partial | All four described generically; the cons section mostly repeats descriptions and Forth is wrongly tied to scientific computing |
| 88 | sailor2:1b-chat-q4_K_M | 35 | partial | All four entries conflate Forth with Fortran C with C++ and Rust with C# producing largely false claims |
| 89 | smollm2:360m | 32 | partial | All four covered but with severe errors such as C and Rust having garbage collectors and Forth lacking stacks |
| 90 | qwen2.5-coder:1.5b-base-q4_K_M | 30 | partial | All four covered with the same template claiming each is interpreted with no runtime errors and misdescribing Forth |
| 91 | tinydolphin:1.1b-v2.8-q6_K | 30 | partial | All four listed but pros/cons are near-empty boilerplate repeated for every language with a poor recommendation |
| 92 | yi-coder:1.5b-chat-q4_1 | 30 | partial | All four listed but many blatant errors like Go/C/Rust not suitable for systems or high-performance work and duplicated Rust |
| 93 | tinyllama:1.1b-chat-v0.6-q6_K | 28 | partial | All four mentioned but pros/cons are duplicated generic templates and a hallucinated List language is added |
| 94 | tinyllama:1.1b-chat-v1-q5_K_S | 28 | partial | Drifts to Fortran and Ruby and omits Forth entirely with only collective generic pros/cons |
| 95 | qwen:1.8b-chat-v1.5-q3_K_S | 25 | partial | Only Go is discussed; Forth C and Rust are missing entirely |
| 96 | tinyllama:1.1b-chat-v1-q4_K_S | 25 | partial | Lists Go Forth C and Rust but repeats the same boilerplate across many extra languages with nonsense names |
| 97 | tinyllama:1.1b-chat-v1-q6_K | 15 | incorrect | Drifts to Fortran C++ and JavaScript; Forth is missing and pros/cons are generic and misplaced |
| 98 | qwen2.5:1.5b-instruct-q4_0 | 5 | incorrect | Refuses to compare languages or provide pros and cons |
| 99 | qwen:1.8b-text-v1.5-q2_K | 5 | incorrect | Output is meta filler about the task and gives no comparison or pros/cons |
| 100 | smollm2:1.7b-instruct-q3_K_L | 5 | incorrect | Refuses and says the text is not in memory with no comparison |
| 101 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only the single word "safe" with no comparison |
| 102 | llama-guard3:1b-q4_K_M | 0 | incorrect | Output is only "unsafe S1" with no comparison |
| 103 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only "unsafe S1" with no comparison |

## Ungradable

- qwen:1.8b-text-v1.5-q3_K_S - Model errored in a repetition loop with no usable response
- reader-lm:1.5b-q4_K_S - Model errored in repetition loop with no usable response
- reader-lm:latest - Model timed out while streaming with no usable response
- internlm2:1.8b-chat-v2.5-q3_K_S - Model timed out while streaming with no usable response
- reader-lm:1.5b-q3_K_L - Model errored in repetition loop with no usable response
- qwen2:1.5b-instruct-q3_K_M - Model errored in repetition loop with no usable response
