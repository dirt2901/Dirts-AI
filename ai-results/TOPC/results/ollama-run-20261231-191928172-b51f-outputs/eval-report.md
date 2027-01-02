# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-191928172-b51f-outputs

Generated 2027-01-01T23:21:40 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-191928172-b51f-outputs`
- Prompt: list the best model for coding out of all the installed ollama models
- Template snapshot: `eval-template.md` (canonical key `coding-model-list-best-dc4e2844`, version 1)
- Graded: 52, ungradable: 0
- Average score: 4.9
- Verdicts: incorrect 43, partial 9

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5:1.5b-instruct-q4_K_S | 45 | partial | Caveats no single best and names Qwen, but ignores installed Ollama set and gives thin generic reasoning. |
| 2 | qwen2.5-coder:1.5b-instruct-q3_K_L | 30 | partial | Generic evaluation criteria (benchmarks/performance) but no models or installed-set check. |
| 3 | reader-lm:1.5b-q4_0 | 30 | partial | Ranks real coding models but has no caveats, duplicates, includes GPT-4o, ignores installed set. |
| 4 | llama3.2:1b-instruct-q5_K_S | 25 | partial | Names CodeLlama and advises trying models, but fabricates Ollama-as-model/CodeNLP and ignores installed set. |
| 5 | qwen2-math:1.5b | 25 | partial | Generic steps misframed as ML dataset benchmarking; no models or proper Ollama check. |
| 6 | qwen2.5-coder:1.5b-base-q4_K_S | 25 | partial | Generic 'fine-tuned for coding' criterion but hallucinated model list and no Ollama installed awareness. |
| 7 | qwen2:1.5b-instruct-q3_K_L | 25 | partial | Generic model-selection factors; vague and ignores installed Ollama models. |
| 8 | reader-lm:1.5b | 25 | partial | Names a plausible model but makes a definitive claim with no caveat or installed-set check; not coding-specific. |
| 9 | reader-lm:1.5b-q3_K_L | 25 | partial | Right idea of coding-fine-tuned models, but hallucinated options and ignores Ollama installed set. |
| 10 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | Fabricates Ollama-branded models (Ollama Plus/Sensei/Genius) with no real coding models. |
| 11 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Says prompt unclear and gives generic BERT fine-tuning advice. |
| 12 | deepseek-coder:1.3b-instruct-q5_0 | 0 | incorrect | Nonsense criteria about fewest lines of code/complexity, unrelated to choosing a coding LLM. |
| 13 | deepseek-coder:1.3b-instruct-q5_K_S | 0 | incorrect | Off-topic list of ML architectures (Turing machines, HMMs, RNNs). |
| 14 | granite3-moe:1b-instruct-q5_0 | 0 | incorrect | Wrongly claims GPT-3.5 via Ollama and makes nonsense Stable Diffusion claim. |
| 15 | granite3-moe:1b-instruct-q5_K_S | 0 | incorrect | Misreads Ollama as a programming language and lists Python/R/Julia. |
| 16 | granite3.1-moe:1b-instruct-q5_0 | 0 | incorrect | Fabricates Oxford-Arizona Language Model (OALM) family. |
| 17 | granite3.1-moe:1b-instruct-q5_K_S | 0 | incorrect | Fabricates Ollama Lite/Pro/Core models and wrong implementation details. |
| 18 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Only asks user for the installed model list; no answer. |
| 19 | llama-guard3:1b-q4_0 | 0 | incorrect | Only outputs 'safe'. |
| 20 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs llama-guard 'unsafe S1' nonsense. |
| 21 | llama3.2:1b-instruct-q5_0 | 0 | incorrect | Fabricates OLLA rendering models. |
| 22 | llama3.2:1b-instruct-q5_1 | 0 | incorrect | Fabricates OLLA-M1 to M4 3D-rendering models. |
| 23 | llama3.2:1b-instruct-q5_K_M | 0 | incorrect | Fabricates OLLA Model A/B/C. |
| 24 | qwen2-math:1.5b-instruct | 0 | incorrect | Fabricates Ollama library (Penn/QuAD/Bert) and picks irrelevant QuAD. |
| 25 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Generic steps with bogus security/Python example and arbitrary boxed instance 1. |
| 26 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Off-topic out-of-pocket expenses ML model comparison. |
| 27 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Uses hypothetical Ollama A/B/C instead of real installed models. |
| 28 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Invents code-generator models and lists non-Ollama OpenAI models. |
| 29 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Mostly irrelevant or fabricated list including stable-diffusion-2; ignores installed set. |
| 30 | qwen2.5-coder:1.5b-instruct-q4_0 | 0 | incorrect | Fabricates Ollama ChatGPT/DaVinci/Qwen/CodeXL models. |
| 31 | qwen2.5-coder:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricates OLMAA-1 to OLMAA-5 data-cleaning models. |
| 32 | qwen2.5:1.5b-instruct-q3_K_L | 0 | incorrect | Refuses then invents ollama-base/medium/large models. |
| 33 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Refuses to list and only says it depends. |
| 34 | qwen2:1.5b | 0 | incorrect | Refuses to answer. |
| 35 | qwen2:1.5b-instruct | 0 | incorrect | Lists classical ML algorithms; off-topic. |
| 36 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Claims Ollama is a Java coding library and refuses. |
| 37 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Off-topic image-generation/GAN models. |
| 38 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Gibberish repeated AI-model text. |
| 39 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Only echoes the prompt; no answer. |
| 40 | reader-lm:latest | 0 | incorrect | Only gives an unrelated llama.cpp command. |
| 41 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Lists general non-Ollama models (GPT-3/BERT/etc.) without installed awareness. |
| 42 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Fabricates Hexapod/Nano/Micro/Rigid/Flexi models. |
| 43 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Claims Ollama is a programming language and invents app/serverless models. |
| 44 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Off-topic fabricated OpenLAM imaging tools. |
| 45 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Refuses then fabricates Ollala/Ollama/Ollomomo/Ollonimo models. |
| 46 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Lists programming languages as models; off-topic. |
| 47 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Fabricates OLMAA-1 to OLMAA-4 data-processing models. |
| 48 | yi-coder:1.5b | 0 | incorrect | Lists Hugging Face GPT/CTRL/OPT models and transformers install, not Ollama. |
| 49 | yi-coder:1.5b-chat | 0 | incorrect | Off-topic generic ML/CV/NLP model list (Inception, VGG16, BERT). |
| 50 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Fabricated list of OpenAI models presented as Ollama models. |
| 51 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Wrongly claims GPT-3 is an installed Ollama model. |
| 52 | yi-coder:1.5b-chat-q4_K_S | 0 | incorrect | Fabricates Ollama language-specific models and OpenAI Davinci models. |
