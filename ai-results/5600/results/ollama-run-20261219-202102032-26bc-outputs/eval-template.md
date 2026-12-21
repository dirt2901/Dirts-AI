# Reference answer - ollama-run-26bc (5600)

## Prompt (verbatim)

```text
list the best model for coding out of all the installed ollama models
```

## Reference expectation

The prompt asks to list the best model for coding out of all installed Ollama models. Good answers
acknowledge they cannot see the local installed list (or ask the user to run `ollama list`) and
name real Ollama coding models with reasons: qwen2.5-coder, deepseek-coder(-v2), codellama,
starcoder, codestral, granite-code and general models such as Llama, Mistral, Qwen, Gemma.
Fabricated names (Ollama-2/3/4, Ollama-Py, CodeGPT, TensorFlow Lite, etc.) are penalised.

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response by blind label; the key was used only to locate response files. **Factual accuracy of recommended models is not verified row by row**, and a confident but wrong answer using expected vocabulary can score high.



- Models listed: **118**
- Correct: **16** - Incorrect: **40** - Ungradable: **62**
- Average over scored rows: **51.1**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the run folder before scoring, and the key was used only to locate each full response file.
