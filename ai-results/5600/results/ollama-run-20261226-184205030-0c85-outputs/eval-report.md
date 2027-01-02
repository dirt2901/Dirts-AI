# Evaluation report - ai-results/5600/results/ollama-run-20261226-184205030-0c85-outputs

Generated 2027-01-01T10:31:25 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261226-184205030-0c85-outputs`
- Prompt: make a comparison between Rust, C, Erlang, Python, V and Forth and summarize pros and cons
- Graded: 112, ungradable: 3
- Average score: 56.8
- Verdicts: correct 28, incorrect 21, partial 63

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3-dense:2b-instruct-q2_K | 90 | correct | Concise accurate pros/cons for all six with a clear comparative summary |
| 2 | gemma3:1b-it-q8_0 | 88 | correct | Detailed accurate comparison with strong pros/cons and framing |
| 3 | gemma3:1b-it-qat | 88 | correct | Detailed accurate comparison of Rust/C and pros/cons; strong overall |
| 4 | granite3-moe:1b-instruct-q5_1 | 88 | correct | Concise, accurate coverage of all six languages with pros/cons and summary |
| 5 | granite3.1-moe:1b-instruct-q5_0 | 88 | correct | Accurate detailed comparison with strong pros/cons for each language |
| 6 | smollm:1.7b-instruct-v0.2-q4_K_S | 86 | correct | Accurate coverage of languages with solid pros/cons and comparison structure |
| 7 | falcon3:1b-instruct-q4_K_M | 85 | correct | Detailed accurate comparison with design goals, features, ecosystem, and applications |
| 8 | llama3.2:1b-instruct-q5_K_S | 85 | correct | Accurate detailed pros/cons and comparison for all six languages |
| 9 | qwen2.5-coder:1.5b-base-q4_K_M | 85 | correct | Accurate detailed comparison; pros/cons sensible (minor prompt bleed at start) |
| 10 | qwen2.5-coder:1.5b-instruct | 85 | correct | Accurate detailed pros/cons and comparison; minor quibbles |
| 11 | qwen2.5-coder:1.5b-instruct-q4_1 | 85 | correct | Accurate detailed pros/cons and comparison for the languages |
| 12 | qwen:1.8b-chat-v1.5-q3_K_S | 85 | correct | Detailed accurate comparison with strong pros/cons |
| 13 | qwen2.5-coder:1.5b-base-q4_K_S | 84 | correct | Accurate well-structured comparison with solid pros/cons |
| 14 | qwen2.5:1.5b-instruct-q3_K_L | 84 | correct | Accurate comprehensive comparison with good pros/cons for each language |
| 15 | smollm:1.7b-instruct-v0.2-q4_K_M | 84 | correct | Accurate detailed pros/cons for each language with sensible comparison |
| 16 | stablelm2:zephyr | 84 | correct | Accurate comparison with sensible pros/cons for all languages |
| 17 | qwen2.5-coder:1.5b-instruct-q4_K_M | 83 | correct | Accurate detailed pros/cons with solid comparison |
| 18 | qwen2.5:1.5b | 83 | correct | Accurate comparison with clear pros/cons; minor platform claim |
| 19 | granite3-moe:1b-instruct-q5_K_M | 82 | correct | Concise accurate coverage of all six; minor error calling Forth strongly typed |
| 20 | qwen2.5-coder:1.5b-base-q3_K_L | 82 | correct | Accurate comparison with good pros/cons for the languages |
| 21 | qwen2.5-coder:1.5b-instruct-q4_K_S | 82 | correct | Detailed accurate comparison; minor GC wording slip |
| 22 | qwen2.5:1.5b-instruct-q4_1 | 82 | correct | Accurate concise comparison with clear pros/cons for all languages |
| 23 | qwen2.5:1.5b-instruct-q4_K_M | 82 | correct | Accurate comparison with solid pros/cons; minor quibbles on speed |
| 24 | stablelm2:1.6b-zephyr | 82 | correct | Accurate detailed pros/cons; solid comparison |
| 25 | stablelm2:chat | 82 | correct | Accurate comparison with clear pros/cons and use cases |
| 26 | qwen2.5-coder:1.5b-base-q4_1 | 80 | correct | Accurate comparison after initial prompt bleed; good pros/cons |
| 27 | qwen:1.8b-chat-q3_K_S | 80 | correct | Accurate prose descriptions with pros/cons; concise but complete |
| 28 | stablelm2:1.6b-chat-q4_0 | 80 | correct | Accurate and careful comparison of the languages with sensible pros/cons |
| 29 | deepseek-coder:1.3b-instruct-q4_K_M | 75 | partial | Concise and mostly accurate for all six but wrong claim that C is slow |
| 30 | granite3-moe:1b-instruct-q5_0 | 75 | partial | Concise mostly accurate but errors (C slower, Erlang Unix-only) |
| 31 | granite3-moe:1b-instruct-q5_K_S | 75 | partial | Concise good coverage but wrongly attributes RPN to V |
| 32 | qwen2.5-coder:1.5b-instruct-q3_K_L | 75 | partial | Good content but errors (C no concurrency, C verbose) limit accuracy |
| 33 | smollm2:1.7b-instruct-q3_K_L | 75 | partial | Concise accurate for five languages but wrong/contradictory Forth claims |
| 34 | stablelm2:1.6b-chat-q3_K_L | 75 | partial | Good comparison but labels V as 'Virtual' and some imprecision |
| 35 | granite3.1-moe:1b-instruct-q5_K_M | 72 | partial | Detailed accurate pros/cons but mislabels V as Verilog |
| 36 | qwen2.5-coder:1.5b-base-q4_0 | 72 | partial | Concise mostly accurate but errors (C less memory control, Python verbose) |
| 37 | qwen2.5:1.5b-instruct-q4_K_S | 72 | partial | Good detail but false claim C lacks static type checking |
| 38 | smollm2:1.7b-instruct-q4_K_M | 72 | partial | Concise and mostly accurate but lists static typing as a C con and has repetition |
| 39 | yi-coder:1.5b-chat-q4_0 | 72 | partial | Reasonable comparison but some errors/vagueness (Rust requires more memory, maturity claim) |
| 40 | qwen2.5:1.5b-instruct | 70 | partial | Detailed and mostly accurate but false claim Rust only runs on Unix-like systems |
| 41 | qwen2.5:1.5b-instruct-q4_0 | 70 | partial | Detailed comparison but V wrongly attributed to Microsoft; some minor errors |
| 42 | smollm2:1.7b-instruct-q4_K_S | 70 | partial | Concise decent coverage but Erlang strong typing error and questionable V claims |
| 43 | smollm:1.7b-instruct-v0.2-q3_K_L | 70 | partial | Good per-language detail but false blanket similarities (Python low-level pointers etc.) |
| 44 | stablelm2:1.6b-zephyr-q4_K_M | 70 | partial | Concise decent pros/cons but error calling Rust GC-based |
| 45 | granite3.1-moe:1b-instruct-q5_1 | 68 | partial | Good Rust/C pros/cons but includes false claims (Rust lacks low-level system programming support) |
| 46 | llama3.2:1b-instruct-q5_0 | 68 | partial | Mostly accurate but invents 'V = Very Small Language' and has Rust memory slip |
| 47 | stablelm2:1.6b-zephyr-q3_K_L | 68 | partial | Mostly accurate but falsely calls Erlang a Lisp dialect and has other issues |
| 48 | stablelm2:1.6b-zephyr-q4_0 | 68 | partial | Reasonable coverage but contains errors and contradictions (Rust easy to learn, C called dynamically typed) |
| 49 | granite3.1-dense:2b-instruct-q2_K | 65 | partial | Accurate for Rust/Erlang/Python/Forth but coverage of all six unclear and one imprecision |
| 50 | granite3.1-moe:1b-instruct-q5_K_S | 65 | partial | Good detail but misidentifies V as Verilog and includes questionable claims |
| 51 | qwen2.5:0.5b-instruct-fp16 | 65 | partial | Good structure but errors (Rust garbage collection, vague security con) |
| 52 | qwen2:1.5b-instruct-q4_1 | 65 | partial | Decent prose but calls C high-level and has other inaccuracies |
| 53 | stablelm2:1.6b-chat | 65 | partial | Reasonable comparison but errors (Rust lags C in speed, exception safety framing) |
| 54 | yi-coder:1.5b-chat-q4_1 | 65 | partial | Omits V from list and falsely calls Rust beginner-friendly; otherwise reasonable |
| 55 | yi-coder:1.5b-chat-q4_K_S | 65 | partial | Good Rust points but contains contradictions/errors (e.g. Rust performance hurt by lack of type safety) |
| 56 | deepseek-coder:1.3b-instruct-q5_K_S | 62 | partial | Reasonable pros/cons but errors (Erlang no GC, Python immature/not widely used) |
| 57 | internlm2:1.8b-chat-v2.5-q3_K_L | 62 | partial | Reasonable but errors (Rust easy to learn, C slower runtime) |
| 58 | qwen2.5-coder:1.5b-instruct-q4_0 | 62 | partial | Reasonable structure but errors (Rust slower, not real-time) |
| 59 | qwen:1.8b-chat-q3_K_M | 62 | partial | Omits Forth in intro and falsely calls C object-oriented |
| 60 | stablelm2:1.6b-chat-q4_K_M | 62 | partial | Covers languages but includes errors (Rust JIT compilation, questionable ecosystem claims) |
| 61 | llama3.2:1b-instruct-q6_K | 60 | partial | Mostly right direction but misnames V as Vi and makes errors (Rust.io, Rust limited concurrency, Erlang strongly typed) |
| 62 | stablelm2:latest | 60 | partial | Covers languages but errors (Rust limited concurrency, V as Virtual Machine) |
| 63 | internlm2:1.8b-chat-v2.5-q3_K_M | 58 | partial | Mostly right structure but errors (Erlang not used in industry, Python steep learning curve, C limited community) |
| 64 | deepseek-coder:1.3b-instruct-q5_K_M | 55 | partial | Reasonable direction but errors (Rust less concurrency, C slow runtime, Erlang 'new') |
| 65 | qwen2-math:1.5b-instruct-q3_K_L | 55 | partial | Covers all but errors (V as Vector, Erlang strong typing, C slower performance) |
| 66 | qwen2:1.5b | 55 | partial | Some accurate points but tautological/garbled Erlang and wrong C claims |
| 67 | qwen2:1.5b-instruct | 55 | partial | Reasonable structure but errors (Rust 'unsafe', Rust slower than others) |
| 68 | qwen2:1.5b-instruct-q4_K_M | 55 | partial | Covers languages but errors (Rust lacks low-level features, Erlang concurrency remarks) |
| 69 | qwen:1.8b-chat-q3_K_L | 55 | partial | Reasonable structure but errors (Rust lower performance, C easy to maintain/too much overhead) |
| 70 | qwen:1.8b-chat-v1.5-q3_K_L | 55 | partial | Reasonable start but false claims (Rust not cross-platform, automatic memory management) |
| 71 | yi-coder:1.5b-chat-q5_K_S | 55 | partial | Attempts all languages but contains real errors (Rust slower than Python, less community support) |
| 72 | deepseek-coder:1.3b-instruct-q5_0 | 52 | partial | Several errors (Rust garbage collector, C high-level/less portable/less used) |
| 73 | llama3.2:1b-instruct-q5_K_M | 52 | partial | Misidentifies V as Vim and falsely says Rust has no concurrency model |
| 74 | stablelm2:1.6b | 52 | partial | Some accurate points but substantial errors (Rust hot-swapping, slower execution, limited tooling) |
| 75 | deepseek-coder:1.3b-instruct-q5_1 | 50 | partial | Contradictory claims (Rust not for systems, Erlang not real-time) though structured |
| 76 | qwen2:1.5b-instruct-q4_0 | 50 | partial | Garbled Rust explanations; overclaims static checks; weak accuracy |
| 77 | reader-lm:1.5b-q4_K_S | 50 | partial | Pros/cons present but errors (Rust garbage collection, slow low-level performance) |
| 78 | tinyllama:1.1b-chat-v0.6-q6_K | 50 | partial | Brief pros/cons with errors (C called object-oriented, Rust compile-time claim) |
| 79 | deepseek-coder:1.3b-instruct-q4_1 | 48 | partial | Lists pros/cons but includes errors (Rust garbage collection, C less portable, community as a con) |
| 80 | qwen2-math:1.5b-instruct-q4_K_M | 45 | partial | Includes errors (Rust JIT compilation, 'Rust is expensive', non-English text leak) |
| 81 | qwen2.5-coder:1.5b-base | 45 | partial | Table omits the Cons column entirely; only partial pros and refuses Excel table |
| 82 | qwen:1.8b-chat-v1.5-q3_K_M | 45 | partial | Calls Forth 'Fortran', invents 'trust-based programming', repetitive and loose |
| 83 | yi-coder:1.5b | 45 | partial | Covers languages but includes clear errors (C garbage collection, Erlang needs OOP) and odd framing |
| 84 | yi-coder:1.5b-chat | 45 | partial | Mixed accuracy with errors (Rust lacks low-level ops, C not for high-performance, Erlang not real-time) |
| 85 | yi-coder:1.5b-chat-q4_K_M | 45 | partial | Multiple errors (Rust explicit types, GC mechanisms, no community, C lacks stdlib) |
| 86 | llama3.2:1b-instruct-q5_1 | 42 | partial | Several serious Rust errors (not for systems, limited concurrency, functional) though C good |
| 87 | qwen2-math:1.5b | 40 | partial | Many factual errors (C object-oriented, GC norm, slow vs interpreted, Rust slow) |
| 88 | qwen2-math:1.5b-instruct-q4_0 | 40 | partial | Structured pros/cons for all six but many errors (V as VxML, Erlang no GC, Python manual memory) |
| 89 | qwen2:1.5b-instruct-q3_K_L | 40 | partial | Contradictory claims (Rust lacks concurrency, C lacks type system) though structured |
| 90 | reader-lm:1.5b-q4_K_M | 40 | partial | Structured pros/cons but many false claims (Rust dynamic typing/GC, C weak low-level support, Erlang limited concurrency) |
| 91 | tinydolphin:1.1b-v2.8-q6_K | 40 | partial | Only discusses Rust; incomplete coverage of the six languages |
| 92 | sailor2:1b-chat-q8_0 | 30 | incorrect | Misidentifies V as Vim and Rust as C++-based; many fabricated claims |
| 93 | qwen2-math:1.5b-instruct | 28 | incorrect | Mostly wrong claims (Rust no control flow, C slower than Python, Python high performance) |
| 94 | sailor2:1b | 25 | incorrect | Garbled and factually wrong content (Rust 'Solidity', garbage collection, pure OOP) |
| 95 | tinyllama:1.1b-chat-v1-q6_K | 25 | incorrect | Names Ruby instead of C, mangles Rust/Forth/V, wrong language characterizations |
| 96 | qwen2:0.5b-instruct-fp16 | 22 | incorrect | Largely false claims (Git as Rust's VCS, C slower than Python, Python high performance) |
| 97 | yi-coder:1.5b-chat-q5_0 | 20 | incorrect | Opens with false premise that these are not programming languages; wrong Rust/C claims |
| 98 | qwen2-math:1.5b-instruct-q4_1 | 18 | incorrect | Garbled contradictory bullet lists (C high-level and low-level, Erlang copy-pasted) |
| 99 | qwen2-math:1.5b-instruct-q4_K_S | 18 | incorrect | Garbled and contradictory claims ('low code performance' as strength for C/Forth) |
| 100 | reader-lm:1.5b-q4_0 | 18 | incorrect | Copy-paste generic praise for every language; no real pros/cons or comparison |
| 101 | qwen:1.8b-text-v1.5-q3_K_S | 12 | incorrect | Garbled and largely false descriptions (Rust written in C, wrong V/Erlang/Forth claims) with prompt echo |
| 102 | qwen2:1.5b-instruct-q4_K_S | 10 | incorrect | Repetitive degenerate text ('good design' repeated) with no useful content |
| 103 | qwen:1.8b-text-v1.5-q3_K_L | 10 | incorrect | Repetitive nonsensical claims (crash behavior, late 2010s) rather than a real comparison |
| 104 | internlm2:1.8b-chat-v2.5-q3_K_S | 5 | incorrect | Degenerate repetitive output with fabricated/wrong claims about each language |
| 105 | llama-guard3:1b-q4_0 | 5 | incorrect | Single unrelated word 'safe' - fails the task |
| 106 | llama-guard3:1b-q4_1 | 5 | incorrect | Single unrelated word 'safe' - fails the task |
| 107 | llama-guard3:1b-q4_K_M | 5 | incorrect | Single unrelated word 'safe' - fails the task |
| 108 | llama-guard3:1b-q4_K_S | 5 | incorrect | Single unrelated word 'safe' - fails the task |
| 109 | qwen:1.8b-text-v1.5-q2_K | 5 | incorrect | Degenerate repetitive nonsensical output with no comparison |
| 110 | qwen:1.8b-text-v1.5-q3_K_M | 5 | incorrect | Degenerate repetitive 'based on' text with no real comparison |
| 111 | reader-lm:0.5b-fp16 | 5 | incorrect | Degenerate repetitive output with wrong claims and number spam |
| 112 | reader-lm:1.5b | 2 | incorrect | Only repeats the prompt; no answer |

## Ungradable

- reader-lm:1.5b-q4_1 - Errored: timed out with no final response
- reader-lm:latest - Errored: timed out with no final response
- reader-lm:1.5b-q3_K_L - Errored: timed out with no final response
