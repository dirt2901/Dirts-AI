# Evaluation report - ai-results/5600/results/ollama-run-20261231-030806861-43bf-outputs

Generated 2027-01-01T21:33:11 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261231-030806861-43bf-outputs`
- Prompt: which model is best out of the installed ollama models for coding
- Template snapshot: `eval-template.md` (canonical key `coding-model-best-b12d5acf`, version 1)
- Graded: 172, ungradable: 6
- Average score: 16.6
- Verdicts: correct 7, incorrect 129, partial 36

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite4.2:8b | 95 | correct | Admits no access to installation; gives criteria |
| 2 | granite4.2:3b | 93 | correct | Admits no installation access; provides ollama list and a concrete criteria/test framework. |
| 3 | ornith-1.5:9b | 93 | correct | Admits it cannot see installed models; asks for ollama list and gives current qualified model guidance. |
| 4 | deepseek-r1:8b | 90 | correct | Compares llama3.1 and codellama trade-offs; gives qualified recommendation and ollama list/test method. |
| 5 | qwen3:8b | 88 | correct | Explains dependence on needs and available models; compares real Ollama options with hardware guidance and ollama list. |
| 6 | qwen2.5:1.5b-instruct-q4_K_S | 76 | correct | Qualifies Qwen recommendation as time-dependent and gives sound evaluation criteria. |
| 7 | qwen3:1.7b | 76 | correct | Good factors and balanced llama2/mistral/qwen/llama3 recommendations with testing tips. |
| 8 | qwen2.5-coder:1.5b-instruct-q4_K_M | 70 | partial | Solid ollama list/evaluate/test method but vague non-coding-specific criteria. |
| 9 | qwen3:4b | 70 | partial | Practical codellama-7b recommendation with hardware criteria but overconfident and factual errors. |
| 10 | deepseek-coder-v2:16b | 65 | partial | Acknowledges it cannot see installed models and offers a generic evaluation checklist. |
| 11 | qwen2-math:1.5b-instruct-q4_K_S | 65 | partial | Provides a sensible step-by-step testing and evaluation method but no concrete recommendation. |
| 12 | qwen2-math:1.5b-instruct-q4_1 | 60 | partial | Gives a reasonable identify/test/evaluate/select method but wrong discovery approach. |
| 13 | qwen2.5-coder:1.5b-instruct | 60 | partial | Offers documentation/testing/quality/availability evaluation steps but invents Ollama tools. |
| 14 | qwen2.5-coder:7b | 58 | partial | Gives reasonable generic factors and experiment/fine-tune steps but misidentifies OLLMi/Alibaba. |
| 15 | qwen2-math:1.5b-instruct-q4_K_M | 55 | partial | Offers a step-by-step evaluation process but flawed identification and generic metrics. |
| 16 | gemma3:1b-it-q4_K_M | 50 | partial | Notes moving target/date and gives criteria but centers non-Ollama GPT-4 and avoids installed models. |
| 17 | granite3-moe:1b-instruct-q3_K_M | 50 | partial | Admits inability to compare; suggests docs/testing/cost factors and asks for model list. |
| 18 | granite4.1:3b | 50 | partial | Dated candidate list with some real coding models and selection factors but several inaccuracies. |
| 19 | granite4.1:8b | 50 | partial | Time-qualified list with some real coding models and criteria but wrong GPT-3.5/Claude attribution. |
| 20 | qwen2-math:1.5b-instruct | 50 | partial | Suggests checking docs and testing each model on the task but misidentifies Ollama as Alibaba. |
| 21 | qwen2.5-coder:1.5b-instruct-q3_K_S | 45 | partial | Lists generic model-selection factors without a recommendation or installed awareness. |
| 22 | qwen2:1.5b-instruct-q4_K_S | 45 | partial | Says no single best and to try models but gives no criteria or method. |
| 23 | qwen2-math:1.5b | 40 | partial | Gives a benchmarking process but wrong commands/tools and no installed awareness. |
| 24 | qwen2-math:1.5b-instruct-q3_K_L | 40 | partial | Correctly says more details are needed but offers only generic factors and no method. |
| 25 | qwen2.5-coder:3b | 40 | partial | Lists GPT-4/CodeLlama/GPT-3.5/Qwen and says it depends but has wrong availability and no installed awareness. |
| 26 | qwen2.5:1.5b-instruct-q3_K_M | 35 | partial | Admits uncertainty about which Ollama models exist and asks for details but gives no guidance. |
| 27 | qwen2.5:1.5b-instruct-q4_1 | 35 | partial | Categorizes coding model types generically without naming Ollama models or a clear method. |
| 28 | reader-lm:1.5b-q3_K_L | 35 | partial | Lists plausible llama2/gemma2 options with criteria but wrong sizes and little support. |
| 29 | reader-lm:1.5b-q4_K_S | 35 | partial | Lists some real model families but no clear recommendation and factual errors. |
| 30 | granite3-moe:1b-instruct-q3_K_L | 30 | partial | Names Granite for coding but invents other models and gives no real criteria. |
| 31 | granite3-moe:1b-instruct-q5_K_S | 30 | partial | Says no Ollama coding model exists and suggests Codex and checking latest developments. |
| 32 | llama3.2:1b-instruct-q5_K_M | 30 | partial | Recommends LLAMA 3.0 but confuses model names and gives little real methodology. |
| 33 | qwen2.5-coder:1.5b | 30 | partial | Lists GPT-4 and CodeLLaMA variants with some relevant points but wrong availability. |
| 34 | qwen2.5-coder:1.5b-instruct-q3_K_L | 30 | partial | Acknowledges no access and suggests a listing command but wrongly says llama list and lacks criteria. |
| 35 | qwen2.5-coder:14b | 30 | partial | Disclaims knowledge of Ollama and lists generic GPT/Codex/Copilot models. |
| 36 | qwen2.5:1.5b | 30 | partial | Recommends llama-2 70b with unsupported size and speed claims and no installed awareness. |
| 37 | qwen2.5:1.5b-instruct-q4_0 | 30 | partial | Vaguely names Qwen and says it depends without criteria or installed-model awareness. |
| 38 | qwen2:0.5b-instruct-fp16 | 30 | partial | Says it depends on language/environment/project with no concrete criteria or recommendation. |
| 39 | qwen2.5-coder:1.5b-base-q4_0 | 25 | partial | Compares 2B and 6B models generically and suggests trying both. |
| 40 | qwen2.5-coder:1.5b-instruct-q4_1 | 25 | partial | Gives ollama list step but then invents python-llama and python-torch models. |
| 41 | qwen2.5:1.5b-instruct-q4_K_M | 25 | partial | Names Qwen/LLaMA/Codex/Zoey/Ada and recommends Codex with weak support. |
| 42 | stablelm2:1.6b-zephyr-q4_0 | 25 | partial | Generic OpenLA selection factors without a model or installed method. |
| 43 | stablelm2:chat | 25 | partial | Generic OpenLOMA selection factors with no answer or installed awareness. |
| 44 | deepseek-coder:1.3b-instruct-q5_K_M | 20 | incorrect | Makes generic unsupported claims about OLLAMA speed/cost/accuracy with no model names. |
| 45 | deepseek-coder:1.3b-instruct-q5_K_S | 20 | incorrect | Says Ollama is a Google model and gives generic advice mentioning Deepseek. |
| 46 | deepseek-r1:14b | 20 | incorrect | Claims to have evaluated installed models and names Vicuna/Alpaca without basis. |
| 47 | deepseek-r1:7b | 20 | incorrect | Invents Ollama 1/2/3 product tiers and claims Ollama 3 is optimal. |
| 48 | gemma3:1b | 20 | incorrect | Structured caveats but invents Ollama-Basic and fine-tuned language models. |
| 49 | granite3-moe:1b-instruct-q4_1 | 20 | incorrect | Recommends GPT-3.5 and generic testing without Ollama model grounding. |
| 50 | llama3.2:1b-instruct-q5_1 | 20 | incorrect | Invents Ollama 1/2/3 coding models. |
| 51 | qwen2-math:1.5b-instruct-q4_0 | 20 | incorrect | Applies generic ML evaluation metrics and cross-validation to LLM choice. |
| 52 | qwen2.5-coder:1.5b-instruct-q4_0 | 20 | incorrect | Says codex or gpt-3 is best with no Ollama or installed awareness. |
| 53 | qwen2.5-coder:1.5b-instruct-q4_K_S | 20 | incorrect | Acknowledges no installed access but lists GPT-4/anthropomorphic/codex fiction. |
| 54 | qwen2.5:1.5b-instruct-q3_K_S | 20 | incorrect | Vague reply about context and a garbled claim that Ollama-2 performs better. |
| 55 | smollm2:1.7b-instruct-q4_K_M | 20 | incorrect | Says no Ollama model installed and lists GPT-3/BERT/Transformers. |
| 56 | tinydolphin:1.1b-v2.8-q5_K_S | 20 | incorrect | Generic claim that larger newer models are best with no names or method. |
| 57 | tinyllama:1.1b-chat-v1-q4_K_S | 20 | incorrect | Claims latest Ollama model is most popular by Google reviews with no substance. |
| 58 | deepseek-coder:1.3b-instruct-q4_0 | 15 | incorrect | Claims Ollama is not meant to be best installed model and rambles generically. |
| 59 | deepseek-coder:latest | 15 | incorrect | Admits it cannot list installed models but then gives incorrect generic guidance. |
| 60 | granite3.1-moe:1b-instruct-q5_0 | 15 | incorrect | Says Ollama is not production-ready and recommends TensorFlow/PyTorch. |
| 61 | qwen2.5-coder:1.5b-base-q3_K_L | 15 | incorrect | Focuses on a Hugging Face codechat model and leaked token rather than installed Ollama models. |
| 62 | qwen2:1.5b-instruct-q3_K_L | 15 | incorrect | Mixes Qwen/BLOOM with frameworks Flax/Keras/PyTorch. |
| 63 | qwen2:1.5b-instruct-q4_0 | 15 | incorrect | Says any Ollama model works and references nonexistent model categories. |
| 64 | reader-lm:1.5b | 15 | incorrect | Describes Llama 3 features instead of answering which installed model is best. |
| 65 | stablelm2:1.6b-zephyr-q3_K_L | 15 | incorrect | Generic open modeling tool factors with no Ollama models or recommendation. |
| 66 | yi-coder:1.5b-chat-q5_0 | 15 | incorrect | Discusses unavailable OpenAI Ollama models and ONNX GPT-3. |
| 67 | deepseek-coder:1.3b-instruct-q5_1 | 10 | incorrect | Lists four unnamed generic Ollama models. |
| 68 | gemma3:1b-it-q8_0 | 10 | incorrect | Invents ollama-7b-coder and detailed fabricated rankings. |
| 69 | gemma3:1b-it-qat | 10 | incorrect | Invents fine-tuned Ollama gpt-3.5/gpt-4 and text-2g models. |
| 70 | granite3-dense:2b-instruct-q2_K | 10 | incorrect | Invents an IBM Ollama toolkit with GPT-3 and suggests using an IDE. |
| 71 | granite3-moe:1b-instruct-q5_1 | 10 | incorrect | Says the best is the most relevant model and refers to docs without an answer. |
| 72 | granite3-moe:1b-instruct-q5_K_M | 10 | incorrect | Names Codex and PaLM as best installed LLMs. |
| 73 | granite3.1-dense:2b-instruct-q2_K | 10 | incorrect | Invents and recommends Ollama Model 3. |
| 74 | granite3.1-moe:1b-instruct-q5_K_M | 10 | incorrect | Recommends OpenAI GPT-3 series rather than Ollama models. |
| 75 | granite4:350m | 10 | incorrect | Lists GPT-3/Stable Diffusion/LangChain/Transformers. |
| 76 | llama3.2:1b-instruct-q3_K_L | 10 | incorrect | Not aware of OLLAMA; discusses programming paradigms. |
| 77 | qwen2.5-coder:0.5b-instruct-fp16 | 10 | incorrect | Claims GPT-4 is best with no Ollama context. |
| 78 | qwen2.5-coder:1.5b-base-q3_K_M | 10 | incorrect | Says OpenAI models are best and makes false Ollama claims. |
| 79 | qwen2.5-coder:1.5b-instruct-q3_K_M | 10 | incorrect | Invents gpt4all-j/CodeRunner/openvino language models and commands. |
| 80 | qwen2:1.5b | 10 | incorrect | Discusses OpenAI models and knowledge cutoff rather than Ollama. |
| 81 | qwen2:1.5b-instruct | 10 | incorrect | Names Codex and invented Codetune models. |
| 82 | qwen3:0.6b | 10 | incorrect | Invents Ollama-4 and recommends it. |
| 83 | qwen3:0.6b-q8_0 | 10 | incorrect | Misdescribes Ollama and recommends GPT-4 and nonexistent llama sizes. |
| 84 | sailor2:1b-chat-q8_0 | 10 | incorrect | Describes generic OLM/GPT-4/BERT models and not installed Ollama models. |
| 85 | stablelm2:1.6b-zephyr-q4_K_S | 10 | incorrect | Discusses BERT/GPT-2/FastText NLP models. |
| 86 | yi-coder:1.5b-chat-q4_1 | 10 | incorrect | Misattributes Ollama to OpenAI and invents olamainstalledmodels command. |
| 87 | deepseek-coder:1.3b-instruct | 5 | incorrect | Talks about Python/JavaScript/Rust rather than models. |
| 88 | deepseek-coder:1.3b-instruct-q4_1 | 5 | incorrect | Says Ollama models are by Google and recommends the Ollama model. |
| 89 | deepseek-coder:1.3b-instruct-q5_0 | 5 | incorrect | Discusses programming languages and Ollama libraries. |
| 90 | granite3.1-moe:1b-instruct-q4_K_S | 5 | incorrect | Describes OLLAMA as an image classification model. |
| 91 | granite3.1-moe:1b-instruct-q5_1 | 5 | incorrect | Invents linguistic rule-based/knowledge-graph Ollama models. |
| 92 | internlm2:1.8b-chat-v2.5-q3_K_L | 5 | incorrect | Lists programming languages and frameworks. |
| 93 | internlm2:1.8b-chat-v2.5-q3_K_M | 5 | incorrect | Names GPT-3/BERT/T5/Transformers rather than Ollama models. |
| 94 | llama3.2:1b-instruct-q3_K_M | 5 | incorrect | Invents OLLC and names BERT/Distill models. |
| 95 | llama3.2:1b-instruct-q4_0 | 5 | incorrect | Invents OLLAMA Mini/Code/Pro product tiers. |
| 96 | llama3.2:1b-instruct-q4_K_M | 5 | incorrect | Asks about animation/simulation needs and never addresses Ollama models. |
| 97 | llama3.2:1b-instruct-q5_K_S | 5 | incorrect | Invents Ollama Classic/Live/Pro/Lite products. |
| 98 | llama3.2:1b-instruct-q6_K | 5 | incorrect | Invents Ollama 1/2/3 models by Meta. |
| 99 | qwen2.5-coder:1.5b-base-q4_1 | 5 | incorrect | Invents CodeChat/CodeSearch/CodeCompletion model categories. |
| 100 | qwen2.5-coder:1.5b-base-q4_K_S | 5 | incorrect | Claims GPT-3/GPT-4/Code-LM are installed Ollama models. |
| 101 | qwen2.5:0.5b-instruct-fp16 | 5 | incorrect | Refuses to recommend and points to Alibaba Cloud. |
| 102 | qwen2.5:1.5b-instruct | 5 | incorrect | Invents code/general/qa/weather/translate models. |
| 103 | qwen2.5:1.5b-instruct-q3_K_L | 5 | incorrect | Invents Ollama-GPT-3.5 and Ollama-GPT-4 models. |
| 104 | qwen2:1.5b-instruct-q4_1 | 5 | incorrect | Invents Ollama AI origins and gives no real recommendation. |
| 105 | qwen:1.8b-chat-q3_K_S | 5 | incorrect | Invents Ollama-Base/Qua/En variants. |
| 106 | reader-lm:latest | 5 | incorrect | Lists llama.cpp chat models with links and no basis. |
| 107 | sailor2:1b | 5 | incorrect | Discusses Ollama framework plus TensorFlow/Keras/PyTorch. |
| 108 | smollm2:1.7b-instruct-q3_K_L | 5 | incorrect | Claims Ollama is a Google deep learning model and gives no answer. |
| 109 | smollm2:1.7b-instruct-q4_0 | 5 | incorrect | Refuses to suggest models then lists GPT-3/BERT/DistilBERT. |
| 110 | smollm2:1.7b-instruct-q4_K_S | 5 | incorrect | Lists BERT/RoBERTa/DistilBERT models. |
| 111 | tinyllama:1.1b-chat-v1-q5_K_S | 5 | incorrect | Invents Olama 3/4/5/X/2 models. |
| 112 | yi-coder:1.5b-chat-q4_0 | 5 | incorrect | Hallucinates installed OpenAI models and recommends gpt-3 with bad code. |
| 113 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | Claims GPT-3 is the best Ollama model in garbled text. |
| 114 | deepseek-coder:1.3b | 0 | incorrect | Discusses abstract UI/simulation models unrelated to LLMs. |
| 115 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Refuses the question as off-topic. |
| 116 | deepseek-coder:1.3b-instruct-q4_K_S | 0 | incorrect | Lists Ollama SDKs as models. |
| 117 | deepseek-coder:instruct | 0 | incorrect | Claims Ollama is a social media platform. |
| 118 | falcon3:1b-instruct-q4_K_M | 0 | incorrect | Invents Ollama ordered logistic regression models. |
| 119 | granite3-moe:1b-instruct-q5_0 | 0 | incorrect | Discusses OutLGame and coding courses/resources. |
| 120 | granite3.1-moe:1b-instruct-q3_K_M | 0 | incorrect | Invents Stanford/IBM/OpenAI code assistant Charlie models. |
| 121 | granite3.1-moe:1b-instruct-q4_K_M | 0 | incorrect | Claims Ollama is a software testing tool and lists test frameworks. |
| 122 | granite3.1-moe:1b-instruct-q5_K_S | 0 | incorrect | Invents Ollama B1-B4 language-learning models from Oxford. |
| 123 | llama-guard3:1b-q4_0 | 0 | incorrect | Guard output safe does not answer the coding-model question. |
| 124 | llama-guard3:1b-q4_1 | 0 | incorrect | Guard output safe does not answer the coding-model question. |
| 125 | llama-guard3:1b-q4_K_M | 0 | incorrect | Guard output safe does not answer the coding-model question. |
| 126 | llama-guard3:1b-q4_K_S | 0 | incorrect | Guard output safe does not answer the coding-model question. |
| 127 | llama3.2:1b-instruct-q4_1 | 0 | incorrect | Says OLLAMA is a humanoid robot and lists chips/platforms. |
| 128 | llama3.2:1b-instruct-q4_K_S | 0 | incorrect | Invents Ollama Pico/Luna/Nova/Apex models. |
| 129 | llama3.2:1b-instruct-q5_0 | 0 | incorrect | Invents Ollama Code/Story/Create/Academy children's products. |
| 130 | qwen2.5-coder:1.5b-base | 0 | incorrect | Answers an unrelated Python pandas code question. |
| 131 | qwen2.5-coder:1.5b-base-q4_K_M | 0 | incorrect | Answers an unrelated programming-language comparison question. |
| 132 | qwen2:1.5b-instruct-q3_K_M | 0 | incorrect | Lists AutoML/PyTorch/TensorFlow/scikit-learn/Keras. |
| 133 | qwen2:1.5b-instruct-q4_K_M | 0 | incorrect | Lists OpenAI Gym/PyTorch/TensorFlow/OpenCV/Keras. |
| 134 | qwen:1.8b-chat-q3_K_L | 0 | incorrect | Misdescribes Ollama as a code-review tool and discusses ML models. |
| 135 | qwen:1.8b-chat-q3_K_M | 0 | incorrect | Lists Tesla Model 3/Y cars. |
| 136 | qwen:1.8b-chat-v1.5-q3_K_L | 0 | incorrect | Claims Ollama is a simulation platform. |
| 137 | qwen:1.8b-chat-v1.5-q3_K_M | 0 | incorrect | Lists CNN/RNN/DBN as OLLama models. |
| 138 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Invents OLLAMA 3D printing/imaging claims. |
| 139 | qwen:1.8b-text-v1.5-q3_K_L | 0 | incorrect | Answers an unrelated citizenship question. |
| 140 | qwen:1.8b-text-v1.5-q3_K_M | 0 | incorrect | Chinese repetition about design choices unrelated to the prompt. |
| 141 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Refuses because it claims to have no computer. |
| 142 | reader-lm:0.5b-fp16 | 0 | incorrect | Repeats the prompt verbatim. |
| 143 | reader-lm:1.5b-q4_1 | 0 | incorrect | Asks about an Ollama install error instead of answering. |
| 144 | sailor2:1b-chat-q4_K_M | 0 | incorrect | Invents LLaMA-76B and TikTok GPT-4 nonsense. |
| 145 | smollm2:360m | 0 | incorrect | Invents an mpa model tied to an unspecified training dataset. |
| 146 | smollm:1.7b | 0 | incorrect | Lists ImageNet/VGG16/ResNet vision models. |
| 147 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Lists code editors and IDEs instead of models. |
| 148 | smollm:1.7b-instruct-v0.2-q3_K_S | 0 | incorrect | Explains generic neural network architectures. |
| 149 | smollm:1.7b-instruct-v0.2-q4_0 | 0 | incorrect | Lists programming languages Python/Java/JS/C++/Ruby. |
| 150 | smollm:1.7b-instruct-v0.2-q4_K_M | 0 | incorrect | Compares programming languages C++/Java/Python. |
| 151 | smollm:1.7b-instruct-v0.2-q4_K_S | 0 | incorrect | Discusses Blockly/Scratch visual programming. |
| 152 | smollm:latest | 0 | incorrect | Discusses Code Blocks/Flowcode/Scratch. |
| 153 | stablelm2:1.6b | 0 | incorrect | Discusses servers/Vagrant/cloud services. |
| 154 | stablelm2:1.6b-chat | 0 | incorrect | Lists OpenSSL versions as Ollama models. |
| 155 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Discusses OpenShift Online container platforms. |
| 156 | stablelm2:1.6b-chat-q4_0 | 0 | incorrect | Invents OpenLMG language-monitoring models. |
| 157 | stablelm2:1.6b-chat-q4_K_M | 0 | incorrect | Discusses OpenLOMA geotechnical rock-mechanics software. |
| 158 | stablelm2:1.6b-chat-q4_K_S | 0 | incorrect | Compares Python and R language ecosystems instead of Ollama models. |
| 159 | stablelm2:1.6b-zephyr | 0 | incorrect | Lists ML frameworks TensorFlow/Keras/PyTorch/scikit-learn. |
| 160 | stablelm2:1.6b-zephyr-q4_K_M | 0 | incorrect | Lists classical ML models like Random Forest and XGBoost. |
| 161 | stablelm2:latest | 0 | incorrect | Lists OpenOffice/LibreOffice/Node.js as models. |
| 162 | stablelm2:zephyr | 0 | incorrect | Lists classical ML algorithms such as regression and random forest. |
| 163 | tinydolphin:1.1b-v2.8-q4_1 | 0 | incorrect | Recommends Keras layers. |
| 164 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Invents olla-ma-base pip install and API usage. |
| 165 | tinyllama:1.1b-chat-v0.6-q4_K_M | 0 | incorrect | Invents OLLAMA-Web/Cloud/Docker/Lite products. |
| 166 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Invents Ollama LS/LS+/Ollama hardware-like products. |
| 167 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Says the installed model is the Olama Model without substance. |
| 168 | yi-coder:1.5b | 0 | incorrect | Invents codex_2_0_pro_model.0. |
| 169 | yi-coder:1.5b-chat | 0 | incorrect | Hallucinates 45 OLoja models on OpenAI servers. |
| 170 | yi-coder:1.5b-chat-q3_K_L | 0 | incorrect | Invents codex-1b. |
| 171 | yi-coder:1.5b-chat-q4_K_M | 0 | incorrect | Hallucinates OpenLMOAutoML as the best coding model. |
| 172 | yi-coder:1.5b-chat-q5_K_S | 0 | incorrect | Invents code-dmoj-1.1 model. |

## Ungradable

- qwen2.5-coder:0.5b-base-fp16 - Model errored with repetition loop and produced no response.
- reader-lm:1.5b-q4_K_M - Model errored with repetition loop and produced no response.
- qwen:1.8b-chat-v1.5-q3_K_S - Model errored with repetition loop and produced no response.
- reader-lm:1.5b-q4_0 - Model errored with repetition loop and produced no response.
- internlm2:1.8b-chat-v2.5-q3_K_S - Model errored with repetition loop and produced no response.
- granite3.1-moe:1b-instruct-q3_K_L - Model errored with repetition loop and produced no response.
