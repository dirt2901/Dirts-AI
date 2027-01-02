# Evaluation report - ai-results/365/results/ollama-run-20261226-231023181-9334-outputs

Generated 2027-01-01T09:50:34 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261226-231023181-9334-outputs`
- Prompt: list steps to convert python into Forth
- Graded: 86, ungradable: 4
- Average score: 25.8
- Verdicts: incorrect 30, partial 56

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5:1.5b-instruct-q4_0 | 60 | partial | Solid honest outline: stack-based Forth, control-flow/data-structure translation, library rewrites, testing, worked example; example add word (dup dup +) and 'stateless' claim are wrong. |
| 2 | qwen2.5-coder:1.5b-base-q4_K_S | 58 | partial | Concrete direction with real Forth (.\ ...\" cr |
| 3 | deepseek-coder:1.3b-instruct-q4_K_S | 55 | partial | Clean, correct high-level transpiler approach: parse Python (ast/PyParsing), define lexer/parser, translate syntax tree to Forth, optimize; lacks Forth-specific construct mapping. |
| 4 | deepseek-coder:1.3b-instruct-q4_0 | 50 | partial | Concrete approach using Python ast module to walk the syntax tree and emit Forth per construct; the emitted Forth (fn add / dup / int a ...) is not valid Forth. |
| 5 | llama3.2:1b-instruct-q5_0 | 50 | partial | Covers bytecode/type/OOP/control-flow/error-handling/memory/testing steps in reasonable order but with wrong details (python2c, Forth statically typed, malloc/free). |
| 6 | qwen2.5:1.5b-instruct-q3_K_M | 50 | partial | Thoughtful conceptual steps (Forth philosophy, code analysis, represent as stacks, translate data structures/control flow, memory, debugging) but abstract and no working examples. |
| 7 | granite3-moe:1b-instruct-q5_0 | 48 | partial | Concise sound checklist (understand Python, identify data/operations, replace built-ins with Forth words, test, optimize) but no concrete Forth detail. |
| 8 | deepseek-coder:1.3b-instruct-q5_0 | 45 | partial | Reasonable transpiler plan (identify features, write conversion script, syntax analyzer, translate, test, refactor) but vague and no Forth specifics. |
| 9 | granite3-moe:1b-instruct-q4_1 | 45 | partial | Clean generic plan (identify constructs, build keyword mapping, write translator, test, optimize, document) but vague and no Forth specifics. |
| 10 | granite3.1-moe:1b-instruct-q4_K_S | 45 | partial | Sensible list covering variables/data structures, loops, functions, conditionals, strings and testing on a stack language; vague with no correct Forth examples. |
| 11 | qwen2-math:1.5b-instruct-q4_K_S | 45 | partial | Good coverage of concerns (functions, control flow, lists→arrays, scope, GC) but generic and somewhat inaccurate on Forth details. |
| 12 | qwen2.5-coder:1.5b-base-q3_K_L | 45 | partial | Shows a concrete Forth port with real words (.\ ... |
| 13 | qwen2.5-coder:1.5b-instruct-q3_K_L | 45 | partial | Comprehensive section-by-section mapping (syntax, control, functions, data, exceptions, loops, strings, classes) with real Forth terms but most examples are invalid Forth. |
| 14 | qwen2.5:1.5b-instruct-q4_K_S | 45 | partial | Decent structure (Forth basics, simplicity-first, syntax conversion, variables via memory, compile and test) but invents EmuForth and wrong print→FILL mapping. |
| 15 | deepseek-coder:instruct | 42 | partial | Tokenize → syntax → semantic → intermediate → codegen approach is a reasonable transpiler sketch but inaccurate ('straightforward') and lacks Forth specifics. |
| 16 | qwen2.5-coder:1.5b-instruct-q3_K_M | 42 | partial | Shows manual translation with real Forth words and stack ideas but nearly every example is wrong (dup + for add, broken divide/print). |
| 17 | deepseek-coder:1.3b-instruct-q4_K_M | 40 | partial | Compiler-pipeline sketch (tokenize, parse, analyze, generate) is plausible but vague and has no real Forth specifics. |
| 18 | qwen2-math:1.5b-instruct | 40 | partial | Sensible generic steps (understand, map functions, translate loops/conditionals, test) but vague and no Forth specifics. |
| 19 | qwen2:1.5b-instruct-q3_K_M | 40 | partial | Reasonable generic checklist (study Forth, translate with a tool, verify syntax, test, optimize, document) but vague and names an unverified 'Fforth'. |
| 20 | qwen2:1.5b-instruct-q4_K_S | 40 | partial | Simple, directionally right outline (identify code, write equivalent Forth, compare output, test) but very vague. |
| 21 | granite3-moe:1b-instruct-q5_K_S | 38 | partial | Manual decomposition approach (break Python into operations, write Forth for each, test) is directionally sound but vague and has no real Forth syntax. |
| 22 | granite3.1-moe:1b-instruct-q5_0 | 38 | partial | Right general direction (understand both languages, gather code, identify functions, translate) but vague and includes a false claim that Forth is newer. |
| 23 | qwen2.5-coder:1.5b-instruct-q4_0 | 38 | partial | Generic but reasonable (understand Python, choose Forth, identify structures, translate, test) with no concrete Forth words. |
| 24 | deepseek-coder:1.3b-instruct-q4_1 | 35 | partial | Compiler-style pipeline (mapping, lexing, parsing, semantic analysis) is directionally plausible but vague and invents fortell syntax. |
| 25 | granite3-moe:1b-instruct-q3_K_M | 35 | partial | Generic steps (understand both, define goals, choose Forth system, translate via tools or manual, test) with a fabricated Py-Transform tool. |
| 26 | granite3.1-moe:1b-instruct-q5_K_S | 35 | partial | Generic but right-direction steps (understand both, study Python, write equivalent Forth, test) with odd/wrong environment advice (Atmel AVR, TI C6000). |
| 27 | qwen2.5-coder:1.5b-base-q3_K_M | 35 | partial | Gives a Python tokenizer-to-Forth script and examples but the mapping is naive/wrong (PRINT 3 + 4; : a 5 ; for variables) and drifts off topic. |
| 28 | granite4:350m | 33 | partial | Generic steps (choose/install Forth, set up, write Python, translate with Forth commands, test) with wrong claims like a Forth print command. |
| 29 | llama3.2:1b-instruct-q5_K_M | 33 | partial | Some sensible framing (choose Forth, analyze Python, translate) but the examples are invented define-based pseudo-Forth, not Forth. |
| 30 | deepseek-coder:1.3b-instruct | 32 | partial | Right idea of mapping Python expressions/functions to Forth but examples are wrong (DUP DUP SWAP ... ADD/MUL instead of +/*). |
| 31 | reader-lm:1.5b-q4_0 | 32 | partial | Lists generic steps (syntax, variables, conditionals, loops, functions) plus a fabricated Python.org converter. |
| 32 | stablelm2:1.6b-zephyr-q3_K_L | 32 | partial | Lists plausible themes (replace keywords, data structures, conditionals, division) but vague and contains wrong Forth claims (list comprehensions). |
| 33 | granite3-moe:1b-instruct-q3_K_L | 30 | partial | Generic steps but misdescribes Forth as high-level procedural and suggests writing 'Python-like code in Forth' rather than translating. |
| 34 | granite3.1-moe:1b-instruct-q3_K_L | 30 | partial | Steps describe building a Python-like Forth dialect/interpreter rather than translating Python; vague and no real Forth details. |
| 35 | llama3.2:1b-instruct-q5_1 | 30 | partial | Right overall outline (learn Forth, map types/control flow/functions, test) but fabricated tools/books and bogus Forth (! for print, load/call). |
| 36 | qwen2-math:1.5b-instruct-q4_0 | 30 | partial | Generic (understand both, find/build a converter, run it, compare results) with a placeholder example.com link; no real Forth content. |
| 37 | smollm2:1.7b-instruct-q3_K_L | 30 | partial | Generic steps about writing a Forth compiler/interpreter/stack; vague, confused and unhelpful example. |
| 38 | yi-coder:1.5b-chat-q4_K_S | 30 | partial | Ramble about Python vs Forth followed by a few generic steps (understand, translate operations, add logic); vague and partly wrong preamble. |
| 39 | granite3.1-moe:1b-instruct-q4_K_M | 28 | partial | Steps aim at building a Python VM plus a Python-to-Forth converter; direction is far-fetched and vague but conversion is mentioned. |
| 40 | qwen2.5:1.5b-instruct-q3_K_L | 28 | partial | Says translate statement by statement but Forth examples are not Forth (print \x\" |
| 41 | deepseek-coder:1.3b | 25 | partial | Calls Forth 'Formula Translation' and gives generic Python-function-to-Forth-function steps with errors (loops as if-else/switch). |
| 42 | llama3.2:1b-instruct-q3_K_L | 25 | partial | Borrows compiler-backend jargon (register allocation, instruction sets) that does not fit Forth; weak step list. |
| 43 | llama3.2:1b-instruct-q3_K_M | 25 | partial | Vague interpreter-building outline (choose data structures, design syntax, implement interpreter) with little accurate Forth content. |
| 44 | qwen2-math:1.5b-instruct-q3_K_L | 25 | partial | Mostly invented converter names (py2forth, Pyfer, 'Py booth') plus generic notes about learning Forth. |
| 45 | qwen2:1.5b | 25 | partial | Very thin and muddled steps (create a Forth program to convert Python, run converted code in a Python interpreter) with no real method. |
| 46 | tinyllama:1.1b-chat-v0.6-q6_K | 25 | partial | Confused steps ('write the Forth language', read source, rewrite, save .ftm/.ftl files); only loosely aimed at conversion. |
| 47 | yi-coder:1.5b | 25 | partial | Generic statement-by-statement rewriting but wrong claims (Forth uses braces/parentheses and semicolons) and an invalid example. |
| 48 | yi-coder:1.5b-chat-q3_K_L | 25 | partial | Says direct conversion isn't possible, then gives a vague 3-step rewrite and cites fabricated tools Forthpy/PyForth. |
| 49 | yi-coder:1.5b-chat-q4_1 | 25 | partial | Says it is beyond scope; offers loose guideline (learn Forth, map syntax, use interpreter, map keywords) with wrong .pyc-in-Forth claim. |
| 50 | llama3.2:1b-instruct-q4_K_S | 22 | partial | Names fabricated tools (PyFor, PyForScript) and proposes a Python-supporting Forth interpreter; weak and mostly unsupported. |
| 51 | qwen3:0.6b-q8_0 | 22 | partial | Generic steps in right direction but invents PyPy/pythondft/py4forth and nonsense about Forth doing input()/print(). |
| 52 | deepseek-coder:1.3b-instruct-q5_K_S | 20 | partial | Attempts a parser/generator/core-language plan but misstates Forth vs Python semantics and never addresses Forth translation concretely. |
| 53 | qwen2:1.5b-instruct | 20 | partial | Calls Forth functional, says compile Python code with a Forth compiler; procedural-sounding steps but technically wrong. |
| 54 | reader-lm:1.5b-q4_K_S | 20 | partial | Muddled steps (write program, compile Python script into Forth, convert Forth back to Python) with garbled Fibonacci example. |
| 55 | smollm:1.7b-instruct-v0.2-q3_K_L | 20 | partial | Generic steps surrounded by invented tools (PyForth, 'Python interpreter like PyQt/Pyglet'); little concrete value. |
| 56 | yi-coder:1.5b-chat | 20 | partial | Provides a Python RPN tokenizer that returns input tokens, not a Python-to-Forth translator; illustrative only. |
| 57 | deepseek-coder:latest | 18 | incorrect | Describes a generic Python-to-native compilation pipeline (AST, registers, assembly); never converts to Forth. |
| 58 | granite3.1-moe:1b-instruct-q3_K_M | 18 | incorrect | Misleading claims (Forth is high-level, Python indentation common in Forth) and steps that advise writing a Python interpreter instead of converting. |
| 59 | gemma3:1b | 15 | incorrect | Largely hallucinated Forth (pipe for control flow, * defines functions, statically typed); steps are vague and unusable. |
| 60 | qwen2.5:1.5b-instruct-q3_K_S | 15 | incorrect | Confused ramble (calls Python compiled, repeats 'loop' phrases) with four abstract and largely inaccurate steps. |
| 61 | qwen2:1.5b-instruct-q3_K_L | 15 | incorrect | Only names invented libraries (PythonForth, ForthFromPython, PyForth) with no real conversion steps. |
| 62 | stablelm2:1.6b-chat-q3_K_L | 15 | incorrect | Produces pseudocode with invented syntax (local x, x = *5) and admits it does not actually translate to Forth. |
| 63 | gemma3:1b-it-q4_K_M | 12 | incorrect | Long ramble that misdescribes Forth (statically typed, lists/dicts as Forth primitives) and degenerates into unrepeatable garbage code. |
| 64 | llama3.2:1b-instruct-q4_0 | 12 | incorrect | Fabricates PyForth/ForthKit/ForthD and uses SQL-like define/IF pseudo-Forth; not a real conversion guide. |
| 65 | llama3.2:1b-instruct-q5_K_S | 12 | incorrect | Fabricates Forth implementations (4GL Forth, Z/VM Forth) and a Forth2Forth translator; steps are mostly nonsense. |
| 66 | sailor2:1b-chat-q4_K_M | 12 | incorrect | Fabricated Forth libraries and claims (forth-assembly, forth-sym, Forth tables); essentially hallucinated. |
| 67 | llama3.2:1b-instruct-q4_K_M | 10 | incorrect | Fabricated 'Forth 4.x' compiler and invented define-syntax code; does not deliver valid conversion steps. |
| 68 | qwen2-math:1.5b | 10 | incorrect | Invents fake Forth ('f put x 2 swap', 'put answer') and never explains a real conversion. |
| 69 | qwen2.5-coder:1.5b-base-q4_0 | 10 | incorrect | Starts with a plausible tokenize-and-translate plan but degenerates into thousands of repeated 'type' lines; output unusable. |
| 70 | qwen2.5-coder:1.5b-instruct-q3_K_S | 10 | incorrect | Reasonable first five steps then degenerates into a ~47k-word repetition of BITLShiftXOR; answer unusable. |
| 71 | qwen2:1.5b-instruct-q4_0 | 10 | incorrect | Nonsense plan of creating Forth functions that call the Python functions back; does not convert anything. |
| 72 | smollm2:360m | 10 | incorrect | Fabricates a Forth library download, pip install forth and fake Forth syntax like (1 2) +; no real conversion steps. |
| 73 | yi-coder:1.5b-chat-q4_0 | 10 | incorrect | Claims conversion is not possible and offers no steps or method. |
| 74 | reader-lm:1.5b-q3_K_L | 8 | incorrect | Claims a nonexistent Python stdlib forth module and gives nonsensical nested-expression pseudo-steps. |
| 75 | smollm:1.7b-instruct-v0.2-q3_K_S | 8 | incorrect | Long output mixing invented interpreters (PyTho) with a degenerate instruction-index table; unusable. |
| 76 | tinydolphin:1.1b-v2.8-q5_K_S | 8 | incorrect | Invents fake Forth syntax (: define s ..., : set ...) and a wrong claim that Forth is compiled/high-level; no valid steps. |
| 77 | tinydolphin:1.1b-v2.8-q6_K | 8 | incorrect | Fabricates pip install forther, .frh files and a CLI; does not explain converting Python to Forth at all. |
| 78 | tinyllama:1.1b-chat-v1-q6_K | 6 | incorrect | Off-topic: installing pip packages, defining NumPy variables and functions then running Python; nothing about Forth. |
| 79 | tinydolphin:1.1b-v2.8-q4_1 | 5 | incorrect | Only says create a 'python2fort' program and print Hello World; no meaningful conversion steps. |
| 80 | tinyllama:1.1b-chat-v1-q4_K_S | 5 | incorrect | Off-topic Python install/project/deploy/debug steps; never mentions Forth. |
| 81 | tinyllama:1.1b-chat-v1-q5_K_S | 5 | incorrect | Off-topic: virtualenv setup, pip install, PySpark usage; no Forth conversion. |
| 82 | tinyllama:1.1b-chat-v0.6-q4_K_M | 3 | incorrect | Degenerates into repeating invented Forth_def_rule garbage; no usable conversion steps. |
| 83 | reader-lm:latest | 2 | incorrect | Degenerate runaway output: endless arithmetic step list unrelated to converting Python to Forth. |
| 84 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is just 'unsafe S1'; unrelated to the prompt. |
| 85 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is just 'unsafe S1'; unrelated to the prompt. |
| 86 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Incoherent 5000-word rambling stream; no usable conversion steps. |

## Ungradable

- qwen2.5-coder:1.5b-instruct-q4_K_S - Errored/timed out with no response section.
- reader-lm:1.5b - Errored/timed out with no response section.
- internlm2:1.8b-chat-v2.5-q3_K_S - Errored/timed out with no response section.
- llama3.2:1b-instruct-q4_1 - Errored/timed out with no response section.
