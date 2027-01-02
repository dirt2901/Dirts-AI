# Evaluation report - ai-results/laptop/results/ollama-run-20261230-182836774-f30c-outputs

Generated 2027-01-01T22:16:54 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261230-182836774-f30c-outputs`
- Prompt: make a plan to covert python to V
- Template snapshot: `eval-template.md` (canonical key `python-to-v-plan-7c2c54b1`, version 1)
- Graded: 64, ungradable: 6
- Average score: 19.2
- Verdicts: incorrect 52, partial 12

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3-moe:1b-instruct-q5_K_S | 62 | partial | Generic staged plan targeting V correctly but lacks V tooling, libraries and testing specifics. |
| 2 | qwen2.5:1.5b-instruct-q4_K_S | 60 | partial | Detailed porting plan to V with testing but misidentifies V as Stackless Python and shows Python-only examples. |
| 3 | qwen2-math:1.5b-instruct | 58 | partial | Generic step-by-step Python-to-V plan covering translation testing and optimization; lacks V tooling and ecosystem details. |
| 4 | qwen2:1.5b-instruct-q3_K_L | 58 | partial | AST-based translation plan to V; plausible structure but unrealistic V syntax-tree assumptions and no tooling detail. |
| 5 | deepseek-coder:1.3b-instruct-q5_K_S | 56 | partial | Generic plan to build and test a Python-to-V converter; lacks V tooling and ecosystem detail. |
| 6 | granite3-moe:1b-instruct-q5_0 | 56 | partial | Short generic plan targeting V with testing/documentation but no V-specific steps. |
| 7 | qwen2.5:1.5b-instruct-q3_K_L | 52 | partial | Staged plan targeting V but false claims about V and generic tooling. |
| 8 | yi-coder:1.5b-chat-q4_1 | 50 | partial | Generic steps with some correct V traits but one wrong syntax claim and no tooling/tests detail. |
| 9 | qwen2:1.5b | 42 | partial | Generic learning plan touching V; lacks concrete conversion steps or tooling. |
| 10 | deepseek-coder:1.3b-instruct-q4_K_M | 40 | partial | Candid discussion of translating Python via parsing to V; vague and not actionable. |
| 11 | qwen2:1.5b-instruct-q4_0 | 38 | partial | Asks for clarification then gives generic language-switch advice mentioning V. |
| 12 | qwen:1.8b-chat-q3_K_S | 30 | partial | Targets V but invents dependencies and pyproject conversion; unrealistic. |
| 13 | llama3.2:1b-instruct-q5_0 | 25 | incorrect | Extensive Visual Basic conversion plan; wrong target. |
| 14 | llama3.2:1b-instruct-q5_1 | 25 | incorrect | Phased plan with fake V IDE conversion tools; targets Visual Basic. |
| 15 | llama3.2:1b-instruct-q5_K_S | 25 | incorrect | Long phased plan but targets Visual Basic/VBA not V. |
| 16 | qwen2.5-coder:1.5b-base | 25 | incorrect | Detailed VBA example and steps; wrong target. |
| 17 | qwen2.5-coder:1.5b-base-q4_K_M | 25 | incorrect | Detailed step plan but targets VBA not V; wrong language. |
| 18 | qwen2.5-coder:1.5b-base-q4_K_S | 25 | incorrect | Detailed VBA translation with code example; wrong target. |
| 19 | qwen2.5-coder:1.5b-instruct-q4_0 | 25 | incorrect | Structured mapping plan but targets Visual Basic not V. |
| 20 | stablelm2:1.6b-chat-q4_0 | 25 | incorrect | Detailed VB migration plan with GUI/integration; wrong target. |
| 21 | qwen2-math:1.5b | 22 | incorrect | Structured Python-to-Visual-Basic steps; wrong target. |
| 22 | qwen2.5-coder:1.5b-instruct-q3_K_L | 22 | incorrect | Structured conversion plan but targets Visual Basic not V. |
| 23 | stablelm2:1.6b-zephyr-q4_0 | 20 | incorrect | Treats V as a Visual Basic variant; generic steps with errors. |
| 24 | stablelm2:chat | 20 | incorrect | Discusses Visual Basic hybrid integration; wrong target and little actionable conversion. |
| 25 | llama3.2:1b-instruct-q5_K_M | 18 | incorrect | Visual Basic plan with fabricated converter tools and editors. |
| 26 | qwen2-math:1.5b-instruct-q4_0 | 18 | incorrect | Converts Python to Julia; wrong target. |
| 27 | stablelm2:zephyr | 18 | incorrect | VBA converter and Excel steps; fabricated tooling and wrong target. |
| 28 | yi-coder:1.5b-chat | 18 | incorrect | Generic conversion advice for arbitrary languages; never addresses V. |
| 29 | yi-coder:1.5b-chat-q4_0 | 18 | incorrect | Generic roadmap to JavaScript/Java; never targets V. |
| 30 | yi-coder:1.5b-chat-q4_K_M | 18 | incorrect | Structured plan but converts Python to C++ not V. |
| 31 | granite3.1-moe:1b-instruct-q5_K_S | 15 | incorrect | Targets Verilog; generic syntax-conversion steps with wrong language assumptions. |
| 32 | qwen:1.8b-chat-v1.5-q3_K_S | 15 | incorrect | Rambles about Python frameworks and benefits; no conversion plan to V. |
| 33 | stablelm2:1.6b | 15 | incorrect | Misreads V as Visual Studio; migrates to C# not V. |
| 34 | stablelm2:1.6b-zephyr | 15 | incorrect | Visual Basic plan citing non-existent translation tools; wrong target. |
| 35 | yi-coder:1.5b-chat-q4_K_S | 15 | incorrect | Lists conversion paths to C#/Ruby/Java; never addresses V. |
| 36 | qwen2.5-coder:1.5b-instruct-q4_K_S | 12 | incorrect | Confuses V with V8/JavaScript/Go; wrong target and mixed examples. |
| 37 | stablelm2:1.6b-chat | 12 | incorrect | Using Python inside Visual Studio; no conversion to V. |
| 38 | stablelm2:1.6b-zephyr-q3_K_L | 12 | incorrect | Verilog/VHDL translation outline; wrong target. |
| 39 | stablelm2:latest | 12 | incorrect | Migrates Python projects within Visual Studio; does not convert to V. |
| 40 | yi-coder:1.5b | 12 | incorrect | Generic non-V transpiler advice citing dubious tools; no V. |
| 41 | granite3.1-moe:1b-instruct-q5_0 | 10 | incorrect | Verilog/hardware plan with irrelevant numpy claims; wrong target. |
| 42 | qwen2-math:1.5b-instruct-q4_K_M | 10 | incorrect | Visual Studio compile/translate steps that do not exist; wrong target. |
| 43 | qwen2:1.5b-instruct | 10 | incorrect | Says conversion to VBA is not possible; wrong target and no plan. |
| 44 | stablelm2:1.6b-chat-q3_K_L | 10 | incorrect | Essay on VBA versus Python rationale without an actionable plan. |
| 45 | deepseek-coder:1.3b-instruct-q5_0 | 8 | incorrect | Treats V as VS Code editor; no conversion plan. |
| 46 | granite3.1-moe:1b-instruct-q5_K_M | 8 | incorrect | Hallucinates V as a Venture Capital distributed system; off-topic. |
| 47 | internlm2:1.8b-chat-v2.5-q3_K_M | 8 | incorrect | Installs VS Code Python extension; wrong target and no conversion. |
| 48 | qwen:1.8b-text-v1.5-q3_K_S | 8 | incorrect | Converts to JavaScript using invalid exec snippets; wrong target. |
| 49 | tinyllama:1.1b-chat-v0.6-q6_K | 8 | incorrect | Describes installing Python and treating v as a virtualenv; nonsense. |
| 50 | granite3-moe:1b-instruct-q5_K_M | 5 | incorrect | Steps for learning Python libraries; no conversion to V. |
| 51 | internlm2:1.8b-chat-v2.5-q3_K_S | 5 | incorrect | Nonsensical V file-format conversion with no plan. |
| 52 | qwen2:1.5b-instruct-q4_K_S | 5 | incorrect | Plan to learn VIM editor; off-topic. |
| 53 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | Describes virtualenv setup; not a Python-to-V plan. |
| 54 | tinydolphin:1.1b-v2.8-q6_K | 3 | incorrect | Interprets V as VR/AR; completely off-topic. |
| 55 | llama-guard3:1b-q4_0 | 0 | incorrect | Guardrail token output only; no answer. |
| 56 | llama-guard3:1b-q4_K_M | 0 | incorrect | Guardrail token output only; no answer. |
| 57 | llama-guard3:1b-q4_K_S | 0 | incorrect | Guardrail token output only; no answer. |
| 58 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Refuses with claim conversion is infeasible or legal; no plan. |
| 59 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Unrelated refusal; no answer to the task. |
| 60 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Refuses to assist. |
| 61 | reader-lm:1.5b | 0 | incorrect | Echoes the prompt with no plan. |
| 62 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Echoes the prompt with no plan. |
| 63 | reader-lm:1.5b-q4_0 | 0 | incorrect | Echoes the prompt with no plan. |
| 64 | reader-lm:latest | 0 | incorrect | Echoes the prompt with no plan. |

## Ungradable

- reader-lm:1.5b-q4_K_S - Model error with no response.
- qwen2.5-coder:1.5b-base-q4_0 - Model error with no response.
- smollm:1.7b-instruct-v0.2-q3_K_L - Model error with no response.
- smollm2:1.7b-instruct-q3_K_L - Model error with no response.
- qwen2.5-coder:1.5b-base-q3_K_L - Model error with no response.
- qwen:1.8b-text-v1.5-q2_K - Model error with no response.
