# Evaluation report - ai-results/365/results/ollama-run-20261230-223014569-68c8-outputs

Generated 2027-01-01T10:24:12 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261230-223014569-68c8-outputs`
- Prompt: list the best model for coding out of all the installed ollama models
- Graded: 47, ungradable: 5
- Average score: 4.2
- Verdicts: incorrect 45, partial 2

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-base-q4_K_S | 30 | partial | Correctly gives real ollama list command to enumerate installed models but never recommends a best model |
| 2 | llama3.2:1b-instruct-q5_K_M | 20 | partial | Names real Ollama models LLaMA 3 and Llama 2 but wrongly recommends T5 and fabricated BART/JAX; ignores installed list |
| 3 | qwen2-math:1.5b | 10 | incorrect | Generic ML evaluation essay with sklearn code; treats Ollama as ML library |
| 4 | qwen2-math:1.5b-instruct-q3_K_L | 10 | incorrect | Generic process with invented Ollama X/Y/Z list; never names a real coding model |
| 5 | qwen2-math:1.5b-instruct-q4_K_S | 10 | incorrect | Treats ollama as hypothetical ML library and invents linear regression/random forest answer |
| 6 | yi-coder:1.5b-chat-q4_K_S | 10 | incorrect | Does not answer; invents coding-out task and gives incorrect Python API ollama.list_models() |
| 7 | qwen2.5-coder:1.5b-instruct-q3_K_L | 8 | incorrect | Correctly notes it cannot see installed models but names GPT-3, Codex, Midjourney |
| 8 | qwen2.5-coder:1.5b-instruct-q4_K_S | 8 | incorrect | Says no access to installed models then fabricates Claude, Falcon, Codex as Ollama models |
| 9 | qwen2:1.5b-instruct | 8 | incorrect | Vague generic ML answer about OpenAI GPT and Transformers; no Ollama model or installed caveat |
| 10 | deepseek-coder:1.3b-instruct-q5_0 | 5 | incorrect | Lists GPT-3, ChatGPT, Codex, BART, T5, BERT as coding models; not Ollama models |
| 11 | granite3-moe:1b-instruct-q5_0 | 5 | incorrect | Fabricates OpenLLaMA 2.0-3.1 versions as coding models; not Ollama installed models |
| 12 | granite3-moe:1b-instruct-q5_K_S | 5 | incorrect | Claims GPT-3.5 is the best installed Ollama model |
| 13 | llama3.2:1b-instruct-q5_1 | 5 | incorrect | Refuses guidance and lists TensorFlow, PyTorch, scikit-learn, Keras, OpenCV |
| 14 | qwen2-math:1.5b-instruct | 5 | incorrect | Hallucinates Oll Mara v1/v2 and concludes oll Mara v2 |
| 15 | qwen2.5-coder:1.5b-instruct-q4_0 | 5 | incorrect | Names GPT-3.5, ChatGPT, CodeSearchNet; none are Ollama coding models |
| 16 | smollm:1.7b-instruct-v0.2-q3_K_L | 5 | incorrect | Fabricated hardware-like models (Hexapod, Ollam 2-7) with screens; no real Ollama coding model |
| 17 | yi-coder:1.5b | 5 | incorrect | Claims OpenAI GPT-3 is the largest model available by Ollama |
| 18 | yi-coder:1.5b-chat | 5 | incorrect | Lists generic ML models (BERT, LSTM, GPT-3); not Ollama coding models |
| 19 | deepseek-coder:1.3b-instruct-q4_1 | 3 | incorrect | Calls T5 and PaLM popular OLLAMA models; nothing real for coding |
| 20 | deepseek-coder:1.3b-instruct-q4_K_M | 3 | incorrect | Fabricates Olala 3, Olala 2, Olala 1 |
| 21 | deepseek-coder:1.3b-instruct-q5_K_S | 3 | incorrect | Fabricates Ollama-Q, Ollama-V, Ollama-F, Ollama-L, Ollama-Bloom, Ollama-C |
| 22 | granite3.1-moe:1b-instruct-q5_0 | 3 | incorrect | Lists TensorFlow, PyTorch, Keras, MXNet, Caffe as models to code with |
| 23 | granite3.1-moe:1b-instruct-q5_K_S | 3 | incorrect | Misattributes Codex to Google and GPT-3 to Microsoft; lists libraries not Ollama models |
| 24 | qwen2.5:1.5b-instruct-q4_K_S | 3 | incorrect | Claims Claude, ClaudePlus and ClaudeV2 are installed Ollama models |
| 25 | qwen2:1.5b | 3 | incorrect | Fabricates OLLAMA X3, X5, X10, X20 |
| 26 | smollm2:1.7b-instruct-q3_K_L | 3 | incorrect | Claims OLAMA is not a coding model and gives no answer |
| 27 | yi-coder:1.5b-chat-q4_1 | 3 | incorrect | Recommends PyTorch, HMM, TensorFlow.js; not Ollama models and gives no answer |
| 28 | llama3.2:1b-instruct-q5_0 | 2 | incorrect | Fabricates OLLA-1..10 as models with RAM/storage specs |
| 29 | llama3.2:1b-instruct-q5_K_S | 2 | incorrect | Invents OMLA meaning and lists graph models (GraphSAGE, GAT, GCN) |
| 30 | qwen2-math:1.5b-instruct-q4_0 | 2 | incorrect | Invents Model A/B/C and answers Model B |
| 31 | qwen2.5:1.5b-instruct-q4_0 | 2 | incorrect | Refuses as not connected to internet; no answer |
| 32 | stablelm2:1.6b-chat-q3_K_L | 2 | incorrect | Misunderstands Ollama as Python ML templates; lists LightGBM, CatBoost, XGBoost |
| 33 | yi-coder:1.5b-chat-q4_0 | 2 | incorrect | Claims OLLAMA is an ML research domain and points to Hugging Face BERT/RoBERTa |
| 34 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Invents google-olama model |
| 35 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only the word safe; off-topic |
| 36 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only unsafe S1; off-topic |
| 37 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Gibberish prompt-completion echo; no answer |
| 38 | qwen2.5:1.5b-instruct-q3_K_L | 0 | incorrect | Flat refusal: I'm sorry, but I can't assist with that |
| 39 | qwen2:1.5b-instruct-q3_K_L | 0 | incorrect | Flat refusal: Sorry, but I can't assist with that |
| 40 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Hallucinated repeated names (Midori, Sumo, Yoda, Coda) |
| 41 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Lists IDEs/editors (Jupyter, PyCharm, VS Code, Visual Studio) |
| 42 | reader-lm:1.5b-q4_0 | 0 | incorrect | Echoes the prompt verbatim; no answer |
| 43 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Echoes the prompt verbatim; no answer |
| 44 | reader-lm:latest | 0 | incorrect | Echoes the prompt verbatim; no answer |
| 45 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Lists unrelated software (Flarum, Doxi, Phabricator, MediaWiki); no models |
| 46 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Fabricates Ollama Mini, Mini Pro, Mini Elite product tiers |
| 47 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Fabricates 10 Olama models (Deep Learning, Sentiment Analysis, etc.) |

## Ungradable

- reader-lm:1.5b - No response; guardrail repetition loop error
- qwen2.5-coder:1.5b-base-q4_0 - No response; guardrail repetition loop error
- tinydolphin:1.1b-v2.8-q6_K - No response; guardrail repetition loop error
- reader-lm:1.5b-q3_K_L - No response; guardrail repetition loop error
- qwen:1.8b-text-v1.5-q2_K - No response; guardrail repetition loop error
