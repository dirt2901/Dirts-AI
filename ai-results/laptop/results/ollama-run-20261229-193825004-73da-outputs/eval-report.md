# Evaluation report - ai-results/laptop/results/ollama-run-20261229-193825004-73da-outputs

Generated 2027-01-01T22:09:44 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261229-193825004-73da-outputs`
- Prompt: which model is best out of the installed ollama models for coding
- Template snapshot: `eval-template.md` (canonical key `coding-model-best-b12d5acf`, version 1)
- Graded: 125, ungradable: 1
- Average score: 18.6
- Verdicts: correct 5, incorrect 92, partial 28

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite4.2:8b | 94 | correct | Clearly states it cannot see installs, shows ollama list, gives coding-specific criteria, test method, and qualified recommendations |
| 2 | ornith-1.5:9b | 93 | correct | States it cannot see installs, shows ollama list, gives coding-model table, hardware/quantization/context guidance and qualified recs |
| 3 | granite4.2:3b | 86 | correct | States it cannot see installed models, requests ollama list, and gives criteria plus practical method |
| 4 | deepseek-r1:8b | 82 | correct | Compares real coding models (CodeLlama, Mistral, Phi-2), hedges assumptions, and gives testing method |
| 5 | qwen3:8b | 82 | correct | Recommends CodeLlama/Instruct with size and hardware trade-offs, ollama list check, and testing method |
| 6 | granite4.1:8b | 68 | partial | Recommends code-llama with dated caveat and testing advice; no installed-list check |
| 7 | qwen3:1.7b | 65 | partial | Decent LLaMA/Mistral/Qwen breakdown and caveats, but dated and no installed-list awareness |
| 8 | deepseek-r1:14b | 58 | partial | Qualified CodeLLaMA/LLaMA 13B pick with size trade-offs, but no installed awareness and dated |
| 9 | qwen2.5-coder:1.5b-base-q4_K_S | 55 | partial | Plausible code/chat models and testing advice, but no installed caveat and dated details |
| 10 | qwen2-math:1.5b | 48 | partial | Generic identify/evaluate/compare/select steps; no Ollama specifics or recommendation |
| 11 | qwen2-math:1.5b-instruct-q3_K_L | 48 | partial | Generic evaluation steps (performance, accuracy, community); no Ollama-specific criteria |
| 12 | qwen2-math:1.5b-instruct-q4_0 | 48 | partial | Generic evaluation/compare steps; admits no data and gives no Ollama-specific recommendation |
| 13 | qwen2.5:1.5b-instruct-q4_K_S | 48 | partial | Lists Qwen variants and factors, but questionable model set and no installed awareness |
| 14 | qwen2-math:1.5b-instruct-q4_K_M | 45 | partial | Generic performance/efficiency/compatibility/reliability/cost framework; no specifics |
| 15 | qwen2.5-coder:1.5b-instruct-q4_0 | 45 | partial | Uses ollama list but wrong pip install, fake output, and only size-based guess |
| 16 | qwen2.5:1.5b-instruct-q3_K_M | 45 | partial | Plausible model names (CodeLlama, Codex, Qwen) but wrong claims and no installed awareness |
| 17 | tinydolphin:1.1b-v2.8-q4_1 | 45 | partial | Says no single best and use-case dependent, but gives no criteria or method |
| 18 | qwen2-math:1.5b-instruct-q4_K_S | 42 | partial | Generic evaluation metrics for models; no Ollama or installed awareness |
| 19 | qwen2.5-coder:1.5b-base-q4_0 | 42 | partial | Recommends llama2-7b-chat with unsupported claim; acknowledges missing info |
| 20 | qwen3:0.6b | 42 | partial | Discusses size/accuracy/speed trade-offs but confused model facts and no installed awareness |
| 21 | qwen2-math:1.5b-instruct | 40 | partial | Generic model-selection factors; no Ollama specifics, no recommendation or installed-list awareness |
| 22 | qwen2.5-coder:1.5b-instruct-q3_K_S | 38 | partial | Suggests ollama list but then wrong install/transformers steps; no recommendation |
| 23 | qwen3:4b | 38 | partial | Structured task/hardware/test advice, but fabricated model names, commands, and speed benchmarks |
| 24 | tinydolphin:1.1b-v2.8-q5_K_S | 38 | partial | Says no specific best and to check available models; very thin with no method |
| 25 | tinyllama:1.1b-chat-v1-q4_K_S | 38 | partial | Generic project/resource criteria for 'Olama' models; no installed awareness or recommendation |
| 26 | deepseek-coder:1.3b | 35 | partial | Vague praise of Ollama models' simplicity/flexibility; no specifics |
| 27 | granite3.1-moe:1b-instruct-q5_0 | 35 | partial | Confused Ollama/TensorFlow comparison; lists general factors, no recommendation |
| 28 | qwen2.5:1.5b-instruct-q3_K_S | 35 | partial | Says depends on use case and to pick a good model; vague with no concrete criteria |
| 29 | granite3-moe:1b-instruct-q3_K_M | 32 | partial | Names Granite with little support and hedges to check docs; limited |
| 30 | qwen2:1.5b-instruct-q4_0 | 32 | partial | Says difficult and describes Ollama wrongly; only suggests testing models |
| 31 | reader-lm:latest | 32 | partial | Bare assertion Llama 70B/40B with no caveats, context, or installed awareness |
| 32 | deepseek-coder:latest | 28 | partial | Advises testing models but names Ollama/DALL-E incorrectly and gives no real criteria |
| 33 | qwen2.5-coder:14b | 25 | partial | Acknowledges no per-model info; generic advice plus non-Ollama models |
| 34 | deepseek-coder-v2:16b | 20 | incorrect | Misreads as no 'ollama' model; lists Codex/Copilot/DeepSeek, not installed Ollama models |
| 35 | qwen2.5-coder:1.5b-instruct-q3_K_L | 20 | incorrect | Acknowledges no access then names GPT-3/GPT-4/Qwen; not Ollama-specific |
| 36 | qwen2.5-coder:3b | 20 | incorrect | Correctly calls Ollama a deployment tool but recommends PyTorch/ChatGPT/GPT-4 and misattributes CodeLlama |
| 37 | qwen2.5-coder:7b | 20 | incorrect | Denies knowing Ollama models and points to GPT-3/4; no useful Ollama guidance |
| 38 | yi-coder:1.5b-chat | 20 | incorrect | Names gpt3/codex (not installed Ollama models) though it mentions ollama list |
| 39 | qwen2.5-coder:1.5b | 18 | incorrect | Lists non-Ollama tools (CodeGeex, GPT-4, CodeQ) without Ollama guidance |
| 40 | qwen2.5-coder:1.5b-instruct-q3_K_M | 18 | incorrect | Misdescribes Ollama and gives wrong 'llama --list' command |
| 41 | yi-coder:1.5b | 18 | incorrect | Suggests BERT/codet5 and wrong 'conda list / grep ollama' |
| 42 | deepseek-coder:1.3b-instruct-q4_0 | 15 | incorrect | Misdescribes Ollama as a web-app tool; gives no recommendation |
| 43 | gemma3:1b-it-q4_K_M | 15 | incorrect | Good shifting-landscape caveats but invents Ollama-GPT/Ollama-Code/Ollama-Advanced models |
| 44 | internlm2:1.8b-chat-v2.5-q3_K_S | 15 | incorrect | Refuses knowledge of installed models with only generic platitudes |
| 45 | llama3.2:1b-instruct-q5_1 | 15 | incorrect | Claims Ollama models are by Meta and mentions Ollama 2/3; vague and wrong |
| 46 | qwen2.5:1.5b-instruct-q3_K_L | 15 | incorrect | Claims Ollama is an Alibaba Cloud LLM and gives only vague suggestion |
| 47 | qwen3:0.6b-q8_0 | 15 | incorrect | Fabricates nonexistent LLaMA-2 variants such as 72B and 195B |
| 48 | deepseek-r1:7b | 12 | incorrect | Hallucinated Ollama 1/2/3 versions and Gradio/FastAPI claims |
| 49 | llama3.2:1b-instruct-q3_K_M | 12 | incorrect | Honest about cutoff but answers with BERT/RoBERTa NLP models, not Ollama or coding |
| 50 | deepseek-coder:1.3b-instruct-q4_K_M | 10 | incorrect | Invents olllama-v1/v2 models and misattributes DeepSeek Coder |
| 51 | deepseek-coder:1.3b-instruct-q4_K_S | 10 | incorrect | Confuses models with programming languages and asks for context |
| 52 | deepseek-coder:1.3b-instruct-q5_K_S | 10 | incorrect | Claims no access then discusses Python ML libraries; off-topic |
| 53 | deepseek-coder:instruct | 10 | incorrect | Confuses Ollama with LightGBM/XGBoost/BERT; vague |
| 54 | granite3-moe:1b-instruct-q3_K_L | 10 | incorrect | Calls Codex a Hugging Face model; not Ollama or installed |
| 55 | granite3-moe:1b-instruct-q5_K_M | 10 | incorrect | Names OpenAI Codex as the best installed Ollama model |
| 56 | granite4.1:3b | 10 | incorrect | Names gpt-2/code-davinci/mistral-code-pro as Ollama models |
| 57 | qwen2.5-coder:1.5b-base-q3_K_M | 10 | incorrect | Misreads prompt and lists GPT-4/GPT-3/CodeAssist, not Ollama models |
| 58 | qwen2.5:1.5b-instruct-q4_0 | 10 | incorrect | Claims Ollama is an Alibaba Cloud model and recommends non-Ollama Claude |
| 59 | qwen2:1.5b-instruct-q3_K_M | 10 | incorrect | Refuses to recommend and only says check documentation |
| 60 | yi-coder:1.5b-chat-q4_K_S | 10 | incorrect | Lists gpt2-japanese/gpt-3/gpt-j/mpt-small as Ollama coding models |
| 61 | deepseek-coder:1.3b-instruct-q5_0 | 8 | incorrect | Invents Ollama-v2/stable and misattributes models to DeepSeek |
| 62 | granite3.1-moe:1b-instruct-q5_K_M | 8 | incorrect | Misdefines Ollama as a language learning assistant; lists BERT/CodeBERT |
| 63 | granite4:350m | 8 | incorrect | Invents t5/gpt-4o Ollama models and misstates OpenAI |
| 64 | llama3.2:1b-instruct-q4_1 | 8 | incorrect | Refers to OLLA models (BERT/RoBERTa) instead of Ollama |
| 65 | qwen2.5-coder:1.5b-instruct-q4_K_S | 8 | incorrect | Lists Claude/DALL-E/GPT-3 with false claims; not Ollama models |
| 66 | qwen2:1.5b | 8 | incorrect | Lists non-Ollama/cloud models (ChatGPT, DeepL, Midgard) with factual errors |
| 67 | qwen2:1.5b-instruct | 8 | incorrect | Refuses to rank on ethics grounds and invents MCM/Ollama claim |
| 68 | smollm:1.7b-instruct-v0.2-q3_K_S | 8 | incorrect | Lists BERT/Transformer-XL/CodeBERT as coding models; off-topic |
| 69 | yi-coder:1.5b-chat-q4_1 | 8 | incorrect | Names GPT-3 as the best Ollama coding model |
| 70 | yi-coder:1.5b-chat-q4_K_M | 8 | incorrect | Denies coding models and gives bogus Ollama Python API |
| 71 | deepseek-coder:1.3b-instruct | 5 | incorrect | Refuses, saying it cannot run models |
| 72 | gemma3:1b | 5 | incorrect | Invents luna-v2/sora and fake links for 'Installed Ollie' |
| 73 | granite3-moe:1b-instruct-q4_1 | 5 | incorrect | Claims installed model is GPT-3.5 in Granite; fabricated |
| 74 | granite3-moe:1b-instruct-q5_0 | 5 | incorrect | Calls Ollama a fictional IBM 2024 concept |
| 75 | granite3-moe:1b-instruct-q5_K_S | 5 | incorrect | Calls Ollama an IBM language model; content-free |
| 76 | granite3.1-moe:1b-instruct-q3_K_L | 5 | incorrect | Calls Ollama a Microsoft model and invents Microsoft.Codex/LINQ models |
| 77 | granite3.1-moe:1b-instruct-q3_K_M | 5 | incorrect | Answers with programming languages instead of models |
| 78 | granite3.1-moe:1b-instruct-q4_K_M | 5 | incorrect | Confuses Ollama with a code-completion tool and duplicates itself |
| 79 | granite3.1-moe:1b-instruct-q4_K_S | 5 | incorrect | Invents OLLAMA as a UCLA language and OLLAMA-Python/Java variants |
| 80 | granite3.1-moe:1b-instruct-q5_K_S | 5 | incorrect | Claims Ollama is a Microsoft Research model and lists ML frameworks |
| 81 | internlm2:1.8b-chat-v2.5-q3_K_M | 5 | incorrect | Lists programming languages instead of models |
| 82 | llama3.2:1b-instruct-q3_K_L | 5 | incorrect | Claims no OLLA models and suggests Scratch/Blockly/Code.org |
| 83 | llama3.2:1b-instruct-q4_0 | 5 | incorrect | Invents OLLAforma OLLAMA parametric 3D models |
| 84 | llama3.2:1b-instruct-q4_K_M | 5 | incorrect | Invents Ollama Classic/Vintage physical models |
| 85 | llama3.2:1b-instruct-q4_K_S | 5 | incorrect | Invents Ollama Pro/Junior/Studio and elf models |
| 86 | llama3.2:1b-instruct-q5_0 | 5 | incorrect | Invents Ollama Code variants and Chrome Web Store availability |
| 87 | llama3.2:1b-instruct-q5_K_M | 5 | incorrect | Invents Ollama 2/1.5/1.4 with fake ratings |
| 88 | llama3.2:1b-instruct-q5_K_S | 5 | incorrect | Invents 3D-printed Ollama hardware and recommends Ollama 3D Deluxe |
| 89 | qwen2.5-coder:1.5b-base-q3_K_L | 5 | incorrect | Responds with '?' and unrelated llama.cpp troubleshooting |
| 90 | qwen2:1.5b-instruct-q3_K_L | 5 | incorrect | Rambles about 'Olala', TensorFlow, PyTorch, and Caffe |
| 91 | qwen:1.8b-chat-q3_K_S | 5 | incorrect | Lists MVC/MVVM design patterns as models |
| 92 | qwen:1.8b-chat-v1.5-q3_K_S | 5 | incorrect | Invents OOPP/CSCS/ML Ollama models |
| 93 | qwen:1.8b-text-v1.5-q3_K_S | 5 | incorrect | Repetitive degenerate 'ollama 1/2/3' text |
| 94 | reader-lm:1.5b-q3_K_L | 5 | incorrect | Names ollama/ollama as the model |
| 95 | reader-lm:1.5b-q4_0 | 5 | incorrect | Fabricated Ollama-Sonnet 3.5 claims/commands with repetition |
| 96 | sailor2:1b-chat-q4_K_M | 5 | incorrect | Confuses OpenLabs/Ollama with generic NLP model families |
| 97 | smollm2:1.7b-instruct-q3_K_L | 5 | incorrect | Refuses and suggests asking Google Assistant or a search engine |
| 98 | smollm2:360m | 5 | incorrect | Fabricates ollama.ml, DeepMind.ml, and Brain.ml models |
| 99 | smollm:1.7b-instruct-v0.2-q3_K_L | 5 | incorrect | Lists FP/OOP/EDP paradigms as models |
| 100 | stablelm2:1.6b | 5 | incorrect | Lists IDEs/notebooks (Colab, VS Code, PyCharm) as models |
| 101 | stablelm2:1.6b-chat | 5 | incorrect | Lists JS frameworks and IDEs; off-topic |
| 102 | stablelm2:1.6b-chat-q3_K_L | 5 | incorrect | Talks about OpenStack Manila models; off-topic |
| 103 | stablelm2:1.6b-chat-q4_0 | 5 | incorrect | Lists editors/IDEs (Atom, Notepad++) as coding models |
| 104 | stablelm2:1.6b-zephyr | 5 | incorrect | Talks about OpenStack Nova/Cinder/Glance models |
| 105 | stablelm2:1.6b-zephyr-q3_K_L | 5 | incorrect | Discusses LMS platforms Moodle/Canvas; off-topic |
| 106 | stablelm2:1.6b-zephyr-q4_0 | 5 | incorrect | Answers with ML algorithms (Decision Trees, SVM) for OpenLlama |
| 107 | stablelm2:chat | 5 | incorrect | Discusses OpenSSL architecture/TLS; off-topic |
| 108 | stablelm2:latest | 5 | incorrect | Lists Kafka/Cassandra/Docker/Node.js/languages; off-topic |
| 109 | stablelm2:zephyr | 5 | incorrect | Invents OpenOLAP/OpenVista/OpenSight models |
| 110 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Invents OLMA algorithm and fake 90.3%/94.2% benchmarks |
| 111 | tinyllama:1.1b-chat-v0.6-q4_K_M | 5 | incorrect | Lists TensorFlow/PyTorch/Keras as Ollama models |
| 112 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Invents Ollama, Ollama Pro, and Ollama Easy coding assistants |
| 113 | tinyllama:1.1b-chat-v1-q5_K_S | 5 | incorrect | Invents Olama 1/2 model comparison |
| 114 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | Invents OLAMAA-C and OLAMAA-A models |
| 115 | yi-coder:1.5b-chat-q3_K_L | 5 | incorrect | Fabricates OpenMLoja/OpenLLAMA/OpenAI-Meta models |
| 116 | yi-coder:1.5b-chat-q4_0 | 5 | incorrect | Invents ollama/pygloba-coder |
| 117 | deepseek-coder:1.3b-instruct-q4_1 | 3 | incorrect | 20k-word off-topic Adafruit display library dump |
| 118 | qwen2:1.5b-instruct-q4_K_S | 3 | incorrect | Repetitive fabricated 'Codex by ...' list |
| 119 | qwen2.5-coder:1.5b-base | 2 | incorrect | Nonsensical question-matching answer '(b)' |
| 120 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only 'safe' |
| 121 | llama-guard3:1b-q4_K_M | 0 | incorrect | Output is only 'safe' |
| 122 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only 'safe' |
| 123 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Nonsensical 'man at desk' text |
| 124 | reader-lm:1.5b | 0 | incorrect | Repeats the question only |
| 125 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Repeats the question only |

## Ungradable

- qwen2.5-coder:1.5b-base-q4_K_M - Timed out with no response output
