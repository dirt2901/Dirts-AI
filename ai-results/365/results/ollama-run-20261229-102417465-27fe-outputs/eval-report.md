# Evaluation report - ai-results/365/results/ollama-run-20261229-102417465-27fe-outputs

Generated 2027-01-01T10:04:32 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261229-102417465-27fe-outputs`
- Prompt: which model is best out of the installed ollama models for coding
- Graded: 88, ungradable: 3
- Average score: 10.3
- Verdicts: incorrect 72, partial 16

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-instruct-q4_0 | 50 | partial | Correctly suggests ollama list and evaluation factors but names no model and invents ollama test |
| 2 | qwen2.5-coder:1.5b-instruct-q3_K_M | 40 | partial | Recognizes Ollama and names some real library models like CodeGen/Pythia but says none is for coding and invents fine-tune command |
| 3 | qwen3:0.6b | 40 | partial | Names a real Ollama model Llama 2 as best but invents Llama 2 Plus/Lite/Vision variants |
| 4 | qwen2.5:1.5b-instruct-q3_K_S | 35 | partial | Correctly notes the user did not specify installed models and asks for them, but gives no recommendation |
| 5 | qwen2:1.5b-instruct-q3_K_M | 35 | partial | Correctly frames Ollama as pretrained models and explains selection factors but gives no concrete model |
| 6 | qwen2-math:1.5b-instruct | 30 | partial | Correctly suggests listing installed models and evaluating them but names no real model or concrete recommendation |
| 7 | qwen2.5-coder:1.5b-base-q4_0 | 30 | partial | Honestly says it has no access and points to Ollama docs/GitHub for experimentation; no model named |
| 8 | qwen2.5-coder:1.5b-instruct-q4_K_S | 30 | partial | Refuses to pick but gives reasonable general criteria for choosing a coding model with Ollama; no model named |
| 9 | reader-lm:1.5b-q3_K_L | 30 | partial | Mentions CodeLlama and QwenCode but gives fake clone/install instructions and does not pick a best model |
| 10 | gemma3:1b | 25 | partial | Says no single best and discusses tradeoffs but invents Ollama built-in models like CodeGen 3/GPT-J 2 |
| 11 | qwen2-math:1.5b-instruct-q4_0 | 25 | partial | Gives generic benchmarking/compatibility steps and mentions Ollama docs but no concrete model |
| 12 | qwen2.5-coder:1.5b-instruct-q3_K_S | 25 | partial | Correctly says it cannot access installed models but gives the wrong llama -m list command and no recommendation |
| 13 | qwen2:1.5b-instruct-q3_K_L | 25 | partial | Says the best model depends on use case and suggests benchmarking; no Ollama-specific guidance or model names |
| 14 | tinydolphin:1.1b-v2.8-q4_1 | 25 | partial | Recognizes it lacks the installed model name and asks for it; gives no recommendation |
| 15 | deepseek-coder:1.3b-instruct-q4_0 | 20 | partial | Says it cannot access installed models and only gives vague generic choice factors; no Ollama model named |
| 16 | qwen2:1.5b | 20 | partial | Notes lack of access and task dependence but then suggests generic GPT/BERT models rather than Ollama ones |
| 17 | granite3-moe:1b-instruct-q5_0 | 12 | incorrect | Hedges on task context and then points to IBM Watson Code Assistant |
| 18 | granite3.1-moe:1b-instruct-q4_K_M | 12 | incorrect | Describes Ollama as a TensorFlow-based Python code-generation library with fake modules |
| 19 | deepseek-coder:1.3b-instruct-q4_K_M | 10 | incorrect | Refuses to choose and gives an irrelevant pip list command |
| 20 | deepseek-coder:instruct | 10 | incorrect | Says no access and suggests TensorFlow/PyTorch/Keras/neural nets instead of Ollama models |
| 21 | llama3.2:1b-instruct-q4_K_M | 10 | incorrect | Says it has no information on Ollama models for coding |
| 22 | qwen2-math:1.5b-instruct-q3_K_L | 10 | incorrect | Gives generic ML classifier selection steps such as logistic regression; nothing on Ollama |
| 23 | qwen2-math:1.5b-instruct-q4_K_S | 10 | incorrect | Treats Ollama models as products with user manuals; gives generic steps with no recommendation |
| 24 | qwen2.5:1.5b-instruct-q4_K_S | 10 | incorrect | Misidentifies Ollama as an Alibaba Cloud LLM and invents Qwen-Plat/Gen/Code models |
| 25 | deepseek-coder:1.3b-instruct-q4_K_S | 8 | incorrect | Lists Ollama client libraries for languages instead of models; no recommendation |
| 26 | gemma3:1b-it-q4_K_M | 8 | incorrect | Claims GPT-4 is available via an Ollama GPT4 model; wrong ecosystem |
| 27 | granite3-moe:1b-instruct-q3_K_L | 8 | incorrect | Recommends Codex/BERT/T5 rather than Ollama models |
| 28 | granite3-moe:1b-instruct-q3_K_M | 8 | incorrect | Invents Ollama-Python as the best installed model |
| 29 | granite3.1-moe:1b-instruct-q3_K_L | 8 | incorrect | Treats Ollama as a coding assistant and lists Codex/Hugging Face and fake Ollama models |
| 30 | internlm2:1.8b-chat-v2.5-q3_K_S | 8 | incorrect | Confuses Ollama with TensorFlow/PyTorch/Keras and asks for the installed list |
| 31 | qwen2-math:1.5b | 8 | incorrect | Uses pip show for Ollama models and gives no real model recommendation |
| 32 | qwen2.5-coder:1.5b-base-q3_K_L | 8 | incorrect | Recommends gpt-4-1106 for Ollama coding tasks; wrong model ecosystem |
| 33 | qwen2.5-coder:1.5b-base-q3_K_M | 8 | incorrect | Invents code-stable and code-lms model families; no real installed-model answer |
| 34 | qwen2.5:1.5b-instruct-q3_K_L | 8 | incorrect | Claims Ollama uses OpenAI GPT-3.1 variant and recommends it |
| 35 | qwen2.5:1.5b-instruct-q3_K_M | 8 | incorrect | Misdescribes Ollama as a GPT-3 architecture library and recommends fictional Ollama-base |
| 36 | qwen2:1.5b-instruct | 8 | incorrect | Refuses to compare models and says consult a professional |
| 37 | qwen2:1.5b-instruct-q4_0 | 8 | incorrect | Refuses to recommend installed models; only generic research advice |
| 38 | qwen3:0.6b-q8_0 | 8 | incorrect | Recommends invented Ollama-2/Ollama-3/Ollama-4 models based on nonexistent Ollama versions |
| 39 | reader-lm:1.5b-q4_0 | 8 | incorrect | Recommends OpenAI Codex instead of an installed Ollama model |
| 40 | sailor2:1b-chat-q4_K_M | 8 | incorrect | Confuses Ollama with OpenAI models and recommends GPT-4 |
| 41 | smollm2:1.7b-instruct-q3_K_L | 8 | incorrect | Refuses to recommend any model as a text-based AI |
| 42 | tinyllama:1.1b-chat-v0.6-q6_K | 8 | incorrect | Says no best model but cites invented Ollama 1.0.3 as popular |
| 43 | yi-coder:1.5b | 8 | incorrect | Recommends LSTM/RNN sequence models instead of Ollama LLMs |
| 44 | yi-coder:1.5b-chat-q4_0 | 8 | incorrect | Recommends codet5-large/small and t5-base, which are not Ollama coding choices |
| 45 | deepseek-coder:1.3b | 5 | incorrect | Describes Ollama as a platform for interactive art and confuses coding models |
| 46 | deepseek-coder:1.3b-instruct | 5 | incorrect | Refuses to answer, claiming no access to installed models |
| 47 | deepseek-coder:1.3b-instruct-q4_1 | 5 | incorrect | Claims Ollama is named after a toy dog breed and declines to answer |
| 48 | deepseek-coder:1.3b-instruct-q5_K_S | 5 | incorrect | Invents OLLAMA/Ollama 2/Ollama 3 as software product versions, not LLM models |
| 49 | granite3-moe:1b-instruct-q4_1 | 5 | incorrect | Recommends GPT-3.5 and IBM Granite with incorrect LLaMA expansion and no Ollama models |
| 50 | granite3.1-moe:1b-instruct-q3_K_M | 5 | incorrect | Describes Ollama as a Python static-analysis/refactoring library compared to PyLint |
| 51 | granite3.1-moe:1b-instruct-q4_K_S | 5 | incorrect | Lists programming languages as if they were OLLAMA models |
| 52 | granite3.1-moe:1b-instruct-q5_K_S | 5 | incorrect | Misdescribes Ollama as a Python code-analysis library with invented Ollama/Ollama-core models |
| 53 | granite4:350m | 5 | incorrect | Recommends Stable Diffusion XL/GPT-3/Claude/Gemini/BERT rather than Ollama models |
| 54 | llama3.2:1b-instruct-q3_K_L | 5 | incorrect | Expands OLLAMA as Original Language Language Archive and invents OLFM models |
| 55 | llama3.2:1b-instruct-q3_K_M | 5 | incorrect | Discusses fictional OpenLIAR and vague OLLAMA features without answering |
| 56 | llama3.2:1b-instruct-q4_K_S | 5 | incorrect | Invents an Evolving Code model and describes Ollama as course content |
| 57 | llama3.2:1b-instruct-q5_0 | 5 | incorrect | Invents Ollama Python/Java/JavaScript teaching models and picks Ollama Python |
| 58 | llama3.2:1b-instruct-q5_1 | 5 | incorrect | Invents fictional Ollama Code/Code Pro/Code Gen/Code API product line |
| 59 | llama3.2:1b-instruct-q5_K_M | 5 | incorrect | Invents OLLA 1.0/2.0/3.0 educational coding products |
| 60 | qwen2.5-coder:1.5b-instruct-q3_K_L | 5 | incorrect | Says Ollama is based on Hugging Face Transformers and shows invalid Python; no answer |
| 61 | qwen2.5:1.5b-instruct-q4_0 | 5 | incorrect | Claims Ollama models are GPT-3 versions; gives no installation-specific answer |
| 62 | reader-lm:1.5b | 5 | incorrect | Only repeats the question without answering |
| 63 | reader-lm:1.5b-q4_K_S | 5 | incorrect | Only repeats the question without answering |
| 64 | reader-lm:latest | 5 | incorrect | Fabricates ollama/gpt-3.5-turbo-code-v0.1 as the installed best model |
| 65 | smollm2:360m | 5 | incorrect | Claims Ollama 2.1.0 is the best model and mischaracterizes Ollama as Python software |
| 66 | smollm:1.7b-instruct-v0.2-q3_K_S | 5 | incorrect | Lists Keras/TensorFlow/PyTorch/OpenCV frameworks instead of Ollama models |
| 67 | tinyllama:1.1b-chat-v0.6-q4_K_M | 5 | incorrect | Cites fake GitHub docs and invents ollama-coding/models/core as best |
| 68 | yi-coder:1.5b-chat | 5 | incorrect | Claims no Ollama models and recommends GPT-3 via OpenAI |
| 69 | yi-coder:1.5b-chat-q4_1 | 5 | incorrect | Lists GPT-3.5/3/2 as Ollama models and calls GPT-3.5-Turbo the best |
| 70 | deepseek-coder:1.3b-instruct-q5_0 | 3 | incorrect | Misreads question as programming language/model choice and says Python or C++ |
| 71 | deepseek-coder:latest | 3 | incorrect | Lists Vercel/Netlify/Cloudflare/AWS Amplify deployment platforms as Ollama models |
| 72 | granite3-moe:1b-instruct-q5_K_S | 3 | incorrect | Confused answer about IBM Lyra and Olga models |
| 73 | granite3.1-moe:1b-instruct-q5_0 | 3 | incorrect | Lists AutoML Vision/H2O.ai/Watson Studio/SageMaker as Ollama models |
| 74 | llama3.2:1b-instruct-q4_0 | 3 | incorrect | Invents OLLA-B/C/C+/DM model lineup |
| 75 | llama3.2:1b-instruct-q4_1 | 3 | incorrect | Invents OLLA Model 1-4 with fictional Open Learning Lab for AI |
| 76 | llama3.2:1b-instruct-q5_K_S | 3 | incorrect | Treats OLLAMA as educational coding toys and invents robotics kits |
| 77 | qwen2:1.5b-instruct-q4_K_S | 3 | incorrect | Recommends Azure Text Analytics instead of an Ollama coding model |
| 78 | smollm:1.7b-instruct-v0.2-q3_K_L | 3 | incorrect | Recommends Google Colab/Azure ML/GCP platforms rather than Ollama models |
| 79 | stablelm2:1.6b-chat-q3_K_L | 3 | incorrect | Invents OpenLlama Pro/C++/Python/JavaScript models |
| 80 | stablelm2:1.6b-zephyr-q3_K_L | 3 | incorrect | Lists Dhall/Nix/Frama-C/Valgrind tools instead of Ollama models |
| 81 | tinydolphin:1.1b-v2.8-q5_K_S | 3 | incorrect | Invents ollaMA.100/200/300 models; no valid recommendation |
| 82 | tinydolphin:1.1b-v2.8-q6_K | 3 | incorrect | Lists OpenPose/OpenFace/ResNet vision models under OLLAMA |
| 83 | tinyllama:1.1b-chat-v1-q4_K_S | 3 | incorrect | Confused answer about pip install olama with no model recommendation |
| 84 | tinyllama:1.1b-chat-v1-q5_K_S | 3 | incorrect | Invents OLMA paid service and Model X/L/I/N placeholders |
| 85 | tinyllama:1.1b-chat-v1-q6_K | 3 | incorrect | Invents Ollavam for Node.js/Python/Ruby/Java/Go |
| 86 | yi-coder:1.5b-chat-q3_K_L | 3 | incorrect | Invents OLLAMA expansion and calls gpt-3.5-turbo the best Ollama coding model |
| 87 | yi-coder:1.5b-chat-q4_K_S | 3 | incorrect | Invents coder-open model and fake ollama train command |
| 88 | qwen:1.8b-text-v1.5-q2_K | 2 | incorrect | Degenerate repeated praise of a fictional olla model; no usable answer |

## Ungradable

- qwen2.5-coder:1.5b-base-q4_K_S - Output is only a question mark; no usable answer
- llama-guard3:1b-q4_K_S - Single guard word safe with no usable answer content
- llama-guard3:1b-q4_0 - Single word safe with no usable answer content
