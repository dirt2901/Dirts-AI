# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-224211251-4f19-outputs

Generated 2027-01-01T23:39:31 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-224211251-4f19-outputs`
- Prompt: list the best model for coding out of all the installed ollama models
- Template snapshot: `eval-template.md` (canonical key `coding-model-list-best-dc4e2844`, version 1)
- Graded: 48, ungradable: 4
- Average score: 8.4
- Verdicts: incorrect 39, partial 9

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-instruct-q4_K_S | 70 | partial | Detailed selection factors and ollama list but no coding-model examples and some irrelevant training criteria. |
| 2 | yi-coder:1.5b-chat-q4_0 | 50 | partial | Mentions ollama list and task dependence but wrongly says it finds the best and lacks coding criteria. |
| 3 | qwen2-math:1.5b-instruct-q4_0 | 30 | partial | Generic steps and performance talk with no coding models or concrete local guidance. |
| 4 | qwen2-math:1.5b-instruct-q4_K_S | 30 | partial | Generic comparison steps but uses wrong pip/conda listing and names no models. |
| 5 | qwen2-math:1.5b-instruct-q3_K_L | 25 | partial | Generic evaluation steps use incorrect pip and ML metrics with no Ollama coding model. |
| 6 | qwen2.5-coder:1.5b-base-q4_K_S | 25 | partial | Useful CodeLlama/GPT-4 suggestions but wrongly framed as OpenAI models with no installed-set check. |
| 7 | qwen2.5:1.5b-instruct-q3_K_L | 25 | partial | Generic Qwen/Claude suggestion with caveat but no Ollama installed guidance. |
| 8 | yi-coder:1.5b-chat-q4_1 | 25 | partial | Generic Hugging Face model list with caveat but ignores Ollama installed set. |
| 9 | yi-coder:1.5b-chat-q4_K_S | 25 | partial | Names Llama-2 as best without local-set caveat or coding-specific evidence. |
| 10 | granite3.1-moe:1b-instruct-q5_K_S | 15 | incorrect | Treats Ollama as a model and recommends unrelated Hugging Face models. |
| 11 | internlm2:1.8b-chat-v2.5-q3_K_S | 15 | incorrect | Only asks user for installed models and gives no criteria or model guidance. |
| 12 | qwen2-math:1.5b-instruct | 15 | incorrect | Generic steps end with fictional Model C winner from made-up data. |
| 13 | qwen2.5-coder:1.5b-base-q3_K_L | 15 | incorrect | Mixed text/image model list mostly unrelated to coding or Ollama. |
| 14 | qwen2.5-coder:1.5b-instruct-q3_K_L | 15 | incorrect | Invents Chatglm/Guanfengpku as Ollama coding models. |
| 15 | qwen2:1.5b-instruct-q3_K_L | 15 | incorrect | Refuses local access then gives only generic ML advice with no Ollama models. |
| 16 | stablelm2:1.6b-zephyr-q3_K_L | 10 | incorrect | Off-topic OLM/NLP list with no Ollama coding models. |
| 17 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | Fabricated GPT/OLLAMA model list unrelated to installed Ollama models. |
| 18 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Misreads task as Python modules and gives irrelevant broken script. |
| 19 | deepseek-coder:1.3b-instruct-q5_0 | 0 | incorrect | Lists generic ML algorithms instead of Ollama coding models. |
| 20 | deepseek-coder:1.3b-instruct-q5_K_S | 0 | incorrect | Confuses Ollama version numbers with installed models. |
| 21 | granite3-moe:1b-instruct-q5_0 | 0 | incorrect | Hallucinated external models and licensing advice unrelated to installed Ollama models. |
| 22 | granite3-moe:1b-instruct-q5_K_S | 0 | incorrect | Answers IBM Watson OpenScale unrelated to Ollama. |
| 23 | granite3.1-moe:1b-instruct-q5_0 | 0 | incorrect | Treats Ollama as a single code assistant and invents features. |
| 24 | llama-guard3:1b-q4_0 | 0 | incorrect | Guardrail token safe contains no answer. |
| 25 | llama-guard3:1b-q4_K_S | 0 | incorrect | Guardrail token unsafe S1 contains no answer. |
| 26 | llama3.2:1b-instruct-q5_0 | 0 | incorrect | Fabricated OLLM-A model rankings despite generic caveats. |
| 27 | llama3.2:1b-instruct-q5_1 | 0 | incorrect | Fabricated astronomy/biology school-subject model list. |
| 28 | llama3.2:1b-instruct-q5_K_M | 0 | incorrect | Misinterprets OLLAMA as RL and lists invented PPA/PPG models. |
| 29 | llama3.2:1b-instruct-q5_K_S | 0 | incorrect | Fabricated Ollama story-platform list with contradictory Llama claims. |
| 30 | qwen2-math:1.5b | 0 | incorrect | Refuses and misidentifies Ollama as an Alibaba Cloud model. |
| 31 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Fabricated GPT models and invalid ollama commands. |
| 32 | qwen2.5-coder:1.5b-instruct-q4_0 | 0 | incorrect | Fabricated mixed GPT/Claude/Ollama list with no installed-set caveat. |
| 33 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Confused identity plus refusal and no answer. |
| 34 | qwen2.5:1.5b-instruct-q4_K_S | 0 | incorrect | Refuses to answer and offers no coding-model guidance. |
| 35 | qwen2:1.5b | 0 | incorrect | Claims Ollama is a 3D printing pen and suggests unrelated assistants. |
| 36 | qwen2:1.5b-instruct | 0 | incorrect | Lists cloud APIs instead of Ollama coding models. |
| 37 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Refuses to access installed models and asks user to clarify. |
| 38 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Refuses and invents Ollama Code products. |
| 39 | reader-lm:1.5b | 0 | incorrect | Repeats the prompt without answering. |
| 40 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Names the nonexistent ollama model as best and gives weak reasoning. |
| 41 | reader-lm:1.5b-q4_0 | 0 | incorrect | Repeats the prompt without answering. |
| 42 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Refuses and falsely claims OLLAMA was removed from Hugging Face. |
| 43 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Lists programming languages rather than Ollama models. |
| 44 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Off-topic OpenLOMA Limpopo modelling answer. |
| 45 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Refuses and offers no actual model suggestion. |
| 46 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Lists code editors and invented Ollama Code products instead of models. |
| 47 | yi-coder:1.5b | 0 | incorrect | Hallucinated Ologlaum/transformers script unrelated to Ollama. |
| 48 | yi-coder:1.5b-chat | 0 | incorrect | Claims no model works and gives fabricated ollama API code. |

## Ungradable

- reader-lm:1.5b-q4_K_S - No response due to repetition-loop guardrail error.
- reader-lm:latest - No response due to repetition-loop guardrail error.
- tinyllama:1.1b-chat-v1-q6_K - No response due to repetition-loop guardrail error.
- qwen:1.8b-text-v1.5-q2_K - No response due to repetition-loop guardrail error.
