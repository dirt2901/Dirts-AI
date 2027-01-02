# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-173837146-b463-outputs

Generated 2027-01-01T23:08:00 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-173837146-b463-outputs`
- Prompt: make a comparison between Rust, C, Erlang, Python, V and Forth and summarize pros and cons
- Template snapshot: `eval-template.md` (canonical key `compare-langs-6-519d1f4d`, version 1)
- Graded: 45, ungradable: 7
- Average score: 52.6
- Verdicts: correct 6, incorrect 7, partial 32

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5:1.5b-instruct-q4_K_S | 90 | correct | Accurate, well-balanced overview and pros/cons for all six languages with a coherent comparative summary. |
| 2 | qwen2.5-coder:1.5b-instruct-q3_K_L | 84 | correct | Clear, balanced pros and cons for all six; only minor errors such as Erlang's type system and a mislabeled Python con. |
| 3 | qwen2.5:1.5b-instruct-q3_K_L | 80 | correct | Covers all six with clear pros/cons and summary; mostly accurate though Python memory management is wrongly described. |
| 4 | qwen2.5-coder:1.5b-base-q3_K_L | 78 | correct | Comparison table and details cover all six with mostly accurate pros/cons; Rust embedded claim and filler LoC metrics are weak points. |
| 5 | granite3-moe:1b-instruct-q5_K_S | 77 | correct | Concise pros and cons for all six; mostly accurate with minor errors such as calling C low-performance and Forth dynamically typed. |
| 6 | smollm2:1.7b-instruct-q3_K_L | 76 | correct | Covers all six with pros and cons plus examples; generally fair, though some claims and code examples are inaccurate. |
| 7 | qwen2.5-coder:1.5b-base-q4_K_S | 74 | partial | Structured pros/cons for all six but several entries are vague or contradictory (Python memory safety, Forth high-level, copied V/Forth cons). |
| 8 | smollm:1.7b-instruct-v0.2-q3_K_L | 74 | partial | Covers all six with fair pros/cons but lists Forth twice and includes false claims such as Forth's strong concurrency and error tolerance. |
| 9 | deepseek-coder:1.3b-instruct-q4_1 | 72 | partial | All six languages get pros and cons but some claims are wrong (C less popular, Python less popular/secure, Erlang unsuitable for real-time). |
| 10 | granite3.1-moe:1b-instruct-q5_0 | 72 | partial | Solid pros/cons for Rust, C, Erlang, Python and Forth but misidentifies V as Verilog and draws conclusions from that error. |
| 11 | llama3.2:1b-instruct-q5_1 | 72 | partial | Covers all six with detailed sections but repeats content and wrongly calls V a Pascal dialect and Rust unsuitable for embedded/real-time. |
| 12 | qwen2.5-coder:1.5b-base-q4_0 | 72 | partial | Covers all six with coherent pros/cons and summary but has errors such as Forth's large ecosystem and V for web/cloud development. |
| 13 | granite3.1-moe:1b-instruct-q5_K_S | 70 | partial | Covers all six in detail but misidentifies V as VHDL and wrongly says Python lacks garbage collection; otherwise solid. |
| 14 | llama3.2:1b-instruct-q5_K_S | 70 | partial | Covers all six with pros/cons and summary but contradicts itself on Rust/Erlang concurrency and wrongly calls C slow. |
| 15 | qwen2.5:1.5b-instruct-q4_0 | 70 | partial | Good pros/cons for Rust, C, Erlang, Python and Forth but misidentifies V as Visual Basic and draws its summary from that error. |
| 16 | yi-coder:1.5b | 68 | partial | Covers all six with pros/cons but has errors such as Rust lacking concurrency support, C slower than Rust and weak V/Forth claims. |
| 17 | yi-coder:1.5b-chat-q4_0 | 68 | partial | All six get pros/cons but several claims are wrong (C high-level and thread-safe, Erlang unsuitable for real-time, Forth garbage collector). |
| 18 | llama3.2:1b-instruct-q5_K_M | 66 | partial | Covers all six with structured pros/cons but has many false claims (C slow, Erlang async/await, V not a real language) and invented licensing details. |
| 19 | qwen2.5-coder:1.5b-instruct-q4_0 | 66 | partial | Covers all six but includes real errors such as Rust fast compile times, Erlang described as new and Python lacking concurrency. |
| 20 | deepseek-coder:1.3b-instruct-q5_0 | 62 | partial | Covers all six with pros/cons but misidentifies V as a Common Lisp variant and makes wrong claims about Python's ecosystem and Forth's speed. |
| 21 | deepseek-coder:1.3b-instruct-q4_K_M | 60 | partial | Covers all six but contains clear errors: Rust has a garbage collector, C slower than Python/Java, V a web scripting language. |
| 22 | deepseek-coder:1.3b-instruct-q5_K_S | 60 | partial | Covers all six but has contradictions and errors such as Rust unsuitable for concurrent programming and 'debugging is easier' listed as a Python con. |
| 23 | llama3.2:1b-instruct-q5_0 | 58 | partial | Attempts pros/cons for all six but is very repetitive, V is malformed and the summary table contains many wrong entries (C memory safe, Forth safe). |
| 24 | granite3-moe:1b-instruct-q5_0 | 55 | partial | Covers most languages adequately but misidentifies V as Verilog, duplicates Python and omits the actual V language. |
| 25 | stablelm2:1.6b-zephyr-q3_K_L | 55 | partial | Covers all six but invents features (Rust Phantom classes, V 'stubs' concurrency, Forth built-in concurrency) and mischaracterizes C. |
| 26 | stablelm2:1.6b-chat-q3_K_L | 52 | partial | Covers all six but treats V as a virtual machine and makes numerous vague or incorrect claims across the languages. |
| 27 | yi-coder:1.5b-chat-q4_K_S | 52 | partial | Covers all six but makes multiple false and self-contradictory claims (C lacks strong typing, Python strongly typed and high-performance, Rust slower than Python). |
| 28 | qwen2-math:1.5b-instruct | 50 | partial | Lists pros/cons for all six but calls V hypothetical, is thin and generic, and ends with a nonsensical summary. |
| 29 | qwen2.5-coder:1.5b-instruct-q4_K_S | 48 | partial | Good pros/cons for Rust, C, Erlang and Python but explicitly replaces V and Forth with Java, leaving two languages uncovered. |
| 30 | qwen2:1.5b | 48 | partial | Covers Rust, C, Erlang, Python and V but omits Forth entirely; also misstates C as high-level and invents V's origin. |
| 31 | qwen2:1.5b-instruct-q4_K_S | 45 | partial | Mentions all six but gives only pros for most languages, no cons except Forth, and some false dates/characterizations. |
| 32 | qwen2-math:1.5b | 44 | partial | Names all six but many claims are wrong (Rust has garbage collection, Erlang limited concurrency) and the comparison table is largely filler. |
| 33 | yi-coder:1.5b-chat-q4_1 | 42 | partial | Covers all six but is a list of key points with many false claims (Erlang/Python/Forth strongly typed; Forth notes copied from V) and no real pros/cons. |
| 34 | qwen2-math:1.5b-instruct-q4_K_S | 40 | partial | Covers all six but misidentifies V as Visual Basic, repeats identical generic cons and makes false claims about Forth's ecosystem. |
| 35 | qwen2:1.5b-instruct-q3_K_L | 38 | partial | Lists all six but pros/cons are generic boilerplate with contradictions (Rust/C both fast and not fast, identical V/Forth entries). |
| 36 | qwen2-math:1.5b-instruct-q3_K_L | 35 | partial | Names all six but content is largely incoherent or wrong (Forth type/concurrency safety, C memory safety, generic performance notes). |
| 37 | qwen2:1.5b-instruct | 35 | partial | Omits V, repeats generic or false cons (C called dynamically typed, Rust lacks data structures) and only partially covers the prompt. |
| 38 | qwen2:1.5b-instruct-q4_0 | 35 | partial | Lists all six but many entries are self-contradictory or generic, with V and Forth copied from Python's data-science/ML pros/cons. |
| 39 | tinyllama:1.1b-chat-v0.6-q6_K | 20 | incorrect | Only gives Rust pros/cons and a vague paragraph with wrong mappings (Forth for machine learning); no meaningful six-language comparison. |
| 40 | tinydolphin:1.1b-v2.8-q6_K | 15 | incorrect | Discusses only Rust and its pros/cons; the other five languages are absent. |
| 41 | qwen2-math:1.5b-instruct-q4_0 | 12 | incorrect | Degenerate repetitive text ('haskt', 'multi-boy typed') that lists languages but makes no meaningful comparison. |
| 42 | yi-coder:1.5b-chat | 8 | incorrect | Provides a Python script with invented scores instead of a language comparison. |
| 43 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only the word 'safe'; no comparison at all. |
| 44 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only the word 'safe'; no comparison at all. |
| 45 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Asks for clarification instead of comparing the languages. |

## Ungradable

- reader-lm:latest - No output; generation aborted by repetition guardrail.
- reader-lm:1.5b-q4_0 - No output; generation aborted by repetition guardrail.
- reader-lm:1.5b - No output; generation aborted by repetition guardrail.
- tinyllama:1.1b-chat-v1-q6_K - No output; generation aborted by repetition guardrail.
- internlm2:1.8b-chat-v2.5-q3_K_S - No output; generation aborted by repetition guardrail.
- reader-lm:1.5b-q3_K_L - No output; generation aborted by repetition guardrail.
- qwen:1.8b-text-v1.5-q2_K - No output; generation aborted by repetition guardrail.
