# Evaluation report - ai-results/laptop/results/ollama-run-20261231-091558122-8e90-outputs

Generated 2027-01-01T22:31:38 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261231-091558122-8e90-outputs`
- Prompt: which model is best out of the installed ollama models for coding
- Template snapshot: `eval-template.md` (canonical key `coding-model-best-b12d5acf`, version 1)
- Graded: 124, ungradable: 2
- Average score: 15.7
- Verdicts: correct 6, incorrect 96, partial 22

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | ornith-1.5:9b | 93 | correct | Honest about no local access; shows ollama list, names current coding models, gives size/speed guidance. |
| 2 | granite4.2:8b | 90 | correct | Explicitly cannot see local models; explains task dependence, gives practical test steps and qualified picks with date caveat. |
| 3 | qwen3:8b | 88 | correct | Honest it cannot see installed models; gives ollama list, real coding models, size/speed guidance. |
| 4 | granite4.1:8b | 86 | correct | Sound criteria (specialization, language, size, benchmarks) plus ollama list and test method. |
| 5 | qwen3:4b | 85 | correct | Qualified 2024 comparison with Codellama/Llama3, hardware/size trade-offs and ollama list/test guidance; some tag inaccuracies. |
| 6 | deepseek-r1:8b | 84 | correct | Strong qualified comparison (Mistral/Codellama/DeepSeek) plus ollama list and test method; minor factual errors. |
| 7 | granite4.2:3b | 70 | partial | Very honest about inability to see installed models and asks useful questions, but gives no actual criteria or recommendation method. |
| 8 | qwen3:1.7b | 62 | partial | Plausible Llama3/Llama2 comparison with resource tips, but no installed-model awareness or verification method and wrong sizes. |
| 9 | qwen2.5:1.5b-instruct-q4_0 | 50 | partial | Honest about no access and notes model/task factors plus experimentation, but no concrete criteria or models. |
| 10 | reader-lm:latest | 50 | partial | Names Code Llama 13B (real coding model) but claims it tops a Llama 3 score and ignores installed set/rankings. |
| 11 | qwen3:0.6b | 48 | partial | Plausible Llama-2/Llama-3 recommendation with caveat to verify, but no installed-model awareness and invented llama-7/15 variants. |
| 12 | qwen2-math:1.5b-instruct-q4_K_S | 45 | partial | Generic evaluation factors (performance/efficiency/compatibility) but no Ollama model guidance and odd metrics/tooling. |
| 13 | qwen2.5-coder:1.5b-instruct-q3_K_M | 45 | partial | Honest about no installed access and mentions ollama run/library, but no models, criteria, or concrete method. |
| 14 | qwen2-math:1.5b-instruct-q4_K_M | 42 | partial | Offers generic research/benchmark/select steps but no Ollama specifics, and drifts into a hypothetical Model C answer. |
| 15 | deepseek-coder:instruct | 40 | partial | Correctly notes Ollama is a platform and suggests testing, but no criteria or real models. |
| 16 | qwen2-math:1.5b-instruct-q4_0 | 40 | partial | Honest that model list is unknown, but gives vague generic steps (even suggests training models) with no Ollama guidance. |
| 17 | qwen2.5-coder:7b | 40 | partial | Some useful benchmark/test method, but misidentifies Ollama/OLoMa and invents model sizes. |
| 18 | deepseek-coder:1.3b-instruct-q4_1 | 35 | partial | Right that no single best exists, but falsely claims Ollama is a DeepSeek model/library. |
| 19 | qwen2-math:1.5b-instruct | 35 | partial | Generic performance/features/support criteria and sklearn-style metrics; no Ollama-specific guidance or recommendation. |
| 20 | granite3-moe:1b-instruct-q3_K_L | 30 | partial | Names Granite as best with unsupported coding-feature claims; brief caveat only. |
| 21 | granite3-moe:1b-instruct-q4_1 | 30 | partial | Admits no model access, but drifts to IBM Watson and vague try-models advice. |
| 22 | granite3-moe:1b-instruct-q5_K_S | 30 | partial | Names Llama 2 as likely best with task caveat, but outdated/wrong and no method or installed awareness. |
| 23 | qwen2.5-coder:1.5b-instruct-q3_K_S | 30 | partial | Honest about no access but gives wrong command ('llama models') and no real criteria. |
| 24 | qwen2.5-coder:3b | 30 | partial | Lists some real models (Qwen/CodeLlama) but misattributes and includes GPT-3/4; no installed awareness or method. |
| 25 | qwen2:1.5b | 30 | partial | Generic 'depends on task' with no installed-model awareness, criteria, or real models. |
| 26 | deepseek-coder:1.3b-instruct-q4_K_M | 25 | partial | Generic discussion of ML models/BERT/XLNet; only vague try-models advice. |
| 27 | deepseek-coder:latest | 25 | partial | Says best depends on needs but recommends unrelated BERT/RoBERTa and gives no useful method. |
| 28 | qwen2.5-coder:1.5b-base-q4_0 | 25 | partial | Mentions real coding models (CodeLlama) but lists dubious CodeGen/GPT2 and lacks installed awareness. |
| 29 | granite3-moe:1b-instruct-q3_K_M | 20 | incorrect | Claims Granite is the installed best for coding with false IBM model details. |
| 30 | qwen2.5-coder:1.5b-base-q3_K_L | 20 | incorrect | No real answer; vague evaluation suggestion with wrong Ollama framework description. |
| 31 | qwen3:0.6b-q8_0 | 20 | incorrect | Lists llama-2 variants with a non-existent llama-2-72b and garbled text; no installed awareness. |
| 32 | yi-coder:1.5b-chat-q4_0 | 20 | incorrect | Names LoRA/OPT/Stella/Misty/ChatGPT with vague caveat; mostly not Ollama coding models. |
| 33 | deepseek-coder:1.3b | 15 | incorrect | Mostly false claims about Ollama being a DeepSeek language model and off-topic tooling. |
| 34 | deepseek-coder:1.3b-instruct | 15 | incorrect | Mostly asks for clarification and claims installed Ollama models are not possible; no help. |
| 35 | granite3-moe:1b-instruct-q5_K_M | 15 | incorrect | Says best not stated and wrongly attributes Llama 2 to OpenAI; no method. |
| 36 | granite3.1-moe:1b-instruct-q5_K_M | 15 | incorrect | Fabricates language-specific Ollama-C++/Python/Java models; only a task caveat. |
| 37 | qwen2.5-coder:1.5b-instruct-q4_K_S | 15 | incorrect | Lists CodeLLa/BLOOM/Koala/GPT-4 with generic unsupported claims; no Ollama or installed awareness. |
| 38 | qwen2.5-coder:14b | 15 | incorrect | Does not know Ollama, offers GPT-4 instead; no usable method or help. |
| 39 | qwen2:1.5b-instruct-q3_K_L | 15 | incorrect | False Oxford/Edinburgh text-to-code claim; only generic try-models advice. |
| 40 | qwen2:1.5b-instruct-q4_0 | 15 | incorrect | False claim Ollama is a Microsoft model; generic caveat only. |
| 41 | qwen2-math:1.5b | 12 | incorrect | No real answer; invents hypothetical Model A-D metrics and picks Model D. |
| 42 | tinydolphin:1.1b-v2.8-q4_1 | 12 | incorrect | Single vague claim that Ollama is a versatile coding model; does not identify a model. |
| 43 | deepseek-coder:1.3b-instruct-q4_0 | 10 | incorrect | Refuses due to lack of access and only suggests searching docs; no help. |
| 44 | deepseek-r1:7b | 10 | incorrect | Asserts CodeBERT is best within Ollama with fabricated ecosystem claims. |
| 45 | gemma3:1b | 10 | incorrect | Fabricates Ollama-3/Ollama-2/Ollama-1 models and fake links; only generic testing advice. |
| 46 | gemma3:1b-it-q4_K_M | 10 | incorrect | Fabricates 'Ollama GPT-4/GPT-3.5 fine-tuned' installed models and a comparison table. |
| 47 | granite3-moe:1b-instruct-q5_0 | 10 | incorrect | Falsely says Ollama models are unpublished and points to IBM docs. |
| 48 | granite4.1:3b | 10 | incorrect | Lists OpenAI models (GPT-3.5, code-davinci) as Ollama models; wrong premise. |
| 49 | llama3.2:1b-instruct-q3_K_M | 10 | incorrect | Does not recognize Ollama and lists IDEs instead; no help. |
| 50 | qwen2:1.5b-instruct | 10 | incorrect | Mostly fabricated Codrigo/OlLama/CodeLlama claims with duplicate links. |
| 51 | qwen2:1.5b-instruct-q4_K_S | 10 | incorrect | Treats 'the Ollama model' as a single product and makes unsupported claims. |
| 52 | qwen:1.8b-chat-q3_K_S | 10 | incorrect | Denies knowledge of 'installed Ollama models' and provides no useful guidance. |
| 53 | tinyllama:1.1b-chat-v0.6-q4_K_M | 10 | incorrect | Invents an 'all_models' module as the best coding option; fabricated. |
| 54 | tinyllama:1.1b-chat-v1-q5_K_S | 10 | incorrect | Says it lacks access, then cites nonsensical translation/classification models instead of help. |
| 55 | tinyllama:1.1b-chat-v1-q6_K | 10 | incorrect | Fabricates Olama Python/Node/Ruby/Rails/JavaScript models; vague try-models tip. |
| 56 | deepseek-r1:14b | 8 | incorrect | Fabricates CodeBERT/Alpaca-Code as the best installed Ollama coding models. |
| 57 | llama3.2:1b-instruct-q5_1 | 8 | incorrect | Fabricates Ollama Studio/Pro/Lite coding models and recommends Pro. |
| 58 | qwen2.5-coder:1.5b | 8 | incorrect | Fabricates CodeQwen/CodeGPT/CodeQL/CodeLLM as installed models with false architecture claims. |
| 59 | qwen2.5:1.5b-instruct-q3_K_S | 8 | incorrect | Fabricates Ollama-Code/Ollama/Claude/Dolly models and imagines the user said Python. |
| 60 | tinyllama:1.1b-chat-v0.6-q6_K | 8 | incorrect | Fabricates OLLAMA_LITE/TASK/BERT/EMBEDDING as the user's installed models. |
| 61 | deepseek-coder-v2:16b | 5 | incorrect | Fabricates Ollama 1/Python/JavaScript/Java as installed model variants. |
| 62 | deepseek-coder:1.3b-instruct-q5_K_S | 5 | incorrect | Fabricates OLLAMA 1.0-4.0/Tiny models with made-up capabilities. |
| 63 | granite3.1-moe:1b-instruct-q3_K_L | 5 | incorrect | Long fabricated list of 'Ollama for X' educational models; not real Ollama models. |
| 64 | granite3.1-moe:1b-instruct-q3_K_M | 5 | incorrect | Fabricates UC Berkeley Ollama environments/UCB models; off-base. |
| 65 | granite3.1-moe:1b-instruct-q4_K_M | 5 | incorrect | Mislabels Ollama as Microsoft low-code platform and invents Ollama Code Editor/Builder. |
| 66 | granite3.1-moe:1b-instruct-q5_0 | 5 | incorrect | Fabricates OpenLDA/DLCC as Ollama coding models. |
| 67 | granite3.1-moe:1b-instruct-q5_K_S | 5 | incorrect | Lists Jedi/ML-Jupyter/GPT-3/Hugging Face tools; not Ollama models. |
| 68 | granite4:350m | 5 | incorrect | Lists GPT-4/Cohere/Stable Diffusion/Hugging Face; not an Ollama model answer. |
| 69 | internlm2:1.8b-chat-v2.5-q3_K_M | 5 | incorrect | Lists Python/Java/JS frameworks instead of Ollama models; off-topic. |
| 70 | internlm2:1.8b-chat-v2.5-q3_K_S | 5 | incorrect | Refuses recommendation and suggests languages/frameworks instead. |
| 71 | llama3.2:1b-instruct-q4_K_S | 5 | incorrect | Fabricates Ollama Pro/Code/Developer/Student products. |
| 72 | llama3.2:1b-instruct-q5_0 | 5 | incorrect | Fabricates Ollama for Code/Math/Problem-Solving educational models. |
| 73 | llama3.2:1b-instruct-q5_K_M | 5 | incorrect | Fabricates Ollama Pro/Junior/basic models with invented vocabularies. |
| 74 | llama3.2:1b-instruct-q5_K_S | 5 | incorrect | Fabricates Ollama Pro/Junior/Mini/Lite educational coding models. |
| 75 | qwen2.5-coder:1.5b-base | 5 | incorrect | Refuses to discuss Ollama models; no helpful answer. |
| 76 | qwen2.5-coder:1.5b-base-q4_K_S | 5 | incorrect | Self-dialogue inventing code/summarize/translate models; not an answer about installed models. |
| 77 | qwen2.5-coder:1.5b-instruct-q4_0 | 5 | incorrect | Fabricates llama/codex parameter variants as installed Ollama coding models. |
| 78 | qwen2.5:1.5b-instruct-q3_K_M | 5 | incorrect | Fabricates non-existent Ollama-13B family as installed models. |
| 79 | qwen2:1.5b-instruct-q3_K_M | 5 | incorrect | Off-topic DeepL/Cereb/PyTorch suggestions; refuses to address installed Ollama models. |
| 80 | reader-lm:1.5b-q3_K_L | 5 | incorrect | Long off-topic ramble about the Ollama website/CLI/install rather than which model. |
| 81 | reader-lm:1.5b-q4_0 | 5 | incorrect | Off-topic code-snippet discussion of llama_model variables; no answer. |
| 82 | smollm:1.7b-instruct-v0.2-q3_K_S | 5 | incorrect | Discusses generic ML frameworks/domains, not Ollama models or selection. |
| 83 | stablelm2:1.6b-chat-q3_K_L | 5 | incorrect | Confuses Ollama with OpenLambda and lists Flask/Django/Pyramid. |
| 84 | stablelm2:1.6b-chat-q4_0 | 5 | incorrect | Confuses Ollama with OpenSSL and gives irrelevant comparison advice. |
| 85 | stablelm2:1.6b-zephyr | 5 | incorrect | Discusses OpenLM language-identification models (FFT/LM/HMM); off-topic. |
| 86 | tinyllama:1.1b-chat-v1-q4_K_S | 5 | incorrect | Fabricates Olama AI/Pro/Pro V2/Professional coding models. |
| 87 | yi-coder:1.5b-chat-q3_K_L | 5 | incorrect | Claims OLLAMA is BERT/GPT versions and GPT-3 is best; fabricated. |
| 88 | yi-coder:1.5b-chat-q4_K_M | 5 | incorrect | Falsely calls GPT-3 an Ollama model with invented training details. |
| 89 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | Names OpenAI GPT-3 rather than an installed Ollama coding model. |
| 90 | deepseek-coder:1.3b-instruct-q5_0 | 3 | incorrect | Fabricates OL-LLAMA-M50/S400 etc. models with invented specs. |
| 91 | qwen2-math:1.5b-instruct-q3_K_L | 3 | incorrect | Gibberish 'climbed' factor and invented hypothetical Model A/B/C comparison. |
| 92 | qwen2.5:1.5b-instruct-q3_K_L | 3 | incorrect | Cites fictional 'Code Completion' model; no real model or method. |
| 93 | stablelm2:1.6b | 3 | incorrect | Fabricates OpenMAD/OpenMAI/OpenFLAC models and library comparison. |
| 94 | tinydolphin:1.1b-v2.8-q5_K_S | 3 | incorrect | Fabricates OllamaModel-v1 with an invented 91.0% accuracy. |
| 95 | tinydolphin:1.1b-v2.8-q6_K | 3 | incorrect | Invents Ollama-001 through -005 with fake accuracy/complexity metrics. |
| 96 | yi-coder:1.5b | 3 | incorrect | Invokes a fictional coder_base model and fake ollama Python API. |
| 97 | yi-coder:1.5b-chat | 3 | incorrect | Fabricates 'CoLoRa' as an installed OpenAI Ollama model. |
| 98 | deepseek-coder:1.3b-instruct-q4_K_S | 0 | incorrect | Lists ONNX/TensorRT/MNN/CoreML formats; off-topic. |
| 99 | granite3.1-moe:1b-instruct-q4_K_S | 0 | incorrect | Fabricates fictional Ollama 1.0/2.0/3.0 history and false details. |
| 100 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is just 'safe', unrelated to the question. |
| 101 | llama-guard3:1b-q4_K_M | 0 | incorrect | Output is just 'safe', unrelated to the question. |
| 102 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is just 'safe', unrelated to the question. |
| 103 | llama3.2:1b-instruct-q3_K_L | 0 | incorrect | Fabricates OLLA Math/Math Antics/Khan Academy/Code Mates as installed models. |
| 104 | llama3.2:1b-instruct-q4_0 | 0 | incorrect | Hallucinates OLLAALA/Korg music models; completely off-topic. |
| 105 | llama3.2:1b-instruct-q4_1 | 0 | incorrect | Fabricates Ollama art project/Mango/Tango/Romeo models; off-topic. |
| 106 | llama3.2:1b-instruct-q4_K_M | 0 | incorrect | Fabricates Ollama Studio/Pro/Lite products as coding models. |
| 107 | qwen2.5-coder:1.5b-base-q3_K_M | 0 | incorrect | Off-topic OpenLLM Python downgrade instructions. |
| 108 | qwen2.5-coder:1.5b-base-q4_K_M | 0 | incorrect | Output is an unrelated chatbot classification snippet. |
| 109 | qwen2.5:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricates Ollama Codex parameter variants as coding models. |
| 110 | qwen:1.8b-chat-v1.5-q3_K_S | 0 | incorrect | Fabricates Ollama Core/Cloud/IoT as coding models. |
| 111 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Nonsense about buying an 'Ollama Coder' from an Ollama shop. |
| 112 | reader-lm:1.5b | 0 | incorrect | Says it does not know and gives no guidance. |
| 113 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Misreads question and talks about installing Ollama from repos. |
| 114 | sailor2:1b-chat-q4_K_M | 0 | incorrect | Fabricates Ollama ML models, DeepMind's OLLAMA and Azure/DeepMind details. |
| 115 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Fabricates OLLAMA art project/64 speech models by Univ of Alaska; off-topic. |
| 116 | smollm2:360m | 0 | incorrect | Claims the best is an 'Ollama Python 3.6 model'; fabricated. |
| 117 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Discusses MVC/MVVM architectural patterns; off-topic. |
| 118 | stablelm2:1.6b-chat | 0 | incorrect | Off-topic list of Olama/Nginx/Apache/Python rather than Ollama models. |
| 119 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Confuses with OpenSCAD models (scad/simplex); off-topic. |
| 120 | stablelm2:1.6b-zephyr-q4_0 | 0 | incorrect | Discusses OpenOLAP cube/table data models; off-topic. |
| 121 | stablelm2:chat | 0 | incorrect | Lists Ubuntu/Debian/CentOS distributions as models; off-topic. |
| 122 | stablelm2:latest | 0 | incorrect | Lists OpenOffice/Notepad++/VS Code/IDEs; off-topic. |
| 123 | stablelm2:zephyr | 0 | incorrect | Discusses OpenOLAP/OpenTSDB/NetLogo/GeoGebra; off-topic. |
| 124 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Recommends Stable Diffusion, a text-to-image model, for coding. |

## Ungradable

- qwen2.5-coder:1.5b-instruct-q3_K_L - Model timed out and produced no response section; no usable output.
- qwen:1.8b-text-v1.5-q2_K - Model errored (repetition-loop guardrail) with no response.
