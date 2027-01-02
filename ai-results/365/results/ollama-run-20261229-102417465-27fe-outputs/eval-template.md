# Reference answer

I can't see which Ollama models are installed on your machine; run `ollama list` to check what you actually have. If you're choosing from the Ollama library, the best coding options are:

- **qwen2.5-coder** — the strongest general recommendation for coding (code generation, completion, debugging); use the largest size (1.5b, 7b, 14b, or 32b) that fits your RAM/VRAM.
- **deepseek-coder-v2** — excellent for coding if you have the hardware (roughly 16b).
- **codellama** / **starcoder2** — older coding-specific models; still usable but generally behind qwen2.5-coder and deepseek-coder.
- **llama3.1 / llama3.2** — capable general models that can code reasonably well, but coder-specific models usually perform better for the same size.

Practical guidance: pick the largest coder-specific model your machine can run comfortably, and prefer a coder model over a same-sized general model. For lightweight tasks or autocomplete, a small qwen2.5-coder (1.5b–7b) is enough; for complex refactoring or debugging, use the larger qwen2.5-coder or deepseek-coder-v2. Benchmark candidates on your own code if possible, since "best" also depends on language, task, and hardware.
