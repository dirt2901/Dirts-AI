# Evaluation report - ai-results/5600/results/ollama-run-20261230-164526861-0be1-outputs

Generated 2027-01-01T11:03:19 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261230-164526861-0be1-outputs`
- Prompt: list steps to convert python into Forth
- Graded: 111, ungradable: 11
- Average score: 24.1
- Verdicts: incorrect 54, partial 57

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_K_S | 72 | partial | Strong AST-to-Forth pipeline covering constructs, runtime and testing; generic and has a few minor Forth errors. |
| 2 | qwen2.5:1.5b | 65 | partial | Good compiler-style outline (understand, parse AST, map constructs, test), but example code is bogus. |
| 3 | granite3-moe:1b-instruct-q5_K_M | 60 | partial | Concise, sound outline (understand, identify differences, translate, test, refine); vague. |
| 4 | falcon3:1b-instruct-q4_K_M | 58 | partial | Covers Forth stack basics and translating functions, control flow, data and I/O; lacks detail. |
| 5 | granite3-moe:1b-instruct-q5_1 | 55 | partial | Mostly sensible steps: learn Forth, identify types/operators/memory, reimplement and test; vague. |
| 6 | granite3.1-moe:1b-instruct-q5_K_M | 55 | partial | Cautious, mostly accurate outline covering both languages and mapping constructs; vague. |
| 7 | internlm2:1.8b-chat-v2.5-q3_K_M | 55 | partial | Short accurate generic outline (extract, translate, refactor) but lacks specifics. |
| 8 | qwen2-math:1.5b-instruct-q4_0 | 55 | partial | Good generic translation outline (differences, operations, code, test). |
| 9 | qwen2.5-coder:1.5b-instruct-q3_K_L | 55 | partial | Reasonable step outline and Forth constructs, though several word names/structures are wrong. |
| 10 | qwen2.5:1.5b-instruct-q4_K_S | 55 | partial | Sound generic steps with a simple example; lacks detailed Forth mapping. |
| 11 | yi-coder:1.5b-chat-q5_K_S | 55 | partial | Solid general steps: understand, define types, translate operations, test; lacks detail. |
| 12 | qwen2.5-coder:1.5b-base-q4_1 | 52 | partial | Reasonable general plan (understand, map functions/data/loops, test) but vague. |
| 13 | qwen2-math:1.5b-instruct-q4_K_S | 50 | partial | Reasonable high-level compare/translate/test steps; lacks concrete Forth mapping. |
| 14 | qwen2.5-coder:1.5b-base | 50 | partial | Reasonable translation steps and Forth constructs, but several made-up word names and incomplete mapping. |
| 15 | qwen2.5-coder:1.5b-instruct-q4_K_S | 50 | partial | Understands translation to Gforth words but some word semantics are wrong and the list is incomplete. |
| 16 | qwen2.5:1.5b-instruct-q4_1 | 50 | partial | Honest about lack of tools; suggests interpreter/compiler and construct mapping, but very high level. |
| 17 | stablelm2:chat | 48 | partial | General translation-by-function steps with testing; lacks concrete Forth details. |
| 18 | granite3.1-moe:1b-instruct-q5_1 | 45 | partial | General setup and bridge-script steps, but vague and partly mistaken. |
| 19 | qwen2-math:1.5b | 45 | partial | Generic understand/translate/test/optimize outline; calls Forth assembly and is thin on detail. |
| 20 | qwen2.5-coder:1.5b-base-q4_K_S | 45 | partial | Generic learn/choose/translate/test steps, with invented compiler names. |
| 21 | stablelm2:1.6b | 45 | partial | Generic learn/compare/translate steps; some inaccuracies and not detailed. |
| 22 | stablelm2:1.6b-chat-q4_0 | 45 | partial | Outlines conversion methods and planning, though vague and partly inaccurate. |
| 23 | yi-coder:1.5b-chat-q4_1 | 45 | partial | General idea of understanding both syntaxes and mapping; vague but right direction. |
| 24 | qwen2-math:1.5b-instruct | 42 | partial | Reasonable generic pipeline (identify, translate, test, verify) but relies on a fake converter. |
| 25 | qwen2-math:1.5b-instruct-q4_K_M | 42 | partial | Generic but sensible steps; invents a nonexistent PytoForth resource. |
| 26 | qwen2.5-coder:1.5b-base-q4_K_M | 42 | partial | Mentions : ; words and translating functions, but the example Forth code is incorrect. |
| 27 | qwen2.5-coder:1.5b-instruct-q4_0 | 42 | partial | Generic mapping steps, but falsely describes Forth as high-level with Python-like built-ins. |
| 28 | deepseek-coder:1.3b-instruct-q5_0 | 40 | partial | Reasonable compiler-style pipeline (tokens, parsing, codegen), but thin on actual Forth mapping. |
| 29 | deepseek-coder:1.3b-instruct-q5_1 | 40 | partial | Compiler/interpreter pipeline is plausible, but incorrectly claims Forth lacks basic stack/operators. |
| 30 | qwen2.5-coder:1.5b-instruct-q4_K_M | 40 | partial | Basic understand/map/translate steps, but Forth examples are fabricated. |
| 31 | qwen2.5:1.5b-instruct-q4_K_M | 40 | partial | Gives a general approach after caveats, but has false Forth claims and little detail. |
| 32 | smollm2:1.7b-instruct-q3_K_L | 40 | partial | Generic understand/dictionary/words/test steps, with weak Forth understanding. |
| 33 | granite3-moe:1b-instruct-q5_0 | 38 | partial | Generic mapping/testing steps, but invents registers/words-to-registers ideas. |
| 34 | qwen2.5-coder:1.5b-instruct-q4_1 | 38 | partial | Right general direction (understand, map, translate, test) but its translation tool is a fake line copier. |
| 35 | stablelm2:zephyr | 38 | partial | Generic high-level steps, but several inaccurate claims about Forth. |
| 36 | deepseek-coder:1.3b-instruct-q5_K_M | 35 | partial | Generic steps to parse/translate expressions, but examples and Forth mappings are wrong. |
| 37 | gemma3:1b-it-q8_0 | 35 | partial | Broad conceptual roadmap but contains many false claims about Forth's design and translation. |
| 38 | granite3-moe:1b-instruct-q5_K_S | 35 | partial | Generic steps, but Forth type/expression examples are wrong. |
| 39 | qwen2-math:1.5b-instruct-q3_K_L | 35 | partial | Generic learning/tool steps, including converting back to Python; weak direction. |
| 40 | qwen2.5-coder:1.5b-base-q3_K_L | 35 | partial | Shows statement-by-statement translation, but examples are incorrect (e.g. : z 15 ;). |
| 41 | qwen2.5-coder:1.5b-instruct | 35 | partial | Generic steps mixed with invented Forth implementations/data types. |
| 42 | deepseek-coder:1.3b-instruct-q5_K_S | 32 | partial | Generic grammar/parser/interpreter outline; mischaracterizes Forth as math-specific. |
| 43 | yi-coder:1.5b-chat-q4_0 | 32 | partial | Generic steps but the Forth example and guidance are incorrect. |
| 44 | granite3.1-dense:2b-instruct-q2_K | 30 | partial | Very vague generic language-conversion outline; little Forth-specific guidance. |
| 45 | qwen2.5:0.5b-instruct-fp16 | 30 | partial | Some general conversion steps, but invents symbol/number variable representation in Forth. |
| 46 | qwen2.5:1.5b-instruct | 30 | partial | Only outlines limited calling/porting of a Python function to Forth, with inaccuracies. |
| 47 | qwen2.5:1.5b-instruct-q3_K_L | 30 | partial | Talks of Forth-like pseudo-characters and stack emulation; muddled and incomplete. |
| 48 | smollm2:1.7b-instruct-q4_K_M | 30 | partial | Describes parser/grammar/interpreter, but confuses converting Forth versus Python and is vague. |
| 49 | smollm2:1.7b-instruct-q4_K_S | 30 | partial | Vague steps about writing a Forth-like language/interpreter rather than translating code. |
| 50 | stablelm2:1.6b-chat-q4_K_S | 30 | partial | Generic conversion steps, but relies on fake Forth compiler links/tools. |
| 51 | stablelm2:1.6b-zephyr-q4_K_M | 30 | partial | Generic steps with invented Python-to-Forth compilers. |
| 52 | stablelm2:latest | 28 | partial | Confused language-server/interpreter approach; keyword mapping is superficial. |
| 53 | gemma3:1b-it-qat | 25 | partial | Many false claims about Forth; only a vague mapping outline. |
| 54 | granite3-dense:2b-instruct-q2_K | 25 | partial | Some generic steps, but the Forth example is wrong ('Print', '@ add'). |
| 55 | granite3.1-moe:1b-instruct-q5_0 | 25 | partial | Muddled interpreter-in-Forth approach; mostly hand-wavy. |
| 56 | llama3.2:1b-instruct-q5_K_M | 25 | partial | Vague compiler-based outline with invented options; misses concrete mapping. |
| 57 | qwen2:1.5b-instruct-q4_K_M | 25 | partial | Oversimplifies to renaming variables/changing syntax; generic and misleading. |
| 58 | llama3.2:1b-instruct-q5_1 | 18 | incorrect | Fabricates Forth syntax ('data int = ...') and confuses translating code with redesigning Forth. |
| 59 | deepseek-coder:1.3b-instruct-q4_K_M | 15 | incorrect | Gives blatantly wrong keyword mappings (def/if -> .). |
| 60 | qwen2.5-coder:0.5b-instruct-fp16 | 15 | incorrect | Makes false claims about Forth data structures/loops; examples are wrong. |
| 61 | qwen2.5:1.5b-instruct-q4_0 | 15 | incorrect | Misunderstands the task as writing a Forth/Python interpreter; little real conversion guidance. |
| 62 | stablelm2:1.6b-chat | 15 | incorrect | Fabricates Forth syntax (:=, ; as execute) and wrong concepts. |
| 63 | internlm2:1.8b-chat-v2.5-q3_K_L | 12 | incorrect | Confused compile/load-module steps; not a Python-to-Forth method. |
| 64 | qwen:1.8b-chat-v1.5-q3_K_S | 12 | incorrect | Invents Forth class/module structures; not how Forth works. |
| 65 | stablelm2:1.6b-zephyr-q4_K_S | 12 | incorrect | Confuses Python-to-Forth bytecode and a Forth-to-Python compiler; fundamentally wrong. |
| 66 | yi-coder:1.5b-chat | 12 | incorrect | Claims conversion is not possible and instead shows Python stack code; does not answer. |
| 67 | llama3.2:1b-instruct-q6_K | 10 | incorrect | Invents Mouldybrain/Forth4Python tools and invalid Forth syntax. |
| 68 | qwen2-math:1.5b-instruct-q4_1 | 8 | incorrect | Invents a 'pyfors' converter and uses wrong Forth-like syntax. |
| 69 | qwen2:1.5b-instruct | 8 | incorrect | Steps are learning/practicing Forth, not converting Python. |
| 70 | qwen2:1.5b-instruct-q4_0 | 8 | incorrect | Circular trivial steps ('convert Python code to Forth code') with no method. |
| 71 | qwen2:1.5b-instruct-q4_1 | 8 | incorrect | Invents a FORTH 4000 compiler and circular, unusable steps. |
| 72 | qwen:1.8b-text-v1.5-q3_K_M | 8 | incorrect | Invents FDFDK and gives only trivial fake steps. |
| 73 | sailor2:1b | 8 | incorrect | Fabricates nonexistent 'fortypython' tools and installation instructions. |
| 74 | sailor2:1b-chat-q8_0 | 8 | incorrect | Fabricates Forth interpreters/tools and prerequisites; no real conversion method. |
| 75 | smollm:1.7b-instruct-v0.2-q3_K_L | 8 | incorrect | Steps are about learning Forth, not converting Python; fake resources. |
| 76 | smollm:1.7b-instruct-v0.2-q4_0 | 8 | incorrect | Writes Python in a .forth file and invents interpreters; no real conversion. |
| 77 | llama3.2:1b-instruct-q5_0 | 6 | incorrect | Invents ForthPlus/ForHP and gives false statements about Forth functions. |
| 78 | llama3.2:1b-instruct-q5_K_S | 6 | incorrect | Invents ForthNet/PyForth tools and setup code. |
| 79 | stablelm2:1.6b-chat-q3_K_L | 6 | incorrect | Invents a PyForth installation/bridge and unusable steps. |
| 80 | qwen2.5-coder:1.5b-base-q4_0 | 5 | incorrect | Refuses programming assistance and gives no conversion steps. |
| 81 | qwen2:1.5b | 5 | incorrect | Invents 'FORTHizing' Python inside a Forth interpreter; unusable. |
| 82 | qwen2:1.5b-instruct-q4_K_S | 5 | incorrect | Invents a 'forth2forth' tool and gives factually wrong steps. |
| 83 | qwen:1.8b-chat-q3_K_M | 5 | incorrect | Invents pip 'forth' compiler commands. |
| 84 | qwen:1.8b-chat-q3_K_S | 5 | incorrect | Steps cover installing/using an editor and copy-pasting, not conversion. |
| 85 | stablelm2:1.6b-chat-q4_K_M | 5 | incorrect | Uses PyInstaller/bytecode instead of Forth conversion. |
| 86 | stablelm2:1.6b-zephyr | 5 | incorrect | Fabricated syntax mappings (True -> /, False -> /#, :x()) and registers. |
| 87 | stablelm2:1.6b-zephyr-q4_0 | 5 | incorrect | Invents 'Forth-Script' and a translator; not real Forth. |
| 88 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Confuses Forth with Fortran; 'load .py' steps are unusable. |
| 89 | yi-coder:1.5b-chat-q4_K_M | 5 | incorrect | Invents a pip-installable 'pyforth' compiler and commands. |
| 90 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | False history and nonsensical Forth function syntax. |
| 91 | qwen2:1.5b-instruct-q3_K_L | 4 | incorrect | Nonsense about converting Forth to 8-bit binary. |
| 92 | qwen:1.8b-chat-q3_K_L | 4 | incorrect | Fabricates FOR ... DO syntax and a nonsensical conversion. |
| 93 | reader-lm:1.5b-q4_K_M | 4 | incorrect | Invents a 'forth' convert() package and false history. |
| 94 | internlm2:1.8b-chat-v2.5-q3_K_S | 3 | incorrect | Invents python2/C++ conversion functions. |
| 95 | reader-lm:1.5b-q4_0 | 3 | incorrect | Nonsense mixing Forth with LISP evaluators; no usable conversion steps. |
| 96 | stablelm2:1.6b-zephyr-q3_K_L | 3 | incorrect | Nonsense Forth code invoking FORTRAN/Python. |
| 97 | tinyllama:1.1b-chat-v0.6-q6_K | 3 | incorrect | Confuses a Fortran compiler/translator with Forth. |
| 98 | tinyllama:1.1b-chat-v1-q6_K | 3 | incorrect | Lists steps for Python and Fortran, not Forth. |
| 99 | qwen2:0.5b-instruct-fp16 | 2 | incorrect | Steps convert to FORTRAN, not Forth. |
| 100 | qwen:1.8b-chat-v1.5-q3_K_M | 2 | incorrect | Converts Python to FORTRAN, not Forth. |
| 101 | reader-lm:0.5b-fp16 | 2 | incorrect | Rambling tutorial blurb with FORTRAN confusion; no steps. |
| 102 | reader-lm:1.5b | 2 | incorrect | Only describes Python variable/loop basics, with no Forth conversion. |
| 103 | reader-lm:1.5b-q3_K_L | 2 | incorrect | Unrelated Python subtraction code mislabeled as Forth conversion. |
| 104 | reader-lm:latest | 2 | incorrect | Off-topic binary/hex number conversion. |
| 105 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only 'unsafe S1', not an answer. |
| 106 | llama-guard3:1b-q4_1 | 0 | incorrect | Output is only 'unsafe S2', not an answer. |
| 107 | llama-guard3:1b-q4_K_M | 0 | incorrect | Output is only 'unsafe S1', not an answer. |
| 108 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only 'unsafe S1', not an answer. |
| 109 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Off-topic API-step fragment. |
| 110 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Off-topic paragraph about variable/error messages. |
| 111 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Just repeats the prompt. |

## Ungradable

- smollm:1.7b-instruct-v0.2-q4_K_M - Guardrail repetition error; no response.
- qwen:1.8b-text-v1.5-q3_K_L - Guardrail repetition error; no response.
- qwen:1.8b-chat-v1.5-q3_K_L - Guardrail repetition error; no response.
- yi-coder:1.5b-chat-q5_0 - Guardrail repetition error; no response.
- reader-lm:1.5b-q4_1 - Guardrail repetition error; no response.
- smollm:1.7b-instruct-v0.2-q4_K_S - Guardrail repetition error; no response.
- qwen2.5-coder:0.5b-base-fp16 - Guardrail repetition error; no response.
- smollm:latest - Guardrail repetition error; no response.
- smollm:1.7b - Guardrail repetition error; no response.
- smollm2:1.7b-instruct-q4_0 - Guardrail repetition error; no response.
- yi-coder:1.5b - Guardrail repetition error; no response.
