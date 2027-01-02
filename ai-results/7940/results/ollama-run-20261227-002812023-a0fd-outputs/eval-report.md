# Evaluation report - ai-results/7940/results/ollama-run-20261227-002812023-a0fd-outputs

Generated 2027-01-01T21:41:44 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261227-002812023-a0fd-outputs`
- Prompt: compare programming languages Go, Forth, C, Rust and list pros and cons for each
- Template snapshot: `eval-template.md` (canonical key `compare-langs-4-beab15a2`, version 1)
- Graded: 54, ungradable: 1
- Average score: 67.2
- Verdicts: correct 16, incorrect 2, partial 36

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gpt-oss-safeguard:120b | 97 | correct | Excellent thorough accurate pros/cons and comparison for all four. |
| 2 | gpt-oss:120b | 97 | correct | Excellent comprehensive accurate pros/cons and comparison for all four. |
| 3 | granite4.2:30b | 97 | correct | Excellent comprehensive accurate pros/cons and comparison for all four. |
| 4 | ornith-1.5:35b | 97 | correct | Excellent detailed accurate pros/cons and comparison for all four. |
| 5 | ornith-1.5:122b | 96 | correct | Excellent accurate concise pros/cons and comparison for all four. |
| 6 | qwen3-next:latest | 96 | correct | Excellent detailed accurate pros/cons and comparison for all four. |
| 7 | qwen3:32b | 96 | correct | Excellent accurate structured pros/cons and comparison for all four. |
| 8 | granite4.1:30b | 95 | correct | Excellent detailed accurate pros/cons for all four; minor quibbles. |
| 9 | qwen3:30b | 95 | correct | Excellent detailed accurate pros/cons and comparison for all four. |
| 10 | qwen2.5-coder:32b | 94 | correct | Accurate clear pros/cons and comparison for all four; minor quibbles. |
| 11 | gpt-oss-safeguard:20b | 93 | correct | Detailed accurate pros/cons and comparison table for all four; only tiny quibbles. |
| 12 | gpt-oss:20b | 93 | correct | Detailed accurate pros/cons and comparison tables for all four; minor table/format quirks. |
| 13 | deepseek-r1:32b | 92 | correct | Accurate clear pros/cons and summary for all four. |
| 14 | deepseek-r1:70b | 92 | correct | Accurate, clear pros/cons and comparison for all four. |
| 15 | lfm2.5:24b | 92 | correct | Accurate, concise pros and cons for all four languages with a useful comparison. |
| 16 | granite3.1-moe:1b-instruct-q3_K_L | 82 | correct | Concise accurate pros/cons for all four; minor error claiming Go faster than C. |
| 17 | gemma3:1b-it-q4_K_M | 78 | partial | Detailed coverage of all four, but notable errors (C attributed to Babbage/Lovelace, Go slower compile than C/Rust). |
| 18 | granite3-moe:1b-instruct-q4_1 | 78 | partial | Clear concise pros/cons for all four; minor errors (Go lacking web features, Rust lacking concurrency). |
| 19 | qwen2.5:1.5b-instruct-q3_K_M | 78 | partial | Detailed coverage of all four with mostly accurate pros/cons; several inaccuracies (Go dynamic typing, Forth origins). |
| 20 | gemma3:1b | 76 | partial | All four covered in depth, but errors like Forth attributed to George Stine, Rust gradual typing, and odd compile-time claims. |
| 21 | qwen2.5-coder:1.5b-base-q3_K_M | 72 | partial | Detailed all four but errors and repetition (Go/Rust memory management contradictions, Go complex learning). |
| 22 | deepseek-coder:1.3b-instruct | 70 | partial | All four with pros/cons, but errors (Go poor at concurrency/systems, Rust weak vs C). |
| 23 | deepseek-coder:1.3b-instruct-q4_0 | 68 | partial | All four with pros/cons; some errors (Go unsuitable systems programming, C concurrency, Forth). |
| 24 | llama3.2:1b-instruct-q3_K_M | 68 | partial | All four with pros/cons; some inaccurate claims (Forth no memory management, Rust exceptions). |
| 25 | llama3.2:1b-instruct-q4_0 | 68 | partial | Covers all four (plus extras) with reasonable pros/cons; some errors on Forth and added languages. |
| 26 | llama3.2:1b-instruct-q4_K_M | 68 | partial | Covers all four clearly but has several factual errors (Go derived from Erlang, Rust said to use GC and manual memory, etc.). |
| 27 | qwen2.5-coder:1.5b-instruct-q3_K_M | 68 | partial | Detailed pros/cons all four but several errors (concurrency contradictions, Rust stack memory). |
| 28 | qwen3:0.6b-q8_0 | 68 | partial | All four with reasonable pros/cons but superficial and some errors (C needs no memory management, Forth slow). |
| 29 | llama3.2:1b-instruct-q4_1 | 65 | partial | Clear structured pros/cons for all four but errors (Go no GC/manual memory, Rust has goroutines/channels). |
| 30 | smollm:1.7b-instruct-v0.2-q3_K_S | 65 | partial | Covers all four among many extras but errors (Go dynamically typed, Forth new, wrong Rust cons). |
| 31 | granite3-moe:1b-instruct-q3_K_M | 62 | partial | All four with pros/cons but repeated filler and errors (Rust uses C++ features, C supports many styles). |
| 32 | granite3.1-moe:1b-instruct-q4_K_S | 62 | partial | Covers all four with pros/cons, but some inaccurate claims and a Fortran slip in the summary. |
| 33 | deepseek-coder:latest | 60 | partial | All four with pros/cons but false claims (Go no GC, Go/C slower than Python/Java). |
| 34 | granite3-moe:1b-instruct-q3_K_L | 60 | partial | First four get brief pros/cons but mixed with many unrelated extra languages and some errors. |
| 35 | llama3.2:1b-instruct-q4_K_S | 58 | partial | Covers four plus C++ but errors (Go limited concurrency, C first developed 1959, odd Rust cons). |
| 36 | qwen2.5-coder:1.5b-instruct-q3_K_S | 58 | partial | Covers all four but many factual errors (Go faster than C/Rust, Go lacks GC, C/Rust slower than interpreted). |
| 37 | deepseek-coder:1.3b-instruct-q4_1 | 55 | partial | All four covered but confused claims (Go/Rust memory management contradictions, Forth/C error handling). |
| 38 | deepseek-coder:1.3b-instruct-q4_K_S | 55 | partial | All four covered but multiple incorrect claims (Forth strongly typed/less portable, C/Rust slower). |
| 39 | granite3.1-moe:1b-instruct-q3_K_M | 55 | partial | All four covered but many errors and a garbled Rust section with cons listed as pros. |
| 40 | granite4:350m | 55 | partial | All four listed but generic with fabricated claims (Forth extensive stdlib, Rust built on Rust, Forth syntax like C). |
| 41 | deepseek-coder:instruct | 52 | partial | All four covered but significant errors (Go lacks goroutines/channels, C called high-level, odd cons). |
| 42 | llama3.2:1b-instruct-q3_K_L | 52 | partial | All four with pros/cons but fabricated claims (Go built on Rust engine, no GC, C unsuitable real-time). |
| 43 | qwen2:1.5b-instruct-q3_K_M | 52 | partial | All four named but mostly pros only, thin/vague cons, and some inaccuracies (Forth distributed concurrency). |
| 44 | deepseek-coder:1.3b | 50 | partial | All four covered but contradictory/false claims (Go no GC, C memory safe, Rust weak concurrency). |
| 45 | yi-coder:1.5b-chat-q3_K_L | 50 | partial | All four mentioned but many misleading claims (Forth faster than compiled, Rust unsuitable for systems, Go poor at scale). |
| 46 | granite3.1-moe:1b-instruct-q4_K_M | 48 | partial | All four covered but many false claims (Go limited to C syntax, Forth strongly typed/stdlib, Rust goroutines). |
| 47 | qwen2.5:1.5b-instruct-q3_K_S | 45 | partial | All four named but garbled/misleading (Forth labeled Emacs Lisp, C as Apple C++, contradictory claims). |
| 48 | tinydolphin:1.1b-v2.8-q5_K_S | 45 | partial | Mentions all four but no real cons lists and major errors (C/Rust called interpreted, Forth KIP fiction). |
| 49 | smollm2:360m | 40 | partial | All four named but highly generic and largely copied bullets with errors on concurrency and memory management. |
| 50 | sailor2:1b-chat-q4_K_M | 28 | partial | Headings for all four but heavily hallucinated (Go GIL, Forth microservices/Racket, C becomes C#, Rust GC). |
| 51 | tinydolphin:1.1b-v2.8-q4_1 | 28 | partial | Only compares Go and Forth; C and Rust are missing. |
| 52 | tinyllama:1.1b-chat-v0.6-q4_K_M | 28 | partial | All four named but lists mostly generic positives, claims Forth/C/Rust use GC, and lacks real cons. |
| 53 | tinyllama:1.1b-chat-v1-q5_K_S | 22 | incorrect | Lists Fortran/Forthe/Ruby/C# etc. instead of proper Forth; mostly generic and fabricated. |
| 54 | tinyllama:1.1b-chat-v1-q4_K_S | 15 | incorrect | Adds wrong languages (Fortran, Ruby, Java) and does not properly compare Forth/Rust with pros and cons. |

## Ungradable

- mistral-medium-3.5:latest - No usable output; model timed out/errored.
