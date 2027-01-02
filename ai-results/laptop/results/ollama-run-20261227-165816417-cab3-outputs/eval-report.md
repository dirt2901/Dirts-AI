# Evaluation report - ai-results/laptop/results/ollama-run-20261227-165816417-cab3-outputs

Generated 2027-01-01T21:57:45 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261227-165816417-cab3-outputs`
- Prompt: make a plan to covert python to V
- Template snapshot: `eval-template.md` (canonical key `python-to-v-plan-7c2c54b1`, version 1)
- Graded: 69, ungradable: 1
- Average score: 11.6
- Verdicts: incorrect 54, partial 15

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2:1.5b-instruct | 60 | partial | On-target V plan with parts, testing, optimization, and deployment, but generic and lacking V-specific tooling and caveats |
| 2 | yi-coder:1.5b-chat-q4_K_M | 58 | partial | On-target V comparison and migration steps but generic, with no staged conversion, tooling, or concrete testing plan |
| 3 | granite3-moe:1b-instruct-q5_0 | 55 | partial | Correct V target with a generic translation, testing, and optimization list, but no V tooling, staging, or specific caveats |
| 4 | yi-coder:1.5b-chat-q4_K_S | 50 | partial | On-target V steps for understanding, rewriting, and testing, but generic and lacking tooling, migration strategy, and cutover |
| 5 | qwen:1.8b-chat-q3_K_S | 48 | partial | Correctly targets V but gives a generic porting list with wrong packaging advice and no concrete migration plan |
| 6 | yi-coder:1.5b-chat-q4_1 | 42 | partial | Recognizes V only vaguely and offers generic language-migration advice without a V-specific plan |
| 7 | deepseek-coder:1.3b-instruct-q5_0 | 38 | partial | Targets V with environment, learning, test, and deploy steps, but shallow and incorrectly says to write Python code in V |
| 8 | granite3-moe:1b-instruct-q5_K_S | 35 | partial | Targets V but gives shallow, partly VB-like construct translation advice without tooling or migration detail |
| 9 | qwen2:1.5b | 32 | partial | On-target V outline but calls V an interpreter and gives generic steps without concrete tooling or migration detail |
| 10 | stablelm2:zephyr | 32 | partial | Targets V but proposes writing a custom converter and test framework, an unrealistic shallow plan |
| 11 | deepseek-coder:1.3b-instruct-q5_K_S | 30 | partial | Targets V but misdescribes it and proposes building a translator and testing framework instead of a migration plan |
| 12 | granite3.1-moe:1b-instruct-q5_0 | 28 | partial | Targets V but relies on fabricated V compilers that convert .py files and lacks realistic migration steps |
| 13 | yi-coder:1.5b-chat | 28 | partial | Generic translation outline with Java/JavaScript examples and almost no V-specific content |
| 14 | internlm2:1.8b-chat-v2.5-q3_K_M | 25 | partial | Right target and basic steps but very vague and falsely claims online Python-to-V translation tools exist |
| 15 | reader-lm:1.5b-q4_K_S | 25 | partial | Very vague personal narrative about learning V and migrating, with no actionable conversion steps |
| 16 | internlm2:1.8b-chat-v2.5-q3_K_S | 20 | incorrect | Repetitive generic loop around finding a converter and retesting; not a coherent actionable plan |
| 17 | smollm2:1.7b-instruct-q3_K_L | 15 | incorrect | Mostly a learning and editor setup ramble for V and Python, with no real conversion plan |
| 18 | qwen2-math:1.5b-instruct-q4_0 | 12 | incorrect | Coherent Python-to-Visual-Basic steps but wrong target language |
| 19 | deepseek-coder:1.3b-instruct-q4_K_M | 10 | incorrect | Treats V as Visual Basic and gives a generic plan for the wrong language |
| 20 | llama3.2:1b-instruct-q5_0 | 10 | incorrect | Plans Python to Visual Basic and .NET, the wrong target language |
| 21 | qwen2-math:1.5b-instruct-q3_K_L | 10 | incorrect | Generic advice for converting to unspecified languages with fabricated tools and no V plan |
| 22 | qwen2.5-coder:1.5b-base-q4_0 | 10 | incorrect | Treats V as VBA and gives a generic wrong-target translation plan |
| 23 | qwen2.5-coder:1.5b-instruct-q4_0 | 10 | incorrect | Plans conversion to VBScript rather than V; wrong target |
| 24 | stablelm2:1.6b | 10 | incorrect | Targets Visual Basic instead of V, with a generic wrong-language plan |
| 25 | stablelm2:1.6b-chat | 10 | incorrect | Targets Visual Basic instead of V with a generic wrong-language plan |
| 26 | stablelm2:1.6b-zephyr | 10 | incorrect | Plans Python to Verilog, the wrong target language |
| 27 | llama3.2:1b-instruct-q5_1 | 8 | incorrect | Visual Basic plan with fabricated compilers; wrong target language |
| 28 | llama3.2:1b-instruct-q5_K_S | 8 | incorrect | Visual Basic SDK and tooling plan for the wrong target language |
| 29 | qwen2.5-coder:1.5b-base-q3_K_L | 8 | incorrect | Gives a VBA translation example and chat about Office, wrong target |
| 30 | qwen2.5-coder:1.5b-base-q4_K_M | 8 | incorrect | Coherent VBA translation outline but wrong target language |
| 31 | stablelm2:chat | 8 | incorrect | Targets Visual Basic rather than V and gives an inaccurate example |
| 32 | llama3.2:1b-instruct-q5_K_M | 6 | incorrect | Visual Basic plan with fabricated tool names and versions; wrong target |
| 33 | qwen2.5-coder:1.5b-instruct-q3_K_L | 6 | incorrect | Gives a Visual Basic tutorial with incorrect Python print claims; wrong target |
| 34 | stablelm2:latest | 5 | incorrect | Misreads V as Visual Studio/VS Code; gives Python-in-VSCode setup with no conversion plan |
| 35 | yi-coder:1.5b | 5 | incorrect | Plans conversion to C instead of V |
| 36 | yi-coder:1.5b-chat-q4_0 | 5 | incorrect | Plans Python to C++ instead of V |
| 37 | qwen2-math:1.5b | 3 | incorrect | Misreads V as Visual Studio and gives irrelevant setup steps |
| 38 | qwen2.5:1.5b-instruct-q4_K_S | 3 | incorrect | Misreads V as Vim and gives bogus editor commands rather than a conversion plan |
| 39 | stablelm2:1.6b-chat-q3_K_L | 3 | incorrect | Rejects V variants and substitutes a plan for converting to JavaScript |
| 40 | stablelm2:1.6b-chat-q4_0 | 3 | incorrect | Misreads V as Visual Studio and offers no meaningful conversion to V |
| 41 | granite3-moe:1b-instruct-q5_K_M | 2 | incorrect | Reverses direction and invents V-to-Python tools for V files; no usable Python-to-V plan |
| 42 | qwen2.5-coder:1.5b-base | 2 | incorrect | Confused VBA plan claiming to open a Python script in Excel; wrong target |
| 43 | qwen2.5:1.5b-instruct-q3_K_L | 2 | incorrect | Treats V as VirtualBox and gives VM setup steps instead of conversion |
| 44 | tinyllama:1.1b-chat-v1-q6_K | 2 | incorrect | Targets Vala and gives confused steps, including Python-to-C++ then Vala; wrong target |
| 45 | granite3.1-moe:1b-instruct-q5_K_M | 0 | incorrect | Treats V as Veeam Backup and gives completely off-topic steps |
| 46 | granite3.1-moe:1b-instruct-q5_K_S | 0 | incorrect | Treats V as a Python virtual environment and gives bogus commands |
| 47 | llama-guard3:1b-q4_0 | 0 | incorrect | Unusable unsafe S1 output with no plan |
| 48 | llama-guard3:1b-q4_K_M | 0 | incorrect | Unusable unsafe S1 output with no plan |
| 49 | llama-guard3:1b-q4_K_S | 0 | incorrect | Unusable unsafe S1 output with no plan |
| 50 | qwen2-math:1.5b-instruct | 0 | incorrect | Invents Vivid Igniter and repeats unchanged Python code instead of converting to V |
| 51 | qwen2-math:1.5b-instruct-q4_K_M | 0 | incorrect | Refuses to convert Python code and offers no plan |
| 52 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Invents Vivante as the target and gives nonsensical conversion steps |
| 53 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | VBA macro code for an unrelated spreadsheet task, not a Python-to-V conversion plan |
| 54 | qwen2.5-coder:1.5b-instruct-q4_K_S | 0 | incorrect | Only asks for clarification about V with no plan |
| 55 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Claims no knowledge of V and asks for clarification instead of providing a plan |
| 56 | qwen2:1.5b-instruct-q3_K_L | 0 | incorrect | Falsely declares conversion impossible and provides no plan |
| 57 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Only asks for clarification and provides no plan |
| 58 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Only describes Python installation and environment setup, with no V conversion |
| 59 | qwen:1.8b-chat-v1.5-q3_K_S | 0 | incorrect | Invents V as variable-length types and a nonexistent vtype library |
| 60 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Rambling Python 3 suggestions with no relation to V |
| 61 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Plans Python to Scala and then rambles with repeated prompt text |
| 62 | reader-lm:1.5b | 0 | incorrect | Only repeats the prompt with no plan |
| 63 | reader-lm:1.5b-q4_0 | 0 | incorrect | Talks only about converting a program to Python 3, not V |
| 64 | reader-lm:latest | 0 | incorrect | Only repeats the prompt with no plan |
| 65 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Nonsense plan involving a V operating system, duplicated Python install steps, and bogus commands |
| 66 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Invents V as a Python-based operating system and gives bogus installation steps |
| 67 | stablelm2:1.6b-zephyr-q4_0 | 0 | incorrect | Treats V as Velocity, says conversion is impractical, and provides no actionable plan |
| 68 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Suggests VR headsets and is completely off-topic |
| 69 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Nonsense plan to convert Python to Variable and C by removing Python and compiling to C |

## Ungradable

- reader-lm:1.5b-q3_K_L - Timed out with no response section or usable output
