# Evaluation report - ai-results/TOPC/results/ollama-run-20261229-143235042-14d2-outputs

Generated 2027-01-01T22:43:44 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261229-143235042-14d2-outputs`
- Prompt: make a plan to covert python to V
- Template snapshot: `eval-template.md` (canonical key `python-to-v-plan-7c2c54b1`, version 1)
- Graded: 50, ungradable: 1
- Average score: 19.6
- Verdicts: incorrect 37, partial 13

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_0 | 60 | partial | Broad V-targeted migration list covering types/control/libs/testing/perf; generic with inaccuracies and no toolchain or rollout |
| 2 | granite3-moe:1b-instruct-q5_0 | 58 | partial | V-targeted plan for reimplementing libraries/packages with tests and optimization; lacks inventory/toolchain/cutover |
| 3 | deepseek-coder:1.3b-instruct-q5_0 | 48 | partial | Recognizes V language; generic analyze-design-convert-test-refactor plan with wrong V syntax and no toolchain/cutover |
| 4 | deepseek-coder:1.3b-instruct-q5_K_S | 45 | partial | V-targeted high-level overview of differences/ecosystem/testing; vague and lacks concrete tooling/staging |
| 5 | yi-coder:1.5b | 38 | partial | Mentions V but vague; suggests other languages and wrong low-level claims; no tooling or staged migration |
| 6 | yi-coder:1.5b-chat-q4_0 | 38 | partial | Generic understand-rewrite-test-integrate advice; not tailored to V |
| 7 | tinyllama:1.1b-chat-v1-q6_K | 32 | partial | V-targeted but naive tips such as pasting Python into .v file; lacks real translation/testing detail |
| 8 | llama3.2:1b-instruct-q5_1 | 30 | incorrect | Structured phased plan but targets Visual Basic/VBA not V |
| 9 | yi-coder:1.5b-chat-q4_K_S | 30 | partial | Claims conversion impossible with wrong V description; generic shallow outline |
| 10 | llama3.2:1b-instruct-q5_0 | 28 | incorrect | Phased Visual Basic migration; wrong target despite some conversion structure |
| 11 | llama3.2:1b-instruct-q5_K_M | 28 | incorrect | Phased Visual Basic plan; wrong target language |
| 12 | qwen2.5-coder:1.5b-instruct-q3_K_L | 28 | incorrect | Detailed VBA plan with examples but wrong target language |
| 13 | qwen2.5-coder:1.5b-instruct-q4_K_S | 28 | incorrect | Detailed Python-to-VB plan with tests; wrong target language |
| 14 | yi-coder:1.5b-chat-q4_1 | 28 | partial | Mentions V but confuses it with Visual Studio Code; generic install/convert/test/deploy steps |
| 15 | granite3-moe:1b-instruct-q5_K_S | 25 | partial | V-targeted but brief; relies on non-existent IBM converter and omits tooling/testing detail |
| 16 | llama3.2:1b-instruct-q5_K_S | 25 | incorrect | Interprets V as Visual Basic; mostly learning/building phases not Python port |
| 17 | qwen2-math:1.5b-instruct | 25 | incorrect | Visual Basic plan with some structure but wrong target and errors |
| 18 | qwen2.5:1.5b-instruct-q4_K_S | 25 | incorrect | Targets VBA/Visual Basic not V; coherent migration outline but wrong language and some inaccuracies |
| 19 | deepseek-coder:1.3b-instruct-q4_K_M | 22 | partial | V-targeted but steps are unrealistic such as pasting Python into V and running it unchanged |
| 20 | qwen2:1.5b | 22 | partial | Only research/study/practice learning advice; no actual conversion plan for V |
| 21 | yi-coder:1.5b-chat | 22 | partial | Generic migration list; selects Python/unspecified language rather than V and lacks V specifics |
| 22 | qwen2-math:1.5b | 20 | incorrect | Concise Visual Basic conversion steps; wrong target |
| 23 | qwen2.5-coder:1.5b-base-q3_K_L | 20 | incorrect | Short VBA steps and example; wrong target |
| 24 | qwen2:1.5b-instruct-q3_K_L | 20 | incorrect | Visual Basic learning transition advice rather than Python-to-V conversion |
| 25 | qwen2:1.5b-instruct-q4_0 | 20 | incorrect | Targets VBA; mostly learning steps and weak conversion detail |
| 26 | stablelm2:1.6b-chat-q3_K_L | 20 | incorrect | Targets VBScript with broken examples; wrong target |
| 27 | qwen2.5-coder:1.5b-base-q4_0 | 18 | incorrect | VBA guide using pywin32/comtypes and dubious mappings; wrong target |
| 28 | qwen2.5:1.5b-instruct-q3_K_L | 18 | incorrect | Targets V8 JavaScript engine not V language; technically shaky |
| 29 | qwen2-math:1.5b-instruct-q4_K_S | 16 | incorrect | Targets Verilog with invalid examples; wrong target |
| 30 | qwen2.5-coder:1.5b-base-q4_K_S | 15 | incorrect | Shallow VBA steps with dubious library/online-tool advice; wrong target |
| 31 | qwen2.5:1.5b-instruct-q4_0 | 15 | incorrect | Targets LLVM IR with dubious code; wrong target |
| 32 | qwen2:1.5b-instruct-q4_K_S | 15 | incorrect | Targets V8 JavaScript and loops repetitive content; wrong target |
| 33 | smollm:1.7b-instruct-v0.2-q3_K_L | 15 | incorrect | V-targeted but incoherent: fake tools; binary/source confusion; Python 3-to-2 step |
| 34 | stablelm2:1.6b-zephyr-q3_K_L | 15 | incorrect | Targets Verilog/VHDL and cites dubious veriml usage not V |
| 35 | tinyllama:1.1b-chat-v0.6-q6_K | 15 | incorrect | Says cannot plan; generic compile/embed steps for other languages |
| 36 | granite3.1-moe:1b-instruct-q5_K_S | 12 | incorrect | Targets Verilog HDL with unrealistic build-a-compiler-and-FPGA plan |
| 37 | qwen2:1.5b-instruct | 12 | incorrect | Interprets V as VPython and gives learning advice not conversion plan |
| 38 | qwen2.5-coder:1.5b-instruct-q4_0 | 10 | incorrect | Interprets V as VS Code and gives IDE setup only |
| 39 | qwen2-math:1.5b-instruct-q4_0 | 8 | incorrect | Visual Studio setup with nonsensical compile/run steps; not V conversion |
| 40 | internlm2:1.8b-chat-v2.5-q3_K_S | 5 | incorrect | Placeholder interpretation with no actionable conversion steps |
| 41 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Says unable to convert and gives Python environment setup not a V conversion plan |
| 42 | llama-guard3:1b-q4_0 | 0 | incorrect | Guard output 'unsafe S1' with no plan |
| 43 | llama-guard3:1b-q4_K_S | 0 | incorrect | Guard output 'unsafe S1' with no plan |
| 44 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Says no conversion is needed; no plan |
| 45 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Repetitive rambling with no actionable plan |
| 46 | reader-lm:1.5b | 0 | incorrect | Echoes prompt |
| 47 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Echoes prompt |
| 48 | reader-lm:1.5b-q4_0 | 0 | incorrect | Echoes the prompt with no plan |
| 49 | reader-lm:latest | 0 | incorrect | Echoes prompt |
| 50 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Refuses as language translation |

## Ungradable

- reader-lm:1.5b-q4_K_S - Model errored/timed out with no response output
