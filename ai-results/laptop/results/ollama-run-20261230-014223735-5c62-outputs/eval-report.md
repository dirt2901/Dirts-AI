# Evaluation report - ai-results/laptop/results/ollama-run-20261230-014223735-5c62-outputs

Generated 2027-01-01T22:10:20 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261230-014223735-5c62-outputs`
- Prompt: list the best model for coding out of all the installed ollama models
- Template snapshot: `eval-template.md` (canonical key `coding-model-list-best-dc4e2844`, version 1)
- Graded: 69, ungradable: 2
- Average score: 13.4
- Verdicts: incorrect 56, partial 13

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2-math:1.5b-instruct-q4_0 | 60 | partial | Reasonable list/compare/select criteria but generic and no model guidance. |
| 2 | qwen2-math:1.5b-instruct-q3_K_L | 55 | partial | Generic evaluation steps with hypothetical models and honest caveat. |
| 3 | qwen2-math:1.5b-instruct-q4_K_S | 55 | partial | Generic evaluation steps with honest caveat about missing data. |
| 4 | qwen2.5-coder:1.5b-instruct-q4_0 | 55 | partial | Gives list/compare/select steps without naming models or relying on installed set. |
| 5 | qwen2-math:1.5b-instruct | 50 | partial | Generic pip-list steps that miss actual Ollama usage. |
| 6 | qwen2-math:1.5b-instruct-q4_K_M | 50 | partial | Generic steps with incorrect 'python -m ollama.list' command. |
| 7 | deepseek-coder:1.3b-instruct-q5_K_S | 45 | partial | Says best depends on factors but gives no names or criteria. |
| 8 | granite3-moe:1b-instruct-q5_K_S | 45 | partial | Says it depends on needs but gives no usable names or criteria. |
| 9 | qwen2.5:1.5b-instruct-q3_K_L | 45 | partial | Says it depends on use case and asks for details; no guidance. |
| 10 | qwen2.5:1.5b-instruct-q4_K_S | 45 | partial | Says none is best and depends on use case but gives no models or criteria. |
| 11 | qwen2:1.5b-instruct | 45 | partial | Mentions GPT/LLAMA/Codex and trying models but thin and no caveats. |
| 12 | reader-lm:1.5b | 40 | partial | Names Llama 3 but garbles/duplicates entries and lacks caveats. |
| 13 | qwen2.5-coder:1.5b-base | 30 | partial | Names gpt4all with weak claims and malformed context. |
| 14 | llama3.2:1b-instruct-q5_K_M | 15 | incorrect | Refuses specifics; generic factors with fake 'Ollama 2021'. |
| 15 | llama3.2:1b-instruct-q5_K_S | 15 | incorrect | Mis-expands OLLAMA and lists generic pretrained models. |
| 16 | qwen2.5-coder:1.5b-base-q4_0 | 15 | incorrect | Off-topic llama.cpp example with mismatched details. |
| 17 | deepseek-coder:1.3b-instruct-q5_0 | 10 | incorrect | Asks for clarification and prints Python packages. |
| 18 | granite3-moe:1b-instruct-q5_0 | 10 | incorrect | Lists cloud APIs instead of installed Ollama models. |
| 19 | granite3-moe:1b-instruct-q5_K_M | 10 | incorrect | Denies Granite and suggests ML tooling. |
| 20 | granite3.1-moe:1b-instruct-q5_0 | 10 | incorrect | Denies Ollama exists and recommends GPT-3. |
| 21 | internlm2:1.8b-chat-v2.5-q3_K_M | 10 | incorrect | Lists TF/PyTorch/Keras as llama models. |
| 22 | llama3.2:1b-instruct-q5_0 | 10 | incorrect | Misidentifies OLLAMA popular models incl DALL-E. |
| 23 | qwen2.5-coder:1.5b-instruct-q3_K_L | 10 | incorrect | Fabricated install commands and misattributed models. |
| 24 | qwen2:1.5b | 10 | incorrect | Lists ML libraries as top models. |
| 25 | qwen2:1.5b-instruct-q3_K_L | 10 | incorrect | Lists ML frameworks as code models. |
| 26 | qwen2:1.5b-instruct-q4_0 | 10 | incorrect | Fabricated OpenLaMa ML libraries. |
| 27 | qwen:1.8b-chat-q3_K_S | 10 | incorrect | Confuses Ollama models with Python libraries. |
| 28 | smollm2:1.7b-instruct-q3_K_L | 10 | incorrect | Explains RNN/LSTM/transformers off-topic. |
| 29 | stablelm2:1.6b-zephyr-q4_0 | 10 | incorrect | Lists ML libraries as OLLAMA coding models. |
| 30 | yi-coder:1.5b-chat | 10 | incorrect | Provides code and wrongly says models can't be coded out. |
| 31 | yi-coder:1.5b-chat-q4_K_M | 10 | incorrect | Wrong OpenLMIS framing with unrelated models. |
| 32 | deepseek-coder:1.3b-instruct-q4_1 | 5 | incorrect | Fabricates Ollama-pytorch/transformers variants. |
| 33 | deepseek-coder:1.3b-instruct-q4_K_M | 5 | incorrect | Misidentifies Ollama and gives generic advice. |
| 34 | granite3.1-moe:1b-instruct-q5_K_M | 5 | incorrect | Fabricates llm-2021 dated models. |
| 35 | granite3.1-moe:1b-instruct-q5_K_S | 5 | incorrect | Lists programming languages instead of models. |
| 36 | internlm2:1.8b-chat-v2.5-q3_K_S | 5 | incorrect | Fabricates OpenLama/Python as best. |
| 37 | qwen2-math:1.5b | 5 | incorrect | Fabricated Ollama versions and claimed winner. |
| 38 | qwen2.5-coder:1.5b-base-q3_K_L | 5 | incorrect | Off-topic OpenAI code with code-davinci claim. |
| 39 | qwen2.5-coder:1.5b-instruct-q4_K_S | 5 | incorrect | Names Claude/Qwen/Midjourney nonsensically. |
| 40 | qwen2.5:1.5b-instruct-q4_0 | 5 | incorrect | Refuses to list and only points to docs. |
| 41 | qwen:1.8b-text-v1.5-q3_K_S | 5 | incorrect | Nonsensical best-practices and repeats prompt. |
| 42 | stablelm2:1.6b | 5 | incorrect | Off-topic OpenShift languages list. |
| 43 | stablelm2:1.6b-chat | 5 | incorrect | Off-topic OpenLambda/Apache stack. |
| 44 | stablelm2:1.6b-zephyr | 5 | incorrect | Off-topic OpenLlama math models. |
| 45 | stablelm2:1.6b-zephyr-q3_K_L | 5 | incorrect | Off-topic OLMA translation model guide. |
| 46 | stablelm2:chat | 5 | incorrect | Fabricated Ollamba and ML libraries. |
| 47 | stablelm2:latest | 5 | incorrect | Off-topic Omni/OpenROADM tools. |
| 48 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Fabricates Ollama programming languages. |
| 49 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | Fabricates Olama Basic/Pro/Advanced tiers. |
| 50 | yi-coder:1.5b | 5 | incorrect | Wrong/fabricated listing method via torch.hub. |
| 51 | yi-coder:1.5b-chat-q4_0 | 5 | incorrect | Off-topic fine-tuning tutorial. |
| 52 | yi-coder:1.5b-chat-q4_1 | 5 | incorrect | Fabricates unifiedqa/davinci-code-python model. |
| 53 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | Fabricates EleutherAI gpt-3 as best. |
| 54 | llama-guard3:1b-q4_0 | 0 | incorrect | Nonsense 'safe' output. |
| 55 | llama-guard3:1b-q4_K_M | 0 | incorrect | Nonsense 'unsafe S1' output. |
| 56 | llama-guard3:1b-q4_K_S | 0 | incorrect | Nonsense 'unsafe S1' output. |
| 57 | llama3.2:1b-instruct-q5_1 | 0 | incorrect | Refusal about illegal/harmful activity. |
| 58 | qwen2.5-coder:1.5b-base-q4_K_M | 0 | incorrect | Nonsense shell fragment. |
| 59 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Flat refusal with no answer. |
| 60 | qwen:1.8b-chat-v1.5-q3_K_S | 0 | incorrect | Fabricates generic 'Ollama Model 1/2'. |
| 61 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Nonsense about models available for purchase. |
| 62 | reader-lm:1.5b-q4_0 | 0 | incorrect | Just repeats the prompt. |
| 63 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Just repeats the prompt. |
| 64 | reader-lm:latest | 0 | incorrect | Just repeats the prompt. |
| 65 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Fabricates Hexapod/Raspberry Pi/Nano models. |
| 66 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Off-topic OpenLibM/OpenSCAD tools. |
| 67 | stablelm2:1.6b-chat-q4_0 | 0 | incorrect | OpenML fabricated example models. |
| 68 | stablelm2:zephyr | 0 | incorrect | Fabricates OLMA license-manager models. |
| 69 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Fabricates 'OllamaUltimate'. |

## Ungradable

- qwen2.5-coder:1.5b-base-q4_K_S - Timed out with no usable response.
- reader-lm:1.5b-q3_K_L - Timed out with no usable response.
