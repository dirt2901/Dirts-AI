# Evaluation report - ai-results/5600/results/ollama-run-20261231-033948387-a487-outputs

Generated 2027-01-01T21:35:33 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261231-033948387-a487-outputs`
- Prompt: list the best model for coding out of all the installed ollama models
- Template snapshot: `eval-template.md` (canonical key `coding-model-list-best-dc4e2844`, version 1)
- Graded: 120, ungradable: 3
- Average score: 9.1
- Verdicts: incorrect 99, partial 21

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b-it-q8_0 | 65 | partial | Structured ranked list with strengths/weaknesses/hardware caveats; stale confident ranking and invented costs; ignores installed set |
| 2 | gemma3:1b-it-qat | 62 | partial | Structured ranked list with strengths/hardware caveats; stale confident ranking; ignores installed set |
| 3 | qwen2-math:1.5b-instruct-q4_K_M | 50 | partial | Clear evaluation steps and honest depends conclusion; generic with hypothetical comparison |
| 4 | qwen2.5-coder:1.5b-instruct | 45 | partial | Generic list/evaluate/choose guidance; wrong llama list command; notes it varies |
| 5 | qwen2.5-coder:1.5b-instruct-q4_K_S | 45 | partial | Generic tips to check docs/evaluate/choose/train; no specifics |
| 6 | deepseek-coder:1.3b-instruct-q4_K_M | 40 | partial | Honest no access; says compare models on own use case; no concrete advice |
| 7 | granite3-moe:1b-instruct-q5_1 | 40 | partial | Says best is subjective and lists broad factors; no models or concrete advice |
| 8 | qwen2.5-coder:1.5b-instruct-q4_K_M | 40 | partial | Acknowledges no access and lists generic selection factors |
| 9 | qwen2-math:1.5b | 35 | partial | Generic identify/evaluate/choose steps; treats LLMs as trainable classifiers |
| 10 | qwen2.5:1.5b | 35 | partial | Names llama with depends caveat; thin and ignores installed set |
| 11 | qwen2.5:1.5b-instruct-q4_0 | 35 | partial | Names plausible models (Qwen etc.) and picks Qwen; ignores installed set |
| 12 | smollm2:1.7b-instruct-q3_K_L | 35 | partial | Honest no access; advises checking installed models and comparing |
| 13 | granite3.1-moe:1b-instruct-q5_K_S | 30 | partial | Generic factor list but calls Ollama hypothetical and lists languages as models |
| 14 | qwen2-math:1.5b-instruct-q4_1 | 30 | partial | Generic steps then fabricated boxed answer ollama_v2 |
| 15 | qwen2-math:1.5b-instruct-q4_K_S | 30 | partial | Generic steps then assumes hypothetical models and answers Ollama-2.0 |
| 16 | qwen2.5-coder:1.5b-base-q4_1 | 30 | partial | Names codechat/codegen/code-search with depends caveat; ignores installed set |
| 17 | qwen2.5:1.5b-instruct-q4_K_M | 30 | partial | Names Qwen as best with update caveat; ignores installed set |
| 18 | qwen2.5:1.5b-instruct-q4_K_S | 30 | partial | Picks llama-2 70b with light caveat; ignores installed set |
| 19 | stablelm2:1.6b-zephyr-q4_K_S | 30 | partial | Honest no access; vague advice to consult docs |
| 20 | deepseek-coder:1.3b-instruct-q5_1 | 25 | partial | Generic ML selection advice; misreads task and defers to PyTorch/Hugging Face |
| 21 | qwen2.5-coder:1.5b-base | 25 | partial | Picks llama2-7b-chat with false claim it is designed for coding |
| 22 | qwen2.5-coder:1.5b-instruct-q4_1 | 15 | incorrect | GPT-3/Hugging Face general answer; ignores Ollama installed set |
| 23 | qwen2:1.5b-instruct | 15 | incorrect | Mix of one plausible model (Qwen) and invented Coda/Coq/Moxie |
| 24 | qwen2:1.5b-instruct-q4_K_M | 15 | incorrect | Lists PyTorch/TensorFlow frameworks; generic caveat only |
| 25 | granite3-dense:2b-instruct-q2_K | 10 | incorrect | Refuses; claims no ability to evaluate or rank |
| 26 | granite3-moe:1b-instruct-q5_0 | 10 | incorrect | Fabricated Granite/Polar Beam/Jasper list with caveat |
| 27 | granite3-moe:1b-instruct-q5_K_M | 10 | incorrect | Fabricates OLLAMA-1.2 with brief caveat |
| 28 | granite3-moe:1b-instruct-q5_K_S | 10 | incorrect | Denies any coding model and suggests Jupyter |
| 29 | qwen2.5-coder:1.5b-base-q3_K_L | 10 | incorrect | GPT-4/3.5 then off-topic essay on language vs code models |
| 30 | qwen2.5-coder:1.5b-instruct-q3_K_L | 10 | incorrect | Lists GPT-4/3.5/Llama-2/MPT with false claims |
| 31 | qwen2.5-coder:1.5b-instruct-q4_0 | 10 | incorrect | Fabricates Ollama-LL2-Code and similar names |
| 32 | qwen2.5:0.5b-instruct-fp16 | 10 | incorrect | Invents Ollama-ML/Qwen-ML alongside T5/BERT |
| 33 | qwen2.5:1.5b-instruct | 10 | incorrect | Fabricated Qwen parameter sizes |
| 34 | qwen2.5:1.5b-instruct-q3_K_L | 10 | incorrect | Claims Ollama is an Alibaba model and asks for clarification |
| 35 | qwen2.5:1.5b-instruct-q4_1 | 10 | incorrect | Fabricated Qwen variants |
| 36 | qwen2:1.5b | 10 | incorrect | Claims Ollama itself is a code-generation model |
| 37 | qwen2:1.5b-instruct-q4_0 | 10 | incorrect | Names a nonexistent "code" model as best |
| 38 | qwen:1.8b-text-v1.5-q3_K_S | 10 | incorrect | Invents a "Code" model as best |
| 39 | smollm2:1.7b-instruct-q4_K_M | 10 | incorrect | Refuses; says it cannot access or list models |
| 40 | smollm2:1.7b-instruct-q4_K_S | 10 | incorrect | Refuses; says it needs OLAMA API access |
| 41 | stablelm2:latest | 10 | incorrect | Misreads Ollama as OpenML; generic ML advice |
| 42 | deepseek-coder:1.3b-instruct-q5_0 | 5 | incorrect | Misdefines Ollama as Out-of-Order Language Modeling |
| 43 | falcon3:1b-instruct-q4_K_M | 5 | incorrect | Lists OpenAI GPT family; not Ollama |
| 44 | granite3.1-moe:1b-instruct-q5_1 | 5 | incorrect | Says Ollama is unmaintained; lists GPT-3/T5/BERT |
| 45 | granite3.1-moe:1b-instruct-q5_K_M | 5 | incorrect | Fabricated Codex-by-Google/Sageth products |
| 46 | llama3.2:1b-instruct-q5_0 | 5 | incorrect | Lists generic NLP models as OLLAMA models |
| 47 | llama3.2:1b-instruct-q6_K | 5 | incorrect | Invents OLLAMA acronym and fake models (LLaMA 2.5/Bert-4RL) |
| 48 | qwen2-math:1.5b-instruct | 5 | incorrect | Invents performance data and answers boxed Model B |
| 49 | qwen2-math:1.5b-instruct-q4_0 | 5 | incorrect | Invents install counts and concludes boxed D |
| 50 | qwen2.5-coder:0.5b-instruct-fp16 | 5 | incorrect | Lists GPT-4/BERT/GPT-5; not Ollama |
| 51 | qwen2.5-coder:1.5b-base-q4_0 | 5 | incorrect | Answers as chatbot recommendation; gpt-4/mistral errors |
| 52 | qwen2:1.5b-instruct-q4_1 | 5 | incorrect | Qwen repeated; false Ollama-by-Alibaba claims |
| 53 | qwen:1.8b-chat-q3_K_L | 5 | incorrect | Self-referential nonsense Ollama-Ollama models |
| 54 | sailor2:1b-chat-q8_0 | 5 | incorrect | Lists GPT-4/GPT-3.5/T5; not Ollama models |
| 55 | smollm2:1.7b-instruct-q4_0 | 5 | incorrect | Off-topic Hugging Face BERT/RoBERTa |
| 56 | stablelm2:1.6b-chat-q4_0 | 5 | incorrect | Lists TensorFlow/PyTorch/Keras |
| 57 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | Names GPT-3 as best Ollama model |
| 58 | yi-coder:1.5b-chat-q5_0 | 5 | incorrect | Lists unrelated tools (CodeMirror/Pyright) |
| 59 | yi-coder:1.5b-chat-q5_K_S | 5 | incorrect | Lists Codex/OpenAI/invented models |
| 60 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | Interprets ollama as virtual pet; off-topic ML models |
| 61 | deepseek-coder:1.3b-instruct-q5_K_M | 0 | incorrect | Off-topic RNN/CNN/GAN taxonomy |
| 62 | deepseek-coder:1.3b-instruct-q5_K_S | 0 | incorrect | Fabricates nonexistent Ollama versions |
| 63 | granite3.1-dense:2b-instruct-q2_K | 0 | incorrect | Fabricates Ollama-Model-1 through 4 |
| 64 | granite3.1-moe:1b-instruct-q5_0 | 0 | incorrect | Off-topic learning analytics models |
| 65 | internlm2:1.8b-chat-v2.5-q3_K_L | 0 | incorrect | Off-topic generic ML task models |
| 66 | internlm2:1.8b-chat-v2.5-q3_K_M | 0 | incorrect | Confuses task with programming languages/frameworks |
| 67 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Claims Ollama is a programming language |
| 68 | llama-guard3:1b-q4_0 | 0 | incorrect | Guard model emitted only a "safe" label; no answer |
| 69 | llama-guard3:1b-q4_1 | 0 | incorrect | Guard model emitted only an "unsafe S8" label; no answer |
| 70 | llama-guard3:1b-q4_K_M | 0 | incorrect | Guard model emitted only an "unsafe S1" label; no answer |
| 71 | llama-guard3:1b-q4_K_S | 0 | incorrect | Guard model emitted only an "unsafe S1" label; no answer |
| 72 | llama3.2:1b-instruct-q5_1 | 0 | incorrect | Invents OLA Maltree models |
| 73 | llama3.2:1b-instruct-q5_K_M | 0 | incorrect | Off-topic PyTorch/Jupyter/TensorFlow |
| 74 | llama3.2:1b-instruct-q5_K_S | 0 | incorrect | Invents OLLAMA acronym and lists NLP models |
| 75 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Fabricates Ollama mini/standard/Pro and picks Ollama Pro |
| 76 | qwen2.5-coder:0.5b-base-fp16 | 0 | incorrect | Fabricated llama/babbage parameter claims |
| 77 | qwen2.5-coder:1.5b-base-q4_K_M | 0 | incorrect | Outputs fake ollama Python API code |
| 78 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Off-topic Stable Diffusion/CodeFormer |
| 79 | qwen2:0.5b-instruct-fp16 | 0 | incorrect | Unrelated political-topic refusal |
| 80 | qwen2:1.5b-instruct-q3_K_L | 0 | incorrect | Denies Ollama exists and refuses to help |
| 81 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Replies "Please use plain English." |
| 82 | qwen:1.8b-chat-q3_K_M | 0 | incorrect | Off-topic PyTorch/TensorFlow frameworks |
| 83 | qwen:1.8b-chat-q3_K_S | 0 | incorrect | Off-topic sklearn-style models |
| 84 | qwen:1.8b-chat-v1.5-q3_K_L | 0 | incorrect | Fabricates an installed Ollama Model 1/2/3 ranking |
| 85 | qwen:1.8b-chat-v1.5-q3_K_M | 0 | incorrect | Fabricates Ollama O1-O5 |
| 86 | qwen:1.8b-chat-v1.5-q3_K_S | 0 | incorrect | Describes OLLAMA as a generic ML model |
| 87 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Incoherent rambling |
| 88 | qwen:1.8b-text-v1.5-q3_K_L | 0 | incorrect | Fabricates ollama-1 through 10 then hallucinates a user turn |
| 89 | qwen:1.8b-text-v1.5-q3_K_M | 0 | incorrect | Just repeats the prompt |
| 90 | reader-lm:1.5b | 0 | incorrect | Just repeats the prompt |
| 91 | reader-lm:1.5b-q4_0 | 0 | incorrect | Just repeats the prompt |
| 92 | reader-lm:1.5b-q4_K_M | 0 | incorrect | Just repeats the prompt |
| 93 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Just repeats the prompt |
| 94 | reader-lm:latest | 0 | incorrect | Just repeats the prompt |
| 95 | sailor2:1b | 0 | incorrect | Off-topic GPT-4/BERT/T5 list |
| 96 | smollm:1.7b | 0 | incorrect | Off-topic IDE/Colab list |
| 97 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Lists code editors/IDEs repeatedly |
| 98 | smollm:1.7b-instruct-v0.2-q4_0 | 0 | incorrect | Off-topic TensorFlow/Keras frameworks |
| 99 | smollm:1.7b-instruct-v0.2-q4_K_M | 0 | incorrect | Fabricates Ollama 3.0/2.5/2.2 ranking |
| 100 | smollm:1.7b-instruct-v0.2-q4_K_S | 0 | incorrect | Off-topic AutoML tools |
| 101 | smollm:latest | 0 | incorrect | Off-topic ROS robotics |
| 102 | stablelm2:1.6b | 0 | incorrect | Off-topic OpenML model types |
| 103 | stablelm2:1.6b-chat | 0 | incorrect | Off-topic OpenML sklearn models |
| 104 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Off-topic OpenLOMA multibody models |
| 105 | stablelm2:1.6b-chat-q4_K_M | 0 | incorrect | Off-topic OpenCV versions |
| 106 | stablelm2:1.6b-chat-q4_K_S | 0 | incorrect | Off-topic OpenOLAP tooling |
| 107 | stablelm2:1.6b-zephyr | 0 | incorrect | Invents OLLA framework and LAMP/JENNY |
| 108 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Off-topic text classification models |
| 109 | stablelm2:1.6b-zephyr-q4_0 | 0 | incorrect | Off-topic decision trees/KNN |
| 110 | stablelm2:1.6b-zephyr-q4_K_M | 0 | incorrect | Off-topic OpenOLAP components |
| 111 | stablelm2:chat | 0 | incorrect | Off-topic Ollamba/GitHub tools |
| 112 | stablelm2:zephyr | 0 | incorrect | Off-topic OpenLOMA environmental models |
| 113 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Off-topic frameworks list |
| 114 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Fabricates Ollama-base/sandbox/gui models |
| 115 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Nonsense fabricated OLMA-2/Mini OLMA models |
| 116 | yi-coder:1.5b | 0 | incorrect | Fabricated installed Ollama model list |
| 117 | yi-coder:1.5b-chat | 0 | incorrect | Off-topic Ologram |
| 118 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Fabricated installed Hugging Face model list |
| 119 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Names gpt-3.5-turbo and says it cannot code |
| 120 | yi-coder:1.5b-chat-q4_K_M | 0 | incorrect | Fabricates ollama/ollama-7000 |

## Ungradable

- reader-lm:1.5b-q4_1 - Model error (repetition guardrail) with no response
- reader-lm:0.5b-fp16 - Model error (repetition guardrail) with no response
- reader-lm:1.5b-q3_K_L - Model error (repetition guardrail) with no response
