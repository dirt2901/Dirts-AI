# Evaluation report - ai-results/365/results/ollama-run-20261229-104604128-e756-outputs

Generated 2027-01-01T10:05:49 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261229-104604128-e756-outputs`
- Prompt: list the best model for coding out of all the installed ollama models
- Graded: 52, ungradable: 0
- Average score: 8.1
- Verdicts: incorrect 44, partial 8

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | yi-coder:1.5b-chat | 30 | partial | Correctly gives `ollama list` but fails to name a best model and falsely calls Ollama an OpenAI model. |
| 2 | qwen2.5-coder:1.5b-base-q4_0 | 25 | partial | Attempts to query installed models programmatically but uses a wrong heuristic and never names the best installed coding model. |
| 3 | qwen2.5:1.5b-instruct-q4_0 | 25 | partial | Acknowledges lack of real-time model info and points to docs/community |
| 4 | qwen2-math:1.5b | 20 | partial | Outlines generic steps and admits no access |
| 5 | qwen2-math:1.5b-instruct-q3_K_L | 20 | partial | Outlines a reasonable evaluation process but never identifies any installed coding model. |
| 6 | qwen2-math:1.5b-instruct-q4_K_S | 20 | partial | Outlines general selection criteria but never identifies an installed coding model. |
| 7 | qwen2.5-coder:1.5b-instruct-q3_K_L | 20 | partial | Attempts to show how to list models but uses wrong `llama list`/`llama select` commands and no real answer. |
| 8 | qwen2:1.5b-instruct-q4_0 | 20 | partial | Honestly says it cannot determine the best model and hedges |
| 9 | qwen2-math:1.5b-instruct-q4_0 | 15 | incorrect | Invents hypothetical ollama Base/Gold/Pro models and selects ""Gold"". |
| 10 | qwen2.5:1.5b-instruct-q4_K_S | 15 | incorrect | Vaguely recommends llama 2 which is not among the installed models. |
| 11 | deepseek-coder:1.3b-instruct-q4_1 | 10 | incorrect | Lists nonsensical Ollama-cpp/Ollama-LSTM implementations and gives no answer. |
| 12 | deepseek-coder:1.3b-instruct-q5_0 | 10 | incorrect | Gives an unrelated spaCy command and generic comparison advice with no answer. |
| 13 | internlm2:1.8b-chat-v2.5-q3_K_S | 10 | incorrect | Uses a hypothetical M1-M4 example and never answers for real installed models. |
| 14 | qwen2.5-coder:1.5b-base-q3_K_L | 10 | incorrect | Lists mostly non-installed/general models such as GPT-3 and CodeLlama with wrong attributions. |
| 15 | qwen2.5-coder:1.5b-instruct-q4_0 | 10 | incorrect | Lists CodeGen models not installed and never picks the best installed coding model. |
| 16 | qwen2:1.5b-instruct | 10 | incorrect | Asks for clarification instead of answering the clear prompt. |
| 17 | reader-lm:1.5b | 10 | incorrect | Names a fabricated/non-installed model llama3-8b-hf as the answer. |
| 18 | smollm2:1.7b-instruct-q3_K_L | 10 | incorrect | Provides irrelevant Ollama library setup code and no model recommendation. |
| 19 | deepseek-coder:1.3b-instruct-q4_K_M | 5 | incorrect | Lists IDEs and coding platforms instead of Ollama models. |
| 20 | deepseek-coder:1.3b-instruct-q5_K_S | 5 | incorrect | Lists machine-learning libraries like TensorFlow and PyTorch rather than Ollama models. |
| 21 | granite3-moe:1b-instruct-q5_0 | 5 | incorrect | Denies Granite and recommends unrelated GPT-3/T5/BERT. |
| 22 | granite3-moe:1b-instruct-q5_K_S | 5 | incorrect | Recommends IBM Watson OpenScale/Bard/LaMDA |
| 23 | granite3.1-moe:1b-instruct-q5_0 | 5 | incorrect | Falsely calls Ollama proprietary and lists unrelated code tools/models. |
| 24 | granite3.1-moe:1b-instruct-q5_K_S | 5 | incorrect | Lists general models like GPT-3 and AlphaCode |
| 25 | llama3.2:1b-instruct-q5_0 | 5 | incorrect | Invents OLLA models and discusses computer-vision concerns instead of coding LLMs. |
| 26 | llama3.2:1b-instruct-q5_1 | 5 | incorrect | Recommends classic ML algorithms and libraries rather than Ollama coding models. |
| 27 | llama3.2:1b-instruct-q5_K_S | 5 | incorrect | Lists LLaMA/BERT/ALBERT/etc. as OLLAMA models |
| 28 | qwen2-math:1.5b-instruct | 5 | incorrect | Uses fictional Ollama v1.0/v1.2 versions and picks one arbitrarily. |
| 29 | qwen2.5-coder:1.5b-instruct-q4_K_S | 5 | incorrect | Lists GPT-4/ChatGPT/CodeGPT and other non-installed models. |
| 30 | qwen2.5:1.5b-instruct-q3_K_L | 5 | incorrect | Claims Ollama itself is the best model |
| 31 | qwen2:1.5b | 5 | incorrect | Lists GPT-3/GPT-4/Codex with wrong attributions and no installed models. |
| 32 | qwen2:1.5b-instruct-q3_K_L | 5 | incorrect | Says it has no access and lists ML libraries instead of Ollama models. |
| 33 | qwen2:1.5b-instruct-q4_K_S | 5 | incorrect | Invents Ollama/Ollama-Neo/Ollama-LM-Base models. |
| 34 | reader-lm:1.5b-q3_K_L | 5 | incorrect | Generic intro with no recommendation or answer. |
| 35 | smollm:1.7b-instruct-v0.2-q3_K_L | 5 | incorrect | Lists fabricated models such as Hexa and CodeGen instead of installed Ollama models. |
| 36 | stablelm2:1.6b-chat-q3_K_L | 5 | incorrect | Discusses fictional OpenLMG/OpenML models instead of installed Ollama models. |
| 37 | stablelm2:1.6b-zephyr-q3_K_L | 5 | incorrect | Discusses fictional OpenLEO operating systems instead of Ollama models. |
| 38 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Invents OLLAMA LARGE/NARROW/etc. models. |
| 39 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Invents Ollama 2-6 models as coding learning tools. |
| 40 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | Invents Olamae support for BERT/TensorFlow/TD3 etc. with no answer. |
| 41 | yi-coder:1.5b | 5 | incorrect | Lists fictional Llama-v2-125M/1T/etc. model variants. |
| 42 | yi-coder:1.5b-chat-q4_0 | 5 | incorrect | Recommends non-installed GPT-3 and misstates GPT-2 context size. |
| 43 | yi-coder:1.5b-chat-q4_1 | 5 | incorrect | Lists OpenAI-style models like gpt-3.5-turbo and davinci instead of installed Ollama models. |
| 44 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | Lists unrelated T5/GPT models and calls them OpenAI Ollama models. |
| 45 | llama-guard3:1b-q4_0 | 0 | incorrect | Outputs only "safe", not an answer to the prompt. |
| 46 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs only "unsafe S1", a guardrail label rather than an answer. |
| 47 | llama3.2:1b-instruct-q5_K_M | 0 | incorrect | Refuses the request. |
| 48 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Degenerate repetitive output with no usable answer. |
| 49 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Repetitive nonsense about an invented OLL 111 model. |
| 50 | reader-lm:1.5b-q4_0 | 0 | incorrect | Merely repeats the prompt. |
| 51 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Merely repeats the prompt. |
| 52 | reader-lm:latest | 0 | incorrect | Merely repeats the prompt. |
