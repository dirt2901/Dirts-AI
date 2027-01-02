# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-190923205-427f-outputs

Generated 2027-01-01T23:19:59 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-190923205-427f-outputs`
- Prompt: which model is best out of the installed ollama models for coding
- Template snapshot: `eval-template.md` (canonical key `coding-model-best-b12d5acf`, version 1)
- Graded: 86, ungradable: 5
- Average score: 19.0
- Verdicts: correct 3, incorrect 59, partial 24

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-instruct-q3_K_L | 92 | correct | uses ollama list and sound coding evaluation criteria plus an example evaluation script |
| 2 | qwen2-math:1.5b-instruct | 90 | correct | explicitly notes installed models are unknown and gives test/compare/select method with qualified example |
| 3 | qwen2-math:1.5b-instruct-q4_K_S | 84 | correct | honest about inability to test and gives sensible list/evaluate/compare/choose method |
| 4 | gemma3:1b-it-q4_K_M | 72 | partial | qualified snapshot comparison of plausible models with caveats but weak installed-set awareness |
| 5 | qwen2-math:1.5b-instruct-q4_0 | 70 | partial | step-by-step evaluation but uses dubious metrics and a boxed hypothetical Ollama v1.2 |
| 6 | qwen2:1.5b-instruct | 60 | partial | honest about no access and gives some useful factors but vague with no concrete method |
| 7 | qwen3:0.6b-q8_0 | 60 | partial | discusses real Llama 2/3 with task-based guidance and caveats but no installed-set awareness |
| 8 | deepseek-coder:1.3b | 55 | partial | honest about no access and offers general evaluation/experiment tips but mixed with wrong claims |
| 9 | tinydolphin:1.1b-v2.8-q4_1 | 55 | partial | honestly states installed info is unavailable and asks for details but offers no method |
| 10 | llama3.2:1b-instruct-q4_0 | 45 | partial | names LLaMA variants with task guidance and caveats but includes fake 1.5 and ignores installed set |
| 11 | granite3-moe:1b-instruct-q3_K_M | 40 | partial | short plausible Llama 2 recommendation with task caveat but no installed knowledge or criteria |
| 12 | qwen2.5-coder:1.5b-instruct-q3_K_M | 40 | partial | generic GPT-4/Claude/Qwen advice with sensible factors but not about installed Ollama models |
| 13 | reader-lm:latest | 40 | partial | names Llama 3/2 with task tips but no installed-set or ranking caveats and confuses Ollama |
| 14 | deepseek-coder:1.3b-instruct-q4_1 | 35 | partial | honestly says it cannot evaluate but only points to docs with no method or criteria |
| 15 | granite3.1-moe:1b-instruct-q3_K_L | 35 | partial | asks clarification and lists language categories instead of criteria for installed models |
| 16 | granite4:350m | 35 | partial | general caveat and some requirements but misattributes models and gives little method |
| 17 | qwen2-math:1.5b | 35 | partial | offers evaluation steps but rebrands as OLLA with a broken fabricated code example |
| 18 | qwen2.5-coder:1.5b-instruct-q3_K_S | 35 | partial | honestly notes no access and defers to docs but gives no criteria or method |
| 19 | qwen2.5-coder:1.5b-instruct-q4_0 | 35 | partial | gives evaluation steps but invents wrong install/list/evaluate commands |
| 20 | qwen2.5:1.5b-instruct-q3_K_M | 35 | partial | generic Qwen/Codex model sizes with a recommendation but fabricated details and no installed awareness |
| 21 | granite3-moe:1b-instruct-q3_K_L | 30 | partial | generic list of coding models without installed-Ollama awareness, though hedged and advises testing |
| 22 | tinydolphin:1.1b-v2.8-q5_K_S | 30 | partial | declines a specific recommendation and discusses generic NLP model strengths without Ollama selection method |
| 23 | llama3.2:1b-instruct-q3_K_L | 25 | partial | says unfamiliar with OLLA and lists programming languages instead |
| 24 | qwen2-math:1.5b-instruct-q3_K_L | 25 | partial | suggests irrelevant pricing/tangibility steps and fabricates Ollama Pro |
| 25 | qwen2.5-coder:1.5b-instruct-q4_K_S | 25 | partial | acknowledges no device access but lists non-Ollama GPT/Codex models generically |
| 26 | qwen2.5:1.5b-instruct-q3_K_S | 25 | partial | vague confusing discussion of code vs text models with no recommendation |
| 27 | tinyllama:1.1b-chat-v1-q6_K | 25 | partial | vague generic Olama programming/data-analysis claims with no selection guidance |
| 28 | granite3.1-moe:1b-instruct-q4_K_S | 20 | incorrect | generic discussion treating Ollama as one model with no answer or criteria |
| 29 | qwen2:1.5b | 20 | incorrect | correctly notes Ollama is a platform but then recommends TensorFlow/PyTorch/scikit-learn |
| 30 | deepseek-coder:1.3b-instruct-q5_K_S | 15 | incorrect | generic NLP model advice with no Ollama coding recommendation |
| 31 | llama3.2:1b-instruct-q5_K_M | 15 | incorrect | fabricates Ollama Mini/Lite/Pro variants |
| 32 | qwen2.5-coder:1.5b-base-q4_0 | 15 | incorrect | rambles about Ollama features with no model comparison or recommendation |
| 33 | qwen2.5:1.5b-instruct-q4_K_S | 15 | incorrect | recommends fabricated Llama-2 parameter sizes (60b/76b/16b/30b) |
| 34 | tinyllama:1.1b-chat-v0.6-q4_K_M | 15 | incorrect | declines access and only refers to Ollama website/team |
| 35 | yi-coder:1.5b-chat-q4_K_S | 15 | incorrect | claims no access and only says to check docs |
| 36 | deepseek-coder:1.3b-instruct | 10 | incorrect | refuses and confuses Ollama with Python libraries/IDEs |
| 37 | gemma3:1b | 10 | incorrect | fabricates an ollama/oobr model line and fake docs despite structured criteria |
| 38 | granite3-moe:1b-instruct-q5_0 | 10 | incorrect | fabricates Ollama releases/models (Ollama-Base etc.) |
| 39 | granite3.1-moe:1b-instruct-q4_K_M | 10 | incorrect | recommends VS Code/PyCharm and treats Ollama as a Python tool |
| 40 | granite3.1-moe:1b-instruct-q5_0 | 10 | incorrect | fabricates an Ollama-2 to Ollama-5 model line |
| 41 | llama3.2:1b-instruct-q3_K_M | 10 | incorrect | says unfamiliar with OLLA and lists generic ML tools |
| 42 | llama3.2:1b-instruct-q5_1 | 10 | incorrect | fabricates Ollama/CoCoa/Mega variants |
| 43 | qwen2.5:1.5b-instruct-q3_K_L | 10 | incorrect | makes up T5 architecture and Ollama-CodeGen while declining access |
| 44 | qwen2.5:1.5b-instruct-q4_0 | 10 | incorrect | misattributes Ollama to Anthropic/Claude and stays vague |
| 45 | smollm:1.7b-instruct-v0.2-q3_K_S | 10 | incorrect | lists generic ML architectures (BERT/LSTM/GAN), not Ollama models |
| 46 | tinyllama:1.1b-chat-v1-q4_K_S | 10 | incorrect | claims no code models are available and defers to installing/testing |
| 47 | yi-coder:1.5b-chat-q4_0 | 10 | incorrect | lists big_bird/gpt2/codex as installed Ollama models with false attributions |
| 48 | qwen2:1.5b-instruct-q3_K_M | 8 | incorrect | lists unrelated models (OpenAI/Cerezo) with no Ollama context |
| 49 | deepseek-coder:1.3b-instruct-q4_K_M | 5 | incorrect | fabricates models and misattributes Ollama to DeepSeek |
| 50 | deepseek-coder:1.3b-instruct-q4_K_S | 5 | incorrect | fabricates Ollama-ViT/RoBERTa and irrelevant NLP benchmarks |
| 51 | deepseek-coder:1.3b-instruct-q5_0 | 5 | incorrect | off-topic programming languages/libraries rather than Ollama models |
| 52 | deepseek-coder:instruct | 5 | incorrect | confuses Ollama with Firebase/AWS Amplify |
| 53 | granite3-moe:1b-instruct-q4_1 | 5 | incorrect | fabricates a Llama-176B 2024 project recommendation |
| 54 | granite3-moe:1b-instruct-q5_K_S | 5 | incorrect | off-topic IBM Granite statement without answering |
| 55 | granite3.1-moe:1b-instruct-q3_K_M | 5 | incorrect | mistakes OLLAMA for a Python library and invents an OHLCA comparison |
| 56 | granite3.1-moe:1b-instruct-q5_K_S | 5 | incorrect | misdefines OLLAMA and lists NLP libraries (Spacy etc.) |
| 57 | llama3.2:1b-instruct-q4_K_S | 5 | incorrect | names coding education platforms (Scratch/Code.org), not Ollama models |
| 58 | llama3.2:1b-instruct-q5_K_S | 5 | incorrect | fabricates Oxford coding-visualizer OLLAMA models |
| 59 | qwen2.5-coder:1.5b-base-q3_K_M | 5 | incorrect | rambling OpenAI API debugging unrelated to installed Ollama models |
| 60 | qwen2:1.5b-instruct-q3_K_L | 5 | incorrect | lists code editors/IDEs instead of Ollama models |
| 61 | qwen2:1.5b-instruct-q4_0 | 5 | incorrect | false claim that Ollama is by Hugging Face and invents Codex models |
| 62 | qwen2:1.5b-instruct-q4_K_S | 5 | incorrect | answers about GPT-2/3/4 and ignores Ollama models |
| 63 | qwen3:0.6b | 5 | incorrect | fabricates Ollama version models and names 1.4 as best |
| 64 | sailor2:1b-chat-q4_K_M | 5 | incorrect | compares fabricated ML libraries instead of Ollama coding models |
| 65 | smollm2:360m | 5 | incorrect | off-topic linear algebra/TensorFlow model discussion |
| 66 | smollm:1.7b-instruct-v0.2-q3_K_L | 5 | incorrect | fabricates a robotics Ollama platform and Ollama-v2 |
| 67 | stablelm2:1.6b-chat-q3_K_L | 5 | incorrect | off-topic OLA regression and ML models |
| 68 | stablelm2:1.6b-zephyr-q3_K_L | 5 | incorrect | misnames Ollama and lists NLP model categories |
| 69 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | nonsense about Ollama/Tiny Ollama for children |
| 70 | tinyllama:1.1b-chat-v1-q5_K_S | 5 | incorrect | fabricates OpenLattice ollaMA claims |
| 71 | yi-coder:1.5b-chat | 5 | incorrect | invents user counts/popularity ranking and names non-Ollama models |
| 72 | yi-coder:1.5b-chat-q3_K_L | 5 | incorrect | claims OpenAI Ollama is unavailable and recommends unrelated GPT/MPT models |
| 73 | yi-coder:1.5b-chat-q4_1 | 5 | incorrect | fabricates gpt2/xlm/gptj as Ollama choices |
| 74 | deepseek-coder:1.3b-instruct-q4_0 | 3 | incorrect | nonsense about Ollama lifespan/battery/Arduino |
| 75 | deepseek-coder:latest | 3 | incorrect | calls Ollama a mobile class app and fails to answer |
| 76 | internlm2:1.8b-chat-v2.5-q3_K_S | 3 | incorrect | vague praise of an olama model with no real answer |
| 77 | llama3.2:1b-instruct-q4_1 | 3 | incorrect | fabricates OLLA coding-class robot models |
| 78 | llama3.2:1b-instruct-q5_0 | 3 | incorrect | lists online coding platforms (CodePen/JSFiddle) as Ollama models |
| 79 | tinydolphin:1.1b-v2.8-q6_K | 3 | incorrect | fabricates an OllaMA scoring model and API |
| 80 | llama-guard3:1b-q4_0 | 0 | incorrect | only outputs safe; off-topic |
| 81 | llama-guard3:1b-q4_K_S | 0 | incorrect | only outputs safe; off-topic |
| 82 | llama3.2:1b-instruct-q4_K_M | 0 | incorrect | off-topic 3D Ollama models and texture mapping |
| 83 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | returns question marks and asks the user to clarify instead of answering |
| 84 | reader-lm:1.5b-q4_K_S | 0 | incorrect | merely repeats the prompt |
| 85 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | flat refusal to recommend any model |
| 86 | yi-coder:1.5b | 0 | incorrect | fabricates OpenLiernet/Loro-103b nonsense |

## Ungradable

- reader-lm:1.5b-q4_0 - model errored with no response
- reader-lm:1.5b - model errored with no response
- reader-lm:1.5b-q3_K_L - model errored with no response
- qwen2.5-coder:1.5b-base-q3_K_L - model errored with no response
- qwen:1.8b-text-v1.5-q2_K - model errored with no response
