# Evaluation report - ai-results/7940/results/ollama-run-20261228-031333592-0282-outputs

Generated 2027-01-01T21:47:45 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261228-031333592-0282-outputs`
- Prompt: which model is best out of the installed ollama models for coding
- Template snapshot: `eval-template.md` (canonical key `coding-model-best-b12d5acf`, version 1)
- Graded: 72, ungradable: 0
- Average score: 30.3
- Verdicts: correct 12, incorrect 42, partial 18

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gpt-oss:120b | 92 | correct | Explicitly cannot know installed set, gives use-case/hardware decision table, ollama list steps, criteria and time-qualified recommendations. |
| 2 | ornith-1.5:9b | 92 | correct | Clear honesty about no visibility, ollama list and direct testing, speed/context criteria, and qualified current model guidance. |
| 3 | granite4.2:8b | 88 | correct | States no visibility into installed models, explains task/size dependence, qualifies CodeLlama pick, gives ollama list and hands-on comparison steps. |
| 4 | ornith-1.5:122b | 88 | correct | Says it cannot see installed models, tells user to run ollama list, gives current coding model tiers, hardware-based picks and notes rankings shift. |
| 5 | ornith-1.5:35b | 88 | correct | Admits no access to installed list, instructs ollama list, gives ordered current coding models, size/hardware rules and requests details. |
| 6 | gpt-oss-safeguard:120b | 85 | correct | Detailed guide with ollama list check, hardware rules, coding criteria, qualified model picks and update guidance. |
| 7 | lfm2.5:24b | 82 | correct | Cheat-sheet with ollama list, benchmark comparison method, decision tree and qualified codellama recommendation. |
| 8 | granite4.1:30b | 80 | correct | Task- and resource-based guidance, CodeLlama picks with installed-model caveat and testing advice; somewhat dated benchmark awareness. |
| 9 | granite4.2:30b | 80 | correct | Explicitly notes installed set varies, gives ollama list filtering, task criteria and empirical test method; example model names partly fictional. |
| 10 | mistral-medium-3.5:latest | 80 | correct | Practical ranked Ollama coding models with ollama list check and benchmark suggestion; qualified and useful though some tags are dubious. |
| 11 | granite4.2:3b | 78 | correct | Says it cannot see installed models, explains ollama list, gives comparison table and CodeLlama-style conditional recommendation. |
| 12 | qwen3-next:latest | 78 | correct | Clarifies Ollama does not preinstall models, gives ollama list steps, comparison table and conditional CodeLlama recommendation. |
| 13 | deepseek-r1:8b | 72 | partial | Task-dependent caveats, criteria and testing advice with plausible models, but includes non-Ollama Gemini and limited time/installed awareness. |
| 14 | gpt-oss-safeguard:20b | 70 | partial | Strong criteria, hardware and testing guidance, but asserts fabricated Ollama tags/benchmarks and a overly firm CodeLlama pick. |
| 15 | gpt-oss:20b | 70 | partial | Good decision table, hardware guidance and testing prompts, but falsely claims a usual preinstalled set and is overconfident. |
| 16 | qwen2.5-coder:14b | 68 | partial | Honest about not knowing installed models and offers reasonable criteria/testing, but no concrete model guidance. |
| 17 | qwen3:8b | 68 | partial | Reasonable CodeLlama recommendation and checking installed models, but no time/ranking caveat and overstates code-model absolutes. |
| 18 | qwen2.5-coder:32b | 65 | partial | Sound generic selection criteria and experimentation advice, but no model names, installed-list check or current-ranking caveat. |
| 19 | qwen3:32b | 60 | partial | Plausible Ollama model strengths and evaluation tips, but asserts llama3 default without installed/time caveats. |
| 20 | qwen3:1.7b | 58 | partial | Plausible CodeLlama comparison and fallback advice, but ignores installed set, current rankings and includes vague claims. |
| 21 | deepseek-r1:14b | 48 | partial | Suggests testing and mentions LLaMA/Alpaca/Vicuna, but generic, outdated and no real Ollama coding criteria. |
| 22 | deepseek-coder:1.3b-instruct-q4_1 | 45 | partial | Generic factor list about compatibility/performance/cost; no model names, installed awareness or concrete method. |
| 23 | granite4.1:8b | 45 | partial | Mentions Ollama-installed options and testing, but invents GPT-4/Claude availability on Ollama and is largely generic. |
| 24 | qwen3:30b | 45 | partial | Names a real coding model but claims an absolute universal winner with fabricated benchmark tables and inaccurate dismissals. |
| 25 | granite3.1-moe:1b-instruct-q4_K_S | 40 | partial | Generic discussion treating Ollama as a single model; mentions use-case factors but no concrete coding-model guidance. |
| 26 | deepseek-coder-v2:16b | 38 | partial | Generic evaluation advice, but fabricates DeepSeek per-language models and Codex availability in Ollama. |
| 27 | granite3-moe:1b-instruct-q3_K_L | 35 | partial | Briefly names Granite as best coding model with a caveat, but unsupported and ignores installed models. |
| 28 | qwen2.5-coder:7b | 35 | partial | Says it lacks access and lists generic models, but wrongly attributes Codex to Anthropic and omits Ollama specifics. |
| 29 | granite4.1:3b | 32 | partial | Names popular coding models and generic factors, but mostly non-Ollama models with wrong/loose attributions and no installed awareness. |
| 30 | qwen2.5-coder:1.5b-instruct-q3_K_M | 30 | partial | Lists generic code models (some non-Ollama) and a brief use-case caveat, but no installed awareness or sound Ollama guidance. |
| 31 | qwen3:4b | 22 | incorrect | Absolute CodeLlama winner with fabricated accuracy/speed benchmarks and no installed awareness. |
| 32 | deepseek-coder:1.3b-instruct | 15 | incorrect | Wrongly describes Ollama as a Python library; contains only a vague benchmark suggestion. |
| 33 | deepseek-coder:1.3b-instruct-q4_K_S | 15 | incorrect | Refuses with no guidance beyond asking for more details. |
| 34 | deepseek-r1:32b | 15 | incorrect | Unsupported claims that Vicuna/Alpaca are the best Ollama coding models; no criteria or installed awareness. |
| 35 | qwen2.5:1.5b-instruct-q3_K_M | 15 | incorrect | Wrongly claims Ollama is an Anthropic LLM and fabricates model ecosystem details. |
| 36 | qwen2.5:1.5b-instruct-q3_K_S | 15 | incorrect | Says Ollama models belong to Alibaba and to use the latest; no real answer. |
| 37 | deepseek-coder:1.3b | 12 | incorrect | Talks about Python/Java libraries and deferring to a developer; does not answer. |
| 38 | qwen3:0.6b-q8_0 | 10 | incorrect | Invents Ollama-2/3/4 model features; not real Ollama models. |
| 39 | granite3.1-moe:1b-instruct-q4_K_M | 8 | incorrect | Lists T5/BLIP/CodeBERT/Codex as Ollama options; fabricated and off-topic. |
| 40 | llama3.2:1b-instruct-q3_K_L | 8 | incorrect | Fabricates T5/CoLA/LLaMA/Codex rankings and scores unrelated to Ollama. |
| 41 | qwen2.5-coder:3b | 8 | incorrect | Discusses CodeBERT/GPT-4/CodeGPT and platforms rather than installed Ollama models. |
| 42 | qwen3:0.6b | 8 | incorrect | Invents Ollama-2/Ollama-3 capabilities and model lineup. |
| 43 | deepseek-coder:1.3b-instruct-q4_0 | 5 | incorrect | Lists TensorFlow/PyTorch/NumPy libraries; unrelated to Ollama models. |
| 44 | gemma3:1b | 5 | incorrect | Invents nonexistent Ollama-Instruct GPT-3.5/GPT-4 models and builds recommendations on them. |
| 45 | gemma3:1b-it-q4_K_M | 5 | incorrect | Invents Ollama Llama 2 Pro subscriptions, Gemini and Coral models. |
| 46 | granite3-moe:1b-instruct-q3_K_M | 5 | incorrect | Claims BERT is the best Ollama coding model; factually wrong. |
| 47 | granite4:350m | 5 | incorrect | Lists GPT-3, Cohere, Gemini and wrongly attributed Mistral; off-topic for installed Ollama models. |
| 48 | qwen2.5-coder:1.5b | 5 | incorrect | Claims GPT-4 and OpenLLa are Ollama coding models; fabricated. |
| 49 | qwen2.5-coder:1.5b-instruct-q3_K_S | 5 | incorrect | Invents codevisualizer and qlm models; little relevant content. |
| 50 | qwen2:1.5b-instruct-q3_K_M | 5 | incorrect | Discusses BERT/RoBERTa/GLUE NLP models instead of Ollama coding models. |
| 51 | smollm:1.7b-instruct-v0.2-q3_K_S | 5 | incorrect | Generic BERT/GAN/graph-model discussion; not about installed Ollama models. |
| 52 | tinydolphin:1.1b-v2.8-q5_K_S | 5 | incorrect | Lists FastText/Spacy/GPT-2; none are Ollama coding models and no relevant guidance. |
| 53 | tinyllama:1.1b-chat-v1-q5_K_S | 5 | incorrect | Fabricates OLMA model names and mixes in generic ML algorithms. |
| 54 | deepseek-coder:instruct | 3 | incorrect | Misidentifies Ollama as DeepSeek framework and recommends blockchains. |
| 55 | deepseek-coder:latest | 3 | incorrect | Claims Ollama models are smartphone assistants; fails to answer the question. |
| 56 | deepseek-r1:70b | 3 | incorrect | Invents Ollama 1.5/2.0/3.0 model lineages. |
| 57 | deepseek-r1:7b | 3 | incorrect | Fabricates Ollama-2/Code/Alpha/S model family. |
| 58 | granite3-moe:1b-instruct-q4_1 | 3 | incorrect | Fabricates LLaMA-369d and IBM Granite claims; irrelevant. |
| 59 | granite3.1-moe:1b-instruct-q3_K_L | 3 | incorrect | Repeats Ollama-Python fictional variants; fails the task. |
| 60 | granite3.1-moe:1b-instruct-q3_K_M | 3 | incorrect | Invents Ollama-NLP/Ollama-NLP-ML models and discusses Python installation. |
| 61 | smollm2:360m | 3 | incorrect | Recommends Keras/PyTorch/CNTK/OpenCV and Ubuntu install steps; off-topic. |
| 62 | tinyllama:1.1b-chat-v0.6-q4_K_M | 3 | incorrect | Fabricates ollama-lite/standard/neural/deep models. |
| 63 | tinyllama:1.1b-chat-v1-q4_K_S | 3 | incorrect | Fabricates Olama Python/Rust/JavaScript models and training line counts. |
| 64 | llama3.2:1b-instruct-q3_K_M | 2 | incorrect | Hallucinated OLLA organization and fabricated model names; no useful Ollama coding answer. |
| 65 | llama3.2:1b-instruct-q4_0 | 2 | incorrect | Invents LLaMA Small/Large/T4 OLLA variants and vocabulary sizes. |
| 66 | llama3.2:1b-instruct-q4_1 | 2 | incorrect | Invents OLLA-1/2/3 models and history. |
| 67 | llama3.2:1b-instruct-q4_K_M | 2 | incorrect | Invents Ollama 1-4 models and task attributions. |
| 68 | llama3.2:1b-instruct-q4_K_S | 2 | incorrect | Confuses Ollama with 3D printer models; incoherent and off-topic. |
| 69 | sailor2:1b-chat-q4_K_M | 2 | incorrect | Hallucinates Ollamatic/Keras/TensorFlow model ecosystem; off-topic. |
| 70 | tinydolphin:1.1b-v2.8-q4_1 | 2 | incorrect | Invents OLLAMA A11/A12 models. |
| 71 | qwen2.5-coder:1.5b-base-q3_K_M | 0 | incorrect | Output is a repeated llama.cpp code snippet; unrelated to the question and unusable. |
| 72 | yi-coder:1.5b-chat-q3_K_L | 0 | incorrect | Fabricates a langchain/models/llm-7001 model. |
