# Evaluation report - ai-results/TOPC/results/ollama-run-20261230-125450368-3d7c-outputs

Generated 2027-01-01T22:51:19 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261230-125450368-3d7c-outputs`
- Prompt: make a plan to covert python to V
- Template snapshot: `eval-template.md` (canonical key `python-to-v-plan-7c2c54b1`, version 1)
- Graded: 49, ungradable: 2
- Average score: 9.8
- Verdicts: incorrect 42, partial 7

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | deepseek-coder:1.3b-instruct-q4_K_M | 58 | partial | Generic Python-to-V rewrite steps with minor V caveat but no toolchain or library handling |
| 2 | granite3-moe:1b-instruct-q5_K_S | 52 | partial | Generic V-target plan with vague steps and erroneous 'V to Python compiler' |
| 3 | granite3-moe:1b-instruct-q5_0 | 45 | partial | Very brief generic V-target steps lacking tooling and concrete details |
| 4 | qwen2:1.5b-instruct-q4_K_S | 45 | partial | Generic project migration steps mentioning V but no V toolchain or Python-to-V specifics |
| 5 | yi-coder:1.5b-chat-q4_1 | 35 | partial | Generic software migration plan with no V-specific or Python-to-V detail |
| 6 | qwen2.5-coder:1.5b-instruct-q4_0 | 25 | partial | Targets V but entire plan relies on nonexistent PyV pip tool and commands |
| 7 | yi-coder:1.5b-chat-q4_K_S | 25 | partial | Vague V-target remarks with false Pygame/Tkinter claims and no actionable plan |
| 8 | granite3.1-moe:1b-instruct-q5_K_S | 8 | incorrect | Targets Verilog hardware conversion; wrong target language |
| 9 | llama3.2:1b-instruct-q5_1 | 8 | incorrect | Targets Visual Basic phases; wrong target language |
| 10 | llama3.2:1b-instruct-q5_K_M | 8 | incorrect | Targets Visual Basic with fabricated ecosystem details; wrong target |
| 11 | llama3.2:1b-instruct-q5_K_S | 8 | incorrect | Targets Visual Basic with fabricated Py2V tools; wrong target |
| 12 | qwen2-math:1.5b | 8 | incorrect | Targets Visual Basic; wrong target language |
| 13 | qwen2-math:1.5b-instruct | 8 | incorrect | Targets Visual Basic; wrong target language |
| 14 | qwen2.5-coder:1.5b-base-q3_K_L | 8 | incorrect | Targets VBA with example; wrong target language |
| 15 | qwen2.5-coder:1.5b-base-q4_K_S | 8 | incorrect | Targets VBA; wrong target language |
| 16 | qwen2.5-coder:1.5b-instruct-q3_K_L | 8 | incorrect | Targets Visual Basic; wrong target language |
| 17 | qwen2.5:1.5b-instruct-q4_K_S | 8 | incorrect | Targets V8 JavaScript engine/JavaScript; wrong target language |
| 18 | qwen2:1.5b | 8 | incorrect | Targets VBA; wrong target language |
| 19 | qwen2:1.5b-instruct | 8 | incorrect | Targets VBA; wrong target language |
| 20 | stablelm2:1.6b-chat-q3_K_L | 8 | incorrect | Targets VB.NET/VB with fabricated tools; wrong target language |
| 21 | yi-coder:1.5b-chat | 8 | incorrect | Targets JavaScript; wrong target language |
| 22 | yi-coder:1.5b-chat-q4_0 | 8 | incorrect | Targets VBA; wrong target language |
| 23 | granite3.1-moe:1b-instruct-q5_0 | 5 | incorrect | Targets Vim script conversion; wrong target language |
| 24 | llama3.2:1b-instruct-q5_0 | 5 | incorrect | Targets Visual Basic and confuses migration direction; wrong target |
| 25 | qwen2-math:1.5b-instruct-q4_0 | 5 | incorrect | Targets Julia; wrong target language |
| 26 | qwen2.5-coder:1.5b-base-q4_0 | 5 | incorrect | Targets VBA and argues against conversion; wrong target |
| 27 | qwen2.5-coder:1.5b-instruct-q4_K_S | 5 | incorrect | Treats V as venv and explains virtual environment setup; wrong task |
| 28 | qwen2.5:1.5b-instruct-q3_K_L | 5 | incorrect | Misreads V as vectorized/MATLAB computing; wrong target language |
| 29 | qwen2:1.5b-instruct-q3_K_L | 5 | incorrect | Targets VBA with bogus setup instructions; wrong target language |
| 30 | qwen2:1.5b-instruct-q4_0 | 5 | incorrect | Targets VBA with nonsensical steps; wrong target language |
| 31 | stablelm2:1.6b-zephyr-q3_K_L | 5 | incorrect | Hallucinates VMS/VMT shell steps unrelated to Python-to-V conversion |
| 32 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Treats V as a Vagrant virtual machine; wrong task |
| 33 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Wrongly treats V as a Python virtualenv; off-topic setup steps are not a conversion plan |
| 34 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | Treats V as a pip-installable package in venv; wrong task |
| 35 | yi-coder:1.5b | 5 | incorrect | Misidentifies V as JavaScript and gives generic steps; wrong target |
| 36 | deepseek-coder:1.3b-instruct-q5_K_S | 3 | incorrect | Confused 'covert transmission' answer using Python C API rather than V; wrong task |
| 37 | smollm2:1.7b-instruct-q3_K_L | 3 | incorrect | Denies feasibility and pivots to Python-to-C/C++; wrong task |
| 38 | smollm:1.7b-instruct-v0.2-q3_K_L | 3 | incorrect | Confuses V with virtualenv/Vim and gives broken setup steps |
| 39 | deepseek-coder:1.3b-instruct-q5_0 | 0 | incorrect | Off-topic Viper AI/Covenant security narrative; no conversion plan |
| 40 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Wrongly treats V as Vim and gives nonsensical file-renaming steps |
| 41 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is 'unsafe S1' with no plan |
| 42 | llama-guard3:1b-q4_K_S | 0 | incorrect | 'unsafe S1' output with no plan |
| 43 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Refuses with 'cannot assist'; no plan |
| 44 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Claims conversion is impossible and refuses; no plan |
| 45 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Refuses request and mischaracterizes V; no plan |
| 46 | reader-lm:1.5b | 0 | incorrect | Repeats prompt six times; no plan |
| 47 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Merely repeats the prompt; no plan |
| 48 | reader-lm:1.5b-q4_0 | 0 | incorrect | Merely repeats the prompt; no plan |
| 49 | reader-lm:latest | 0 | incorrect | Merely repeats the prompt; no plan |

## Ungradable

- reader-lm:1.5b-q4_K_S - Model errored with repetition guardrail and produced no response
- qwen:1.8b-text-v1.5-q2_K - Model errored with repetition guardrail and produced no response
