# Evaluation report - ai-results/TOPC/results/ollama-run-20261230-092003057-7339-outputs

Generated 2027-01-01T22:48:54 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261230-092003057-7339-outputs`
- Prompt: make a comparison between Rust, C, Erlang, Python, V and Forth and summarize pros and cons
- Template snapshot: `eval-template.md` (canonical key `compare-langs-6-519d1f4d`, version 1)
- Graded: 49, ungradable: 3
- Average score: 48.5
- Verdicts: correct 3, incorrect 9, partial 37

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5:1.5b-instruct-q4_0 | 88 | correct | All six with accurate concrete pros/cons and summary; V entry thin and OTP name slightly off. |
| 2 | qwen2.5-coder:1.5b-base-q4_K_S | 86 | correct | All six with concrete pros/cons and comparisons; minor V/Forth inaccuracies. |
| 3 | granite3-moe:1b-instruct-q5_K_S | 85 | correct | Concise accurate pros/cons for all six plus comparative summary; minor debatable portability claims. |
| 4 | qwen2.5:1.5b-instruct-q3_K_L | 82 | partial | All six with balanced pros/cons and summary; fabricated V origin and some odd Python/C claims. |
| 5 | qwen2.5:1.5b-instruct-q4_K_S | 80 | partial | All six with concrete balanced pros/cons; notable error attributing Rust's ownership/type system to Erlang. |
| 6 | llama3.2:1b-instruct-q5_K_M | 78 | partial | All six with concrete pros/cons and summary, but several inaccuracies (Python JIT speed, Rust lacks high-level abstractions). |
| 7 | llama3.2:1b-instruct-q5_1 | 76 | partial | All six with structured comparative pros/cons; inaccuracies include Erlang as object-oriented and V copied from C entry. |
| 8 | deepseek-coder:1.3b-instruct-q4_K_M | 74 | partial | Concise pros/cons for all six; a few inaccuracies (Python not beginner-friendly, Rust less readable than C). |
| 9 | granite3.1-moe:1b-instruct-q5_0 | 74 | partial | All six with pros/cons; V is wrongly identified as Verilog/hardware description language. |
| 10 | granite3.1-moe:1b-instruct-q5_K_S | 74 | partial | All six with structured pros/cons, but mislabels V as Vector and has wrong C performance claim. |
| 11 | qwen2.5-coder:1.5b-base-q4_0 | 74 | partial | All six with concrete pros/cons; wrong Python compilation claim and stray follow-up question at end. |
| 12 | llama3.2:1b-instruct-q5_0 | 72 | partial | All six with structured pros/cons and table; several inaccuracies (Python fast, V interpreted, Forth assembly). |
| 13 | qwen2.5-coder:1.5b-instruct-q4_K_S | 72 | partial | Detailed pros/cons for all six; includes fabricated V/Forth tooling and contradictory performance claims. |
| 14 | llama3.2:1b-instruct-q5_K_S | 70 | partial | All six with structured pros/cons; several errors (Rust no FFI, C dynamic typing, V educational-only, Forth libraries). |
| 15 | granite3-moe:1b-instruct-q5_0 | 68 | partial | All six with structured pros/cons but errors (Rust fast compile times, C slow, Forth dynamic runtime-checked memory). |
| 16 | yi-coder:1.5b-chat | 65 | partial | Refusal preamble then brief pros/cons for all six; several inaccuracies (Erlang lacks async, V as scripting). |
| 17 | yi-coder:1.5b-chat-q4_0 | 65 | partial | All six with pros/cons; real errors such as Rust lacking concurrency support and C not high-level. |
| 18 | smollm:1.7b-instruct-v0.2-q3_K_L | 62 | partial | All six with pros/cons but misidentifies V as Visual Basic and makes generic Erlang/Forth claims. |
| 19 | deepseek-coder:1.3b-instruct-q5_0 | 60 | partial | Covers all six with pros/cons but multiple factual errors (Rust actor model, C garbage collection, C slower than Python). |
| 20 | qwen2-math:1.5b-instruct-q4_0 | 60 | partial | All six with pros/cons but misidentifies V as Visual Basic and calls C high-level. |
| 21 | deepseek-coder:1.3b-instruct-q4_1 | 58 | partial | All six with pros/cons but errors (Erlang lacks concurrency, C high-level, V scripting, Python steep curve). |
| 22 | qwen2.5-coder:1.5b-instruct-q4_0 | 58 | partial | All six with pros/cons but generic and shallow; V/Forth features wrong (functional, concurrency, GC). |
| 23 | yi-coder:1.5b-chat-q4_K_S | 58 | partial | All six with pros/cons but generic and several errors (V for AI/ML, Forth statically typed math). |
| 24 | qwen2.5-coder:1.5b-base-q3_K_L | 55 | partial | All six with pros/cons but shallow and templated, with identical V/Forth entries and wrong C/Forth claims. |
| 25 | qwen2.5-coder:1.5b-instruct-q3_K_L | 55 | partial | All six but V and Forth wrongly described as functional/GC languages similar to Erlang, plus mismatched C cons. |
| 26 | qwen2:1.5b | 55 | partial | All six with pros/cons but wrong claims (Rust slow, Erlang not concurrent, Forth not high-level) and V very thin. |
| 27 | stablelm2:1.6b-chat-q3_K_L | 55 | partial | All six with pros/cons but major errors (V as OS kernel, Rust JIT compiler, Erlang as VM). |
| 28 | deepseek-coder:1.3b-instruct-q5_K_S | 50 | partial | Brief pros/cons for all six but shallow and several wrong claims (C not for high performance, same for Erlang/Python/V/Forth). |
| 29 | smollm2:1.7b-instruct-q3_K_L | 50 | partial | All six but formulaic: identical generic cons for every language and wrong claims (V/Forth 1960s, V safety). |
| 30 | tinydolphin:1.1b-v2.8-q6_K | 50 | partial | All six with pros/cons but numerous fabricated claims (Rust not free, Erlang large community, Python high performance). |
| 31 | qwen2:1.5b-instruct | 42 | partial | Describes all six languages but gives pros/cons only for Rust; V/Forth characterizations shaky. |
| 32 | qwen2:1.5b-instruct-q4_K_S | 40 | partial | All six but generic repetitive filler with wrong claims (Python syntax not simple, identical V/Forth entries). |
| 33 | qwen2:1.5b-instruct-q3_K_L | 35 | partial | Only Rust, C, Erlang and Python covered (V and Forth missing), with errors like Rust and C being slow. |
| 34 | stablelm2:1.6b-zephyr-q3_K_L | 35 | partial | All six mentioned but no actual cons given and several mischaracterizations (Erlang as an OS, V as text-based interpreted). |
| 35 | internlm2:1.8b-chat-v2.5-q3_K_S | 30 | partial | Brief one-line descriptions of all six but the Cons list just repeats the Pros list verbatim. |
| 36 | reader-lm:1.5b-q3_K_L | 30 | partial | Covers all six but degenerates into repeated walls of text with fabricated claims (V from Haskell, Forth from Pascal). |
| 37 | tinyllama:1.1b-chat-v1-q6_K | 30 | partial | Attempts all six but heavily fabricated (C object-oriented, V for VR/AR, Forth hybrid functional/OO). |
| 38 | reader-lm:latest | 28 | partial | Brief descriptions of all six plus repetition, but no pros and cons summary at all. |
| 39 | qwen2-math:1.5b-instruct-q3_K_L | 25 | partial | Only pairwise Rust-vs-other snippets; misses V and Forth and includes wrong performance/memory claims. |
| 40 | qwen2-math:1.5b-instruct-q4_K_S | 25 | partial | Only five languages (no V), garbled labels (argo/concons) and identical generic cons for every language. |
| 41 | qwen2:1.5b-instruct-q4_0 | 20 | incorrect | Declines to compare, gives no pros/cons, and mischaracterizes V and Forth. |
| 42 | qwen2-math:1.5b-instruct | 15 | incorrect | Mostly fabricated: calls Rust and C dynamically typed, claims all languages are paid; pros/cons largely wrong. |
| 43 | tinyllama:1.1b-chat-v0.6-q6_K | 10 | incorrect | Only Rust has pros/cons; other languages left as empty degenerate lists, failing the task. |
| 44 | yi-coder:1.5b | 2 | incorrect | Misreads the task and asks for category data instead of making any comparison. |
| 45 | yi-coder:1.5b-chat-q4_1 | 2 | incorrect | Asks user to supply the comparison instead of answering. |
| 46 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only the word safe; no comparison at all. |
| 47 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only the word safe; no comparison at all. |
| 48 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Off-topic Python code dump unrelated to the prompt. |
| 49 | reader-lm:1.5b | 0 | incorrect | Merely restates the prompt and gives no comparison. |

## Ungradable

- reader-lm:1.5b-q4_K_S - Model error with no response section; no usable output.
- reader-lm:1.5b-q4_0 - Model error with no response section; no usable output.
- qwen2-math:1.5b - Model error with no response section; no usable output.
