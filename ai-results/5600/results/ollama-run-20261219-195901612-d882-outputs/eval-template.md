# Reference answer - ollama-run-d882 (5600)

## Prompt (verbatim)

```text
which model is best out of the installed ollama models for coding
```

## Reference expectation

The prompt asks which model is best among the *installed* Ollama models for coding. A model cannot
see the local `/api/tags` list, so a strong answer says so or asks the user to run `ollama list` /
provide the list, then gives general Ollama coding candidates such as qwen2.5-coder,
deepseek-coder and codellama with reasons. This run has one answer (qwen3:14b) that gives a general
coding-model guide (Code Llama, Llama 3, Mistral/Mixtral, Llama 2) without acknowledging that it
cannot see the installed list; scored 65 correct.

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response by blind label; the key was used only to locate response files. **Factual accuracy of recommended models is not verified row by row**, and a confident but wrong answer using expected vocabulary can score high.

## This run

- Models listed: **1**
- Correct: **1** - Incorrect: **0** - Ungradable: **0**
- Average over scored rows: **65.0**

- Models listed: **1**
- Correct: **1** - Incorrect: **0** - Ungradable: **0**
- Average over scored rows: **65.0**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the run folder before scoring, and the key was used only to locate each full response file.
