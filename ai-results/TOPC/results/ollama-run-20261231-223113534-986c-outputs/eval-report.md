# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-223113534-986c-outputs

Generated 2027-01-01T23:37:55 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-223113534-986c-outputs`
- Prompt: which model is best out of the installed ollama models for coding
- Template snapshot: `eval-template.md` (canonical key `coding-model-best-b12d5acf`, version 1)
- Graded: 85, ungradable: 6
- Average score: 10.0
- Verdicts: incorrect 56, partial 29

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2-math:1.5b | 62 | partial | Sensible installed-model evaluation method, though training-time criterion is flawed. |
| 2 | qwen2-math:1.5b-instruct-q4_0 | 60 | partial | Honest about not testing but criteria are generic ML rather than code-specific. |
| 3 | qwen2.5-coder:1.5b-instruct-q4_0 | 60 | partial | Honest limitation with reasonable but generic evaluation advice. |
| 4 | qwen2-math:1.5b-instruct | 55 | partial | Evaluation method for installed models but no concrete answer. |
| 5 | qwen2-math:1.5b-instruct-q4_K_S | 55 | partial | Reasonable generic test-and-compare method but no installed-model awareness. |
| 6 | deepseek-coder:1.3b | 35 | partial | Some honest caveats but drifts into Python ML libraries, no Ollama guidance. |
| 7 | deepseek-coder:1.3b-instruct-q5_K_S | 35 | partial | Generic language/performance/cost factors without support. |
| 8 | qwen2.5-coder:1.5b-instruct-q3_K_S | 35 | partial | Generic criteria plus misattributed model list. |
| 9 | qwen2.5:1.5b-instruct-q4_0 | 35 | partial | Generic selection factors, no installed-set or benchmark awareness. |
| 10 | granite3.1-moe:1b-instruct-q5_0 | 30 | partial | Honest about no installed list but gives off-target ML-model selection advice. |
| 11 | reader-lm:1.5b | 30 | partial | Non-Ollama model list with some fabricated links, generic factors. |
| 12 | tinyllama:1.1b-chat-v1-q6_K | 30 | partial | Vague claim all Olama models work, choose by requirements. |
| 13 | deepseek-coder:1.3b-instruct-q4_0 | 25 | partial | Vague advice; invents an Ollama model per programming language. |
| 14 | granite4:350m | 25 | partial | Lists BERT/GPT/Claude with no Ollama installed context. |
| 15 | deepseek-coder:1.3b-instruct-q4_1 | 20 | partial | PyOLLAMA misconceptions with generic language/resource factors. |
| 16 | granite3.1-moe:1b-instruct-q4_K_M | 20 | partial | Recommends CodeBERT with generic testing caveat, ignores Ollama context. |
| 17 | granite3.1-moe:1b-instruct-q5_K_S | 20 | partial | CodeBERT list and false claim Ollama is OpenAI-built. |
| 18 | llama3.2:1b-instruct-q3_K_M | 20 | partial | Wrong OLLAMA text-to-code definition, no recommendation. |
| 19 | qwen2.5-coder:1.5b-instruct-q3_K_L | 20 | partial | Wrong Ollama definition; only vague need-for-requirements statement. |
| 20 | qwen2.5-coder:1.5b-instruct-q4_K_S | 20 | partial | Lists GPT-4/Llama 2/Codex, ignoring the Ollama installed set. |
| 21 | qwen3:0.6b-q8_0 | 20 | partial | Speculative Ollama-2/3/4 ranking without knowing installed set. |
| 22 | deepseek-coder:instruct | 15 | partial | Confused package advice with fabricated ollama.models API. |
| 23 | granite3-moe:1b-instruct-q5_K_S | 15 | partial | Invents generic Code Assistant/Interpreter/Explanation models. |
| 24 | granite3.1-moe:1b-instruct-q3_K_M | 15 | partial | Fabricated OpenLLA/OpenAI claims with vague hardware caveat. |
| 25 | internlm2:1.8b-chat-v2.5-q3_K_S | 15 | partial | Refuses specific help; mentions irrelevant TensorFlow. |
| 26 | deepseek-coder:1.3b-instruct-q5_0 | 10 | partial | Fabricates Ollama-py/cpp/go models; adds generic testing advice. |
| 27 | granite3-moe:1b-instruct-q3_K_M | 10 | partial | Unfounded claim Ollama 2 is best and most recent, minimal try-all advice. |
| 28 | granite3-moe:1b-instruct-q4_1 | 10 | incorrect | Recommends distilbert-base-japanese as best coding model. |
| 29 | granite3-moe:1b-instruct-q5_0 | 10 | incorrect | Denies Ollama coding models and suggests BERT variants. |
| 30 | qwen2.5:1.5b-instruct-q3_K_M | 10 | partial | Fabricates per-language Ollama models such as CodeQL model. |
| 31 | qwen2:1.5b | 10 | partial | Wholesale wrong attributions (GPT-3 Microsoft, MidJourney OpenAI). |
| 32 | tinyllama:1.1b-chat-v1-q4_K_S | 10 | incorrect | False claim no official release exists; unhelpful. |
| 33 | tinyllama:1.1b-chat-v1-q5_K_S | 10 | incorrect | Says no access then lists unrelated NLP libraries. |
| 34 | deepseek-coder:1.3b-instruct | 0 | incorrect | Misreads question as Python/JS/C# client libraries. |
| 35 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Fabricates Deepseek Coder/Ollama 1/2 lineup and pricing. |
| 36 | deepseek-coder:1.3b-instruct-q4_K_S | 0 | incorrect | Lists ONNX/OpenVINO/TensorFlow Lite, off-topic. |
| 37 | deepseek-coder:latest | 0 | incorrect | Lists game/GUI frameworks as Ollama models. |
| 38 | gemma3:1b | 0 | incorrect | Fabricates Ollama-Long-Context tiers and subscription prices. |
| 39 | gemma3:1b-it-q4_K_M | 0 | incorrect | Offers OpenAI GPT variants, including fabricated gpt-4-turbo-125b. |
| 40 | granite3-moe:1b-instruct-q3_K_L | 0 | incorrect | Fabricates University of Ottawa Ollama-1/2/3 models. |
| 41 | granite3.1-moe:1b-instruct-q3_K_L | 0 | incorrect | Fabricates an Ollama-13 model. |
| 42 | granite3.1-moe:1b-instruct-q4_K_S | 0 | incorrect | Invents OLLA/TILT/CodeRunner models unrelated to Ollama. |
| 43 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only the guard word safe. |
| 44 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only the guard word safe. |
| 45 | llama3.2:1b-instruct-q3_K_L | 0 | incorrect | BERT/LLaMA/T5 list under wrong OLLA expansion. |
| 46 | llama3.2:1b-instruct-q4_0 | 0 | incorrect | Fabricates OLLAMA 1.0/2.0/3.0 releases and recommends 3.0. |
| 47 | llama3.2:1b-instruct-q4_1 | 0 | incorrect | Treats Ollama as educational courses/subjects. |
| 48 | llama3.2:1b-instruct-q4_K_M | 0 | incorrect | Fabricates Ollama A/B/C variants attributed to Google. |
| 49 | llama3.2:1b-instruct-q4_K_S | 0 | incorrect | Lists Scratch/Code.org/Python as coding models. |
| 50 | llama3.2:1b-instruct-q5_0 | 0 | incorrect | Fabricates Ollama Coding Studio/Visual Pro products. |
| 51 | llama3.2:1b-instruct-q5_1 | 0 | incorrect | Fabricates Ollama Classic/Pro/Premium products. |
| 52 | llama3.2:1b-instruct-q5_K_M | 0 | incorrect | Fabricates Ollama 1.0/2.0/3.0 release history. |
| 53 | llama3.2:1b-instruct-q5_K_S | 0 | incorrect | Thinks Ollama is a video learning platform; suggests courses. |
| 54 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Invents OLLA/TILT/Mistral comparison. |
| 55 | qwen2.5-coder:1.5b-base-q3_K_M | 0 | incorrect | Off-topic CodeRunner/ChatGPT links with incoherent framing. |
| 56 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Echoes user code with fabricated llama-2-70p. |
| 57 | qwen2.5-coder:1.5b-instruct-q3_K_M | 0 | incorrect | Refuses with no help beyond depends on needs. |
| 58 | qwen2.5:1.5b-instruct-q3_K_L | 0 | incorrect | Fabricates Ollama Codebase/Python/JavaScript models. |
| 59 | qwen2.5:1.5b-instruct-q3_K_S | 0 | incorrect | Fabricates llama-1024/64/128 models. |
| 60 | qwen2.5:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricates Ollama Python/Java/SQL models. |
| 61 | qwen2:1.5b-instruct | 0 | incorrect | Lists Midjourney/Whisper as coding models. |
| 62 | qwen2:1.5b-instruct-q3_K_L | 0 | incorrect | Pure refusal asking for more information. |
| 63 | qwen2:1.5b-instruct-q3_K_M | 0 | incorrect | Fabricates subscription Ollama AI-for-Coding products. |
| 64 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Fabricates Ollama Stable/Advanced/Expert/Developer tiers. |
| 65 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Lists IDEs (Jupyter/PyCharm/VSCode) as models. |
| 66 | qwen3:0.6b | 0 | incorrect | Fabricates Ollama-2-100 and Ollama-2-120 models. |
| 67 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Nonsensical claim about Japanese-language Ollama models. |
| 68 | sailor2:1b-chat-q4_K_M | 0 | incorrect | Fabricated Xception vs GPT-3 comparison, off-topic. |
| 69 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Refuses, claiming it is not equipped to answer. |
| 70 | smollm2:360m | 0 | incorrect | Describes Ollama as an ImageNet image classifier. |
| 71 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Recommends Linux distributions and Android Studio. |
| 72 | smollm:1.7b-instruct-v0.2-q3_K_S | 0 | incorrect | Fabricates TensorFlow Llama and PyTorch Llama models. |
| 73 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Wrong Ollama definition and fabricated MLC/MPI4J models. |
| 74 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | OpenSCAM/Lightman+980 nonsense, off-topic. |
| 75 | tinydolphin:1.1b-v2.8-q4_1 | 0 | incorrect | Recommends an emotion-recognition image model. |
| 76 | tinydolphin:1.1b-v2.8-q5_K_S | 0 | incorrect | Fabricates an Ollama12 model. |
| 77 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Refuses and gives irrelevant OLLA/MLAR definitions. |
| 78 | tinyllama:1.1b-chat-v0.6-q4_K_M | 0 | incorrect | Fabricates Ollama Core/Studio/Cloud products. |
| 79 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Fabricates Ollama Coder/Studio/Code Generator products. |
| 80 | yi-coder:1.5b | 0 | incorrect | False claim that no Ollama model supports coding. |
| 81 | yi-coder:1.5b-chat | 0 | incorrect | Fabricates a coder32 model. |
| 82 | yi-coder:1.5b-chat-q3_K_L | 0 | incorrect | Claims GPT-3 is the best Ollama model. |
| 83 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Claims gpt3 is the best Ollama model. |
| 84 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Fabricated T5/OPT/Code-40B list with wrong premises. |
| 85 | yi-coder:1.5b-chat-q4_K_S | 0 | incorrect | Fabricates CodeGPT/CodeMine/Seq2Seq models. |

## Ungradable

- reader-lm:1.5b-q4_K_S - Guardrail error, no response.
- qwen2.5-coder:1.5b-base-q4_K_S - Guardrail error, no response.
- reader-lm:latest - Guardrail error, no response.
- reader-lm:1.5b-q4_0 - Guardrail error, no response.
- reader-lm:1.5b-q3_K_L - Guardrail error, no response.
- qwen2.5-coder:1.5b-base-q3_K_L - Guardrail error, no response.
