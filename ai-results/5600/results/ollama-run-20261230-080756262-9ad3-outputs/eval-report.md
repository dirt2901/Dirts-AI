# Evaluation report - ai-results/5600/results/ollama-run-20261230-080756262-9ad3-outputs

Generated 2027-01-01T10:49:56 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261230-080756262-9ad3-outputs`
- Prompt: make a comparison between Rust, C, Erlang, Python, V and Forth and summarize pros and cons
- Graded: 107, ungradable: 8
- Average score: 51.3
- Verdicts: correct 8, incorrect 11, partial 88

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-instruct-q4_K_S | 85 | correct | Full, generally accurate comparison of all six with clear pros and cons. |
| 2 | qwen2.5-coder:1.5b-instruct-q4_K_M | 84 | correct | Comprehensive and accurate on all six with clear pros and cons. |
| 3 | smollm:1.7b-instruct-v0.2-q4_K_S | 84 | correct | Clear, accurate pros and cons for all six with sensible comparison. |
| 4 | qwen2.5-coder:1.5b-base-q4_K_S | 83 | correct | Accurate, well-structured pros and cons for all six; a few minor slips. |
| 5 | falcon3:1b-instruct-q4_K_M | 82 | correct | Accurate, clear pros and cons for all six; minor quibbles on Erlang stdlib and Forth concurrency. |
| 6 | granite3-moe:1b-instruct-q5_K_M | 82 | correct | Concise, accurate pros and cons for all six; V description slightly off but acceptable. |
| 7 | qwen2.5:1.5b-instruct | 82 | correct | Full, accurate pros and cons for all six; minor 'all high-level' slip. |
| 8 | qwen:1.8b-chat-q3_K_L | 82 | correct | Covers all six accurately and concisely with sensible pros and cons; minor Erlang actor/channel phrasing. |
| 9 | gemma3:1b-it-q8_0 | 74 | partial | Very strong detailed comparison, but V is wrongly described as a visual programming language. |
| 10 | gemma3:1b-it-qat | 72 | partial | Accurate and detailed but omits V entirely. |
| 11 | granite3.1-moe:1b-instruct-q5_0 | 72 | partial | Good detailed coverage of all six; wrong claim that Erlang lacks garbage collection. |
| 12 | qwen2.5-coder:1.5b-instruct-q4_0 | 72 | partial | Covers all six concisely and mostly correctly; minor errors (V GC, Forth limited performance). |
| 13 | granite3-moe:1b-instruct-q5_K_S | 70 | partial | Concise and mostly accurate, but C 'vast standard library' and Rust limited tooling are wrong. |
| 14 | granite3-dense:2b-instruct-q2_K | 68 | partial | Concise and mostly right; errors on Rust concurrency and V's safety. |
| 15 | qwen2.5:1.5b-instruct-q4_K_M | 68 | partial | Detailed and mostly accurate; wrong claim that Python has no garbage collection. |
| 16 | yi-coder:1.5b-chat-q4_0 | 68 | partial | Mostly accurate with all six; minor errors (Erlang lacks built-in libraries, C compile-time complaint). |
| 17 | qwen2.5:1.5b-instruct-q3_K_L | 66 | partial | Good coverage of six; Rust garbage collector claim wrong, otherwise sound. |
| 18 | smollm2:1.7b-instruct-q4_K_M | 66 | partial | All six with pros and cons; V wrongly called functional, otherwise mostly accurate. |
| 19 | stablelm2:1.6b-zephyr-q4_0 | 66 | partial | Covers six sensibly; V described as hardware/system abstraction ('Virtual'), minor errors. |
| 20 | deepseek-coder:1.3b-instruct-q4_1 | 65 | partial | All six with pros/cons; a few wrong claims (C/Python less mature or less performant, C less interoperability). |
| 21 | llama3.2:1b-instruct-q5_0 | 65 | partial | Covers all six mostly accurately; V called functional/high-level and Rust limited low-level access. |
| 22 | qwen2.5:1.5b-instruct-q4_0 | 65 | partial | All six covered with pros and cons; minor errors (Python steep learning curve, V narrow). |
| 23 | qwen2.5:1.5b-instruct-q4_K_S | 64 | partial | Table malformed (cons mixed into pros) but content mostly accurate across all six. |
| 24 | stablelm2:1.6b-chat-q4_K_M | 64 | partial | Detailed and mostly sensible, but C called a hardware description language and V/Forth mischaracterised. |
| 25 | stablelm2:1.6b-zephyr-q3_K_L | 64 | partial | Mostly accurate and full; some errors (C called assembly language/no type checking, V vague). |
| 26 | deepseek-coder:1.3b-instruct-q4_K_M | 62 | partial | All six covered; some odd claims (fear of concurrency, V lack of GC as a pro) but largely useful. |
| 27 | granite3.1-moe:1b-instruct-q5_1 | 62 | partial | Good on Rust/C/Erlang/Python/Forth; V misidentified as Verilog. |
| 28 | granite3.1-moe:1b-instruct-q5_K_M | 62 | partial | Covers six well except V misidentified as Verilog and Erlang typing wrong. |
| 29 | internlm2:1.8b-chat-v2.5-q3_K_M | 62 | partial | Covers six with mostly good points; V vague and Forth 'natural language processing' wrong. |
| 30 | llama3.2:1b-instruct-q5_1 | 62 | partial | Strong overall, but V is misidentified as Verilog and described as a hardware language. |
| 31 | llama3.2:1b-instruct-q5_K_M | 62 | partial | Mostly accurate, but V called an assembly language and Forth description weak. |
| 32 | llama3.2:1b-instruct-q5_K_S | 62 | partial | Good on Rust/C/Erlang/Python/Forth, but V is wrongly described as Google's V8 JavaScript engine. |
| 33 | qwen2.5-coder:1.5b-base | 62 | partial | All six covered; Rust GC wrong, Forth syntax claimed similar to C. |
| 34 | qwen2.5-coder:1.5b-instruct-q3_K_L | 62 | partial | Comprehensive and mostly right; contradictory Forth concurrency statements. |
| 35 | qwen:1.8b-chat-q3_K_M | 62 | partial | Covers all six; V described as a virtual-machine language and some vague/inaccurate claims. |
| 36 | smollm2:1.7b-instruct-q4_K_S | 62 | partial | Mostly good; V and Forth wrongly called scripting languages with manual memory. |
| 37 | smollm:1.7b-instruct-v0.2-q4_K_M | 62 | partial | Covers all six; some errors (Rust manual memory, Forth not for systems, V contradictory). |
| 38 | stablelm2:1.6b-chat-q3_K_L | 62 | partial | Good on most; V described as a VM for Erlang, some portability claims wrong. |
| 39 | granite3.1-moe:1b-instruct-q5_K_S | 60 | partial | All six with pros/cons, but mislabels Erlang as lower-level and V with smart pointers; some inaccurate claims. |
| 40 | qwen2.5-coder:1.5b-instruct | 60 | partial | Good on most; V and Forth get copied generic concurrency/fault-tolerance claims. |
| 41 | stablelm2:chat | 60 | partial | Solid structure but V misdescribed as hardware/abstraction language and some Rust claims questionable. |
| 42 | deepseek-coder:1.3b-instruct-q5_K_S | 58 | partial | Mostly okay but says Rust unsuitable for systems/embedded and C less mature than Rust/Erlang. |
| 43 | granite3-moe:1b-instruct-q5_1 | 58 | partial | Concise and mostly accurate; wrong that Erlang has no built-in concurrency and C has no runtime errors. |
| 44 | qwen2.5-coder:1.5b-base-q4_1 | 58 | partial | Accurate one-line characterizations of all six but explicitly declines to summarize pros and cons. |
| 45 | stablelm2:1.6b-chat-q4_0 | 58 | partial | Detailed on most; V wrongly called a Lisp-tradition functional language; adds off-topic Ruby/Go/Smalltalk. |
| 46 | stablelm2:1.6b-zephyr | 58 | partial | Good coverage; V wrongly copied Python description, Rust hot reload/actors wrong. |
| 47 | stablelm2:zephyr | 58 | partial | Covers six; errors: Erlang processes share memory, V scripting, Forth slower than Python. |
| 48 | yi-coder:1.5b-chat-q4_1 | 58 | partial | Mostly reasonable; errors on Erlang GC and V described as AI/ML language. |
| 49 | deepseek-coder:1.3b-instruct-q5_1 | 55 | partial | Covers six but errors: Rust garbage collected and not fast, C slower than others. |
| 50 | deepseek-coder:1.3b-instruct-q5_K_M | 55 | partial | All six covered; Python called unpopular/complex and V wrongly described as automation language. |
| 51 | llama3.2:1b-instruct-q6_K | 55 | partial | Covers six but errors: C slow, V called V6, Forth called assembly language, misleading Rust claims. |
| 52 | qwen2.5-coder:1.5b-base-q4_0 | 55 | partial | All six covered; wrong claims (Rust faster than C, V/Forth garbage collection and concurrency). |
| 53 | qwen2.5-coder:1.5b-instruct-q4_1 | 55 | partial | Covers six in detail but wrongly says Rust uses GC, C has no type checking, Forth has rich libraries. |
| 54 | qwen2.5:1.5b-instruct-q4_1 | 55 | partial | Covers six but false claims: Rust runs on JIT, Python/V/Forth use garbage collection or lack safety. |
| 55 | smollm2:1.7b-instruct-q3_K_L | 55 | partial | Covers all six but includes several wrong claims (C lacks strong typing, V smart pointers, Forth high-level/security). |
| 56 | smollm:1.7b-instruct-v0.2-q3_K_L | 55 | partial | Explicitly covers only five languages (omits V); otherwise mostly accurate. |
| 57 | stablelm2:1.6b-chat | 55 | partial | Covers all six; C wrongly called slow and capable of interpreted code, plus several dubious performance claims. |
| 58 | granite3-moe:1b-instruct-q5_0 | 52 | partial | Covers six; errors: Rust not low-level, C slow, V purely functional. |
| 59 | qwen2:1.5b-instruct-q3_K_L | 52 | partial | Covers six but contradictory errors (Rust/C 'slow execution', V/Forth generic). |
| 60 | qwen2:1.5b-instruct-q4_1 | 52 | partial | Covers six briefly; errors: C lacks type system/concurrency, Forth lacks low-level support. |
| 61 | qwen:1.8b-chat-q3_K_S | 52 | partial | Covers all six descriptively; no real pros/cons summary and many gaps. |
| 62 | yi-coder:1.5b-chat-q4_K_M | 52 | partial | Covers six but vague, with wrong claims (Erlang ill-suited to web, C/Rust OOP comments). |
| 63 | internlm2:1.8b-chat-v2.5-q3_K_L | 50 | partial | Several errors: C lacks static typing and is slow, V/Forth called functional. |
| 64 | qwen2.5:1.5b | 50 | partial | Good parts but summary contradicts facts (Python/Erlang manual memory, C/Forth automatic GC). |
| 65 | stablelm2:1.6b | 50 | partial | Moderate; does not actually compare V ('not a language'), Rust dynamic typing wrong. |
| 66 | stablelm2:latest | 50 | partial | Mostly decent but V is misidentified as an ancient FORTH/FOR//L interpreter and other errors. |
| 67 | yi-coder:1.5b-chat | 50 | partial | Covers six but false claims: C not suitable embedded/real-time, Erlang not real-time, Forth slow. |
| 68 | qwen2-math:1.5b-instruct-q4_K_S | 48 | partial | All six listed but C called high-level/low-performance, V assembly, repeated boilerplate cons. |
| 69 | qwen2:1.5b-instruct-q4_K_M | 48 | partial | Mostly descriptions without clear pros/cons; V creation date and Forth/V facts wrong. |
| 70 | yi-coder:1.5b-chat-q5_0 | 48 | partial | Covers six but numerous errors (Rust lacks generics/pattern matching, Python steep curve, Erlang bad for microservices). |
| 71 | deepseek-coder:1.3b-instruct-q5_0 | 45 | partial | All six covered briefly but multiple errors (C/V no static typing, Python lacks high-level features, Forth slow). |
| 72 | qwen2-math:1.5b-instruct-q4_0 | 45 | partial | V treated as hypothetical, Erlang/C descriptions often wrong, though Python and some points correct. |
| 73 | qwen2.5-coder:1.5b-base-q3_K_L | 45 | partial | Covers six but errors: Rust GC, Erlang strong typing, Python no concurrency/less dynamic, Forth scripting. |
| 74 | qwen2:1.5b-instruct-q4_0 | 45 | partial | Covers six briefly but errors: Rust GC, Python complex syntax, V/Forth large standard library. |
| 75 | qwen2:1.5b-instruct-q4_K_S | 45 | partial | Mostly descriptions, no clear pros/cons; V and Forth facts wrong. |
| 76 | reader-lm:1.5b-q4_K_S | 45 | partial | All six covered but massively repeated; errors (C lacks strong type checking, Python 'optimized for high performance'). |
| 77 | qwen2-math:1.5b-instruct | 42 | partial | Lists generic tags; errors (Rust easy, C tiny community, V functional) and huge repetition. |
| 78 | qwen2.5:0.5b-instruct-fp16 | 40 | partial | Many errors: C uses &/&mut, glibc part of kernel, C slower than Python, Erlang/Forth strongly typed. |
| 79 | qwen2:1.5b | 40 | partial | Many wrong attributions: Rust by Microsoft, Erlang by Brendan Eich, V by Haskell creators, Forth by FORTRAN creators. |
| 80 | qwen2:1.5b-instruct | 40 | partial | Covers six loosely; wrong claims (Rust OOP/slow, V functional lambda calculus, Forth lambda calculus). |
| 81 | stablelm2:1.6b-zephyr-q4_K_M | 40 | partial | Says C was developed by Microsoft, misdescribes V, and gives little real pros/cons summary. |
| 82 | qwen2-math:1.5b-instruct-q4_1 | 38 | partial | All six listed but many false statements (Rust/C ancient, V vectorized, repeated boilerplate). |
| 83 | reader-lm:1.5b-q4_1 | 38 | partial | Omits V; wrongly calls C dynamically typed/interpreted and Forth high-level functional. |
| 84 | yi-coder:1.5b-chat-q4_K_S | 38 | partial | Numerous wrong claims: Rust GC/lacks concurrency, Erlang lacks concurrency, V SIMD, C slow. |
| 85 | yi-coder:1.5b-chat-q5_K_S | 38 | partial | Multiple fabrications: Erlang built on OCaml, Python no GC, Forth by Alan Kay, C high-level. |
| 86 | qwen2-math:1.5b-instruct-q3_K_L | 35 | partial | Garbled text ('st shallowness', 'Bercy cluster'); some correct basics but much nonsense. |
| 87 | qwen2-math:1.5b-instruct-q4_K_M | 35 | partial | Garbled/incomplete sentences, wrong V vectorized claim, mixed-language token; low reliability. |
| 88 | qwen2:0.5b-instruct-fp16 | 35 | partial | Many errors: C dates to 1950s, V/Forth wrongly characterized, contradictory comparisons. |
| 89 | qwen:1.8b-chat-v1.5-q3_K_S | 35 | partial | Omits Forth section; many wrong claims (Python high learning curve/no GC, V from 1980s). |
| 90 | tinydolphin:1.1b-v2.8-q6_K | 35 | partial | Only summarizes Rust; does not compare the other five languages. |
| 91 | tinyllama:1.1b-chat-v1-q6_K | 35 | partial | Incomplete (V missing, brief), calls Rust high-level, several vague claims. |
| 92 | granite3.1-dense:2b-instruct-q2_K | 32 | partial | Omits C and V; repeats 'Rust and Rust', claims Rust GC and RPM, garbled Erlang claims. |
| 93 | tinyllama:1.1b-chat-v0.6-q6_K | 32 | partial | Mostly about Rust; other languages barely covered; wrong claims (Rust lazy evaluation). |
| 94 | yi-coder:1.5b | 32 | partial | Omits V; false claims (C dynamic typing, Erlang from AT&T, Forth author); odd premise. |
| 95 | qwen:1.8b-chat-v1.5-q3_K_L | 30 | partial | Degenerates into massive repetition/gibberish after some reasonable early points. |
| 96 | reader-lm:1.5b-q4_K_M | 30 | partial | Echoes prompt, only Rust gets pros/cons; Rust 'built on C' and garbage-collection claims wrong. |
| 97 | sailor2:1b | 25 | incorrect | Largely invented content (C interpreted, Rust has GC, Erlang 'EMR', V 'Vaccuum'); unreliable. |
| 98 | sailor2:1b-chat-q8_0 | 25 | incorrect | Heavily hallucinated (Rust microkernel/C++ mutex, ErlangScript, V Von Neumann); unreliable. |
| 99 | reader-lm:1.5b | 22 | incorrect | Repetitive nonsense (Rust purely functional, Erlang dynamically typed interpreted, V/Forth assembly). |
| 100 | internlm2:1.8b-chat-v2.5-q3_K_S | 20 | incorrect | Degenerate repetitive text ('It is a type system'); fails to provide a meaningful comparison. |
| 101 | qwen:1.8b-text-v1.5-q3_K_S | 20 | incorrect | Repetitive template text with the same vacuous claims for every language; V and Forth called assembly. |
| 102 | llama-guard3:1b-q4_0 | 5 | incorrect | Output is only 'safe' - no answer. |
| 103 | llama-guard3:1b-q4_1 | 5 | incorrect | Output is only 'safe' - no answer. |
| 104 | llama-guard3:1b-q4_K_M | 5 | incorrect | Output is only 'safe' - no answer. |
| 105 | llama-guard3:1b-q4_K_S | 5 | incorrect | Output is only 'safe' - no answer. |
| 106 | qwen2.5-coder:1.5b-base-q4_K_M | 5 | incorrect | Output is only 'for each.' - no answer. |
| 107 | reader-lm:0.5b-fp16 | 5 | incorrect | Echoes the prompt verbatim - no answer. |

## Ungradable

- qwen:1.8b-text-v1.5-q3_K_L - No output (guardrail repetition error).
- qwen:1.8b-text-v1.5-q3_K_M - No output (guardrail repetition error).
- qwen:1.8b-chat-v1.5-q3_K_M - No output (guardrail repetition error).
- reader-lm:latest - No output (guardrail repetition error).
- reader-lm:1.5b-q4_0 - No output (timed out while streaming).
- qwen2-math:1.5b - No output (guardrail repetition error).
- reader-lm:1.5b-q3_K_L - No output (timed out while streaming).
- qwen:1.8b-text-v1.5-q2_K - No output (guardrail repetition error).
