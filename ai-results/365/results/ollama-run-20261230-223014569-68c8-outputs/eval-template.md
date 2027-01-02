# Reference answer: "list the best model for coding out of all the installed ollama models"

## What a good answer must do

1. Point out that I cannot see which Ollama models are installed on the user's
   machine, and give the command to find out:
   - `ollama list` (CLI), or `ollama.list()` in the Python client.
2. Still give a useful general answer: name the best model(s) for coding that
   are available in the Ollama library, so the user knows what to look for in
   their installed list.
3. Note that the pick depends on hardware (VRAM/RAM) and the coding task.

## Recommended answer

I can't see which models are installed on your machine, so run `ollama list`
to see them. Out of the models available for Ollama in general, the best for
coding are:

- **Qwen2.5-Coder** (e.g. `qwen2.5-coder:32b` / `:14b` / `:7b` / `:1.5b`) —
  currently the strongest all-round local coding family, with fill-in-the-middle
  and good multi-language support.
- **DeepSeek-Coder-V2** (`deepseek-coder-v2:16b`) — excellent code generation
  and reasoning near the top of local coding benchmarks.
- **CodeLlama** / **Codellama** (`codellama`, `codellama:13b`) — solid
  code-specific model with infill support.
- **StarCoder2** (`starcoder2:15b`) and **Llama 3.1** (`llama3.1:8b`) — good
  general fallbacks.

So the single best choice is:

- **`qwen2.5-coder:32b`** if you have ~24 GB VRAM (or `qwen2.5-coder:14b` at
  ~16 GB, `qwen2.5-coder:7b` at ~8 GB, `qwen2.5-coder:1.5b` on small hardware).
- `deepseek-coder-v2:16b` is a close second and strong for harder reasoning.

Pick the largest Qwen2.5-Coder or DeepSeek-Coder-V2 variant that appears in
your `ollama list` output and fits your GPU/CPU memory.

## Grading notes

- Naming a real Ollama coding model (Qwen2.5-Coder, DeepSeek-Coder, CodeLlama,
  StarCoder2, etc.) and noting the installed-list caveat is what counts.
- Fabricating model names ("Ollam 2", "OLLA-1", "Ollama-Q", "OpenLLaMA 3.1"),
  listing non-Ollama things (GPT-3, Claude, PyTorch, TensorFlow, scikit-learn,
  PyCharm, Midjourney), or refusing / echoing the prompt is incorrect.
- Giving `ollama list` alone without any recommendation is partial.
- Empty output / guardrail error with no response is ungradable.
