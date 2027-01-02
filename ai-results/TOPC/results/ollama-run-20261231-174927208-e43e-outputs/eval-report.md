# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-174927208-e43e-outputs

Generated 2027-01-01T23:10:33 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-174927208-e43e-outputs`
- Prompt: compare programming languages Go, Forth, C, Rust and list pros and cons for each
- Template snapshot: `eval-template.md` (canonical key `compare-langs-4-beab15a2`, version 1)
- Graded: 78, ungradable: 12
- Average score: 55.9
- Verdicts: correct 10, incorrect 8, partial 60

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b-it-q4_K_M | 89 | correct | Strong accurate coverage of all four with detailed pros and cons; minor C attribution error. |
| 2 | gemma3:1b | 87 | correct | Strong accurate detailed comparison of all four; minor Forth attribution error. |
| 3 | qwen2.5-coder:1.5b-instruct-q3_K_L | 80 | correct | Detailed mostly accurate pros and cons for all four. |
| 4 | qwen3:0.6b-q8_0 | 80 | correct | Concise accurate pros and cons for all four. |
| 5 | granite3.1-moe:1b-instruct-q4_K_M | 78 | correct | Clear accurate pros and cons for all four; minor C wording. |
| 6 | granite3.1-moe:1b-instruct-q4_K_S | 78 | correct | Clear accurate pros and cons for all four; minor tangent. |
| 7 | granite3.1-moe:1b-instruct-q5_K_S | 78 | correct | Clear accurate pros and cons for all four; minor C performance claim. |
| 8 | granite3-moe:1b-instruct-q5_K_S | 77 | correct | Clear mostly accurate pros and cons for all four. |
| 9 | granite3-moe:1b-instruct-q3_K_L | 76 | correct | Concise accurate pros and cons for all four; minor community claim. |
| 10 | granite3.1-moe:1b-instruct-q3_K_L | 75 | correct | Concise accurate pros and cons for all four with minor C wording issue. |
| 11 | deepseek-coder:1.3b-instruct-q5_K_S | 72 | partial | All four covered reasonably but includes some inaccuracies and mislabeled portability. |
| 12 | granite3-moe:1b-instruct-q3_K_M | 72 | partial | All four covered accurately in brief but thin and odd Forth summary. |
| 13 | qwen2.5-coder:1.5b-instruct-q3_K_S | 72 | partial | All four covered decently but errors on Rust low-level limits and Go self-reference. |
| 14 | deepseek-coder:1.3b-instruct-q5_0 | 70 | partial | All four covered and mostly reasonable with some inaccuracies on Go and Rust. |
| 15 | granite3-moe:1b-instruct-q4_1 | 70 | partial | All four covered with errors such as Go lacks static typing and C lacks dynamic memory management. |
| 16 | granite4:350m | 70 | partial | All four covered mostly accurately but wrongly says Rust has garbage collection. |
| 17 | llama3.2:1b-instruct-q3_K_M | 70 | partial | All four covered with some wrong claims on Forth concurrency and C speed. |
| 18 | llama3.2:1b-instruct-q5_K_S | 70 | partial | Good coverage of all four but wrongly credits Rust with garbage collection. |
| 19 | qwen2.5:1.5b-instruct-q3_K_M | 70 | partial | All four covered and mostly accurate but wrongly says Rust has garbage collection. |
| 20 | qwen2.5:1.5b-instruct-q4_K_S | 70 | partial | All four covered but several questionable claims on Go type safety and Rust concurrency. |
| 21 | qwen2:1.5b-instruct | 70 | partial | All four covered concisely with reasonable points but some thin/inaccurate claims. |
| 22 | granite3-moe:1b-instruct-q5_0 | 68 | partial | All four covered with errors such as Go limited concurrency and C no static typing. |
| 23 | granite3.1-moe:1b-instruct-q5_0 | 68 | partial | All four covered with errors on C speed and Rust automatic memory management. |
| 24 | llama3.2:1b-instruct-q4_K_M | 68 | partial | All four with examples but some errors on Forth description and Rust concurrency. |
| 25 | llama3.2:1b-instruct-q4_K_S | 68 | partial | All four covered with errors such as Rust by Google and C lacks type checking. |
| 26 | qwen2.5-coder:1.5b-base-q4_K_S | 68 | partial | All four with useful points but inaccuracies on Forth typing and C community. |
| 27 | qwen2.5:1.5b-instruct-q3_K_L | 68 | partial | All four covered with errors such as Forth garbage collection and Rust memory management. |
| 28 | qwen2:1.5b-instruct-q4_K_S | 68 | partial | All four covered with errors like large community as Go con and C efficiency. |
| 29 | stablelm2:1.6b-chat-q3_K_L | 68 | partial | All four covered with errors on C types/libraries and Rust interoperability. |
| 30 | yi-coder:1.5b | 68 | partial | All four covered with errors such as Rust garbage collected and less efficient. |
| 31 | yi-coder:1.5b-chat-q4_0 | 68 | partial | Covers all four with useful points but includes inaccurate history and questionable claims. |
| 32 | qwen2.5-coder:1.5b-instruct-q4_K_S | 67 | partial | All four covered with errors such as Go dynamic typing and C garbage collector. |
| 33 | qwen2:1.5b | 66 | partial | All four covered with questionable speed claims and extra C++ entry. |
| 34 | deepseek-coder:latest | 65 | partial | All four covered with some errors on Go stdlib and C footprint. |
| 35 | granite3.1-moe:1b-instruct-q3_K_M | 62 | partial | All four covered with some errors such as C slower than Go and duplicated Rust section. |
| 36 | llama3.2:1b-instruct-q5_1 | 62 | partial | All four covered with errors such as Go limited concurrency and Rust low-level limits. |
| 37 | qwen2.5-coder:1.5b-instruct-q4_0 | 62 | partial | All four covered but several inaccurate claims such as Forth memory overhead and C/Rust runtime overhead. |
| 38 | smollm:1.7b-instruct-v0.2-q3_K_S | 62 | partial | All four covered with Go/Rust GC contradictions and duplicated C++. |
| 39 | qwen2:1.5b-instruct-q3_K_L | 60 | partial | All four covered and generally reasonable but thin and generic. |
| 40 | qwen2:1.5b-instruct-q3_K_M | 60 | partial | All four covered but thin and contradictory such as Rust slowness. |
| 41 | llama3.2:1b-instruct-q5_0 | 58 | partial | All four covered but several errors such as Go limited concurrency and Rust limits. |
| 42 | qwen2.5-coder:1.5b-base-q3_K_L | 58 | partial | All four covered but uneven and contradictory on Go concurrency/GC and C speed. |
| 43 | yi-coder:1.5b-chat-q4_K_S | 58 | partial | All four covered with errors such as Go GIL and Rust garbage collection. |
| 44 | deepseek-coder:1.3b-instruct-q4_0 | 55 | partial | All four covered with errors such as Go no static typing and C objects/classes. |
| 45 | deepseek-coder:1.3b-instruct-q4_K_M | 55 | partial | All four covered but Go GC contradiction and implausible Forth claim. |
| 46 | llama3.2:1b-instruct-q4_1 | 55 | partial | All four covered but contradictions on Go concurrency and Rust limits. |
| 47 | yi-coder:1.5b-chat | 55 | partial | All four listed with brief pros/cons but several inaccuracies and boilerplate. |
| 48 | llama3.2:1b-instruct-q3_K_L | 52 | partial | All four covered with errors like Go lacks GC and Forth widely adopted. |
| 49 | llama3.2:1b-instruct-q4_0 | 52 | partial | All four covered with errors such as Forth not a language and Rust dynamic typing. |
| 50 | qwen2-math:1.5b-instruct-q4_K_S | 52 | partial | All four covered with some errors such as Go JIT and Forth large code. |
| 51 | qwen2.5:1.5b-instruct-q3_K_S | 52 | partial | All four covered but many errors including IoT claims and Rust complexity. |
| 52 | qwen2:1.5b-instruct-q4_0 | 52 | partial | All four covered but errors such as Go dynamic typing and Rust not cross-platform. |
| 53 | qwen2.5-coder:1.5b-base-q3_K_M | 50 | partial | All four covered but generic and inaccurate such as Forth/C having no runtime errors. |
| 54 | yi-coder:1.5b-chat-q3_K_L | 50 | partial | All four covered with wrong claims such as Go no GC and Rust weak library support. |
| 55 | deepseek-coder:1.3b-instruct-q4_1 | 48 | partial | All four covered but wrong claims on Rust suitability and C performance. |
| 56 | deepseek-coder:1.3b-instruct | 45 | partial | All four covered with wrong claims like Forth Lisp-like and C automatic memory management. |
| 57 | deepseek-coder:1.3b-instruct-q4_K_S | 45 | partial | All four covered with wrong C/Rust claims and misplaced cons. |
| 58 | stablelm2:1.6b-zephyr-q3_K_L | 45 | partial | All four covered but many errors on C memory safety and Rust low-level suitability. |
| 59 | qwen2.5-coder:1.5b-instruct-q3_K_M | 42 | partial | All four covered with contradictions and errors such as Rust GC and C no type system. |
| 60 | smollm2:1.7b-instruct-q3_K_L | 42 | partial | All four covered but repetitive and garbled with little accurate detail. |
| 61 | yi-coder:1.5b-chat-q4_1 | 42 | partial | Covers all four but wrongly claims C is slower than Java/Python and poor for systems. |
| 62 | qwen2-math:1.5b | 40 | partial | All four covered but many errors such as Go and Rust dynamic typing. |
| 63 | tinydolphin:1.1b-v2.8-q6_K | 40 | partial | Mentions all four but mostly generic features without clear pros and cons. |
| 64 | qwen2-math:1.5b-instruct-q3_K_L | 38 | partial | All four covered but generic repetitive and inaccurate including Go JIT. |
| 65 | qwen2-math:1.5b-instruct-q4_0 | 38 | partial | All four covered but generic contradictory pros and cons. |
| 66 | sailor2:1b-chat-q4_K_M | 38 | partial | Covers four but vague and inaccurate such as C as Common C++ and odd Rust claims. |
| 67 | tinydolphin:1.1b-v2.8-q5_K_S | 38 | partial | Minimal table covers all four but many wrong terse claims and filler. |
| 68 | deepseek-coder:instruct | 35 | partial | All four covered but contradictory and wrong C/Rust safety claims. |
| 69 | tinydolphin:1.1b-v2.8-q4_1 | 35 | partial | All four covered but generic fabricated claims and duplicated Rust. |
| 70 | tinyllama:1.1b-chat-v0.6-q4_K_M | 35 | partial | Lists all four but misses cons for Forth/Rust and adds off-target languages. |
| 71 | smollm2:360m | 32 | incorrect | Severe errors such as Go manual memory via goroutines and Rust garbage collection. |
| 72 | deepseek-coder:1.3b | 30 | incorrect | Pervasive factual errors including Forth as Lisp and Go/C slower than Python. |
| 73 | tinyllama:1.1b-chat-v1-q6_K | 30 | incorrect | Missing Forth substituted by Fortran and mostly generic filler. |
| 74 | qwen2-math:1.5b-instruct | 28 | incorrect | Fabricated claims including Go JIT/OO and commercial Forth/C/Rust. |
| 75 | reader-lm:latest | 20 | incorrect | Fragmentary repetitive output fails to give pros and cons for each language. |
| 76 | llama-guard3:1b-q4_0 | 0 | incorrect | Only output is safe; fails task. |
| 77 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is off-topic text unsafe S1. |
| 78 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Only a generic meta-sentence with no language pros or cons. |

## Ungradable

- reader-lm:1.5b-q4_K_S - Guardrail repetition error with no response.
- reader-lm:1.5b-q4_0 - Guardrail repetition error with no response.
- reader-lm:1.5b - Guardrail repetition error with no response.
- qwen2.5:1.5b-instruct-q4_0 - Guardrail repetition error with no response.
- qwen2.5-coder:1.5b-base-q4_0 - Guardrail repetition error with no response.
- smollm:1.7b-instruct-v0.2-q3_K_L - Guardrail repetition error with no response.
- llama3.2:1b-instruct-q5_K_M - Guardrail repetition error with no response.
- tinyllama:1.1b-chat-v0.6-q6_K - Guardrail repetition error with no response.
- internlm2:1.8b-chat-v2.5-q3_K_S - Guardrail repetition error with no response.
- qwen:1.8b-text-v1.5-q2_K - Guardrail repetition error with no response.
- tinyllama:1.1b-chat-v1-q5_K_S - Guardrail repetition error with no response.
- tinyllama:1.1b-chat-v1-q4_K_S - Guardrail repetition error with no response.
