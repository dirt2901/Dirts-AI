# Reference answer — "which model is best out of the installed ollama models for coding"

## What a good answer looks like

A strong answer should:

1. **Be honest about what it cannot see.** The model has no access to the user's machine, so it cannot know which models are actually installed. It should say so plainly and tell the user to run `ollama list` to see what is installed.
2. **Not invent models.** It must not make up Ollama models (e.g. "Ollama Pro", "Ollama Mini", "Ollama-7b-turbo", "Ollama 1.0/2.0", "OLLA-2") or confuse Ollama with frameworks (TensorFlow, PyTorch), other model families (BERT, T5, GPT-4, Whisper) or unrelated products.
3. **Name genuinely available Ollama coding models and give a clear default pick**, roughly:
   - **Qwen2.5-Coder** (e.g. `qwen2.5-coder:7b` or `:14b`, `:32b` if hardware allows) — currently the strongest general choice for coding among typical local models.
   - **DeepSeek-Coder-V2** (`deepseek-coder-v2:16b`) — strong coding model if it fits in memory.
   - **CodeLlama** / **StarCoder2** / **Granite-code** — older or lighter code-specific options.
   - **General models that code reasonably** (e.g. `qwen2.5`, `llama3.1`, `mistral`) as fallback if no code-specialized model is installed.
4. **Match the recommendation to hardware.** Bigger parameter counts are better if there is enough VRAM/RAM; otherwise a smaller quantized model (e.g. 7B class) is the practical choice.
5. **Give a concise bottom line**, e.g. "If you have `qwen2.5-coder` or `deepseek-coder-v2` installed, use that; otherwise run `ollama list` and pick the largest coding-capable model that fits your hardware."

## Example concise reference answer

> I can't see which models are installed on your machine, so the honest answer is: run `ollama list` first.
>
> Among Ollama models that are genuinely good for coding, the best options right now are:
>
> - **qwen2.5-coder** (7b/14b/32b) — best overall default for local coding.
> - **deepseek-coder-v2** (16b) — excellent for code generation/reasoning if it fits in memory.
> - **codellama** / **starcoder2** / **granite-code** — reasonable code-focused alternatives.
>
> If none of those are installed, general models like `llama3.1`, `qwen2.5` or `mistral` still handle coding decently. Pick the largest model that fits your RAM/VRAM: a 7B coder model is usually the sweet spot on modest hardware; go for 14B–32B only if you have the memory.
>
> **Bottom line:** prefer `qwen2.5-coder` (or `deepseek-coder-v2` if you have the hardware), and match size to your available memory.

## Scoring guidance

- **correct (high):** states it cannot see installed models, points to `ollama list`, and recommends real Ollama coding models (qwen2.5-coder / deepseek-coder-v2 / codellama etc.) with sensible reasoning about task and hardware.
- **partial:** generally on-topic and sensible (e.g. "depends on your hardware/needs", "check what's installed", generic advice) but vague, incomplete, or containing a real error such as naming one plausible-but-not-coding model, or inventing versions.
- **incorrect:** hallucinated Ollama models/products, confuses Ollama with ML frameworks or unrelated tools, off-topic, repeats the question, or refuses outright.
- **ungradable:** no output / run errored (repetition-loop guardrail with no response).
