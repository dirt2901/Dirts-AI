# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-210103624-fbf3-outputs

Generated 2027-01-01T23:26:20 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-210103624-fbf3-outputs`
- Prompt: make a comparison between Rust, C, Erlang, Python, V and Forth and summarize pros and cons
- Template snapshot: `eval-template.md` (canonical key `compare-langs-6-519d1f4d`, version 1)
- Graded: 47, ungradable: 5
- Average score: 51.1
- Verdicts: correct 5, incorrect 4, partial 38

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_K_S | 84 | correct | Clear pros and cons table covering all six accurately across dimensions, with only minor V quirks. |
| 2 | smollm:1.7b-instruct-v0.2-q3_K_L | 80 | correct | Covers all six with fair pros and cons and clear trade-offs; minor sloppiness in the summary table. |
| 3 | llama3.2:1b-instruct-q5_1 | 78 | correct | Strong, balanced pros and cons for all six, though V is wrongly described as an early low-level assembly language. |
| 4 | qwen2.5:1.5b-instruct-q4_K_S | 77 | correct | Covers all six with concrete pros and cons and mostly fair characterization; minor errors on V and Forth. |
| 5 | qwen2.5:1.5b-instruct-q3_K_L | 76 | correct | All six with detailed pros and cons and coherent trade-offs; minor errors on C and V details. |
| 6 | granite3-moe:1b-instruct-q5_K_S | 74 | partial | All six with summaries, but errors such as calling C slow and claiming Erlang lacks exception handling. |
| 7 | llama3.2:1b-instruct-q5_K_M | 74 | partial | Strong pros and cons for most, but V entry contains false claims (no C interop, limited performance). |
| 8 | qwen2.5-coder:1.5b-instruct-q4_0 | 72 | partial | Comprehensive on all six but several errors (Erlang manual memory, Python fast, all statically typed/compiled). |
| 9 | stablelm2:1.6b-zephyr-q3_K_L | 72 | partial | Covers all six, mostly fair, but V and Forth entries are vague and inaccurate. |
| 10 | yi-coder:1.5b | 72 | partial | All six with pros and cons, but several inaccuracies (C stdlib concurrency, Python stdlib smaller, V steep/Forth inefficient). |
| 11 | qwen2.5-coder:1.5b-instruct-q4_K_S | 68 | partial | Detailed pros and cons for all six, but errors (Python manual memory, Forth fast/rich ecosystem, Rust manual memory). |
| 12 | qwen2.5:1.5b-instruct-q4_0 | 68 | partial | Concise pros and cons for all six, but errors (C lacks type system, Erlang low-level, V dynamic typing). |
| 13 | granite3.1-moe:1b-instruct-q5_0 | 62 | partial | Covers all six, but V is misidentified as Verilog and several entries are repetitive. |
| 14 | qwen2.5-coder:1.5b-base-q4_0 | 62 | partial | Structured pros and cons for all six, but errors (Rust GC, C high-level, Erlang no GC, Forth). |
| 15 | qwen2.5-coder:1.5b-instruct-q3_K_L | 62 | partial | All six briefly covered, but shallow and with errors (Python lacks concurrency, V functional, Forth slow). |
| 16 | yi-coder:1.5b-chat-q4_0 | 62 | partial | All six with pros and cons, but wrong claims (C slower than Python/Rust, Erlang poor multithreading, Python abstraction). |
| 17 | yi-coder:1.5b-chat-q4_K_S | 62 | partial | All six structured, but claims C slower than Python, V is an assembly language, and Forth claims are contradictory. |
| 18 | deepseek-coder:1.3b-instruct-q5_K_S | 60 | partial | Covers all six with pros and cons but several inaccuracies (V as C subset, Rust/C speed claims, Forth). |
| 19 | yi-coder:1.5b-chat | 60 | partial | Covers all six, but many factual errors (Rust JIT/GC, C object-oriented, Erlang domain-specific, Forth). |
| 20 | deepseek-coder:1.3b-instruct-q4_1 | 58 | partial | All six covered but multiple errors (V compiles to bytecode, Forth strongly typed, Python complex syntax). |
| 21 | llama3.2:1b-instruct-q5_0 | 56 | partial | Covers all six but misidentifies V as Visual Basic, misattributes Forth, and has contradictions. |
| 22 | deepseek-coder:1.3b-instruct-q4_K_M | 55 | partial | All six covered but thin and with errors (Erlang slower/less mature than Python, Python hard for beginners). |
| 23 | deepseek-coder:1.3b-instruct-q5_0 | 55 | partial | All six pros and cons but errors (C slow/non-portable, V Lisp syntax, Python interpreted faster). |
| 24 | llama3.2:1b-instruct-q5_K_S | 55 | partial | Covers all six, but V described as Lisp dialect and Forth fabricated with automatic memory/fault tolerance. |
| 25 | qwen2-math:1.5b | 52 | partial | All six with pros and cons, but C given ownership/borrowing, V misread as vectorized, generic cons. |
| 26 | smollm2:1.7b-instruct-q3_K_L | 50 | partial | All six with pros and cons but mostly generic repeated cons; V invented as Valve language. |
| 27 | granite3-moe:1b-instruct-q5_0 | 48 | partial | Pros and cons for all six but V misidentified as Verilog, Python listed twice, C called memory-safe. |
| 28 | qwen2-math:1.5b-instruct-q3_K_L | 48 | partial | Lists pros and cons for all six but buzzwordy with errors (Python lacks GC, Erlang license, V and Forth identical). |
| 29 | qwen2-math:1.5b-instruct-q4_K_S | 48 | partial | All six with pros and cons but V misidentified as Visual Basic and many errors (Erlang rentals, Python compiled). |
| 30 | reader-lm:1.5b-q4_0 | 48 | partial | Very brief overview with no real pros/cons; V misidentified as functional language for scientific computing. |
| 31 | stablelm2:1.6b-chat-q3_K_L | 48 | partial | Long answer but V fabricated as a virtual machine, Erlang/Python details wrong, and much generic filler. |
| 32 | tinydolphin:1.1b-v2.8-q6_K | 48 | partial | Brief blurbs with some trade-offs, but C attributed to Stroustrup, V and Forth descriptions almost identical. |
| 33 | yi-coder:1.5b-chat-q4_1 | 45 | partial | Descriptions for all six but V taken as Visual Basic and most languages lack cons. |
| 34 | qwen2.5-coder:1.5b-base-q3_K_L | 42 | partial | Comparative table for all six but many wrong ratings (C medium, Erlang very high, V interpreted, Forth functional). |
| 35 | qwen2:1.5b | 42 | partial | Descriptive overview only, no pros and cons; V, Forth and Rust origins/characterizations wrong. |
| 36 | qwen2:1.5b-instruct-q4_K_S | 42 | partial | Generic pros and cons for five languages; Forth omitted entirely and V copied from Erlang. |
| 37 | qwen2-math:1.5b-instruct-q4_0 | 40 | partial | Covers all six but full of errors (Rust JIT and slow, V vector processing, most languages called new). |
| 38 | qwen2:1.5b-instruct-q4_0 | 40 | partial | All six listed with pros and cons but generic and many errors (Erlang inventor, Python no concurrency, invented V/Forth). |
| 39 | qwen2:1.5b-instruct-q3_K_L | 38 | partial | All six listed but pros/cons are swapped or missing and many claims are generic or wrong. |
| 40 | reader-lm:1.5b | 28 | partial | Short vague answer with no pros/cons; claims V is a Forth dialect and others are C-family. |
| 41 | tinyllama:1.1b-chat-v0.6-q6_K | 26 | partial | Generic grouped claims about all languages (all concurrent/compiled/functional) with no per-language pros and cons. |
| 42 | qwen2:1.5b-instruct | 25 | partial | Only discusses Rust; omits the other five languages. |
| 43 | tinyllama:1.1b-chat-v1-q6_K | 25 | partial | Compares wrong set (Python, Ruby, C, Fortran, Rust, C++, Java) and omits Erlang, V and Forth. |
| 44 | internlm2:1.8b-chat-v2.5-q3_K_S | 8 | incorrect | Repetitive filler; cons restate praise and no meaningful per-language comparison. |
| 45 | qwen2.5-coder:1.5b-base-q4_K_S | 5 | incorrect | Asks a clarifying question and provides no comparison. |
| 46 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only the word safe; no comparison. |
| 47 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only the word safe; no comparison. |

## Ungradable

- reader-lm:1.5b-q4_K_S - Guardrail repetition-loop error, no response produced.
- reader-lm:latest - Guardrail repetition-loop error, no response produced.
- qwen2-math:1.5b-instruct - Guardrail repetition-loop error, no response produced.
- reader-lm:1.5b-q3_K_L - Guardrail repetition-loop error, no response produced.
- qwen:1.8b-text-v1.5-q2_K - Guardrail repetition-loop error, no response produced.
