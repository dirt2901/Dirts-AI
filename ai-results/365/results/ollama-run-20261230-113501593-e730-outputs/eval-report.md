# Evaluation report - ai-results/365/results/ollama-run-20261230-113501593-e730-outputs

Generated 2027-01-01T10:13:29 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261230-113501593-e730-outputs`
- Prompt: list steps to convert python into Forth
- Graded: 46, ungradable: 5
- Average score: 30.7
- Verdicts: incorrect 13, partial 33

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5:1.5b-instruct-q4_0 | 60 | partial | Solid outline: learn Forth, decompose Python, convert data structures, rewrite loops/conditionals, test; still no concrete words |
| 2 | granite3.1-moe:1b-instruct-q5_0 | 58 | partial | Good discussion of paradigm differences and sound outline (understand, review, design, translate, test) but lacks concrete Forth mapping |
| 3 | qwen2.5:1.5b-instruct-q3_K_L | 57 | partial | Good structured outline of mapping loops/conditionals/functions to Forth constructs but some word errors (next) and no full detail |
| 4 | qwen2-math:1.5b-instruct-q4_0 | 55 | partial | Solid generic steps (understand, identify Forth constructs, write, test, optimize) but no concrete Forth examples |
| 5 | qwen2-math:1.5b-instruct-q4_K_S | 55 | partial | Reasonable translation approach (simple functions, loops/lists, stack operations, Forth commands) but generic and lacks syntax |
| 6 | qwen2.5:1.5b-instruct-q4_K_S | 55 | partial | Reasonable outline (understand, map, translate, test) but says to build a Forth interpreter and its add example is wrong |
| 7 | yi-coder:1.5b-chat-q4_K_S | 55 | partial | Sensible outline (learn both, build conversion table, write, test) and honest about differences but stays generic |
| 8 | deepseek-coder:1.3b-instruct-q5_K_S | 50 | partial | Reasonable generic plan (understand syntax, identify features, write rules, test, implement) without Forth specifics |
| 9 | llama3.2:1b-instruct-q5_K_M | 50 | partial | Reasonable general workflow (choose Forth, learn it, translate data and control structures) but no concrete mappings |
| 10 | qwen2-math:1.5b-instruct-q3_K_L | 50 | partial | Reasonable steps (understand stack-based Forth, translate manually, test) but overstates availability of auto-converters |
| 11 | deepseek-coder:1.3b-instruct-q5_0 | 48 | partial | Sensible generic plan (identify features, plan, translate, test) but lacks actual Forth constructs |
| 12 | granite3-moe:1b-instruct-q5_0 | 45 | partial | Reasonable generic steps (understand, recreate, test, optimize, document) but no Forth-specific detail |
| 13 | llama3.2:1b-instruct-q5_K_S | 45 | partial | Decent high-level steps (map constructs to Forth words, build mapping) with irrelevant Cython/Numba detour |
| 14 | qwen2.5-coder:1.5b-instruct-q3_K_L | 45 | partial | General convert/write/test steps with a correct Forth helloWorld output-word example but little concrete method |
| 15 | qwen2.5-coder:1.5b-base-q4_K_S | 40 | partial | Reasonable overall flow but includes wrong claims (no variables in Forth) and a confused description of Forth calls |
| 16 | qwen2.5-coder:1.5b-instruct-q4_K_S | 40 | partial | Attempts concrete translation with create/!/if/else but uses wrong Forth syntax (endif, print, missing initial store) |
| 17 | qwen2:1.5b | 40 | partial | Generic feature-identify/implement/test/optimize steps padded with 'consider adding' filler; no Forth specifics |
| 18 | qwen2-math:1.5b-instruct | 38 | partial | General understand/translate/test outline but claims Python-to-Forth compilers exist and the Forth example is garbled |
| 19 | deepseek-coder:1.3b-instruct-q4_K_M | 36 | partial | Has a sensible outline and test/optimize steps but the shown Forth translation is syntactically wrong |
| 20 | qwen2-math:1.5b | 35 | partial | Vague understand/convert/test steps with confused notion of Forth built-in modules and no real mapping |
| 21 | qwen2.5-coder:1.5b-instruct-q4_0 | 35 | partial | Generic translate-test-debug steps but relies on fabricated pyForth/ForthPython interpreters and gives no real Forth translation |
| 22 | qwen2:1.5b-instruct-q3_K_L | 35 | partial | Very vague steps with the incorrect idea that a Forth interpreter can translate/run Python code |
| 23 | stablelm2:1.6b-chat-q3_K_L | 33 | partial | Generic steps prefaced by the false claim that Forth is an assembly language |
| 24 | granite3-moe:1b-instruct-q5_K_S | 30 | partial | Vague six-step plan with errors (claims Python is stack-based and one-to-one with Forth) |
| 25 | granite3.1-moe:1b-instruct-q5_K_S | 30 | partial | Generic steps undermined by false claim that Forth uses randomized subtraction |
| 26 | internlm2:1.8b-chat-v2.5-q3_K_S | 30 | partial | Vague on-topic steps with no Forth specifics and a nonsensical 'write a new Python script' step |
| 27 | yi-coder:1.5b | 30 | partial | Notes the difficulty but gives a vague interpreter approach and a wrong Forth example (: x DEFINE 5 OVER PRINT ;) |
| 28 | qwen2:1.5b-instruct-q4_0 | 25 | partial | Generic rewrite/test steps wrapped in false claims about Forth (Lisp dialect, PDP-11, no data types) |
| 29 | reader-lm:1.5b-q4_0 | 25 | partial | Describes writing a dubious converter script with invented functions rather than actual conversion steps |
| 30 | reader-lm:1.5b-q4_K_S | 25 | partial | Generic translate/check steps with a Python-like define syntax falsely presented as Forth |
| 31 | llama3.2:1b-instruct-q5_0 | 22 | partial | Fabricated Forth dialects (For4/Mach4/P4) and generic content; little accurate translation guidance |
| 32 | yi-coder:1.5b-chat-q4_0 | 22 | partial | Few nominal steps mixed with false claims (Forth statically typed, dict/sys.exit commands) |
| 33 | qwen2:1.5b-instruct-q4_K_S | 20 | partial | Advice is about learning/practising Forth generally rather than steps to convert Python; lists non-Forth commands |
| 34 | smollm:1.7b-instruct-v0.2-q3_K_L | 15 | incorrect | Invented interpreters and broken, repetitive Forth code; does not provide valid conversion steps |
| 35 | qwen2.5-coder:1.5b-base-q4_0 | 12 | incorrect | Wrong procedure: write Python, save as .py, load and RUN it in a Forth interpreter |
| 36 | reader-lm:1.5b-q3_K_L | 10 | incorrect | Claims Forth is functional with Python-like syntax and presents Python code as the Forth translation |
| 37 | smollm2:1.7b-instruct-q3_K_L | 10 | incorrect | Steps are about learning a Forth dictionary, not converting Python; nonsense like 'Forth the System' |
| 38 | yi-coder:1.5b-chat | 10 | incorrect | Hallucinated python_to_Forth/pyForth code that does not convert anything |
| 39 | yi-coder:1.5b-chat-q4_1 | 10 | incorrect | Meaningless example (start 20 put end) and wrong claims about ASCII characters and py-forth |
| 40 | tinydolphin:1.1b-v2.8-q6_K | 8 | incorrect | Fabricated Forth syntax (define x 1) and invented steps; not real conversion guidance |
| 41 | qwen2:1.5b-instruct | 5 | incorrect | Invents python-to-fourth/fourth-to-fourth tools and misdescribes Forth; no valid steps |
| 42 | qwen:1.8b-text-v1.5-q2_K | 5 | incorrect | Claims Forth is not a real programming language and gives no steps |
| 43 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Nonsense about pip-installing a Forth compiler and writing Python programs; does not address conversion |
| 44 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | Answers about converting Python to Fortran, not Forth - off topic |
| 45 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is a guardrail label (unsafe S1), not an answer |
| 46 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is a guardrail label (unsafe S1), not an answer |

## Ungradable

- llama3.2:1b-instruct-q5_1 - Errored with repetition-loop guardrail and no response
- reader-lm:latest - Errored with repetition-loop guardrail and no response
- reader-lm:1.5b - Errored with repetition-loop guardrail and no response
- stablelm2:1.6b-zephyr-q3_K_L - Errored with repetition-loop guardrail and no response
- qwen2.5-coder:1.5b-base-q3_K_L - Errored with repetition-loop guardrail and no response
