# Evaluation report - ai-results/laptop/results/ollama-run-20261230-081407391-908d-outputs

Generated 2027-01-01T22:13:13 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261230-081407391-908d-outputs`
- Prompt: make a comparison between Rust, C, Erlang, Python, V and Forth and summarize pros and cons
- Template snapshot: `eval-template.md` (canonical key `compare-langs-6-519d1f4d`, version 1)
- Graded: 66, ungradable: 5
- Average score: 54.6
- Verdicts: correct 2, incorrect 7, partial 57

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_K_S | 85 | correct | Comprehensive accurate pros/cons for all six; only minor Erlang/Python misstatements. |
| 2 | smollm2:1.7b-instruct-q3_K_L | 85 | correct | Concise but accurate pros/cons for all six languages with a clear summary. |
| 3 | llama3.2:1b-instruct-q5_0 | 80 | partial | Solid six-language pros/cons; V misidentified as Vi and some community claims wrong. |
| 4 | qwen2.5-coder:1.5b-instruct-q4_0 | 80 | partial | Covers all six with concrete pros/cons; a few inaccuracies (Python speed; Forth limits). |
| 5 | granite3-moe:1b-instruct-q5_K_M | 78 | partial | Concise pros/cons for all six; V wrongly identified as a Lisp dialect. |
| 6 | granite3.1-moe:1b-instruct-q5_0 | 78 | partial | Detailed six-language pros/cons; V wrongly described as interpreted with GC and no concurrency. |
| 7 | llama3.2:1b-instruct-q5_1 | 78 | partial | Good all-six pros/cons; V misidentified as Prolog dialect and some contradictions. |
| 8 | qwen2.5-coder:1.5b-base-q4_K_S | 78 | partial | Covers all six with pros/cons; several errors such as C slower than modern languages and Erlang not dynamic. |
| 9 | qwen2.5:1.5b-instruct-q3_K_L | 78 | partial | All six with pros/cons; several errors (Rust ownership vs C; Forth new/rich library; Python fast). |
| 10 | qwen2.5:1.5b-instruct-q4_K_S | 78 | partial | Detailed six-language pros/cons; minor errors (Rust overhead; V not fast; Forth register-based). |
| 11 | stablelm2:latest | 78 | partial | All six balanced pros/cons; minor garbled citation and shallow V characterization. |
| 12 | stablelm2:1.6b-zephyr-q4_0 | 76 | partial | Concise pros/cons for all six; errors (Rust GC; C large stdlib; V shallow). |
| 13 | qwen2.5:1.5b-instruct-q4_0 | 75 | partial | All six with fair pros/cons; misidentifies V as Visual Basic and misstates Python memory management. |
| 14 | granite3-moe:1b-instruct-q5_0 | 74 | partial | Covers all six concisely; V called Lisp dialect and C described as slow. |
| 15 | yi-coder:1.5b-chat | 74 | partial | Concise all-six pros/cons; says C is slow and some Forth/V claims questionable. |
| 16 | granite3.1-moe:1b-instruct-q5_K_M | 72 | partial | All six detailed; V described with GC/C++ features and Forth claims overstated. |
| 17 | stablelm2:1.6b | 72 | partial | Covers all six with pros/cons; V described as domain-specific and Forth mischaracterized. |
| 18 | yi-coder:1.5b-chat-q4_K_M | 72 | partial | Covers all six with pros/cons; inaccuracies on Erlang/V/Forth and some contradictions. |
| 19 | deepseek-coder:1.3b-instruct-q5_K_S | 70 | partial | Main six concise pros/cons mostly fair but adds fabricated extra languages and some wrong claims. |
| 20 | granite3-moe:1b-instruct-q5_K_S | 70 | partial | Covers all six with pros/cons; V/Forth entries garbled and largely interchangeable. |
| 21 | stablelm2:zephyr | 70 | partial | All six pros/cons with comparison; factual errors (Rust slow; Python syntax complex; Forth functional). |
| 22 | llama3.2:1b-instruct-q5_K_S | 68 | partial | All six pros/cons; V mistaken for V8 and several questionable claims. |
| 23 | smollm:1.7b-instruct-v0.2-q3_K_L | 68 | partial | Good five-language comparison but omits V entirely. |
| 24 | stablelm2:1.6b-chat | 68 | partial | All six with balanced pros/cons; V invented as scientific language and interop/Forth errors. |
| 25 | stablelm2:1.6b-zephyr | 68 | partial | All six pros/cons; V wrongly described as Haskell-like and C slower than high-level languages. |
| 26 | stablelm2:1.6b-zephyr-q3_K_L | 68 | partial | All six pros/cons; C called high-level and V called embedded DSL; otherwise mostly reasonable. |
| 27 | llama3.2:1b-instruct-q5_K_M | 65 | partial | All six covered; V mistaken for Vim and Rust attribution wrong despite good other sections. |
| 28 | qwen2.5-coder:1.5b-instruct-q3_K_L | 65 | partial | All six pros/cons; Rust/C/Python good but Erlang/V/Forth copy Rust-specific errors. |
| 29 | stablelm2:1.6b-chat-q3_K_L | 65 | partial | Covers all six; misidentifies V as Lisp and wrongly says Rust/Python use GC. |
| 30 | qwen2:1.5b | 62 | partial | All six summarized; errors such as Python not general-purpose and Erlang good for HPC. |
| 31 | qwen:1.8b-chat-q3_K_S | 62 | partial | All six described; Erlang features fabricated and V attributed to Google; weak pros/cons separation. |
| 32 | stablelm2:chat | 62 | partial | All six covered; errors on Rust-C compatibility, Erlang type system, and V misidentified. |
| 33 | qwen2.5-coder:1.5b-base-q3_K_L | 60 | partial | All six covered but mislabeled Cons entries and false claims (V no compiler). |
| 34 | qwen2.5-coder:1.5b-base-q4_0 | 60 | partial | All six covered but several false speed claims (C slower than Python; Rust slower than C++). |
| 35 | deepseek-coder:1.3b-instruct-q4_1 | 58 | partial | All six with pros/cons; several errors (Rust runtime overhead; C slow; Python interpreted faster; Erlang real-time). |
| 36 | qwen2-math:1.5b-instruct-q4_K_M | 58 | partial | Covers all six with pros/cons; errors (Erlang based on Scheme/static types; V called Vivek; C security). |
| 37 | qwen2.5-coder:1.5b-instruct-q4_K_S | 58 | partial | All six covered but errors (C lacks function pointers/OO; Erlang/Python faster than C; Forth static). |
| 38 | qwen2:1.5b-instruct-q3_K_L | 58 | partial | Covers all six but several inaccuracies (Erlang event loop/weak threads; Python limited data structures). |
| 39 | yi-coder:1.5b | 58 | partial | Covers all six but many questionable claims (Rust not system-level; C memory safety; V graphics). |
| 40 | yi-coder:1.5b-chat-q4_0 | 58 | partial | All six pros/cons; multiple errors (C lacks threads; Erlang/Python no GC; V dynamic/verbose). |
| 41 | deepseek-coder:1.3b-instruct-q5_0 | 55 | partial | All six pros/cons; wrong claims (C not fast/suitable; Erlang strongly typed; Rust poor concurrency). |
| 42 | stablelm2:1.6b-chat-q4_0 | 55 | partial | All six described repeatedly many times; content mostly right with some type-system errors. |
| 43 | tinydolphin:1.1b-v2.8-q6_K | 55 | partial | Covers all six descriptively but few explicit pros/cons and errors on V/Forth/C/Rust. |
| 44 | qwen2-math:1.5b-instruct-q3_K_L | 50 | partial | All six listed but frequent errors (C object-oriented; C slower than Python; V/Forth dubious). |
| 45 | qwen2-math:1.5b-instruct-q4_K_S | 48 | partial | Pairs all six but factual errors (Rust JIT/older than C; V as Verilog) and shallow comparisons. |
| 46 | qwen2.5-coder:1.5b-base-q4_K_M | 48 | partial | Includes all six with code snippets but no real pros/cons; V/Forth descriptions wrong. |
| 47 | yi-coder:1.5b-chat-q4_K_S | 48 | partial | All six listed but key claims wrong (C strict memory safety/slower; V data science; Forth ML). |
| 48 | qwen2:1.5b-instruct-q4_K_S | 45 | partial | All six with generic pros/cons; several errors (Rust slow GC; Erlang weak concurrency). |
| 49 | yi-coder:1.5b-chat-q4_1 | 45 | partial | Covers all six but errors (Rust GC; C channels; V as V8 engine; Erlang thin). |
| 50 | reader-lm:1.5b-q4_0 | 42 | partial | All six in a table but many false claims (C interpreted/dynamic; Rust GC) and weak pros/cons. |
| 51 | qwen2-math:1.5b-instruct-q4_0 | 40 | partial | All six listed but many wrong claims (V as Visual Basic; C high-level/slow; Rust old/unpopular). |
| 52 | deepseek-coder:1.3b-instruct-q4_K_M | 38 | partial | All six covered but many fabricated claims (C superset of C++; V makes videos). |
| 53 | qwen2:1.5b-instruct-q4_0 | 38 | partial | All six pros/cons but many errors (Python very fast; Erlang low concurrency; Forth self-reference). |
| 54 | qwen2-math:1.5b | 35 | partial | Lists all six but many wrong claims (V called assembly; C lacks concurrency; Erlang new). |
| 55 | qwen2:1.5b-instruct | 32 | partial | All six formatted but pervasive errors (Rust not low-level/concurrent; Python not scientific). |
| 56 | tinyllama:1.1b-chat-v0.6-q6_K | 32 | partial | All six mentioned but mostly fabricated/confused claims (C high-level OO; V interpreted; Forth functional). |
| 57 | qwen2-math:1.5b-instruct | 30 | partial | All six listed but mostly fabricated (C GC; Python steep learning curve; V/Forth duplicated). |
| 58 | qwen:1.8b-text-v1.5-q3_K_S | 25 | partial | Mentions only four languages briefly; omits C and Forth and gives no pros/cons summary. |
| 59 | reader-lm:1.5b-q4_K_S | 25 | partial | Covers all six by dimensions but pervasive falsehoods (Rust interpreted with GC; C slow). |
| 60 | reader-lm:1.5b | 15 | incorrect | Empty comparison table and repeated boilerplate choices; fails to summarize pros/cons. |
| 61 | tinyllama:1.1b-chat-v1-q6_K | 15 | incorrect | Wrong language names (Rusht/Fortran/VHDL) and fabricated claims; fails task. |
| 62 | llama-guard3:1b-q4_0 | 0 | incorrect | One-word response 'safe'; does not compare languages. |
| 63 | llama-guard3:1b-q4_K_M | 0 | incorrect | One-word response 'safe'; does not compare languages. |
| 64 | llama-guard3:1b-q4_K_S | 0 | incorrect | One-word response 'safe'; does not compare languages. |
| 65 | qwen2.5-coder:1.5b-base | 0 | incorrect | Only repeats an instruction fragment; no comparison. |
| 66 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Repetitive meta text with no comparison; fails task. |

## Ungradable

- qwen:1.8b-chat-v1.5-q3_K_S - Model error: guardrail repetition loop; no response.
- internlm2:1.8b-chat-v2.5-q3_K_M - Empty response (BOM only); no usable output.
- reader-lm:latest - Model error: guardrail repetition loop; no response.
- internlm2:1.8b-chat-v2.5-q3_K_S - Model error: guardrail repetition loop; no response.
- reader-lm:1.5b-q3_K_L - Model error: timed out streaming; no usable response.
