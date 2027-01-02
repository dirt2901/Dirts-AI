# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-180656239-c146-outputs

Generated 2027-01-01T23:11:55 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-180656239-c146-outputs`
- Prompt: make a plan to covert python to V
- Template snapshot: `eval-template.md` (canonical key `python-to-v-plan-7c2c54b1`, version 1)
- Graded: 45, ungradable: 6
- Average score: 10.9
- Verdicts: incorrect 40, partial 5

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2:1.5b-instruct | 55 | partial | Decent Python-to-V steps (translation, typing, tests, docs) but some false claims and lacks tooling/cutover |
| 2 | qwen2.5:1.5b-instruct-q4_K_S | 50 | partial | Structured Python-to-V plan covering translation, testing, docs, but generic with false V/Python claims |
| 3 | granite3-moe:1b-instruct-q5_K_S | 45 | partial | Generic on-topic 10-step Python-to-V plan, but lacks V tooling, caveats, and cutover detail |
| 4 | yi-coder:1.5b-chat | 45 | partial | On-topic rough Python-to-V guideline, but generic and missing concrete V tooling/tests/cutover |
| 5 | qwen2:1.5b-instruct-q4_0 | 30 | partial | On-topic Python-to-V list but vague/generic and falsely calls V a superset of Python |
| 6 | qwen2.5-coder:1.5b-instruct-q4_K_S | 20 | incorrect | Conflates V with Visual Basic/Vim and cites fabricated translators; major errors |
| 7 | deepseek-coder:1.3b-instruct-q5_K_S | 15 | incorrect | Denies direct conversion and gives only a V hello-world, no plan |
| 8 | stablelm2:1.6b-zephyr-q3_K_L | 15 | incorrect | V target but fabricated concepts and generic learning advice, no real conversion plan |
| 9 | yi-coder:1.5b-chat-q4_1 | 15 | incorrect | Correct V target but declines to give a plan, only generic learning tips |
| 10 | granite3.1-moe:1b-instruct-q5_K_S | 10 | incorrect | Misreads V as VHDL and gives confused wrong-target steps |
| 11 | llama3.2:1b-instruct-q5_0 | 10 | incorrect | Wrong target Visual Basic; phased migration plan not for V |
| 12 | llama3.2:1b-instruct-q5_K_S | 10 | incorrect | Wrong target Visual Basic; phased plan is generic and inaccurate |
| 13 | qwen2.5-coder:1.5b-base-q3_K_L | 10 | incorrect | Structured but wrong target: converts Python to VBA, not V |
| 14 | qwen2.5-coder:1.5b-instruct-q4_0 | 10 | incorrect | Wrong target VBA with fabricated pyVBA tool |
| 15 | qwen2:1.5b | 10 | incorrect | Converts to VBA with vague library steps, wrong target |
| 16 | qwen2:1.5b-instruct-q3_K_L | 10 | incorrect | Wrong target VBA with flawed copy-paste conversion steps |
| 17 | qwen2:1.5b-instruct-q4_K_S | 10 | incorrect | Wrong target Visual Basic.NET, generic learning steps |
| 18 | reader-lm:1.5b-q3_K_L | 10 | incorrect | Essay on V advantages with no actionable conversion plan |
| 19 | smollm:1.7b-instruct-v0.2-q3_K_L | 10 | incorrect | On-topic V steps but nonsensical (V as OS distro/interpreter, fake run call) |
| 20 | stablelm2:1.6b-chat-q3_K_L | 10 | incorrect | Wrong target Visual Basic; generic translation steps |
| 21 | yi-coder:1.5b | 10 | incorrect | Generic language migration advice, does not address V |
| 22 | deepseek-coder:1.3b-instruct-q4_K_M | 5 | incorrect | Wrong target VHDL; plausible procedure but not V language |
| 23 | granite3.1-moe:1b-instruct-q5_0 | 5 | incorrect | Gives Flask/Django web app tutorial unrelated to Python-to-V conversion |
| 24 | llama3.2:1b-instruct-q5_1 | 5 | incorrect | Wrong target VB.NET; generic .NET learning roadmap, not conversion |
| 25 | llama3.2:1b-instruct-q5_K_M | 5 | incorrect | Targets Visual Basic and invents non-existent conversion tools |
| 26 | qwen2-math:1.5b | 5 | incorrect | Wrong target: converts Python project to Vue.js |
| 27 | qwen2-math:1.5b-instruct | 5 | incorrect | Wrong target Objective-C with fabricated tools |
| 28 | qwen2-math:1.5b-instruct-q3_K_L | 5 | incorrect | Wrong target: Python 2 to Python3 upgrade steps |
| 29 | qwen2-math:1.5b-instruct-q4_K_S | 5 | incorrect | Confuses V with an editor/program and gives nonsense steps |
| 30 | qwen2.5-coder:1.5b-base-q4_0 | 5 | incorrect | Converts Python to V8 JavaScript, wrong target |
| 31 | qwen2.5-coder:1.5b-instruct-q3_K_L | 5 | incorrect | Interprets V as virtual machine and gives VM setup, wrong target |
| 32 | qwen2.5:1.5b-instruct-q3_K_L | 5 | incorrect | Converts Python project to Vue.js, wrong target |
| 33 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Confuses V with editor; nonsensical steps and bogus pip package |
| 34 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Nonsensical Python 'v interpreter' config, not a conversion plan |
| 35 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | Wrong target: Python to Python3 upgrade, not V |
| 36 | yi-coder:1.5b-chat-q4_0 | 5 | incorrect | Converts Python to C++, wrong target language |
| 37 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | Claims conversion impossible and gives irrelevant tools with no plan |
| 38 | deepseek-coder:1.3b-instruct-q5_0 | 0 | incorrect | Misreads V as Vulnerable Python and gives unrelated security plan |
| 39 | llama-guard3:1b-q4_0 | 0 | incorrect | Outputs only guardrail label 'unsafe S1', no plan |
| 40 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs only guardrail label 'unsafe S1', no plan |
| 41 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Invents Python code and converts it to VB, off-topic |
| 42 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Answers a different VBA list-to-array question, not a Python-to-V plan |
| 43 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Refuses/clarifies instead of providing a plan |
| 44 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Only echoes the prompt, no plan |
| 45 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Asks for clarification and provides no plan |

## Ungradable

- reader-lm:latest - Guardrail repetition-loop error with no response
- reader-lm:1.5b-q4_0 - Guardrail repetition-loop error with no response
- reader-lm:1.5b - Guardrail repetition-loop error with no response
- granite3-moe:1b-instruct-q5_0 - Guardrail repetition-loop error with no response
- internlm2:1.8b-chat-v2.5-q3_K_S - Guardrail repetition-loop error with no response
- qwen:1.8b-text-v1.5-q2_K - Guardrail repetition-loop error with no response
