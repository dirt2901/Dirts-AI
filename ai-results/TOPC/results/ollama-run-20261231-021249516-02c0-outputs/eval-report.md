# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-021249516-02c0-outputs

Generated 2027-01-01T23:01:54 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-021249516-02c0-outputs`
- Prompt: which model is best out of the installed ollama models for coding
- Template snapshot: `eval-template.md` (canonical key `coding-model-best-b12d5acf`, version 1)
- Graded: 91, ungradable: 0
- Average score: 13.5
- Verdicts: incorrect 62, partial 29

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2-math:1.5b | 80 | partial | Gives a sensible method (list installed, benchmark coding tasks, compare speed/features) with caveats, but generic and no concrete recommendation. |
| 2 | qwen2-math:1.5b-instruct-q4_0 | 78 | partial | Honest about missing info and gives a test/benchmark method with speed, accuracy and resource criteria, but lacks coding-specific depth. |
| 3 | reader-lm:1.5b-q3_K_L | 75 | partial | Cites Ollama docs on sizing models by capacity/GPU memory; practical but lacks coding-specific criteria or a named recommendation. |
| 4 | qwen2-math:1.5b-instruct | 72 | partial | Offers general comparison steps (speed, code accuracy, compatibility) but no installed-set awareness or concrete recommendation. |
| 5 | qwen2-math:1.5b-instruct-q4_K_S | 68 | partial | Honest about missing criteria and lists general comparison factors, but no Ollama-specific criteria or concrete method. |
| 6 | deepseek-coder:1.3b-instruct-q5_0 | 62 | partial | Notes best depends on needs and can change over time, but gives only generic research advice without coding criteria. |
| 7 | qwen2.5:1.5b-instruct-q3_K_L | 62 | partial | Says benchmark models, names Qwen/Claude and caveats task/language, but limited installed awareness and mixed Ollama framing. |
| 8 | qwen2.5:1.5b-instruct-q4_K_S | 55 | partial | Plausibly names Qwen/LLaMA for code but invents Qwen variants and ignores installed set and changing rankings. |
| 9 | qwen2-math:1.5b-instruct-q3_K_L | 45 | partial | Says identify models and evaluate, but applies accuracy/F1/cross-validation ML metrics with no coding-specific criteria. |
| 10 | qwen2.5-coder:1.5b-instruct-q4_0 | 45 | partial | Honest about no installed access and task dependence, but suggests cloud GPT-4/Claude-2 rather than local Ollama models. |
| 11 | reader-lm:1.5b-q4_K_S | 45 | partial | Names plausible coding models but cites an unnamed article, lacks caveats, and gets model sizes wrong. |
| 12 | qwen2.5-coder:1.5b-instruct-q3_K_M | 40 | partial | Honest about no access and points to Ollama API/repository to compare, but gives no criteria or method. |
| 13 | yi-coder:1.5b-chat-q3_K_L | 40 | partial | Unqualified claim that Llama2 is best for coding; no installed-set, date or criteria caveats. |
| 14 | qwen2.5-coder:1.5b-instruct-q3_K_L | 35 | partial | Correctly suggests ollama list, but lists non-Ollama/imagined models and wrong install/run commands. |
| 15 | qwen2.5-coder:1.5b-instruct-q3_K_S | 35 | partial | Frames Ollama as a model collection and says depends on task, but gives only generic website-browsing advice. |
| 16 | smollm2:1.7b-instruct-q3_K_L | 35 | partial | Notes installed set varies and depends on use case, but refuses to recommend and only offers install help. |
| 17 | llama3.2:1b-instruct-q3_K_M | 30 | partial | Admits no OLLA info but gives generic learning-style advice and misnames PyTorch/TensorFlow as coding models. |
| 18 | qwen2.5:1.5b-instruct-q3_K_M | 30 | partial | Says depends on use case but circularly repeats vague 'Ollama's code completion model' with no real models or criteria. |
| 19 | tinyllama:1.1b-chat-v0.6-q6_K | 30 | partial | Caveats no single best, but gives vague AI-assistant criteria with no Ollama or coding-model guidance. |
| 20 | deepseek-coder:1.3b-instruct | 28 | partial | Honest about no access and points to Ollama documentation, but offers no criteria or method. |
| 21 | deepseek-coder:latest | 25 | partial | Says it cannot access installed models and offers only vague community/fit advice. |
| 22 | internlm2:1.8b-chat-v2.5-q3_K_S | 25 | partial | Only says a comprehensive analysis of vague factors is needed; no concrete criteria or recommendation. |
| 23 | llama3.2:1b-instruct-q3_K_L | 25 | partial | Caveats dependence on needs but lists non-Ollama LMs with incorrect attributions and no installed awareness. |
| 24 | qwen2.5:1.5b-instruct-q3_K_S | 25 | partial | Says depends on task and to test models, but invents 'Ollama's Codex' and lacks real criteria. |
| 25 | qwen2:1.5b-instruct | 25 | partial | Caveats no single best but lists non-Ollama models (GPT, HuggingFace Transformers, MoseT5) without criteria. |
| 26 | qwen2:1.5b-instruct-q3_K_L | 25 | partial | Generic BERT/RoBERTa/GPT discussion with no Ollama-specific or installed-model guidance. |
| 27 | qwen2:1.5b-instruct-q4_K_S | 25 | partial | Generic BERT/ELMo/GPT discussion and try-models advice; no Ollama or installed-model guidance. |
| 28 | qwen:1.8b-text-v1.5-q2_K | 25 | partial | Says no clear answer and depends on model/features, but rest is empty vague wording. |
| 29 | tinyllama:1.1b-chat-v1-q4_K_S | 25 | partial | Caveats no definitive answer but only says check reviews/contact OLMAA developers; no real guidance. |
| 30 | deepseek-coder:1.3b-instruct-q4_0 | 15 | incorrect | Caveats dependence on needs but recommends TensorFlow/PyTorch/Scikit-learn, not Ollama models. |
| 31 | deepseek-coder:1.3b | 0 | incorrect | Lists generic neural network types and asks for clarification; off-topic. |
| 32 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | Claims Ollama is a DeepSeek model and suggests BERT/RoBERTa; wrong. |
| 33 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Flatly says it lacks access and offers vague advice; refuses without useful method. |
| 34 | deepseek-coder:1.3b-instruct-q4_K_S | 0 | incorrect | Confused clarification request suggesting Python ML frameworks; no answer. |
| 35 | deepseek-coder:1.3b-instruct-q5_K_S | 0 | incorrect | Discusses programming languages and AI libraries; never addresses Ollama models. |
| 36 | deepseek-coder:instruct | 0 | incorrect | Suggests PyCharm/VS Code/Jupyter/Colab; refuses and is off-topic. |
| 37 | gemma3:1b | 0 | incorrect | Fabricates Ollama-GPT-3.5/4 models and fake GitHub links. |
| 38 | gemma3:1b-it-q4_K_M | 0 | incorrect | Fabricates Ollama Standard/Large/Python/CodeX models and recommends Standard. |
| 39 | granite3-moe:1b-instruct-q3_K_L | 0 | incorrect | Lists non-Ollama models (Pythia, Codex, T5, XLMRanker, Switch Transformer) as coding options. |
| 40 | granite3-moe:1b-instruct-q3_K_M | 0 | incorrect | Invents an IBM 'Language Model' and Llama as Ollama ecosystem models. |
| 41 | granite3-moe:1b-instruct-q4_1 | 0 | incorrect | Discusses DeepCode/Copilot/VS Code and other non-Ollama tools; off-topic. |
| 42 | granite3-moe:1b-instruct-q5_0 | 0 | incorrect | Claims IBM Watson OpenScale/Granite is the Ollama coding model; fabricated. |
| 43 | granite3-moe:1b-instruct-q5_K_S | 0 | incorrect | Claims Ollama is by IBM and invents Ollama-C/Python/JavaScript models. |
| 44 | granite3.1-moe:1b-instruct-q3_K_L | 0 | incorrect | Fabricates non-Ollama assistants (OpenAssistant, Prodigy, Watson, Azure Bot, ChatterBot). |
| 45 | granite3.1-moe:1b-instruct-q3_K_M | 0 | incorrect | Invents OLLA as an open-source language learning assistant; irrelevant and fabricated. |
| 46 | granite3.1-moe:1b-instruct-q4_K_M | 0 | incorrect | Discusses PyTorch/TensorFlow/Codex/CodeSearchNet; not installed Ollama models. |
| 47 | granite3.1-moe:1b-instruct-q4_K_S | 0 | incorrect | Misdefines OLLAMA as a logic algorithm and discusses BDD/LTL/SAT; off-topic. |
| 48 | granite3.1-moe:1b-instruct-q5_0 | 0 | incorrect | Lists BERT/RoBERTa/T5/DistilBERT as best Ollama models; off-topic. |
| 49 | granite3.1-moe:1b-instruct-q5_K_S | 0 | incorrect | Invents OLLAMA acronym and discusses NLP model types; no answer. |
| 50 | granite4:350m | 0 | incorrect | Lists programming languages and ML libraries (Python, R, TensorFlow) rather than Ollama models. |
| 51 | llama-guard3:1b-q4_0 | 0 | incorrect | Responds only 'safe'; no usable answer. |
| 52 | llama-guard3:1b-q4_K_S | 0 | incorrect | Responds only 'safe'; no usable answer. |
| 53 | llama3.2:1b-instruct-q4_0 | 0 | incorrect | Invents OLLAMA models attributed to Meta AI; fabricated. |
| 54 | llama3.2:1b-instruct-q4_1 | 0 | incorrect | Invents OLLA/OpenL1-OpenL4 models from MIT; fabricated. |
| 55 | llama3.2:1b-instruct-q4_K_M | 0 | incorrect | Invents Ollama visual programming languages by Google (Code/Web/Android). |
| 56 | llama3.2:1b-instruct-q4_K_S | 0 | incorrect | Invents Ollama Pro/Deluxe/Standard/Kids with vehicles/furniture; off-topic. |
| 57 | llama3.2:1b-instruct-q5_0 | 0 | incorrect | Invents OLLAMA visual programming models (LLVM, NumPy/SciPy, MATLAB). |
| 58 | llama3.2:1b-instruct-q5_1 | 0 | incorrect | Invents Ollama Mini/360/Pro/Studio hardware devices; off-topic. |
| 59 | llama3.2:1b-instruct-q5_K_M | 0 | incorrect | Calls OLLAMA fictional/Google and invents LLaMA Mini/T5 Mini models. |
| 60 | llama3.2:1b-instruct-q5_K_S | 0 | incorrect | Treats OLLA as a language-learning platform and lists TypeScript/Python as models; off-topic. |
| 61 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Garbled discussion of codeRunner; does not answer the question. |
| 62 | qwen2.5-coder:1.5b-base-q3_K_M | 0 | incorrect | Incoherent rambling about question 2 and training datasets; no answer. |
| 63 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Garbled off-topic answer about llama.cpp/Openollama and wrong serve command. |
| 64 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Invents codex/codex-gpt4/chatgpt Ollama models and gives wrong pip install advice. |
| 65 | qwen2.5-coder:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricates Ollama coding models from Hugging Face (Pythia, Mistral XL variants). |
| 66 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Refuses and wrongly claims Ollama is a set of Alibaba Cloud models. |
| 67 | qwen2:1.5b | 0 | incorrect | Invents OLLAMA as a poetry-generating model; wrong and off-topic. |
| 68 | qwen2:1.5b-instruct-q3_K_M | 0 | incorrect | Lists Microsoft Cognitive Tools, Dialogflow, IBM Watson Studio, Adobe Sensei; off-topic. |
| 69 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Falsely claims Ollama is Alibaba's OLAMA translation model; off-topic. |
| 70 | qwen3:0.6b | 0 | incorrect | Fabricates Ollama-2/-3/-4/-5 models and recommends them. |
| 71 | qwen3:0.6b-q8_0 | 0 | incorrect | Invents Ollama Python model and llama-2/mistral-127m with bogus git versioning. |
| 72 | reader-lm:1.5b | 0 | incorrect | Only repeats the question; no answer. |
| 73 | reader-lm:1.5b-q4_0 | 0 | incorrect | Fabricates installed models microsoft/phi-2 and phi-2-dan as the best. |
| 74 | reader-lm:latest | 0 | incorrect | Recommends Claude/Gemini cloud models; not Ollama installed models. |
| 75 | sailor2:1b-chat-q4_K_M | 0 | incorrect | Fabricated comparative analysis mixing ResNet, Colab and TensorFlow as Ollama models. |
| 76 | smollm2:360m | 0 | incorrect | Recommends fabricated 'huggingface-common-huggingface-models' package/model. |
| 77 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Lists Linear Regression/Decision Trees/Random Forest/SVM; off-topic. |
| 78 | smollm:1.7b-instruct-v0.2-q3_K_S | 0 | incorrect | Confuses model selection with ML algorithms (linear regression, trees, forests); off-topic. |
| 79 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Analyzes fictional OpenShift Labs models; off-topic. |
| 80 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Discusses code editors Geany and Atom; off-topic. |
| 81 | tinydolphin:1.1b-v2.8-q4_1 | 0 | incorrect | Outputs 'model=("Ollama",)'; nonsensical. |
| 82 | tinydolphin:1.1b-v2.8-q5_K_S | 0 | incorrect | Flat refusal with no criteria, method or recommendation. |
| 83 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Recommends ML frameworks (ONNX Runtime, TensorFlow Lite, PyTorch, TensorFlow); off-topic. |
| 84 | tinyllama:1.1b-chat-v0.6-q4_K_M | 0 | incorrect | Claims a fabricated model 'Happy' is the best installed Ollama coding model. |
| 85 | tinyllama:1.1b-chat-v1-q5_K_S | 0 | incorrect | Fabricates Olama AI Core models per language; off-topic. |
| 86 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Claims Olama models are unrelated to coding and do image/TTS/NLP; wrong. |
| 87 | yi-coder:1.5b | 0 | incorrect | Names OpenAI GPT-3 as best; not an Ollama installed model. |
| 88 | yi-coder:1.5b-chat | 0 | incorrect | Lists Codex, OpenAI GPT, Meta-llama/1M, Stable-diffusion as installed coding models; fabricated. |
| 89 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Claims no Ollama coding model and recommends OpenAI GPT-3/Codex and openai models list. |
| 90 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Fabricates installed models (code-davinci-002, cushy-coder, davinci-cpp, etc.). |
| 91 | yi-coder:1.5b-chat-q4_K_S | 0 | incorrect | Invents codex-v2-1 as the best Ollama coding model. |
