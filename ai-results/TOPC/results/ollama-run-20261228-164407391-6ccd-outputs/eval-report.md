# Evaluation report - ai-results/TOPC/results/ollama-run-20261228-164407391-6ccd-outputs

Generated 2027-01-01T22:39:18 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261228-164407391-6ccd-outputs`
- Prompt: make a comparison between Rust, C, Erlang, Python, V and Forth and summarize pros and cons
- Template snapshot: `eval-template.md` (canonical key `compare-langs-6-519d1f4d`, version 1)
- Graded: 49, ungradable: 3
- Average score: 46.9
- Verdicts: correct 8, incorrect 8, partial 33

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5:1.5b-instruct-q3_K_L | 85 | correct | Solid balanced coverage of all six with accurate pros/cons and summary; minor OTP expansion error. |
| 2 | granite3-moe:1b-instruct-q5_0 | 84 | correct | Concise accurate pros/cons for all six with good summary; minor Rust no-static-typing error. |
| 3 | qwen2.5:1.5b-instruct-q4_0 | 82 | correct | Well-structured accurate pros/cons for all six with summary; a few debatable points about Python concurrency. |
| 4 | qwen2.5:1.5b-instruct-q4_K_S | 80 | correct | Covers all six with balanced concrete pros/cons; minor V inaccuracy about scripting focus. |
| 5 | granite3-moe:1b-instruct-q5_K_S | 78 | correct | Covers all six with accurate concrete pros/cons; V profile is somewhat dubious and summary mentions JavaScript. |
| 6 | stablelm2:1.6b-zephyr-q3_K_L | 78 | correct | Accurate balanced prose for five languages; V is wrongly described as a Fortran-like language. |
| 7 | llama3.2:1b-instruct-q5_0 | 76 | correct | Covers all six with concrete pros/cons; mostly accurate, though Forth is mischaracterized on ease and performance. |
| 8 | qwen2.5-coder:1.5b-base-q4_0 | 76 | correct | Covers all six with concrete pros/cons; mostly accurate, though wrongly says Rust uses garbage collection. |
| 9 | granite3.1-moe:1b-instruct-q5_K_S | 70 | partial | Strong for five languages but misidentifies V as Verilog and has some C/Python inaccuracies. |
| 10 | granite3.1-moe:1b-instruct-q5_0 | 68 | partial | Detailed accurate coverage of five languages but misidentifies V as Verilog hardware language. |
| 11 | qwen2.5-coder:1.5b-base-q4_K_S | 62 | partial | Covers all six with structured pros/cons but reuses generic claims and mischaracterizes V and Forth. |
| 12 | qwen2.5-coder:1.5b-instruct-q3_K_L | 62 | partial | Covers all six with pros/cons, but several inaccuracies (Rust fast compile time, Erlang/Forth strongly typed, Forth rich ecosystem). |
| 13 | smollm2:1.7b-instruct-q3_K_L | 62 | partial | Accurately overviews all six but gives no clear pros/cons per language and only shallow comparative analysis. |
| 14 | smollm:1.7b-instruct-v0.2-q3_K_L | 62 | partial | Detailed pros/cons for five languages but omits V entirely; also some Erlang inaccuracies. |
| 15 | llama3.2:1b-instruct-q5_1 | 58 | partial | Covers five with decent pros/cons but substitutes VB.NET for V and has several false claims. |
| 16 | llama3.2:1b-instruct-q5_K_M | 58 | partial | Covers all six with structured pros/cons but mischaracterizes V as dynamic and Forth as slow high-level with wide libraries. |
| 17 | llama3.2:1b-instruct-q5_K_S | 58 | partial | Covers all six with concrete pros/cons, but fabricates details for Erlang, V and especially Forth. |
| 18 | qwen2:1.5b-instruct-q4_0 | 58 | partial | Covers Rust, C, Erlang and Python well, but mislabels Forth as For and omits V entirely. |
| 19 | deepseek-coder:1.3b-instruct-q5_K_S | 55 | partial | Covers all six concisely but several errors: C not general-purpose, Erlang poor for high-volume, V not performance-critical, Forth high-level. |
| 20 | qwen2-math:1.5b | 55 | partial | Covers all six but many generic or contradictory claims (Rust large/small community, Forth large community). |
| 21 | yi-coder:1.5b-chat-q4_1 | 55 | partial | Covers all six but pros/cons are very thin and contain errors such as Rust and C being slow and V unsuitable for systems. |
| 22 | deepseek-coder:1.3b-instruct-q5_0 | 50 | partial | Covers all six with pros/cons but many errors: Rust/C slow, C lacks systems features, Forth is a Lisp dialect. |
| 23 | qwen2.5-coder:1.5b-instruct-q4_K_S | 48 | partial | Covers all six but templated; V and Forth are given fabricated Erlang-like concurrency and fault-tolerance claims. |
| 24 | qwen2:1.5b | 48 | partial | Covers all six in prose but has major errors: Rust garbage collection, C object-oriented, Erlang shared-memory threads. |
| 25 | stablelm2:1.6b-chat-q3_K_L | 48 | partial | Covers all six in structure but falsely says Rust is discontinued and misdescribes V and Forth. |
| 26 | yi-coder:1.5b-chat | 48 | partial | Covers all six in prose, but mischaracterizes Erlang, V and Forth and has no clear balanced pros/cons. |
| 27 | yi-coder:1.5b-chat-q4_0 | 48 | partial | Covers all six with pros/cons but numerous errors: C object-oriented, Rust C lines, V/CPU claims and Forth readability. |
| 28 | deepseek-coder:1.3b-instruct-q4_1 | 45 | partial | Covers all six but shallow and contains several errors, e.g. C slower/less mature, Python smaller community, V not for systems. |
| 29 | deepseek-coder:1.3b-instruct-q4_K_M | 45 | partial | Covers all six with pros/cons, but many errors (Rust lacking libraries, Erlang strongly typed, Python poor community). |
| 30 | qwen2.5-coder:1.5b-instruct-q4_0 | 45 | partial | Lists all six but mostly repeated feature bullets with no real cons or trade-off analysis and several errors. |
| 31 | qwen2:1.5b-instruct | 45 | partial | Covers all six but mostly templated prose with errors for Python, V and Forth. |
| 32 | qwen2-math:1.5b-instruct-q4_0 | 42 | partial | Covers all six but very generic, mislabels V as assembly, and has many misplaced or false claims. |
| 33 | yi-coder:1.5b-chat-q4_K_S | 42 | partial | Covers all six but contains repeated nonsense about libraries for Rust and several false claims for C, Python and Forth. |
| 34 | qwen2.5-coder:1.5b-base-q3_K_L | 40 | partial | Covers all six via a generic table, with errors such as Python compiled and memory-safe C/Forth. |
| 35 | reader-lm:1.5b-q4_0 | 40 | partial | Omits detailed C section and gives largely fabricated descriptions of V and Forth with nonsensical labels. |
| 36 | qwen2-math:1.5b-instruct-q4_K_S | 38 | partial | Covers all six but includes invented Vyx language, zero-miscellaibility, false low-performance claims and cost nonsense. |
| 37 | qwen2:1.5b-instruct-q3_K_L | 38 | partial | Mentions all six but is riddled with factual errors such as C untyped, Erlang lazy, Python lacks GC and Forth macros. |
| 38 | tinydolphin:1.1b-v2.8-q6_K | 38 | partial | Brief generic prose covering five languages; omits Forth and wrongly calls V a scripting language. |
| 39 | qwen2-math:1.5b-instruct-q3_K_L | 35 | partial | Covers all six but pros/cons are largely generic, repetitive and include wrong V identification. |
| 40 | qwen2:1.5b-instruct-q4_K_S | 35 | partial | Covers all six but many fabricated claims such as Rust garbage collection and Erlang assembly-like syntax. |
| 41 | tinyllama:1.1b-chat-v0.6-q6_K | 28 | partial | Lists all six but mostly generic collective claims and self-contradictory statements rather than individual trade-offs. |
| 42 | qwen2-math:1.5b-instruct | 20 | incorrect | Covers only four languages and then degenerates into endless repetition, omitting V and Forth. |
| 43 | reader-lm:1.5b-q3_K_L | 5 | incorrect | Merely restates a truncated prompt without any comparison. |
| 44 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | Off-topic: compares Ruby on Rails and Fortran, omits Rust, Erlang and Forth as requested. |
| 45 | llama-guard3:1b-q4_0 | 0 | incorrect | Outputs only the word safe, not a comparison. |
| 46 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs only the word safe, not a comparison. |
| 47 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Outputs unrelated repetitive program instructions, no comparison. |
| 48 | reader-lm:latest | 0 | incorrect | Repeats the prompt six times with no comparison. |
| 49 | yi-coder:1.5b | 0 | incorrect | Claims the prompt is incomplete and refuses to compare the languages. |

## Ungradable

- reader-lm:1.5b-q4_K_S - Timed out with no response section or usable output.
- reader-lm:1.5b - Timed out with no response section or usable output.
- internlm2:1.8b-chat-v2.5-q3_K_S - Timed out with no response section or usable output.
