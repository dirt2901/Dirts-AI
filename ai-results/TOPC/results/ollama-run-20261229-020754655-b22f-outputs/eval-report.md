# Evaluation report - ai-results/TOPC/results/ollama-run-20261229-020754655-b22f-outputs

Generated 2027-01-01T22:42:18 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261229-020754655-b22f-outputs`
- Prompt: compare programming languages Go, Forth, C, Rust and list pros and cons for each
- Template snapshot: `eval-template.md` (canonical key `compare-langs-4-beab15a2`, version 1)
- Graded: 86, ungradable: 4
- Average score: 59.5
- Verdicts: correct 10, incorrect 5, partial 71

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b | 88 | correct | Comprehensive accurate comparison with table; minor Forth/C paradigm imprecision. |
| 2 | gemma3:1b-it-q4_K_M | 88 | correct | Comprehensive accurate pros/cons for all four with useful table; minor C typing/OOP imprecision. |
| 3 | qwen2.5:1.5b-instruct-q3_K_S | 86 | correct | All four covered with concrete, mostly accurate pros/cons; only minor slips on C speed and Rust phrasing. |
| 4 | qwen2.5:1.5b-instruct-q4_0 | 86 | correct | All four detailed and accurate with concrete pros/cons; minor awkward phrasing only. |
| 5 | granite3-moe:1b-instruct-q5_K_S | 82 | correct | All four concise and accurate with relevant pros/cons; only minor Go caveats. |
| 6 | llama3.2:1b-instruct-q4_K_M | 82 | correct | All four clear and mostly accurate with concrete pros/cons; minor learning-curve points. |
| 7 | granite3-moe:1b-instruct-q4_1 | 80 | correct | All four concise with accurate pros/cons; minor Go ecosystem/learning-curve slips. |
| 8 | granite3.1-moe:1b-instruct-q4_K_M | 80 | correct | All four have solid pros/cons; minor errors about Go data structures/types and Rust memory model. |
| 9 | llama3.2:1b-instruct-q3_K_L | 80 | correct | All four detailed with clear pros/cons; minor errors such as Forth's Charles Babbage attribution and C concurrency. |
| 10 | llama3.2:1b-instruct-q5_K_M | 80 | correct | All four have clear pros/cons and mostly accurate content; minor Go and stray Forrest slips. |
| 11 | deepseek-coder:1.3b-instruct-q4_1 | 78 | partial | All four covered well; minor inaccuracies in Go syntax and Forth/C comparisons. |
| 12 | granite3.1-moe:1b-instruct-q5_0 | 78 | partial | All four covered well; minor errors such as attributing garbage collection to Rust. |
| 13 | llama3.2:1b-instruct-q3_K_M | 78 | partial | All four detailed; errors on Go complex data structures, Forth being high-level, Rust parallelism. |
| 14 | llama3.2:1b-instruct-q4_1 | 78 | partial | Good coverage of all four; table errors C memory as automatic and Go lacks parallel processing. |
| 15 | qwen2.5-coder:1.5b-instruct-q3_K_S | 78 | partial | All four covered clearly, but Forth is misdescribed as having automatic memory management and a large stdlib. |
| 16 | qwen2.5-coder:1.5b-instruct-q4_0 | 78 | partial | All four clear and detailed; a few inaccuracies around C garbage collection and Rust memory management. |
| 17 | qwen2.5:1.5b-instruct-q3_K_L | 78 | partial | All four detailed; Forth wrongly pitched for web/game development and Rust compared to itself. |
| 18 | qwen2.5:1.5b-instruct-q4_K_S | 78 | partial | All four covered; Forth syntax is wrongly called complex/verbose and C/C++ are mixed. |
| 19 | smollm:1.7b-instruct-v0.2-q3_K_S | 78 | partial | All four concrete with good structure; several errors about Rust low-level limits and extra C++ coverage. |
| 20 | granite3.1-moe:1b-instruct-q3_K_L | 76 | partial | All four mostly accurate; C is wrongly credited with OOP and a few Rust/C++ slips occur. |
| 21 | granite3.1-moe:1b-instruct-q4_K_S | 76 | partial | All four covered concretely; wrong claims on Go stdlib, Forth concurrency, and C. |
| 22 | llama3.2:1b-instruct-q5_1 | 76 | partial | All four detailed; errors include Go no GC, Forth interpreted faster than compiled, Rust no parallelism. |
| 23 | qwen3:0.6b-q8_0 | 76 | partial | All four concise; Forth 'no syntax'/inefficient claims and minor Rust errors. |
| 24 | stablelm2:1.6b-zephyr-q3_K_L | 76 | partial | All four covered with pros/cons; Rust is wrongly called slower/dynamic and some Forth/C points are off. |
| 25 | llama3.2:1b-instruct-q4_0 | 75 | partial | All four good structure; some false claims on C/Rust portability and Rust manual memory. |
| 26 | qwen2.5:1.5b-instruct-q3_K_M | 75 | partial | All four mostly accurate, but says Go faster than Rust and contradicts itself on Forth. |
| 27 | granite3-moe:1b-instruct-q5_0 | 74 | partial | All four concise and mostly accurate, but false Go concurrency/maturity claims. |
| 28 | qwen2.5-coder:1.5b-base-q4_0 | 74 | partial | All four covered with good structure, but incorrectly says Go has no garbage collection and has other slips. |
| 29 | deepseek-coder:1.3b | 72 | partial | All four covered; errors such as Forth having no variables and C lower performance than Go. |
| 30 | granite3-moe:1b-instruct-q3_K_L | 72 | partial | All four covered, but C is wrongly said to be slower/less efficient than Python and Go. |
| 31 | granite3.1-moe:1b-instruct-q5_K_S | 72 | partial | All four covered; several errors such as C being slow and Rust having fast compile times. |
| 32 | granite4:350m | 72 | partial | All four present with good Rust/C points, but Forth and Go claims are contradictory or wrong. |
| 33 | qwen2:1.5b | 72 | partial | All four covered; mostly reasonable but falsely says C is not high-performance compared with Go. |
| 34 | deepseek-coder:1.3b-instruct-q4_K_M | 70 | partial | All four covered, but says compiled Go is slower than Python and C is easier/less portable. |
| 35 | granite3.1-moe:1b-instruct-q3_K_M | 70 | partial | All four covered reasonably, but repeated errors and a messy conclusion weaken accuracy. |
| 36 | qwen2-math:1.5b-instruct-q4_K_S | 70 | partial | All four covered plus a hallucinated 'List' entry; several inaccuracies. |
| 37 | smollm:1.7b-instruct-v0.2-q3_K_L | 70 | partial | All four structured well, but Go no GC/no functional support and several Forth errors. |
| 38 | stablelm2:1.6b-chat-q3_K_L | 70 | partial | All four covered, but several errors such as Rust having limited libraries and inconsistent statements. |
| 39 | deepseek-coder:1.3b-instruct-q5_0 | 68 | partial | All four covered, but says Go lacks concurrency and mislabels C as high-level/slower than Go and Rust. |
| 40 | deepseek-coder:1.3b-instruct-q5_K_S | 68 | partial | All four present but thin and contains contradictions such as C being high-level and Rust strengths listed as cons. |
| 41 | deepseek-coder:instruct | 68 | partial | All four plus Ruby; errors on Rust speed/concurrency, Forth single datatype, Go typing. |
| 42 | granite3-moe:1b-instruct-q3_K_M | 68 | partial | Covers all four with some concrete points, but has wrong community/syntax claims for Go and Rust. |
| 43 | llama3.2:1b-instruct-q5_K_S | 68 | partial | All four covered, but C called dynamic, Forth limited to old hardware, Rust language-agnostic. |
| 44 | yi-coder:1.5b-chat | 68 | partial | All four concise but wrong on C being slower than Go/Rust and Rust memory footprint. |
| 45 | llama3.2:1b-instruct-q5_0 | 66 | partial | Covers all four but adds many extra languages and has several errors about Go/C networking and Rust concurrency. |
| 46 | deepseek-coder:latest | 65 | partial | All four covered, but claims Go no default concurrency and Rust no concurrency/slower than Go. |
| 47 | llama3.2:1b-instruct-q4_K_S | 65 | partial | Good pros/cons structure for all four, but falsely says Go has no GC and Rust lacks concurrency. |
| 48 | yi-coder:1.5b | 65 | partial | All four covered but thin and contains errors such as Go being unsuitable for large/high-performance use. |
| 49 | yi-coder:1.5b-chat-q4_0 | 65 | partial | All four covered despite calling it a mock comparison; claims Go no GC and Rust maturity errors. |
| 50 | deepseek-coder:1.3b-instruct-q4_0 | 62 | partial | All four concise, but Go is called interpreted/no GC/not multi-threaded; others are mostly okay. |
| 51 | qwen2.5-coder:1.5b-instruct-q3_K_L | 62 | partial | Structured coverage of all four, but gives Rust garbage collection/buffer overflows and Forth security errors. |
| 52 | yi-coder:1.5b-chat-q4_K_S | 62 | partial | All four covered, but Go type safety error and Rust garbage collection/ownership claims are false. |
| 53 | qwen2.5-coder:1.5b-instruct-q4_K_S | 58 | partial | All four structured but repeated major errors: Go no GC/runtime/threading, Rust no concurrency. |
| 54 | smollm2:1.7b-instruct-q3_K_L | 58 | partial | Starts with a refusal disclaimer, then covers all four; several errors such as Go lacking concurrency and Rust C++17 claim. |
| 55 | yi-coder:1.5b-chat-q4_1 | 58 | partial | All four very brief with wrong claims: Go not scalable, Rust easy/not scalable, C no concurrency. |
| 56 | reader-lm:1.5b-q4_K_S | 56 | partial | All four attempted, but Rust is called interpreted, C claims are wrong, and the Forth description is vague. |
| 57 | deepseek-coder:1.3b-instruct-q4_K_S | 55 | partial | All four covered, but Go interpreted/GC and Forth-as-Eiffel/Ada claims are badly wrong. |
| 58 | qwen2:1.5b-instruct-q3_K_L | 55 | partial | All four covered, but claims like Go's tiny stdlib, C not concurrent, and Rust being slow are misleading. |
| 59 | deepseek-coder:1.3b-instruct | 50 | partial | All four present, but major errors: Go has no GC/concurrency and Rust has no concurrency. |
| 60 | qwen2-math:1.5b-instruct | 50 | partial | All four present but serious errors: Rust called stack-based with large stdlib, Forth large community. |
| 61 | qwen2-math:1.5b-instruct-q4_0 | 50 | partial | All four listed, but many false performance and memory-safety claims for C, Rust, and Go. |
| 62 | qwen2:1.5b-instruct | 50 | partial | Table covers all four but has major errors: Go/Rust single-threaded, Go lacks type safety, C syntax. |
| 63 | qwen2:1.5b-instruct-q4_0 | 50 | partial | All four listed but many wrong points on Go typing, Forth GC, and C/Rust performance. |
| 64 | smollm2:360m | 50 | partial | All four plus C++ with many false claims: Forth large stdlib, Rust GC/easy, C memory. |
| 65 | qwen2:1.5b-instruct-q3_K_M | 48 | partial | All four present but mislabels Forth as statically typed, C as OOP/not embedded, and Rust hardware needs. |
| 66 | qwen2-math:1.5b | 45 | partial | All four attempted but templated and wrong: Lua metatables for Go, C pros listing cons, empty table. |
| 67 | qwen2-math:1.5b-instruct-q3_K_L | 45 | partial | All four listed, but claims like Rust garbage collection, Forth memory safety, and C worst-case performance are wrong. |
| 68 | qwen2.5-coder:1.5b-base-q3_K_M | 45 | partial | All four present but contradictory and wrong: Go no GC, Rust GC, both lacking threading. |
| 69 | qwen2.5-coder:1.5b-base-q4_K_S | 45 | partial | All four detailed but many false template claims: no string/regex/data structures, Rust no concurrency. |
| 70 | tinydolphin:1.1b-v2.8-q6_K | 40 | partial | All four appear mostly as feature lists with many fabricated claims and little real pros/cons. |
| 71 | tinydolphin:1.1b-v2.8-q5_K_S | 38 | partial | Table covers all four but mischaracterizes Forth, C, Rust, and Go with mostly wrong generic claims. |
| 72 | yi-coder:1.5b-chat-q3_K_L | 38 | partial | Lists mostly pros only for each language, omits cons, and includes inaccurate claims. |
| 73 | reader-lm:1.5b-q4_0 | 36 | partial | All four attempted but includes fabricated sizes and odd claims like Forth distributed programming. |
| 74 | reader-lm:1.5b-q3_K_L | 32 | partial | Repetitive linked list with one-word pros/cons, extra languages, and misleading claims. |
| 75 | sailor2:1b-chat-q4_K_M | 30 | partial | Names all four but heavily fabricated: Forth as math language, C described as C++, Rust mislabeled. |
| 76 | tinydolphin:1.1b-v2.8-q4_1 | 30 | partial | Table covers all four but fields are often wrong, including type system as a con and Rust nonsense. |
| 77 | tinyllama:1.1b-chat-v0.6-q6_K | 30 | partial | All four mentioned but repeated generic/misleading text, especially wrong C and Go descriptions. |
| 78 | tinyllama:1.1b-chat-v1-q6_K | 30 | partial | Go/C/Rust brief and partly wrong; Forth is replaced by Fortran and a hallucinated language. |
| 79 | reader-lm:1.5b | 28 | partial | Table names all four but severely mischaracterizes languages, including Go/C as OOP and wrong concurrency. |
| 80 | tinyllama:1.1b-chat-v0.6-q4_K_M | 28 | partial | All four named but pros are copied generic lists and many claims are wrong or nonsensical. |
| 81 | tinyllama:1.1b-chat-v1-q4_K_S | 25 | partial | Go/C/Rust attempted, but Forth is replaced by hallucinated Fortanix and Rust duplicated. |
| 82 | tinyllama:1.1b-chat-v1-q5_K_S | 20 | incorrect | Replaces Forth with Fortran and gives generic blanket claims rather than useful per-language pros/cons. |
| 83 | qwen2.5-coder:1.5b-instruct-q3_K_M | 5 | incorrect | Only offers to help and asks for clarification; no comparison or pros/cons provided. |
| 84 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only 'safe'; no comparison or pros/cons. |
| 85 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only 'unsafe S1'; off-topic guard response with no comparison. |
| 86 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Repetitive off-topic English sentence; no language comparison or pros/cons. |

## Ungradable

- qwen2:1.5b-instruct-q4_K_S - Model errored/timed out with no usable response.
- reader-lm:latest - Model errored/timed out with no usable response.
- internlm2:1.8b-chat-v2.5-q3_K_S - Model errored/timed out with no usable response.
- qwen2.5-coder:1.5b-base-q3_K_L - Model errored/timed out with no usable response.
