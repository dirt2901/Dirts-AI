# Reference answer

Run `ollama list` to confirm which models are actually installed. Among the installed models in this run, the best model for coding is **qwen2.5-coder:1.5b-instruct** — Qwen2.5-Coder is a purpose-built code model and outperforms the installed general chat, math, and small general-purpose models for coding tasks. Good alternatives are **deepseek-coder:1.3b-instruct** and **yi-coder:1.5b-chat**.

A full-credit answer should either name qwen2.5-coder (any 1.5b-instruct tag) as the best coding model among the installed Ollama models, or clearly instruct the user to run `ollama list` and select the installed dedicated coding model rather than a general-purpose model. Answers that invent non-installed models or discuss unrelated libraries/IDEs do not answer the prompt.
