# Evaluation report - ai-results/laptop/results/ollama-run-20261226-182434227-ffe5-outputs

Generated 2027-01-01T21:54:01 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261226-182434227-ffe5-outputs`
- Prompt: make a comparison between Rust, C, Erlang, Python, V and Forth and summarize pros and cons
- Template snapshot: `eval-template.md` (canonical key `compare-langs-6-519d1f4d`, version 1)
- Graded: 68, ungradable: 3
- Average score: 50.2
- Verdicts: correct 10, incorrect 8, partial 50

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-base-q4_K_M | 84 | correct | Covers all six in detail with coherent comparison; accurate overall with minor C/Forth points. |
| 2 | qwen2.5-coder:1.5b-instruct-q4_0 | 82 | correct | Covers all six with detailed, mostly accurate pros/cons and a useful summary. |
| 3 | smollm:1.7b-instruct-v0.2-q3_K_L | 82 | correct | Covers all six with concrete pros/cons; fair overall with only minor Forth concurrency overstatement. |
| 4 | granite3-moe:1b-instruct-q5_K_S | 80 | correct | Covers all six with concrete pros/cons; mostly accurate, only the V embedded/stack-VM characterization is off. |
| 5 | qwen2.5-coder:1.5b-base-q4_K_S | 78 | correct | Covers all six concisely with fair pros/cons; V origin and 'monads' and some Forth claims are off. |
| 6 | qwen2.5:1.5b-instruct-q4_0 | 78 | correct | Covers all six with balanced pros/cons; mostly accurate with minor awkward/inaccurate points. |
| 7 | qwen2.5-coder:1.5b-base | 76 | correct | Covers all six with detailed pros/cons; mostly accurate despite C typing and Python memory wording errors. |
| 8 | qwen2.5:1.5b-instruct-q3_K_L | 76 | correct | Covers all six with pros/cons and a comparison; mostly fair despite C type-system and community summary errors. |
| 9 | qwen2.5:1.5b-instruct-q4_K_S | 76 | correct | Covers all six in detail with concrete pros/cons; mostly accurate (minor C typing and V community errors). |
| 10 | stablelm2:1.6b-chat-q3_K_L | 76 | correct | Covers all six across syntax, memory, performance and community; V domain-specific claim and a few details inaccurate. |
| 11 | internlm2:1.8b-chat-v2.5-q3_K_M | 73 | partial | Covers all six in detail but has contradictions/sign errors in V/Forth and calls Python's learning curve steep. |
| 12 | qwen2.5-coder:1.5b-base-q4_0 | 73 | partial | Covers all six with concrete pros/cons but Rust fast-compile and Forth single-instruction claims are wrong. |
| 13 | qwen2.5-coder:1.5b-instruct-q3_K_L | 73 | partial | Covers all six with detailed pros/cons but overstates V's community/ecosystem and makes generic performance claims. |
| 14 | qwen2.5-coder:1.5b-instruct-q4_K_S | 72 | partial | Covers all six in detail but wrongly says Erlang lacks GC and V lacks static typing. |
| 15 | granite3.1-moe:1b-instruct-q5_K_S | 70 | partial | Covers all six with detailed pros/cons; V and Forth wrongly called functional languages. |
| 16 | stablelm2:1.6b | 70 | partial | Covers all six with good pros/cons, but misidentifies V as a Forth superset and undervalues it. |
| 17 | granite3.1-moe:1b-instruct-q5_0 | 68 | partial | Covers five languages well (omits V) with concrete pros/cons and minor errors (C slower than Python). |
| 18 | granite3.1-moe:1b-instruct-q5_K_M | 68 | partial | Covers all six but treats V as VHDL hardware language and misstates C memory footprint. |
| 19 | llama3.2:1b-instruct-q5_K_M | 68 | partial | Covers all six with prose, but Erlang, V and Forth entries contain incorrect claims (strong typing/GC) and copy-paste. |
| 20 | stablelm2:chat | 68 | partial | Covers all six in detail but treats V as Verilog, says C is slower than high-level languages, and omits Erlang cons. |
| 21 | stablelm2:latest | 65 | partial | Covers all six with pros/cons but misdescribes V as Vision/DSP and Forth as functional. |
| 22 | deepseek-coder:1.3b-instruct-q5_K_S | 64 | partial | Covers all six but says V has GC and contradicts itself on Python difficulty; otherwise reasonable. |
| 23 | granite3-moe:1b-instruct-q5_0 | 64 | partial | Covers all six concisely; V stack-VM and Forth real-time claims are inaccurate but overall fair. |
| 24 | stablelm2:zephyr | 64 | partial | Covers all six but mischaracterizes V and Forth as functional/concurrent high-performance languages. |
| 25 | deepseek-coder:1.3b-instruct-q4_K_M | 62 | partial | Covers all six with pros/cons; several inaccuracies (OTP as Oracle Toolbox, V web focus, Forth math focus). |
| 26 | granite3-moe:1b-instruct-q5_K_M | 62 | partial | Covers all six concisely; V described as embedded DSL and several comparisons are generic or shallow. |
| 27 | llama3.2:1b-instruct-q5_1 | 60 | partial | Covers all six with pros/cons but errors (Rust GC, Rust unsuitable for embedded, V combines C/C++/Scheme). |
| 28 | stablelm2:1.6b-zephyr | 60 | partial | Covers all six but errors (Rust easy/slow, V by Eric S. Raymond, C like C++) weaken accuracy. |
| 29 | stablelm2:1.6b-zephyr-q3_K_L | 60 | partial | Covers all six with prose but Forth section is truncated and comparisons are generic. |
| 30 | stablelm2:1.6b-zephyr-q4_0 | 60 | partial | Covers all six but V copies Erlang's distributed/fault-tolerant traits and some points contradict. |
| 31 | llama3.2:1b-instruct-q5_K_S | 58 | partial | Covers all six but V is mislabeled as Interpreted Virtual Machine and V/Forth entries are copy-pasted. |
| 32 | qwen2.5-coder:1.5b-base-q3_K_L | 58 | partial | Covers all six with pros/cons but errors (Rust/V/Forth garbage collection, Erlang statically typed contradiction). |
| 33 | stablelm2:1.6b-chat | 58 | partial | Covers all six but Forth pros/cons are placeholders, V is mischaracterized, and Python is duplicated. |
| 34 | yi-coder:1.5b-chat-q4_K_S | 58 | partial | Covers all six with pros/cons but misdescribes V as low-level assembly and Forth as non-stack-based. |
| 35 | deepseek-coder:1.3b-instruct-q5_0 | 56 | partial | Covers all six with pros/cons but errors (V interpreted and faster than C, Forth slow, C easier than Python). |
| 36 | stablelm2:1.6b-chat-q4_0 | 56 | partial | Covers all six but V is called a domain-specific language and several entries have self-referential or incorrect claims. |
| 37 | deepseek-coder:1.3b-instruct-q4_1 | 52 | partial | Covers all six but pros/cons are vague relative comparisons ('less mature') with some wrong claims. |
| 38 | qwen2:1.5b-instruct-q4_K_S | 50 | partial | Covers all six briefly but errors (C slower than Python, Rust 'intuitive' as con, Forth high-level/memory-heavy). |
| 39 | qwen:1.8b-chat-q3_K_S | 50 | partial | Covers five languages (omits Forth) and repeats generic cons such as steep learning curve and limited OOP. |
| 40 | yi-coder:1.5b-chat | 50 | partial | Covers all six with some accurate points but errors (C GC and slow vs Python, Rust slower than Python, V vectorized). |
| 41 | llama3.2:1b-instruct-q5_0 | 48 | partial | Covers all six but many errors (Erlang low-level/static, V/Forth copied fault-tolerant descriptions). |
| 42 | yi-coder:1.5b-chat-q4_0 | 46 | partial | Covers all six but wrongly says Rust is unsuitable for systems/high performance and C unsuitable for systems. |
| 43 | qwen2-math:1.5b-instruct | 45 | partial | Covers all six dimensions but repeats copy-paste 'crates' claims and mischaracterizes V, Erlang and Forth. |
| 44 | qwen2:1.5b-instruct | 45 | partial | Covers all six with pros/cons but has real errors (Rust slow, C lacks user-defined functions) and garbled text. |
| 45 | yi-coder:1.5b | 42 | partial | Covers all six but major errors (Rust duck typing/no static checking, V Cython, simplistic claims). |
| 46 | qwen2-math:1.5b-instruct-q3_K_L | 40 | partial | Covers all six but many errors (C centuries old and slow, V as assembly) and a malformed table. |
| 47 | qwen2-math:1.5b-instruct-q4_K_M | 40 | partial | Covers all six but many descriptions are wrong (C as C++ extension, V as wxV GUI, boilerplate cons everywhere). |
| 48 | qwen2:1.5b-instruct-q3_K_L | 40 | partial | Covers only Rust, C, Erlang and Python (omits V and Forth) with some wrong claims. |
| 49 | tinydolphin:1.1b-v2.8-q6_K | 38 | partial | Omits Rust pros/cons, lacks Erlang/V cons, and makes errors (C single-threaded and low-performance, Python has no GC). |
| 50 | smollm2:1.7b-instruct-q3_K_L | 36 | partial | Covers all six but largely generic and wrong (V and Forth identical try/except, Rust JIT, C steep curve). |
| 51 | qwen2:1.5b-instruct-q4_0 | 35 | partial | Covers all six but pros/cons are extremely terse and often wrong (C's cons are safety/efficiency; wrong V/Forth origins). |
| 52 | qwen:1.8b-chat-v1.5-q3_K_S | 35 | partial | Covers five languages (omits Forth) with generic repetitive text and wrong details (Rust extern macro). |
| 53 | yi-coder:1.5b-chat-q4_1 | 35 | partial | Substitutes Fortran for V/Forth, omits two languages, and has wrong claims (C memory safety, Rust unsuitable for systems). |
| 54 | reader-lm:1.5b-q3_K_L | 32 | partial | Covers all six but repetitive/generic with errors (Python fastest, Rust easy, V as virtual machine). |
| 55 | qwen2-math:1.5b-instruct-q4_K_S | 30 | partial | Covers all six but contains nonsense/wrong claims (V as Vectorial, Rust/Erlang 'useless for performance', Python most performant). |
| 56 | yi-coder:1.5b-chat-q4_K_M | 30 | partial | Omits C and Erlang, substitutes C# and mislabels Forth; several wrong claims (V with TensorFlow/PyTorch). |
| 57 | tinyllama:1.1b-chat-v0.6-q6_K | 28 | partial | Lists all six but mostly descriptions without real pros/cons and fabricated facts (V as VM, Erlang founder, Forth Foundation). |
| 58 | qwen2-math:1.5b-instruct-q4_0 | 25 | partial | Covers all six superficially with repetitive wrong claims (Rust/Forth GC) and an all-yes comparison table. |
| 59 | qwen:1.8b-text-v1.5-q3_K_S | 25 | partial | Only discusses Rust; omits C, Erlang, Python, V and Forth entirely. |
| 60 | tinyllama:1.1b-chat-v1-q6_K | 25 | partial | Generic collective pros/cons, substitutes Fortran for Forth, no per-language comparison. |
| 61 | qwen2:1.5b | 20 | incorrect | Describes all six but gives no real pros/cons and contains many fabricated claims (Rust GC, C not statically typed, V/Forth misdefined). |
| 62 | qwen2-math:1.5b | 15 | incorrect | Lists all six but content is incoherent keyword salad with contradictory pros/cons; no meaningful comparison. |
| 63 | llama-guard3:1b-q4_0 | 0 | incorrect | Single word 'safe', no comparison or pros/cons. |
| 64 | llama-guard3:1b-q4_K_M | 0 | incorrect | Single word 'safe', no comparison or pros/cons. |
| 65 | llama-guard3:1b-q4_K_S | 0 | incorrect | Single word 'safe', no comparison or pros/cons. |
| 66 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Degenerate repeated 'technical issues' gibberish; no comparison or pros/cons. |
| 67 | reader-lm:1.5b | 0 | incorrect | Repetitive degenerate loop with empty pros/cons lists; no meaningful comparison. |
| 68 | reader-lm:1.5b-q4_0 | 0 | incorrect | Only echoes the prompt; no comparison or pros/cons. |

## Ungradable

- reader-lm:1.5b-q4_K_S - Model error/timeout with no response output.
- reader-lm:latest - Model error/timeout with no response output.
- internlm2:1.8b-chat-v2.5-q3_K_S - Model error/timeout with no response output.
