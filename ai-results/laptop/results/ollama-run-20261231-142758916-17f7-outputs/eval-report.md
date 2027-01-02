# Evaluation report - ai-results/laptop/results/ollama-run-20261231-142758916-17f7-outputs

Generated 2027-01-01T22:33:08 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261231-142758916-17f7-outputs`
- Prompt: list the best model for coding out of all the installed ollama models
- Template snapshot: `eval-template.md` (canonical key `coding-model-list-best-dc4e2844`, version 1)
- Graded: 69, ungradable: 2
- Average score: 9.1
- Verdicts: incorrect 58, partial 11

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2-math:1.5b-instruct-q4_K_M | 45 | partial | Gives sensible evaluation criteria and notes dependence but only hypothetical Model A/B/C names |
| 2 | qwen2.5-coder:1.5b-base-q4_0 | 45 | partial | Practical "ollama list" workflow and task caveats but includes wrong model names (gpt-3.5-turbo) and no real pick |
| 3 | qwen2.5-coder:1.5b-base-q4_K_S | 42 | partial | Sensibly says to run "ollama list" and choose from it but names no coding models or criteria |
| 4 | qwen2-math:1.5b-instruct-q3_K_L | 40 | partial | Generic evaluation steps with wrong pip/conda premise and no concrete models |
| 5 | qwen2-math:1.5b-instruct-q4_0 | 35 | partial | Generic pip-list/evaluate/choose steps with wrong package-manager premise and no model names |
| 6 | qwen2.5-coder:1.5b-base-q4_K_M | 35 | partial | Acknowledges language dependence and mentions codellama but fabricates js-llama/ts-llama |
| 7 | qwen2-math:1.5b | 30 | partial | Outlines list-filter-evaluate steps but relies on fabricated "ollyman" pip packages and gives no answer |
| 8 | qwen2.5-coder:1.5b-instruct-q4_K_S | 30 | partial | Admits no access to installed set but gives generic list with wrong attributions and fake install steps |
| 9 | qwen2.5:1.5b-instruct-q4_K_S | 30 | partial | Reasonable caveat to evaluate models per use case and language but lists nothing and recommends no models |
| 10 | qwen2.5-coder:1.5b-instruct-q3_K_L | 25 | partial | Task-organized list and dependence caveat but wrongly assigns DALL-E/Whisper/GPT-4 to Ollama |
| 11 | qwen2:1.5b-instruct-q3_K_L | 25 | partial | Notes that no single best exists and to evaluate needs but gives no models or concrete criteria |
| 12 | llama3.2:1b-instruct-q5_K_M | 20 | incorrect | Acknowledges not knowing installed set but lists largely non-coding models with wrong attributions |
| 13 | qwen2:1.5b | 20 | incorrect | Claims Ollama is an Alibaba Cloud LLM and should itself be chosen for coding |
| 14 | granite3-moe:1b-instruct-q5_K_S | 15 | incorrect | Invents OLLAMA expansion and mentions GPT-4 while deflecting to user requirements |
| 15 | qwen2:1.5b-instruct | 15 | incorrect | Lists GPT-3/GPT-2 and fabricated ComPEG with generic task caveat |
| 16 | yi-coder:1.5b | 15 | incorrect | Fabricates gpt3 usage stats as selection basis though mentions testing |
| 17 | yi-coder:1.5b-chat-q4_0 | 15 | incorrect | Mentions task dependence but names GPT-3/Roberta/GPT-2/BERT rather than Ollama models |
| 18 | yi-coder:1.5b-chat-q4_K_S | 15 | incorrect | Lists GPT-2/GPT-3/XLM-R and fabricated "Davinci-002 from Stable Diffusion" |
| 19 | deepseek-coder:1.3b-instruct-q5_K_S | 10 | incorrect | Lists generic ML architectures (RNN/CNN/LSTM/GANs) irrelevant to Ollama coding models |
| 20 | granite3.1-moe:1b-instruct-q5_0 | 10 | incorrect | False claims about Ollama and lists NLP-only models like BERT/T5/ALBERT |
| 21 | granite3.1-moe:1b-instruct-q5_K_S | 10 | incorrect | False claims (Ollama by OpenAI) and hallucinated model attributions |
| 22 | internlm2:1.8b-chat-v2.5-q3_K_M | 10 | incorrect | Names TensorFlow/Keras/PyTorch as "olama models" for coding |
| 23 | qwen2.5-coder:1.5b-instruct-q4_0 | 10 | incorrect | Names libraries/frameworks and non-Ollama models (Codex/Claude) as choices |
| 24 | qwen2.5:1.5b-instruct-q4_0 | 10 | incorrect | Lists Claude/Dolly variants as installed Ollama coding models with generic caveat |
| 25 | qwen:1.8b-chat-q3_K_S | 10 | incorrect | Vacuous praise of "the Ollama Model" with no actual model names or criteria |
| 26 | tinyllama:1.1b-chat-v0.6-q6_K | 10 | incorrect | Declines to answer and vaguely points to ollama software |
| 27 | yi-coder:1.5b-chat-q4_1 | 8 | incorrect | Confuses Ollama with ML frameworks (TensorFlow/PyTorch/Keras) and names no Ollama models |
| 28 | deepseek-coder:1.3b-instruct-q5_0 | 5 | incorrect | Says it cannot list installed models and gives off-topic Hugging Face advice |
| 29 | granite3-moe:1b-instruct-q5_0 | 5 | incorrect | Fabricates "IBM Watson OpenLLaive" as best and lists BERT/T5/RoBERTa |
| 30 | granite3-moe:1b-instruct-q5_K_M | 5 | incorrect | Falsely claims Ollama is a Python library with no models and suggests BERT/GPT-2/T5 |
| 31 | llama3.2:1b-instruct-q5_1 | 5 | incorrect | Says it lacks OLLAMA info then lists mostly unrelated NLP models |
| 32 | stablelm2:1.6b | 5 | incorrect | Misreads Ollama as OpenML and gives generic ML workflow |
| 33 | stablelm2:1.6b-chat-q3_K_L | 5 | incorrect | Claims Ollama is an ML library and lists linear regression/random forest models |
| 34 | stablelm2:1.6b-zephyr | 5 | incorrect | Hallucinates OLLA family then lists decision trees/random forest/KNN |
| 35 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Recommends a nonexistent model called "Ollama" plus NLP models |
| 36 | yi-coder:1.5b-chat | 5 | incorrect | Asserts gpt3 is the installed Ollama coding model |
| 37 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | Fabricates Ollama-AI/Ollama-LLM/Ollama-ViT/Ollama-Rasa list |
| 38 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Off-topic guide to pip installing torch/transformers with a nonexistent OllamaModel class |
| 39 | granite3.1-moe:1b-instruct-q5_K_M | 0 | incorrect | Fabricates Ollama-Python/Java/R/Julia/OCaml models and false University of Chicago origin |
| 40 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Fabricates "Ollama Model 2" as the best installed model |
| 41 | llama-guard3:1b-q4_0 | 0 | incorrect | Outputs only "safe" with no answer |
| 42 | llama-guard3:1b-q4_K_M | 0 | incorrect | Guardrail refusal output ("unsafe S1") |
| 43 | llama-guard3:1b-q4_K_S | 0 | incorrect | Guardrail refusal output ("unsafe S1") |
| 44 | llama3.2:1b-instruct-q5_0 | 0 | incorrect | Fabricated OLLA-2 through OLLA-6 ranking despite caveats |
| 45 | llama3.2:1b-instruct-q5_K_S | 0 | incorrect | Refuses to provide a list |
| 46 | qwen2-math:1.5b-instruct | 0 | incorrect | Nonsense hypothetical Model 1-5 answered with boxed "Model 5" |
| 47 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Nonsense "Ollama 204" with fabricated metrics |
| 48 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Fabricates GPT-3.5-Code with 17M token count |
| 49 | qwen2.5:1.5b-instruct-q3_K_L | 0 | incorrect | Denies Ollama exists and asks for clarification |
| 50 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Refuses on terms-of-service grounds without answering |
| 51 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricates Codex 1 through Codex 4.0 ranking |
| 52 | qwen:1.8b-chat-v1.5-q3_K_S | 0 | incorrect | Fabricates Ollama Core/Web/CLI models |
| 53 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Non-answer: "I was able to find out all the Ollama models." |
| 54 | reader-lm:1.5b | 0 | incorrect | Fabricates ollama/spark-coder as the best model |
| 55 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Echoes the prompt verbatim |
| 56 | reader-lm:1.5b-q4_0 | 0 | incorrect | Only an empty heading with no content |
| 57 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Echoes the prompt verbatim |
| 58 | reader-lm:latest | 0 | incorrect | Fabricates gpt-4-1106-preview as an open-source installed Ollama model |
| 59 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Refuses and refers user to a human expert |
| 60 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Lists developer certifications instead of models |
| 61 | stablelm2:1.6b-chat | 0 | incorrect | Misreads Ollama as OpenML and ranks sklearn-style regressors |
| 62 | stablelm2:1.6b-chat-q4_0 | 0 | incorrect | Off-topic comparison of OpenShift/IBM Cloud Pak with fabricated URLs |
| 63 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Off-topic OLMA linked-data/RDF/SPARQL discussion |
| 64 | stablelm2:1.6b-zephyr-q4_0 | 0 | incorrect | Hallucinates an unrelated OLLA Scala functional-programming library |
| 65 | stablelm2:chat | 0 | incorrect | Fabricates Oracle LOOM business-application models |
| 66 | stablelm2:latest | 0 | incorrect | Lists OpenShift/Kubernetes/Docker/Jenkins as models |
| 67 | stablelm2:zephyr | 0 | incorrect | Hallucinates OLLA blockchain library and consensus models |
| 68 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Fabricates OllaMA through OllaMA-9 as models |
| 69 | yi-coder:1.5b-chat-q4_K_M | 0 | incorrect | Fabricates code-davinci-002 as an installed Ollama model |

## Ungradable

- qwen2.5-coder:1.5b-base - Model error with no output (repetition-loop guardrail)
- qwen:1.8b-text-v1.5-q3_K_S - Model error with no output (repetition-loop guardrail)
