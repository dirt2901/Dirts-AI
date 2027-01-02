# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-022349482-b4fb-outputs

Generated 2027-01-01T23:02:31 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-022349482-b4fb-outputs`
- Prompt: list the best model for coding out of all the installed ollama models
- Template snapshot: `eval-template.md` (canonical key `coding-model-list-best-dc4e2844`, version 1)
- Graded: 50, ungradable: 2
- Average score: 7.8
- Verdicts: incorrect 43, partial 7

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | reader-lm:1.5b-q3_K_L | 60 | partial | Names real coding models like Code Llama but gives thin reasoning and ignores installed set |
| 2 | qwen2-math:1.5b | 45 | partial | Generic evaluation steps with no coding model names or concrete recommendation |
| 3 | qwen2:1.5b-instruct-q4_0 | 45 | partial | Reasonable caveat that no single best exists but no models or selection criteria |
| 4 | qwen2.5-coder:1.5b-instruct-q4_0 | 40 | partial | Correctly suggests ollama list but gives bogus GPT-4 example models and commands |
| 5 | qwen2-math:1.5b-instruct-q4_0 | 35 | partial | Generic evaluation steps with assumed fake versions and no concrete recommendation |
| 6 | qwen2-math:1.5b-instruct | 30 | partial | Generic performance-evaluation steps with incorrect ollama.models() call and no answer |
| 7 | qwen2-math:1.5b-instruct-q3_K_L | 30 | partial | Generic identify-evaluate-choose steps with no actual answer and wrong tooling |
| 8 | granite3-moe:1b-instruct-q5_0 | 10 | incorrect | Discusses GPT-4/Granite vaguely without addressing installed Ollama models |
| 9 | qwen2.5:1.5b-instruct-q3_K_L | 10 | incorrect | Declines to answer and asks for context without useful guidance |
| 10 | qwen2.5:1.5b-instruct-q4_0 | 10 | incorrect | Recommends Claude rather than Ollama models with mostly generic filler |
| 11 | yi-coder:1.5b-chat-q4_K_S | 10 | incorrect | Names Flan-T5 with unsupported claim it is best for coding |
| 12 | granite3-moe:1b-instruct-q5_K_S | 5 | incorrect | Off-topic ramble about IBM and BERT/T5 with no relevant Ollama answer |
| 13 | granite3.1-moe:1b-instruct-q5_K_S | 5 | incorrect | Misidentifies Ollama as Facebook modeling language and lists BERT/Hugging Face |
| 14 | llama3.2:1b-instruct-q5_1 | 5 | incorrect | Refuses specifics and discusses irrelevant Text2Text/Image2Image concepts |
| 15 | qwen2-math:1.5b-instruct-q4_K_S | 5 | incorrect | Hypothetical Model A-D example with invented accuracy scores |
| 16 | qwen2.5-coder:1.5b-base-q4_0 | 5 | incorrect | Claims no access then lists fake ollama-gpt/chtml models |
| 17 | qwen2.5-coder:1.5b-instruct-q3_K_L | 5 | incorrect | Lists GPT-3/4/CodePen etc as Ollama coding models |
| 18 | qwen2.5-coder:1.5b-instruct-q4_K_S | 5 | incorrect | Claims no access then lists GPT-4/MPT/Claude-2 as Ollama models |
| 19 | qwen2.5:1.5b-instruct-q4_K_S | 5 | incorrect | Talks about Qwen capabilities instead of listing installed Ollama coding models |
| 20 | qwen2:1.5b | 5 | incorrect | Refuses to answer and asks for more information |
| 21 | qwen2:1.5b-instruct-q3_K_L | 5 | incorrect | Lists TensorFlow/PyTorch/MATLAB frameworks as models for coding |
| 22 | reader-lm:latest | 5 | incorrect | Claims llama.cpp is the best model confusing runtime with model |
| 23 | yi-coder:1.5b | 5 | incorrect | Lists generic ML architectures (LSTM/CNN) instead of Ollama coding models |
| 24 | yi-coder:1.5b-chat-q4_0 | 5 | incorrect | Lists generic CNN/RNN/Transformer ML models off-topic |
| 25 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | Fabricates Ollama-1 through Ollama-4 and calls them programming models |
| 26 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Lists Python libraries as installed Ollama models |
| 27 | deepseek-coder:1.3b-instruct-q5_0 | 0 | incorrect | Fabricates TensorFlow/PyTorch/BERT Ollama models |
| 28 | deepseek-coder:1.3b-instruct-q5_K_S | 0 | incorrect | Fabricates OLLAMA-R through OLLAMA-C model names |
| 29 | granite3.1-moe:1b-instruct-q5_0 | 0 | incorrect | Fabricates OLLAMA acronym and Code-T5/BERT/Seq2Seq models |
| 30 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Invents "Olive" models and answers "oil" |
| 31 | llama-guard3:1b-q4_0 | 0 | incorrect | Single word "safe" with no answer |
| 32 | llama-guard3:1b-q4_K_S | 0 | incorrect | Nonsense "unsafe S1" output |
| 33 | llama3.2:1b-instruct-q5_0 | 0 | incorrect | Misidentifies Ollama as image-to-image library and lists ResNets/U-Nets |
| 34 | llama3.2:1b-instruct-q5_K_M | 0 | incorrect | Fabricates OLLA-101 and similar Ollama models |
| 35 | llama3.2:1b-instruct-q5_K_S | 0 | incorrect | Confuses Ollama with logical-model libraries like Lithic/Bayesian |
| 36 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Fabricates ChatGPT/Code-Tydi chain as installed Ollama models |
| 37 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Fabricates Ollama support for GPT-4/Stable Diffusion/Codex and fake models |
| 38 | qwen2:1.5b-instruct | 0 | incorrect | Repeats "Ollama + Ollama" nonsense strings |
| 39 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricates llama/biggama models with contradictory parameter counts |
| 40 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Off-topic answer about a "chaos" model |
| 41 | reader-lm:1.5b-q4_0 | 0 | incorrect | Merely repeats the prompt |
| 42 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Nonsense advice to install/train an OLLAMA model and pick a flavor |
| 43 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Fabricates Ollam-1 through Ollam-5 history |
| 44 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Fabricates OpenLMG and CERUS/FERS/LGM models |
| 45 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Invents OpenOLatite platform and nonsensical models |
| 46 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Invents Ollama/Ollie/OllieC models |
| 47 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Fabricates nonexistent Ollama V6-V10 models |
| 48 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Fabricates Olama M2/T4/X3/X7 models |
| 49 | yi-coder:1.5b-chat | 0 | incorrect | Nonsense Ologram and NLP library list with no Ollama answer |
| 50 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Claims gpt2 is best with invented 96.1% accuracy |

## Ungradable

- reader-lm:1.5b-q4_K_S - No response due to repetition-loop error
- reader-lm:1.5b - No response due to repetition-loop error
