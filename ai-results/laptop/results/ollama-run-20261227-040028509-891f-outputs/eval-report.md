# Evaluation report - ai-results/laptop/results/ollama-run-20261227-040028509-891f-outputs

Generated 2027-01-01T21:56:33 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261227-040028509-891f-outputs`
- Prompt: compare programming languages Go, Forth, C, Rust and list pros and cons for each
- Template snapshot: `eval-template.md` (canonical key `compare-langs-4-beab15a2`, version 1)
- Graded: 105, ungradable: 4
- Average score: 62.8
- Verdicts: correct 2, incorrect 6, partial 97

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b-it-q4_K_M | 93 | correct | Detailed accurate pros and cons for all four plus useful comparison table |
| 2 | gemma3:1b | 91 | correct | Detailed accurate coverage of all four with strengths weaknesses and summary table |
| 3 | granite3.1-moe:1b-instruct-q3_K_L | 85 | partial | Accurate concise pros and cons for all four with only minor inaccuracies |
| 4 | qwen2.5-coder:1.5b-instruct-q3_K_M | 85 | partial | Detailed pros and cons for all four with generally accurate content and extra languages |
| 5 | qwen2.5-coder:1.5b-instruct-q4_0 | 85 | partial | Detailed pros and cons for all four with minor questionable claims on Forth and Rust |
| 6 | qwen2.5:1.5b-instruct-q3_K_L | 85 | partial | Detailed pros and cons for all four with minor errors on Go maturity and Rust memory |
| 7 | qwen2.5-coder:1.5b-instruct-q4_K_S | 84 | partial | Detailed coverage of all four with minor inaccuracies on Rust performance and low-level use |
| 8 | granite3-moe:1b-instruct-q5_0 | 82 | partial | Concise accurate mainly pros and cons for all four with minor C and Rust errors |
| 9 | granite3.1-moe:1b-instruct-q4_K_S | 82 | partial | All four covered well with minor errors on learning curves and Rust versus Go |
| 10 | qwen2.5:1.5b-instruct-q4_0 | 82 | partial | Good pros and cons for all four with a minor error on Go manual memory management |
| 11 | stablelm2:1.6b-chat-q4_0 | 82 | partial | Detailed mostly accurate pros and cons for all four with minor Go closures error |
| 12 | granite3-moe:1b-instruct-q3_K_L | 80 | partial | All four concise and mostly accurate but Rust is wrongly said to lack tooling and community |
| 13 | granite3.1-moe:1b-instruct-q5_0 | 80 | partial | Good detailed pros and cons for all four with only minor issues |
| 14 | llama3.2:1b-instruct-q5_1 | 80 | partial | Good pros and cons for all four with only minor debatable claims |
| 15 | qwen2-math:1.5b-instruct-q4_0 | 80 | partial | All four covered clearly with minor errors like calling Rust Devonian |
| 16 | qwen2.5-coder:1.5b-instruct-q3_K_L | 80 | partial | All four detailed but has contradictions and wrong C memory management claim |
| 17 | qwen:1.8b-chat-q3_K_S | 80 | partial | All four covered with good concise pros and cons and minor issues |
| 18 | deepseek-coder:1.3b-instruct-q4_0 | 78 | partial | All four covered well with minor errors like C having no standard library |
| 19 | deepseek-coder:1.3b-instruct-q4_K_S | 78 | partial | Concise pros and cons for all four with minor inaccuracies on Rust performance |
| 20 | deepseek-coder:instruct | 78 | partial | All four covered clearly with some wrong Forth characterizations |
| 21 | granite3-moe:1b-instruct-q4_1 | 78 | partial | All four covered well with minor oddities like Cargo for Go and vague C drawbacks |
| 22 | granite3-moe:1b-instruct-q5_K_S | 78 | partial | All four covered well except Go JIT compilation claim |
| 23 | granite3.1-moe:1b-instruct-q5_K_S | 78 | partial | All four covered well but wrongly says Go lacks automatic memory management |
| 24 | llama3.2:1b-instruct-q5_0 | 78 | partial | All four covered well but says Go has no garbage collection and misdescribes Forth history |
| 25 | qwen2.5-coder:1.5b-base | 78 | partial | All four detailed and mostly accurate with errors on Go multithreading and Forth speed |
| 26 | qwen2.5-coder:1.5b-base-q4_K_S | 78 | partial | All four detailed and mostly accurate with unusual Forth claims |
| 27 | stablelm2:1.6b-chat | 78 | partial | All four adequately covered with minor Rust inaccuracies and duplicated Forth section |
| 28 | stablelm2:1.6b-zephyr | 78 | partial | Detailed coverage of all four with some questionable Go drawbacks |
| 29 | yi-coder:1.5b-chat-q4_0 | 78 | partial | Concise reasonable pros and cons for all four with a minor error on Rust speed |
| 30 | deepseek-coder:1.3b-instruct | 75 | partial | All four covered concisely but Forth and C are mischaracterized as high-level |
| 31 | deepseek-coder:1.3b-instruct-q4_K_M | 75 | partial | All four covered but Go is wrongly said to lack garbage collection |
| 32 | deepseek-coder:1.3b-instruct-q5_K_S | 75 | partial | All four covered with mostly reasonable claims but several inaccuracies |
| 33 | granite3-moe:1b-instruct-q3_K_M | 75 | partial | All four concise and mostly right but says C is not for real-time and Rust compiles to C |
| 34 | granite3-moe:1b-instruct-q5_K_M | 75 | partial | All four covered but Forth automatic memory management and Rust not suitable systems are wrong |
| 35 | granite3.1-moe:1b-instruct-q5_K_M | 75 | partial | All four detailed but C is wrongly said slower than high-level languages and Forth slower |
| 36 | llama3.2:1b-instruct-q4_K_S | 75 | partial | All four covered but Forth is wrongly called high-level and not portable |
| 37 | llama3.2:1b-instruct-q5_K_S | 75 | partial | All four covered in detail but Forth is wrongly given high-level abstractions and large libraries |
| 38 | qwen2-math:1.5b-instruct-q4_K_S | 75 | partial | All four covered concisely with Go dynamic typing error but otherwise decent |
| 39 | qwen2.5:1.5b-instruct-q4_K_S | 75 | partial | All four covered but Go performance comment contradicts itself and Forth syntax claim is wrong |
| 40 | qwen2:1.5b-instruct-q3_K_L | 75 | partial | All four covered but Go is wrongly called low-level and Forth description is thin |
| 41 | reader-lm:1.5b-q4_K_S | 75 | partial | All four covered but Go pros list is odd and Forth concurrency claims are wrong |
| 42 | smollm2:360m | 75 | partial | All four covered concisely but C is called high-level and Rust easy to learn |
| 43 | stablelm2:1.6b-zephyr-q4_0 | 75 | partial | All four covered reasonably with some dubious Go and Rust performance claims |
| 44 | stablelm2:latest | 75 | partial | All four covered well but has wrong claims on Go learning curve and data types |
| 45 | yi-coder:1.5b-chat | 75 | partial | All four covered with generally plausible pros and cons but some wrong C and Rust claims |
| 46 | granite3.1-moe:1b-instruct-q4_K_M | 72 | partial | All four covered but Go is called not compiled and C slower than Go |
| 47 | llama3.2:1b-instruct-q5_K_M | 72 | partial | All four covered but wrongly says Forth is compiled and lacks math or string operations |
| 48 | qwen2.5-coder:1.5b-instruct-q3_K_S | 72 | partial | All four covered but says C has garbage collection and function overloading |
| 49 | qwen3:0.6b-q8_0 | 72 | partial | All four covered but Forth scripting and C slower claims are inaccurate |
| 50 | smollm:1.7b-instruct-v0.2-q3_K_L | 72 | partial | All four covered but wrongly says Go uses JIT and lacks garbage collection |
| 51 | yi-coder:1.5b-chat-q3_K_L | 72 | partial | All four detailed but Go VM and no GC claims and Forth OOP claims are wrong |
| 52 | granite3.1-moe:1b-instruct-q3_K_M | 70 | partial | All four covered with questionable claims like C slower than Forth and Rust not fast |
| 53 | internlm2:1.8b-chat-v2.5-q3_K_M | 70 | partial | All four covered but Go less common and lower performance claims are wrong |
| 54 | smollm2:1.7b-instruct-q3_K_L | 70 | partial | All four covered concisely with limited comparison and duplicated sections |
| 55 | stablelm2:1.6b | 70 | partial | All four detailed but Go concurrency and C OOP claims are wrong |
| 56 | stablelm2:1.6b-chat-q3_K_L | 70 | partial | All four covered but Forth section is mislabeled Structured BASIC and has wrong history |
| 57 | stablelm2:chat | 70 | partial | All four covered but inaccuracies like C slower than Go and Forth high-level |
| 58 | stablelm2:zephyr | 70 | partial | All four covered with several odd claims like Go requiring C and Rust runtime overhead |
| 59 | deepseek-coder:latest | 68 | partial | All four covered with contradictions such as Go having no garbage collection |
| 60 | llama3.2:1b-instruct-q3_K_M | 68 | partial | All four detailed but Go dynamic typing and compiling to C are wrong |
| 61 | qwen2.5:1.5b-instruct-q3_K_M | 68 | partial | All four covered but false claims like Go having no type system and no garbage collection |
| 62 | qwen2:1.5b-instruct-q4_K_S | 68 | partial | All four covered concisely but generic repeated garbage collection claims are inaccurate |
| 63 | smollm:1.7b-instruct-v0.2-q3_K_S | 68 | partial | All four covered but Go dynamic typing and Forth garbage collection are false |
| 64 | yi-coder:1.5b-chat-q4_K_M | 68 | partial | All four covered but wrongly says Go lacks GC and C is slower than Python |
| 65 | deepseek-coder:1.3b-instruct-q4_1 | 65 | partial | All four have pros and cons but C is wrongly called interpreted and Forth functional |
| 66 | llama3.2:1b-instruct-q3_K_L | 65 | partial | All four covered but Forth is wrongly credited with high concurrency and very low performance |
| 67 | llama3.2:1b-instruct-q4_1 | 65 | partial | Detailed coverage of all four but Go is wrongly called dynamic and lacking file I/O |
| 68 | llama3.2:1b-instruct-q4_K_M | 65 | partial | All four covered but Forth is wrongly given high-level safe and extensive libraries |
| 69 | qwen2:1.5b | 65 | partial | All four covered but contains errors like Forth garbage collection and Go GIL |
| 70 | qwen2:1.5b-instruct | 65 | partial | All four have pros and cons but Go interpreted and Forth by Don Knuth are wrong |
| 71 | qwen2:1.5b-instruct-q4_0 | 65 | partial | All four covered but wrongly labels Go low-level and Forth readable |
| 72 | stablelm2:1.6b-zephyr-q3_K_L | 65 | partial | All four covered but Go popularity decline and various vague claims are weak |
| 73 | yi-coder:1.5b-chat-q4_1 | 65 | partial | All four covered but errors include Go pattern matching from C# and C memory model claims |
| 74 | yi-coder:1.5b | 60 | partial | All four covered briefly but Forth scripting and Rust JIT interpreter claims are wrong |
| 75 | tinyllama:1.1b-chat-v0.6-q6_K | 58 | partial | Covers all four but several claims are wrong such as Go being functional and slow |
| 76 | deepseek-coder:1.3b-instruct-q5_0 | 55 | partial | All four covered but contains major false claims like Go being the slowest language |
| 77 | granite4:350m | 55 | partial | All four covered but significant errors like Go no GC and Forth garbage collection |
| 78 | qwen2:1.5b-instruct-q3_K_M | 55 | partial | All four have pros and cons but Forth history is fabricated and C is mischaracterized |
| 79 | yi-coder:1.5b-chat-q4_K_S | 55 | partial | All four covered briefly but C is wrongly called high-level memory-safe and inefficient |
| 80 | deepseek-coder:1.3b | 50 | partial | All four listed but pros and cons contradict themselves and wrongly call Rust uncompiled |
| 81 | qwen2.5-coder:1.5b-base-q4_K_M | 50 | partial | Descriptions only with no clear pros and cons and several type errors |
| 82 | reader-lm:latest | 50 | partial | All four listed but contradictory duplicated bullets and poor accuracy |
| 83 | llama3.2:1b-instruct-q4_0 | 45 | partial | Forth section is actually Fortran so Forth is missing though Go C and Rust are detailed |
| 84 | qwen2.5-coder:1.5b-base-q3_K_M | 45 | partial | Prose descriptions only with no explicit pros and cons and repeats itself |
| 85 | tinydolphin:1.1b-v2.8-q4_1 | 45 | partial | Discusses all four by dimensions but many claims are inaccurate and lacks clear pros and cons |
| 86 | tinydolphin:1.1b-v2.8-q5_K_S | 45 | partial | All four described generically with no clear pros and cons and wrong C and Rust typing claims |
| 87 | tinydolphin:1.1b-v2.8-q6_K | 45 | partial | Terse table covers all four but many entries are vague or wrong like Forth scientific computing |
| 88 | sailor2:1b-chat-q4_K_M | 42 | partial | All four attempted but heavy inaccuracies such as Go being C++17 and complex |
| 89 | qwen:1.8b-chat-v1.5-q3_K_S | 40 | partial | Omits Forth and substitutes Fortran with no clear pros and cons structure |
| 90 | qwen2-math:1.5b-instruct | 35 | partial | Fabricates Go as dynamic JIT language and inserts Pascal instead of focusing on Rust |
| 91 | qwen2-math:1.5b-instruct-q4_K_M | 35 | partial | All four attempted but many fabricated claims such as dynamic Go and Forth machine code |
| 92 | tinyllama:1.1b-chat-v0.6-q4_K_M | 35 | partial | Lists attributes rather than pros and cons and sprawls into many repeated languages |
| 93 | tinyllama:1.1b-chat-v1-q6_K | 35 | partial | Forth is replaced by Fortran and content is generic repeated lists |
| 94 | internlm2:1.8b-chat-v2.5-q3_K_S | 32 | partial | All four listed but extremely thin and self-contradictory runtime and garbage collection claims |
| 95 | qwen2-math:1.5b | 30 | partial | All four present but garbled repeated template text with little accurate substance |
| 96 | qwen2-math:1.5b-instruct-q3_K_L | 30 | partial | All four attempted but heavily fabricated claims about Go Forth and C |
| 97 | qwen:1.8b-text-v1.5-q3_K_S | 30 | partial | Repeats almost identical generic pros and cons for every language with duplicates |
| 98 | tinyllama:1.1b-chat-v1-q4_K_S | 30 | partial | Forth is replaced by Fortran and Rust is duplicated with inaccurate claims |
| 99 | tinyllama:1.1b-chat-v1-q5_K_S | 30 | partial | Forth is replaced by Fortran and mostly repeated generic lists |
| 100 | reader-lm:1.5b-q3_K_L | 10 | incorrect | Long repetitive metric lists with nonsense and no useful pros and cons |
| 101 | reader-lm:1.5b-q4_0 | 5 | incorrect | Only restates the prompt with no comparison or pros and cons |
| 102 | llama-guard3:1b-q4_0 | 0 | incorrect | Response is only safe and does not address the prompt |
| 103 | llama-guard3:1b-q4_K_M | 0 | incorrect | Response is only unsafe S1 and does not answer the prompt |
| 104 | llama-guard3:1b-q4_K_S | 0 | incorrect | Response is only unsafe S1 and does not answer the prompt |
| 105 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Output is gibberish repeating the value and gives no comparison |

## Ungradable

- reader-lm:1.5b - Model errored with no response output
- qwen2.5-coder:1.5b-base-q4_0 - Model errored with no response output
- qwen2.5-coder:1.5b-base-q3_K_L - Model errored with no response output
- qwen2.5:1.5b-instruct-q3_K_S - Model errored with no response output
