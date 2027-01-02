# Evaluation report - ai-results/7940/results/ollama-run-20261228-073708510-d262-outputs

Generated 2027-01-01T21:48:30 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261228-073708510-d262-outputs`
- Prompt: list the best model for coding out of all the installed ollama models
- Template snapshot: `eval-template.md` (canonical key `coding-model-list-best-dc4e2844`, version 1)
- Graded: 17, ungradable: 0
- Average score: 53.8
- Verdicts: correct 1, incorrect 4, partial 12

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | ornith-1.5:122b | 91 | correct | Accurate current list with strengths/limitations and practical hardware rule while noting installed models are unknown |
| 2 | qwen3:30b | 85 | partial | Strong use-case ranking and testing/hardware guidance but dated and overstates claims about Llama/Mistral coding ability |
| 3 | lfm2.5:24b | 82 | partial | Good ranked list with hardware and use-case advice but contains stale top pick and questionable model names |
| 4 | qwen3-next:latest | 82 | partial | Balanced hardware/task guide and tells user to check installed models but stale ranking and inaccurate memory advice |
| 5 | gpt-oss:120b | 78 | partial | Good step-by-step and ranking criteria with installed-set caveat but stale and weakly justified ranking |
| 6 | granite4.2:30b | 76 | partial | Excellent methodology and installed-set caveats but invents fake CodeLlama/StarCoder model names in examples |
| 7 | gpt-oss-safeguard:20b | 72 | partial | Useful ranked list and hardware caveats but assumes a typical set and invents several Ollama tags |
| 8 | granite4.1:30b | 68 | partial | Reasonable CodeLlama/StarCoder/general overview and asks for installed list but thin and dated |
| 9 | qwen3:32b | 60 | partial | Reasonable CodeLlama/Llama/Phi names but incorrectly calls CodeLlama a Llama 3 variant and ignores installed availability |
| 10 | gpt-oss-safeguard:120b | 55 | partial | Detailed structure but confident stale ranking with fabricated tags and benchmark claims |
| 11 | qwen2.5-coder:32b | 48 | partial | Mostly generic selection criteria with questionable examples like Codex/CodeQwen and no concrete guidance |
| 12 | gpt-oss:20b | 45 | partial | Cheat-sheet format but fabricates model names and a bogus ollama run command |
| 13 | mistral-medium-3.5:latest | 45 | partial | Asks user to run ollama list with minimal guidance and no real selection criteria |
| 14 | ornith-1.5:35b | 15 | incorrect | Only emits an ollama list tool call and never answers the question |
| 15 | deepseek-r1:70b | 8 | incorrect | Fabricated installed-model ranking dominated by non-Ollama models GPT-3.5/Claude/PaLM |
| 16 | deepseek-r1:32b | 5 | incorrect | Confident fabricated list mixing real and non-model tools like VLLM and AutoGPT |
| 17 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | Completely off-topic nonsense about 3D models |
