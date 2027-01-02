# Evaluation report - ai-results/365/results/ollama-run-20261230-081054701-0967-outputs

Generated 2027-01-01T10:08:22 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261230-081054701-0967-outputs`
- Prompt: make a comparison between Rust, C, Erlang, Python, V and Forth and summarize pros and cons
- Graded: 46, ungradable: 6
- Average score: 52.4
- Verdicts: correct 1, incorrect 6, partial 39

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5:1.5b-instruct-q4_0 | 85 | correct | Accurate pros and cons for all six with only trivial wording slips |
| 2 | qwen2.5-coder:1.5b-base-q4_K_S | 82 | partial | Accurate comprehensive comparison with only minor slips (Forth called high-level; V scalability) |
| 3 | qwen2.5:1.5b-instruct-q3_K_L | 78 | partial | Clear coverage of all six with minor errors (C called high-level; Forth not compiled) |
| 4 | granite3.1-moe:1b-instruct-q5_K_S | 76 | partial | All six well structured with some real errors (Rust generational GC; Erlang strongly typed) |
| 5 | granite3-moe:1b-instruct-q5_K_S | 75 | partial | Clean concise pros and cons for all six with only minor errors (V assembly-like; Erlang community) |
| 6 | qwen2.5:1.5b-instruct-q4_K_S | 74 | partial | Strong coverage of all six with a few errors (Python memory leaks; V not for performance work) |
| 7 | granite3-moe:1b-instruct-q5_0 | 70 | partial | Concise and mostly sound for all six with minor errors (Erlang JVM-like architecture) |
| 8 | llama3.2:1b-instruct-q5_K_M | 70 | partial | All six covered well but V called stack-based and Forth called an assembly language |
| 9 | qwen2.5-coder:1.5b-instruct-q3_K_L | 68 | partial | All six in good detail but errors (V uses Erlang concurrency; Forth large community; tooling cons inverted) |
| 10 | qwen2:1.5b-instruct-q4_0 | 68 | partial | Coherent coverage of all six with a few questionable claims (Rust performance disadvantage) |
| 11 | deepseek-coder:1.3b-instruct-q4_K_M | 65 | partial | Balanced concise coverage but thin on V/Forth and some questionable claims (Rust less readable than C) |
| 12 | llama3.2:1b-instruct-q5_0 | 63 | partial | Detailed coverage but V wrongly called a Visual Basic dialect and Forth pros invented |
| 13 | qwen2.5-coder:1.5b-base-q3_K_L | 62 | partial | Table covers all six but errors (no GC for Python; V garbage-collected; duplicated filler) |
| 14 | qwen2.5-coder:1.5b-instruct-q4_K_S | 62 | partial | All six in detail but many errors (Erlang statically typed/no GC; V ownership; Forth auto memory) |
| 15 | yi-coder:1.5b-chat-q4_K_S | 62 | partial | Concise accurate coverage of all six with a few errors (Rust garbage collector; V text apps; Forth slow) |
| 16 | llama3.2:1b-instruct-q5_1 | 60 | partial | All six but significant errors (Rust limits concurrency; Erlang statically typed; V VM-based) |
| 17 | llama3.2:1b-instruct-q5_K_S | 60 | partial | All six with code samples but errors (Rust limited concurrency; V/Forth generic stock claims) |
| 18 | qwen2-math:1.5b | 60 | partial | All six covered but V mislabeled Visual Basic and some weak pros/cons |
| 19 | smollm:1.7b-instruct-v0.2-q3_K_L | 60 | partial | Good pros and cons but states five languages and omits V; Forth inaccuracies |
| 20 | stablelm2:1.6b-chat-q3_K_L | 60 | partial | Adds C++ unnecessary; errors (C dynamic typing; Erlang shared memory) but broadly useful |
| 21 | yi-coder:1.5b-chat-q4_0 | 60 | partial | All six covered sensibly but V misdescribed as ML/Scheme language and some off claims |
| 22 | smollm2:1.7b-instruct-q3_K_L | 58 | partial | All six present but repetitive and partly wrong (Forth multi-paradigm; Python steep learning curve) |
| 23 | stablelm2:1.6b-zephyr-q3_K_L | 58 | partial | Covers all six concisely but several errors (Rust brute force attacks; Rust slower than Python) |
| 24 | yi-coder:1.5b | 58 | partial | All six but shaky claims (Rust slower due to compilation; C slow; Erlang low learning curve) |
| 25 | deepseek-coder:1.3b-instruct-q5_0 | 57 | partial | All six but false claims (C excellent safety; C slower than Python; V slower than Python) |
| 26 | qwen2-math:1.5b-instruct | 55 | partial | All six covered briefly with errors (Cilk model; V slow; Forth slow memory management) |
| 27 | qwen2.5-coder:1.5b-instruct-q4_0 | 55 | partial | Table covers all six but almost every con repeats steeper learning curve/fewer libraries than Rust |
| 28 | qwen2:1.5b-instruct-q4_K_S | 55 | partial | All six covered with errors (C not statically typed; C slow; Forth memory safety; V complex) |
| 29 | yi-coder:1.5b-chat | 55 | partial | Aspect-based comparison covering all six but no clear pros/cons and contradictory performance claims |
| 30 | deepseek-coder:1.3b-instruct-q5_K_S | 50 | partial | All six covered but many falsehoods (C directly interpretable/high-level; Forth slow; V GUI) |
| 31 | granite3.1-moe:1b-instruct-q5_0 | 48 | partial | Omits V entirely and misstates Forth (OOP/high-level abstractions and built-in concurrency) |
| 32 | qwen2-math:1.5b-instruct-q4_0 | 48 | partial | All six but garbled text and copied claims (V functional; Forth procedural with concurrency) |
| 33 | qwen2-math:1.5b-instruct-q4_K_S | 45 | partial | All six but padded with repeated steep-learning-curve entries and some false pros |
| 34 | qwen2.5-coder:1.5b-base-q4_0 | 45 | partial | Tables cover all six but many factual errors (C slow and dynamically typed; Python statically typed) |
| 35 | qwen2:1.5b-instruct | 45 | partial | Covers all six but generic with major errors (C strong typing; V slow; Forth large community/concurrency) |
| 36 | reader-lm:1.5b-q4_0 | 45 | partial | Descriptive only without real pros/cons; invents origins for C/V/Forth |
| 37 | yi-coder:1.5b-chat-q4_1 | 45 | partial | All six but frequent contradictions (Rust GC and not for systems programming; Forth not real-time) |
| 38 | qwen2-math:1.5b-instruct-q3_K_L | 42 | partial | All six but duplicated V/Forth entries and many inaccuracies plus stray boxed final answer |
| 39 | tinyllama:1.1b-chat-v0.6-q6_K | 42 | partial | All six discussed but largely inaccurate (Rust lacks type checking; Python strong concurrency; V VM) |
| 40 | tinydolphin:1.1b-v2.8-q6_K | 38 | partial | Short essay omitting V and Forth and giving no structured pros and cons |
| 41 | reader-lm:1.5b-q3_K_L | 25 | incorrect | Omits V and contains gross factual errors plus pros/cons lists that contradict themselves |
| 42 | tinyllama:1.1b-chat-v1-q6_K | 12 | incorrect | Compares Ruby on Rails and C++ instead of Rust and C and invents Forthea |
| 43 | deepseek-coder:1.3b-instruct-q4_1 | 5 | incorrect | Refuses to provide the comparison |
| 44 | qwen:1.8b-text-v1.5-q2_K | 5 | incorrect | Off-task gibberish about 10 words and 10 advantages |
| 45 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is the single word safe and fails the task |
| 46 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is the single word safe and fails the task |

## Ungradable

- reader-lm:1.5b-q4_K_S - Model errored with repetition loop; no usable output
- reader-lm:latest - Model errored with repetition loop; no usable output
- reader-lm:1.5b - Model errored with repetition loop; no usable output
- qwen2:1.5b - Model errored with repetition loop; no usable output
- internlm2:1.8b-chat-v2.5-q3_K_S - Model errored with repetition loop; no usable output
- qwen2:1.5b-instruct-q3_K_L - Model errored with repetition loop; no usable output
