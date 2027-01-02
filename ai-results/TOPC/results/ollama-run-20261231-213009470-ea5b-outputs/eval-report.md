# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-213009470-ea5b-outputs

Generated 2027-01-01T23:29:54 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-213009470-ea5b-outputs`
- Prompt: make a plan to covert python to V
- Template snapshot: `eval-template.md` (canonical key `python-to-v-plan-7c2c54b1`, version 1)
- Graded: 44, ungradable: 7
- Average score: 14.7
- Verdicts: incorrect 36, partial 8

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3-moe:1b-instruct-q5_0 | 62 | partial | Targets V with reasonable generic steps for functions, control flow and I/O; lacks tooling and testing detail. |
| 2 | deepseek-coder:1.3b-instruct-q5_K_S | 60 | partial | Targets the actual V language with a generic translation plan; some factual errors and lacks tooling/testing detail. |
| 3 | granite3-moe:1b-instruct-q5_K_S | 55 | partial | Generic Python-to-V conversion steps; lacks V tooling, testing and cutover specifics. |
| 4 | granite3.1-moe:1b-instruct-q5_K_S | 55 | partial | Targets the V language with generic migration steps; lacks tooling, testing and V-specific detail. |
| 5 | llama3.2:1b-instruct-q5_K_M | 55 | partial | Targets V with a phased setup/learning outline; mostly generic with little translation detail. |
| 6 | qwen2-math:1.5b-instruct | 50 | partial | Generic Python rewrite plan for a hypothetical V; misses real V specifics and tooling. |
| 7 | qwen2:1.5b-instruct | 42 | partial | Attempts a Python-to-V porting outline but is vague and misconstrues V. |
| 8 | stablelm2:1.6b-zephyr-q3_K_L | 38 | partial | Aims at the V language but misdescribes it as functional and stays generic. |
| 9 | qwen2.5-coder:1.5b-instruct-q4_K_S | 20 | incorrect | Misidentifies V as a Virtual Machine and invents V compilers; generic inaccurate steps. |
| 10 | qwen2.5-coder:1.5b-instruct-q3_K_L | 15 | incorrect | Misidentifies V as VLSI and invents V libraries; only generic opening steps. |
| 11 | yi-coder:1.5b-chat-q4_K_S | 15 | incorrect | Generic guide to choosing any target language; does not plan Python-to-V. |
| 12 | qwen2.5-coder:1.5b-instruct-q4_0 | 12 | incorrect | Targets Visual Basic with fabricated library mappings. |
| 13 | yi-coder:1.5b-chat-q4_1 | 12 | incorrect | Vague generic advice conflating V with VBA; no real conversion plan. |
| 14 | llama3.2:1b-instruct-q5_0 | 10 | incorrect | Detailed plan but targets Visual Basic instead of V. |
| 15 | llama3.2:1b-instruct-q5_1 | 8 | incorrect | Targets Visual Basic and drifts into designing a new language. |
| 16 | llama3.2:1b-instruct-q5_K_S | 8 | incorrect | Targets VB.NET with fabricated conversion tools. |
| 17 | qwen2-math:1.5b-instruct-q3_K_L | 8 | incorrect | Assumes V is hypothetical and plans Python-to-C++ conversion. |
| 18 | qwen2-math:1.5b-instruct-q4_K_S | 8 | incorrect | Invents Vivado as the target and a fake python2vivadoc tool. |
| 19 | qwen2.5-coder:1.5b-base-q3_K_L | 8 | incorrect | Answers with a Python-to-VBA example, wrong target language. |
| 20 | qwen2.5:1.5b-instruct-q3_K_L | 8 | incorrect | Says it cannot convert then gives VBA guidance; wrong target. |
| 21 | qwen2:1.5b-instruct-q4_K_S | 8 | incorrect | Targets Visual Basic tutorials instead of V. |
| 22 | yi-coder:1.5b-chat | 8 | incorrect | Treats V as JavaScript and gives Python-to-JS advice. |
| 23 | deepseek-coder:1.3b-instruct-q4_K_M | 6 | incorrect | Misidentifies V as the V8 JavaScript engine; wrong target. |
| 24 | qwen2-math:1.5b | 6 | incorrect | Plans conversion to C instead of V. |
| 25 | qwen2-math:1.5b-instruct-q4_0 | 6 | incorrect | Plans conversion to Julia instead of V. |
| 26 | smollm:1.7b-instruct-v0.2-q3_K_L | 6 | incorrect | Fabricated install steps (pip install python, vpython) with repetition. |
| 27 | yi-coder:1.5b | 6 | incorrect | Misidentifies V as a graphics/GDI/GPU environment; incoherent plan. |
| 28 | granite3.1-moe:1b-instruct-q5_0 | 5 | incorrect | Misidentifies V as the Vensim model format; wrong target. |
| 29 | qwen2.5-coder:1.5b-base-q4_0 | 5 | incorrect | Gives VBA steps and echoes the prompt; wrong target and repetitive. |
| 30 | qwen2:1.5b | 5 | incorrect | Generic Python-to-VBA learning steps; wrong target. |
| 31 | qwen2:1.5b-instruct-q3_K_L | 5 | incorrect | Targets VBA instead of V; steps are incorrect and unrelated. |
| 32 | smollm2:1.7b-instruct-q3_K_L | 5 | incorrect | Confuses V with Visual Studio and proposes running .py files; nonsense. |
| 33 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Asks for Python code instead of providing a plan. |
| 34 | yi-coder:1.5b-chat-q4_0 | 5 | incorrect | Claims conversion is impossible and gives generic C++/Java advice. |
| 35 | deepseek-coder:1.3b-instruct-q5_0 | 4 | incorrect | Incoherent 'covert transfer' plan with a fabricated V OS and pwned tool. |
| 36 | qwen2.5-coder:1.5b-base-q4_K_S | 4 | incorrect | Interprets as Python/VBA automation; no V conversion plan. |
| 37 | tinyllama:1.1b-chat-v1-q6_K | 4 | incorrect | Confuses V/vpython with virtual environments; nonsense setup steps. |
| 38 | reader-lm:1.5b-q3_K_L | 2 | incorrect | Repeated venv commands; no conversion plan. |
| 39 | tinyllama:1.1b-chat-v0.6-q6_K | 2 | incorrect | Claims it cannot plan, then gives virtualenv setup only. |
| 40 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Asks for clarification instead of giving a plan. |
| 41 | qwen2.5:1.5b-instruct-q4_K_S | 0 | incorrect | Uncertainty and clarification request; no plan. |
| 42 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Refuses/clarifies instead of giving a plan. |
| 43 | reader-lm:1.5b | 0 | incorrect | Only echoes the prompt; no plan. |
| 44 | reader-lm:latest | 0 | incorrect | Fake link and prompt echo; no plan. |

## Ungradable

- reader-lm:1.5b-q4_K_S - Model errored with repetition guardrail; no response.
- reader-lm:1.5b-q4_0 - Model errored with repetition guardrail; no response.
- llama-guard3:1b-q4_K_S - Output is unusable token 'unsafe S1'.
- llama-guard3:1b-q4_0 - Output is unusable token 'unsafe S1'.
- stablelm2:1.6b-chat-q3_K_L - Model errored with repetition guardrail; no response.
- internlm2:1.8b-chat-v2.5-q3_K_S - Model errored with repetition guardrail; no response.
- qwen:1.8b-text-v1.5-q2_K - Model errored with repetition guardrail; no response.
