# Evaluation report - ai-results/365/results/ollama-run-20261226-224157509-89fe-outputs

Generated 2027-01-01T09:48:40 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261226-224157509-89fe-outputs`
- Prompt: make a plan to covert python to V
- Graded: 84, ungradable: 6
- Average score: 24.3
- Verdicts: correct 1, incorrect 51, partial 32

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | yi-coder:1.5b-chat-q4_0 | 84 | correct | On-target V plan covering types imports errors and testing |
| 2 | deepseek-coder:1.3b | 65 | partial | Correct V language target but generic high-level plan |
| 3 | deepseek-coder:1.3b-instruct-q4_0 | 62 | partial | Targets V language but vague and has syntax misconceptions |
| 4 | qwen2:1.5b | 62 | partial | Reasonable V plan but includes fabricated AutoPyConvert tool |
| 5 | deepseek-coder:latest | 60 | partial | Targets V language with generic translation steps |
| 6 | gemma3:1b | 60 | partial | Detailed V plan but fabricates V APIs and compiler behavior |
| 7 | granite3-moe:1b-instruct-q4_1 | 60 | partial | Concise on-target V conversion checklist |
| 8 | qwen3:0.6b-q8_0 | 60 | partial | Targets V language with reasonable but generic steps |
| 9 | deepseek-coder:1.3b-instruct-q5_0 | 58 | partial | Targets V but relies on dubious P2V tools |
| 10 | deepseek-coder:instruct | 58 | partial | Generic V-language conversion outline with some errors |
| 11 | deepseek-coder:1.3b-instruct-q4_1 | 55 | partial | Generic Python-to-V plan with minimal specifics |
| 12 | gemma3:1b-it-q4_K_M | 55 | partial | Detailed V plan but fabricated URLs and tools |
| 13 | granite3-moe:1b-instruct-q3_K_L | 55 | partial | Generic Python-to-V checklist assuming a converter exists |
| 14 | qwen2-math:1.5b-instruct-q4_0 | 55 | partial | Generic V plan with false library-equivalence claims |
| 15 | granite3-moe:1b-instruct-q3_K_M | 48 | partial | Mentions V converter but vague with invalid V example |
| 16 | granite3.1-moe:1b-instruct-q3_K_L | 48 | partial | Vague V migration checklist with little V detail |
| 17 | tinydolphin:1.1b-v2.8-q5_K_S | 48 | partial | Identifies V language but outline is very vague |
| 18 | deepseek-coder:1.3b-instruct-q5_K_S | 45 | partial | Targets V but gives wrong syntax rules and generic steps |
| 19 | deepseek-coder:1.3b-instruct-q4_K_M | 42 | partial | Targets V but misdescribes it as numerical DSL |
| 20 | granite3.1-moe:1b-instruct-q4_K_S | 42 | partial | Targets V but misdescribes it as low-level register VM |
| 21 | granite3.1-moe:1b-instruct-q5_K_S | 40 | partial | Targets V language but most syntax comparisons are wrong |
| 22 | llama3.2:1b-instruct-q4_0 | 40 | partial | Mentions V but vague and invents conversion tools |
| 23 | qwen2:1.5b-instruct | 40 | partial | Targets V but invents GNU V and VIM interpreters |
| 24 | smollm2:1.7b-instruct-q3_K_L | 38 | partial | Generic process outline asking for code; no V detail |
| 25 | qwen2.5-coder:1.5b-instruct-q3_K_L | 35 | partial | Mentions V but proposes vpython and CPython C code |
| 26 | tinydolphin:1.1b-v2.8-q6_K | 35 | partial | Targets V but installs nonexistent pip packages and vpython |
| 27 | yi-coder:1.5b-chat-q3_K_L | 35 | partial | Generic porting plan without identifying V |
| 28 | yi-coder:1.5b-chat-q4_K_S | 35 | partial | Generic Python porting advice with no V specifics |
| 29 | yi-coder:1.5b-chat | 33 | partial | Generic other-language conversion outline without V |
| 30 | yi-coder:1.5b-chat-q4_1 | 33 | partial | Generic other-language conversion plan; V not addressed |
| 31 | granite3-moe:1b-instruct-q5_0 | 32 | partial | Generic other-language conversion plan; V not addressed |
| 32 | qwen2:1.5b-instruct-q3_K_L | 30 | partial | Asks for clarification instead of giving a plan |
| 33 | qwen2:1.5b-instruct-q4_0 | 30 | partial | Asks for clarification about V instead of giving a plan |
| 34 | llama3.2:1b-instruct-q4_1 | 18 | incorrect | Coherent plan but for Visual Basic not V |
| 35 | llama3.2:1b-instruct-q5_0 | 18 | incorrect | Coherent plan but for VB.NET not V |
| 36 | llama3.2:1b-instruct-q5_1 | 18 | incorrect | Coherent plan but for VB.NET not V |
| 37 | qwen2.5-coder:1.5b-base-q4_0 | 18 | incorrect | Coherent plan but for VBA not V |
| 38 | qwen2.5-coder:1.5b-base-q4_K_S | 18 | incorrect | Coherent plan but for VBA not V |
| 39 | qwen2.5:1.5b-instruct-q3_K_L | 18 | incorrect | Coherent plan but for Visual Basic not V |
| 40 | qwen2.5:1.5b-instruct-q3_K_S | 18 | incorrect | Assumes V means Excel VBA and plans that |
| 41 | llama3.2:1b-instruct-q3_K_M | 15 | incorrect | Visual Basic plan with invented V tools |
| 42 | llama3.2:1b-instruct-q5_K_M | 15 | incorrect | Visual Basic plan mixed with invented V/.NET claims |
| 43 | llama3.2:1b-instruct-q3_K_L | 14 | incorrect | VB.NET plan focused on Python version migration |
| 44 | llama3.2:1b-instruct-q5_K_S | 14 | incorrect | Visual Basic business-style project plan |
| 45 | llama3.2:1b-instruct-q4_K_M | 12 | incorrect | Visual Basic plan with nonsensical Python-like language in V |
| 46 | qwen2-math:1.5b-instruct | 12 | incorrect | Converts Python to Julia instead of V |
| 47 | qwen2.5-coder:1.5b-instruct-q4_0 | 12 | incorrect | Converts Python to Java instead of V |
| 48 | yi-coder:1.5b | 12 | incorrect | Converts Python to JavaScript instead of V |
| 49 | deepseek-coder:1.3b-instruct | 10 | incorrect | Invents ViaScript language |
| 50 | granite3.1-moe:1b-instruct-q5_0 | 10 | incorrect | Treats V as Verilog for FPGA development |
| 51 | qwen2.5:1.5b-instruct-q3_K_M | 10 | incorrect | Treats V as V8 JavaScript and invents transpilers |
| 52 | qwen2:1.5b-instruct-q4_K_S | 10 | incorrect | Treats V as V8 JavaScript and invents v8-compiler |
| 53 | stablelm2:1.6b-chat-q3_K_L | 10 | incorrect | Treats V as VBA with fabricated converter steps |
| 54 | stablelm2:1.6b-zephyr-q3_K_L | 10 | incorrect | Converts Python to VHDL instead of V |
| 55 | llama3.2:1b-instruct-q4_K_S | 8 | incorrect | Hallucinates VBPython and V-Plot plotting workflow |
| 56 | qwen2-math:1.5b | 8 | incorrect | Invents Visual Python block-programming workflow |
| 57 | qwen2-math:1.5b-instruct-q4_K_S | 8 | incorrect | Hallucinates Verilin and Verilog conversion path |
| 58 | qwen2.5-coder:1.5b-instruct-q4_K_S | 8 | incorrect | Treats V as virtual environment setup |
| 59 | qwen2.5:1.5b-instruct-q4_K_S | 8 | incorrect | Claims V is a visual design language; conversion impossible |
| 60 | qwen2:1.5b-instruct-q3_K_M | 8 | incorrect | VBA COM interop code rather than conversion plan |
| 61 | sailor2:1b-chat-q4_K_M | 8 | incorrect | Misreads V as VPython and gives fabricated 3D setup |
| 62 | tinydolphin:1.1b-v2.8-q4_1 | 8 | incorrect | Treats V as virtualenv creation |
| 63 | tinyllama:1.1b-chat-v0.6-q4_K_M | 8 | incorrect | Treats V as virtualenv; unrelated setup steps |
| 64 | deepseek-coder:1.3b-instruct-q4_K_S | 6 | incorrect | False claims that V is a GUI design tool and conversion impossible |
| 65 | granite3.1-moe:1b-instruct-q3_K_M | 6 | incorrect | Confuses V with VHDL/VHS circuit design |
| 66 | qwen2.5-coder:1.5b-instruct-q3_K_M | 6 | incorrect | Interprets V as version control system |
| 67 | qwen2.5-coder:1.5b-instruct-q3_K_S | 6 | incorrect | Interprets V as virtual machine with placeholder code |
| 68 | smollm:1.7b-instruct-v0.2-q3_K_S | 6 | incorrect | Hallucinates V architecture and VE packages |
| 69 | tinyllama:1.1b-chat-v1-q5_K_S | 6 | incorrect | Confuses V with VirtualBox/virtual machines |
| 70 | tinyllama:1.1b-chat-v1-q6_K | 6 | incorrect | Confuses V with virtual environment setup |
| 71 | granite3-moe:1b-instruct-q5_K_S | 5 | incorrect | Confuses V with Visual Studio Code |
| 72 | granite4:350m | 5 | incorrect | Refuses due to misreading convert as covert |
| 73 | internlm2:1.8b-chat-v2.5-q3_K_S | 5 | incorrect | Degenerate repeated non-plan text |
| 74 | qwen2.5-coder:1.5b-base-q3_K_L | 5 | incorrect | Pasted VBA forum snippet rather than a plan |
| 75 | qwen2.5:1.5b-instruct-q4_0 | 5 | incorrect | Flat refusal with no plan |
| 76 | smollm:1.7b-instruct-v0.2-q3_K_L | 5 | incorrect | Hallucinates V architecture and PyVISA tools; duplicated text |
| 77 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Plan to learn Python only; no conversion to V |
| 78 | smollm2:360m | 4 | incorrect | Plan for developing Python apps; ignores V |
| 79 | granite3.1-moe:1b-instruct-q4_K_M | 3 | incorrect | Unrelated machine-learning study roadmap |
| 80 | qwen2-math:1.5b-instruct-q3_K_L | 3 | incorrect | Irrelevant refusal citing political issues |
| 81 | qwen2.5-coder:1.5b-base-q3_K_M | 3 | incorrect | Pasted forum question about VBA with no plan |
| 82 | qwen:1.8b-text-v1.5-q2_K | 3 | incorrect | Degenerate repetitive gibberish with no usable plan |
| 83 | tinyllama:1.1b-chat-v1-q4_K_S | 3 | incorrect | Degenerates into thousands of repeated vend lines |
| 84 | reader-lm:latest | 2 | incorrect | Off-topic essay about plans in Python |

## Ungradable

- reader-lm:1.5b-q4_K_S - Echoes the prompt with no answer
- reader-lm:1.5b-q4_0 - Echoes the prompt with no answer
- reader-lm:1.5b - Echoes the prompt with no answer
- llama-guard3:1b-q4_K_S - Outputs only guard tokens unsafe S1
- llama-guard3:1b-q4_0 - Outputs only guard tokens unsafe S1
- reader-lm:1.5b-q3_K_L - Echoes the prompt with no answer
