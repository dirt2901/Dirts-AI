# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-181434057-76e2-outputs

Generated 2027-01-01T23:12:35 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-181434057-76e2-outputs`
- Prompt: list steps to convert python into Forth
- Template snapshot: `eval-template.md` (canonical key `python-to-forth-steps-5af0e8c9`, version 1)
- Graded: 40, ungradable: 11
- Average score: 29.8
- Verdicts: incorrect 19, partial 21

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-base-q4_K_S | 67 | partial | Sensible incremental breakdown and testing advice but light on Forth-specific stack details. |
| 2 | qwen2.5:1.5b-instruct-q3_K_L | 62 | partial | Outlines language differences and stepwise translation but lacks concrete Forth stack and data mapping details. |
| 3 | qwen2.5:1.5b-instruct-q4_0 | 62 | partial | Recognizes Forth stack and memory model but includes inaccuracies and remains largely generic. |
| 4 | granite3-moe:1b-instruct-q5_K_S | 60 | partial | Clear generic decompose-convert-combine-test steps but no Forth stack or data details. |
| 5 | qwen2.5-coder:1.5b-base-q4_0 | 60 | partial | Long generic guide with sensible review/optimize/test stages but mostly non-Forth-specific and tool claims are dubious. |
| 6 | deepseek-coder:1.3b-instruct-q4_K_M | 58 | partial | Reasonable generic compiler pipeline with AST and code generation but lacks Forth stack/data specifics. |
| 7 | granite3-moe:1b-instruct-q5_0 | 58 | partial | Reasonable generic steps and some real Forth systems but relies on dubious tools and lacks stack detail. |
| 8 | qwen2.5-coder:1.5b-instruct-q4_K_S | 58 | partial | Reasonable step outline with implementation choice and mapping idea but light on Forth stack specifics. |
| 9 | deepseek-coder:1.3b-instruct-q5_0 | 55 | partial | Generic compiler-style pipeline with IR and testing but no Forth-specific data or stack guidance. |
| 10 | deepseek-coder:1.3b-instruct-q5_K_S | 50 | partial | Mentions Forth words and stack but translation example and explanations are incorrect. |
| 11 | llama3.2:1b-instruct-q5_0 | 48 | partial | Generic migration outline with some wrong Forth implementation claims and limited depth. |
| 12 | llama3.2:1b-instruct-q5_K_M | 45 | partial | Long generic outline with inaccurate Forth syntax and constructs; limited practical conversion detail. |
| 13 | qwen2-math:1.5b-instruct-q3_K_L | 45 | partial | Generic convert-and-test outline but cites Pyrex incorrectly and lacks Forth stack detail. |
| 14 | qwen2-math:1.5b-instruct-q4_0 | 45 | partial | Mentions Forth stack and translating constructs but vague and has errors about Python types and lists. |
| 15 | qwen2:1.5b-instruct-q4_K_S | 42 | partial | Mostly learning-and-practice advice rather than actual conversion steps. |
| 16 | qwen2-math:1.5b-instruct | 35 | partial | Mixed hybrid Python-calling idea and inaccurate language claims rather than a real conversion method. |
| 17 | qwen2.5:1.5b-instruct-q4_K_S | 35 | partial | Includes stack mention but suggests nonsense ASCII step and wrong claims about Forth variables. |
| 18 | yi-coder:1.5b-chat-q4_1 | 35 | partial | Acknowledges impracticality but gives invented Forth-like syntax and confused emulation steps. |
| 19 | qwen2:1.5b | 32 | partial | Mostly generic learning advice with incorrect Forth keywords and little conversion method. |
| 20 | qwen2:1.5b-instruct-q4_0 | 32 | partial | Starts with converter tool then drifts into building an interpreter; confused and incomplete. |
| 21 | qwen2:1.5b-instruct | 30 | partial | Mischaracterizes Forth as high-level Lisp-like typed language and gives misleading translation advice. |
| 22 | smollm2:1.7b-instruct-q3_K_L | 20 | incorrect | Fabricates .d data files and non-Forth syntax; does not describe real stack-based conversion. |
| 23 | yi-coder:1.5b-chat | 18 | incorrect | Invents forthpy and invalid Forth syntax; technically confused. |
| 24 | granite3.1-moe:1b-instruct-q5_0 | 15 | incorrect | Mostly refuses direct translation and drifts into generic stack-language comparisons. |
| 25 | stablelm2:1.6b-chat-q3_K_L | 15 | incorrect | Claims direct conversion impossible and gives fake Forth syntax and unrelated interpreter examples. |
| 26 | yi-coder:1.5b | 15 | incorrect | Nonsensical compilation workflow and fake Forth-to-Python tool; wrong direction. |
| 27 | yi-coder:1.5b-chat-q4_K_S | 15 | incorrect | Hallucinated Forthon/forthpy/pyForth tools and wrong workflow. |
| 28 | llama3.2:1b-instruct-q5_1 | 12 | incorrect | Hallucinated ForthMaster compiler and configuration workflow. |
| 29 | llama3.2:1b-instruct-q5_K_S | 12 | incorrect | Hallucinated Forth dialects and toolchain claims. |
| 30 | qwen2-math:1.5b | 12 | incorrect | Fabricates PyToForth API and nonsensical Python-to-Forth workflow. |
| 31 | tinydolphin:1.1b-v2.8-q6_K | 10 | incorrect | Lists generic Python feature ideas and Python examples rather than Forth conversion steps. |
| 32 | reader-lm:1.5b-q3_K_L | 8 | incorrect | Invents importing Forth modules and memory/command workflow unrelated to real Forth. |
| 33 | reader-lm:1.5b-q4_0 | 8 | incorrect | Installs dubious packages and defines Python functions rather than converting to Forth. |
| 34 | stablelm2:1.6b-zephyr-q3_K_L | 8 | incorrect | Misdefines FORTH and gives fabricated syntax and conversion steps. |
| 35 | qwen2.5-coder:1.5b-base-q3_K_L | 5 | incorrect | Garbled Forth code and incorrect explanation of IF; fails task. |
| 36 | reader-lm:latest | 2 | incorrect | Off-topic Fortran factorial/fibonacci steps unrelated to Forth. |
| 37 | tinyllama:1.1b-chat-v1-q6_K | 2 | incorrect | Answers for Fortran instead of Forth; off-topic. |
| 38 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is unrelated tokens and fails task. |
| 39 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is unrelated tokens and fails task. |
| 40 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Off-topic chat reply with no conversion steps. |

## Ungradable

- granite3.1-moe:1b-instruct-q5_K_S - Model errored with no response output.
- reader-lm:1.5b-q4_K_S - Model errored with no response output.
- qwen2-math:1.5b-instruct-q4_K_S - Model errored with no response output.
- reader-lm:1.5b - Model errored with no response output.
- qwen2.5-coder:1.5b-instruct-q4_0 - Model errored with no response output.
- smollm:1.7b-instruct-v0.2-q3_K_L - Model errored with no response output.
- tinyllama:1.1b-chat-v0.6-q6_K - Model errored with no response output.
- internlm2:1.8b-chat-v2.5-q3_K_S - Model errored with no response output.
- qwen2:1.5b-instruct-q3_K_L - Model errored with no response output.
- qwen2.5-coder:1.5b-instruct-q3_K_L - Model errored with no response output.
- yi-coder:1.5b-chat-q4_0 - Model errored with no response output.
