# Evaluation report - ai-results/365/results/ollama-run-20261230-220339745-8abf-outputs

Generated 2027-01-01T10:22:54 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261230-220339745-8abf-outputs`
- Prompt: which model is best out of the installed ollama models for coding
- Graded: 88, ungradable: 3
- Average score: 14.3
- Verdicts: incorrect 66, partial 22

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-base-q3_K_L | 55 | partial | Mentions Llama-2 13b/70b as Ollama code models and task-dependent choice; starts off-topic with a stray question and contains errors about multi-model use |
| 2 | qwen2:1.5b-instruct-q4_0 | 50 | partial | Honestly notes it cannot determine best without knowing installed models and suggests trying a few; no real model names |
| 3 | granite3-moe:1b-instruct-q5_K_S | 45 | partial | Correctly says best is a coding fine-tuned model and depends on needs; vague and no actual model names |
| 4 | reader-lm:latest | 45 | partial | Names a real Ollama model (llama-3-8b-chat) but it is not coding-specialised and no note about not seeing installed models or alternatives |
| 5 | qwen2:1.5b-instruct | 40 | partial | Honestly says it depends on factors and suggests trying them but claims any model is a good choice; vague |
| 6 | qwen3:0.6b-q8_0 | 35 | partial | Mentions plausible Llama 3 and Qwen but wrongly lists GPT-4 as an Ollama model and gives no clear pick; mostly generic advice |
| 7 | qwen2.5-coder:1.5b-base-q4_K_S | 30 | partial | Frames plausible generic model families (code-gen/completion) and advises testing; no real models named |
| 8 | qwen2.5:1.5b-instruct-q3_K_L | 30 | partial | Admits no real-time info but gives no model recommendation or concrete next step |
| 9 | qwen3:0.6b | 30 | partial | Picks Llama-2 family (plausible Ollama model) but invents Llama-2.5/2.7 versions and 2025/2027 dates |
| 10 | deepseek-coder:1.3b-instruct-q5_0 | 25 | partial | Says any model can work for coding and lists generic selection factors; no real model names or caveat about installed models |
| 11 | qwen2.5-coder:1.5b-instruct-q3_K_L | 25 | partial | Says it cannot see installed models and depends on task; generic with no real model names |
| 12 | qwen2.5:1.5b-instruct-q4_K_S | 25 | partial | Advises using latest/most up-to-date model from Model List; vague with no real names |
| 13 | tinydolphin:1.1b-v2.8-q6_K | 25 | partial | Asks for more scenario details and offers no recommendation; weak but not wrong |
| 14 | tinyllama:1.1b-chat-v1-q5_K_S | 25 | partial | Says it lacks access and tells user to check official Ollama docs but gives no model names or concrete guidance |
| 15 | tinyllama:1.1b-chat-v1-q6_K | 25 | partial | Generic tips on choosing a model (features/experience/reviews) with no actual recommendations and Olama misspelling |
| 16 | gemma3:1b | 20 | incorrect | Claims Ollama 1.0 is fine-tuned GPT-3.5-turbo; detailed but fabricated premise |
| 17 | gemma3:1b-it-q4_K_M | 20 | incorrect | Invents ollama-7b-turbo as top pick; detailed but fabricated model names |
| 18 | granite3.1-moe:1b-instruct-q5_0 | 20 | partial | Names LLaMA sizes (some real in Ollama) but calls them the OLLAMA model set and invents sizes; no clear pick |
| 19 | internlm2:1.8b-chat-v2.5-q3_K_S | 20 | partial | States it depends on developer needs but gives no model names or concrete guidance |
| 20 | qwen2-math:1.5b | 20 | partial | Gives only generic evaluation criteria (performance/accuracy/ratings) with no model names or answer |
| 21 | qwen2-math:1.5b-instruct-q4_0 | 20 | partial | Gives only a generic evaluation methodology (check packages/evaluate/speed) with no model names or answer |
| 22 | qwen2-math:1.5b-instruct-q4_K_S | 20 | partial | Gives only a generic evaluation checklist with no model names or answer |
| 23 | granite3-moe:1b-instruct-q3_K_M | 15 | incorrect | Fabricates per-language Ollama models (Ollama/Python/Java/JavaScript) that do not exist |
| 24 | llama3.2:1b-instruct-q3_K_L | 15 | incorrect | Calls Codex/CodeGist OLLAMA models and picks CodeGist; fabricated |
| 25 | llama3.2:1b-instruct-q4_K_M | 15 | incorrect | Invents Ollama Mini/Pro/Studio/Enterprise tiers as coding models |
| 26 | llama3.2:1b-instruct-q5_0 | 15 | incorrect | Invents Ollama Mini/Pro/Large tiers and recommends them as coding models |
| 27 | llama3.2:1b-instruct-q5_K_M | 15 | incorrect | Invents Ollama Model 1/2/3 tiers |
| 28 | qwen2-math:1.5b-instruct | 15 | partial | Only proposes a generic evaluation plan and never names any Ollama model or answers the question; treats Ollama models as ML training models |
| 29 | qwen2-math:1.5b-instruct-q3_K_L | 15 | partial | Invents fictional Ollama X/Y/Z benchmark data; on-topic shape but fabricated evaluation |
| 30 | qwen2.5:1.5b-instruct-q3_K_M | 15 | incorrect | Claims Ollama was created by Anthropic and is itself the best installed model; factually wrong |
| 31 | qwen2.5:1.5b-instruct-q4_0 | 15 | incorrect | Invents Ollama CodeGen/CodeChat/CodeQ&A/CodeSquad models |
| 32 | tinydolphin:1.1b-v2.8-q4_1 | 15 | incorrect | Asserts Ollama2 is best with no basis; fabricated/vague model name |
| 33 | tinyllama:1.1b-chat-v0.6-q6_K | 15 | incorrect | Invents Ollama Chatbot/Image Bot/Text Bot models that are not real Ollama models |
| 34 | tinyllama:1.1b-chat-v1-q4_K_S | 15 | incorrect | Fabricates Olama Basic/Advanced/Extreme tiers for NLP tasks |
| 35 | yi-coder:1.5b | 15 | incorrect | Names a fabricated model (fnl3/kobold2-large) as best installed OLLAMA coding model |
| 36 | yi-coder:1.5b-chat-q4_K_S | 15 | incorrect | Invents an Ollama-tiny model as best for code generation |
| 37 | deepseek-coder:1.3b-instruct | 10 | incorrect | Invents sequential/seq2seq Ollama models; no real Ollama coding models |
| 38 | deepseek-coder:1.3b-instruct-q4_1 | 10 | incorrect | Redirects to Hugging Face T5 and asks for framework details; no Ollama guidance |
| 39 | deepseek-coder:1.3b-instruct-q4_K_M | 10 | incorrect | Invents ollama as a Hugging Face Transformers model with tuner-001..005 variants |
| 40 | deepseek-coder:1.3b-instruct-q4_K_S | 10 | incorrect | Answers with Text2SQL/BART/T5/XLNet which are not Ollama coding models and gives no recommendation |
| 41 | deepseek-coder:1.3b-instruct-q5_K_S | 10 | incorrect | Lists TensorFlow Lite/PyTorch/ONNX/Core ML/Keras; frameworks not Ollama models |
| 42 | deepseek-coder:instruct | 10 | incorrect | Refuses saying it cannot manage installed software; no answer |
| 43 | deepseek-coder:latest | 10 | incorrect | Treats Ollama as a pip-installable Python library and gives irrelevant programming-language advice |
| 44 | granite3-moe:1b-instruct-q3_K_L | 10 | incorrect | Lists Rasa/Bot Framework/Wit.ai/Dialogflow/GPT-3; unrelated to Ollama models |
| 45 | granite3-moe:1b-instruct-q4_1 | 10 | incorrect | Names DeepCode as best coding assistant; not an Ollama model and no real guidance |
| 46 | granite3-moe:1b-instruct-q5_0 | 10 | incorrect | Invents Ollama 1.0/2.0/3.0 as IBM models; no real Ollama coding model or caveat about installed models |
| 47 | granite3.1-moe:1b-instruct-q3_K_L | 10 | incorrect | Describes Ollama as a language server and mentions Codeforces/CodeRider; wrong and off-topic |
| 48 | granite3.1-moe:1b-instruct-q3_K_M | 10 | incorrect | Claims OLLAMA is an OpenAI model; factually wrong and no real recommendation |
| 49 | granite3.1-moe:1b-instruct-q4_K_S | 10 | incorrect | Claims Ollama from Oxford University is a text model; wrong and no real models |
| 50 | granite3.1-moe:1b-instruct-q5_K_S | 10 | incorrect | Confuses Ollama with an Oxford OLLA sentiment-analysis model and gives irrelevant advice |
| 51 | granite4:350m | 10 | incorrect | Invents mllama-1.5-bull model names with no basis |
| 52 | llama3.2:1b-instruct-q4_0 | 10 | incorrect | Refuses claiming Ollama model info is not publicly available |
| 53 | llama3.2:1b-instruct-q4_1 | 10 | incorrect | Invents Ollama 1.0/0.5/0.8 versions and claims Ollama is a Meta chatbot |
| 54 | llama3.2:1b-instruct-q5_K_S | 10 | incorrect | Lists LLaMA/RoBERTa/DistilBERT as OLLAMA models; not coding-specific Ollama models |
| 55 | qwen2.5-coder:1.5b-instruct-q3_K_M | 10 | incorrect | Refuses and redirects to Alibaba Cloud Model Hub; no useful answer about Ollama models |
| 56 | qwen2.5-coder:1.5b-instruct-q3_K_S | 10 | incorrect | Lists GPT-4/Whisper/Anthropic GPT-4; not Ollama models and misdescribes Ollama |
| 57 | qwen2.5-coder:1.5b-instruct-q4_0 | 10 | incorrect | Lists GPT-3/GPT-4/Llama/Stable Diffusion with wrong creators; not installed Ollama models |
| 58 | qwen2.5-coder:1.5b-instruct-q4_K_S | 10 | incorrect | Lists Hugging Face llama/Anthropic codex/Meta falcon/Alibaba ollama; fabricated attributions |
| 59 | qwen2:1.5b-instruct-q3_K_L | 10 | incorrect | Refuses to recommend any model and points to vendor websites |
| 60 | qwen2:1.5b-instruct-q3_K_M | 10 | incorrect | Lists TensorFlow/PyTorch/Keras/Scikit-learn/OpenCV; frameworks not Ollama models |
| 61 | qwen2:1.5b-instruct-q4_K_S | 10 | incorrect | Lists BERT/T5/ALBERT/M2/GPT-3/Codex; not installed Ollama models |
| 62 | smollm2:360m | 10 | incorrect | Claims TensorFlow Lite is the best Ollama model for coding; wrong category entirely |
| 63 | smollm:1.7b-instruct-v0.2-q3_K_S | 10 | incorrect | Lists BERT and general ML models; nothing to do with installed Ollama models |
| 64 | tinyllama:1.1b-chat-v0.6-q4_K_M | 10 | incorrect | Compares Ollama to TensorFlow as if both were models; no relevant recommendation |
| 65 | yi-coder:1.5b-chat | 10 | incorrect | Invents OpenLlama variant and fake pip/API usage; no real Ollama coding model |
| 66 | yi-coder:1.5b-chat-q3_K_L | 10 | incorrect | Invents OMLAWA models and fake Python/R/Java import code for them |
| 67 | deepseek-coder:1.3b | 5 | incorrect | Lists OpenLlama/RasaNLU/Jasper/DialogFlow; fabricated and off-topic |
| 68 | deepseek-coder:1.3b-instruct-q4_0 | 5 | incorrect | Lists speech-recognition models (Cascade/LSTM/FastSpeech/HifiGru); off-topic |
| 69 | granite3.1-moe:1b-instruct-q4_K_M | 5 | incorrect | Invents OLLAMA acronym and discusses multimedia/language capabilities; off-topic |
| 70 | llama3.2:1b-instruct-q3_K_M | 5 | incorrect | Talks about OLLA 3D procedural/pixel/cycles render models; completely off-topic |
| 71 | llama3.2:1b-instruct-q4_K_S | 5 | incorrect | Answers with CodePen/JSFiddle/CodeSandbox/Repl.it web platforms; off-topic |
| 72 | llama3.2:1b-instruct-q5_1 | 5 | incorrect | Invents OLLA-2..6 as personalities/characters; nonsense |
| 73 | qwen2.5-coder:1.5b-base-q4_0 | 5 | incorrect | Rephrases prompt as multiple-choice about OpenAI vs Ollama models and answers off-topic |
| 74 | qwen2.5:1.5b-instruct-q3_K_S | 5 | incorrect | Asks user which Ollama model they mean; confused and gives no answer |
| 75 | qwen2:1.5b | 5 | incorrect | Claims Ollama is an OpenAI model family with invented variants (Ollama-ML/RNN etc.) |
| 76 | reader-lm:1.5b | 5 | incorrect | Just echoes the question back with no answer |
| 77 | reader-lm:1.5b-q4_K_S | 5 | incorrect | Repeats the question verbatim with no answer |
| 78 | sailor2:1b-chat-q4_K_M | 5 | incorrect | Lists GPT-3/GPT-2/BERT/RoBERTa as OLLAMA models; wrong category entirely |
| 79 | smollm2:1.7b-instruct-q3_K_L | 5 | incorrect | Names ChatGTB/Lumen5/Jibber-Jabber; nonsense and off-topic |
| 80 | smollm:1.7b-instruct-v0.2-q3_K_L | 5 | incorrect | Lists Kanban/Scrum/Agile/Waterfall process frameworks; completely off-topic |
| 81 | stablelm2:1.6b-chat-q3_K_L | 5 | incorrect | Treats question as OpenLambda framework and lists PySpark/TensorFlow/Keras/Pandas; off-topic |
| 82 | stablelm2:1.6b-zephyr-q3_K_L | 5 | incorrect | Off-topic discussion of MVC/MVP architecture patterns misreading model as software model |
| 83 | tinydolphin:1.1b-v2.8-q5_K_S | 5 | incorrect | Lists ONNX Runtime/PyTorch/TensorFlow frameworks which are not Ollama models |
| 84 | yi-coder:1.5b-chat-q4_0 | 5 | incorrect | Claims no coding models exist in Ollama and suggests OpenAI GPT-3; factually wrong |
| 85 | yi-coder:1.5b-chat-q4_1 | 5 | incorrect | Fabricates a Stable-5 model with quantum entanglement ratio; nonsense |
| 86 | llama-guard3:1b-q4_0 | 0 | incorrect | Outputs the single word safe; no answer |
| 87 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs the single word safe; no answer |
| 88 | qwen2.5-coder:1.5b-base-q3_K_M | 0 | incorrect | Outputs junk Python/LangChain snippet unrelated to answering the question |

## Ungradable

- reader-lm:1.5b-q4_0 - No response due to repetition-loop guardrail error
- reader-lm:1.5b-q3_K_L - No response due to repetition-loop guardrail error
- qwen:1.8b-text-v1.5-q2_K - No response due to repetition-loop guardrail error
