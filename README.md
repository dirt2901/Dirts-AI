# Ollama batch benchmark scripts

Three Windows batch scripts that run the same prompt across a list of local
[Ollama](https://ollama.com) models, one model at a time, and write one row per
model to a CSV with the `--verbose` timings and where the model was actually
loaded (GPU / CPU / split).

All three unload the model after its row is recorded, so the next model starts
with the whole machine instead of sharing RAM or VRAM with the previous one.
Ollama otherwise keeps a model resident for 5 minutes after the last request.

## What a run does

For each model in the list:

1. `ollama run "<model>" --verbose --nowordwrap "<prompt>"` (stdout and stderr captured)
2. `ollama ps` is read, so the row records memory placement and size
3. the row is appended to the CSV
4. `ollama stop "<model>"` is issued and `/api/ps` is polled until the model is gone

Models that are not installed are recorded as `MODEL_NOT_INSTALLED` and skipped.

## The three lists

| script | list entries | model range |
| --- | --- | --- |
| `enter-prompt-tiny-models-spreadsheet-unload.bat` | 38 | ~0.5B to 9B: qwen3, qwen2.5-coder, deepseek-r1, gemma4, starcoder, granite, ornith, lfm, bonsai |
| `enter-prompt-small-models-spreadsheet-unload.bat` | 46 | tiny plus 12B-16B: qwen3:14b, deepseek-r1:14b, deepseek-coder-v2:16b, qwen2.5-coder:14b, gemma4:12b, starcoder:15b, starcoder2:15b |
| `enter-prompt-large-models-spreadsheet-unload.bat` | 96 | every installed model, up to the 120B-122B class (gpt-oss, qwen3.5, ornith-1.5) |

The lists contain a few repeated entries; every occurrence is run separately, so
the CSV will have more rows than the list has unique names.

## Requirements

- Windows. Batch plus the built-in PowerShell; nothing to install.
- Ollama installed and running (`ollama serve`), with the models already pulled.
- Time. The large list is 96 runs; on a CPU-only machine a full pass takes hours.

## Usage

```bat
REM with the prompt as an argument
enter-prompt-tiny-models-spreadsheet-unload.bat "Explain in three short sentences what a hash table is."

REM or run it and type the prompt when asked
enter-prompt-tiny-models-spreadsheet-unload.bat
```

To run a subset without editing the list:

```bat
set MODELS_OVERRIDE=qwen3:8b,qwen2.5-coder:1.5b
enter-prompt-large-models-spreadsheet-unload.bat "your prompt"
```

`MODELS_OVERRIDE` accepts commas or spaces. Pressing Ctrl+C stops the pass; rows
already written stay in the CSV.

## Output

Written next to the script:

| file | contents |
| --- | --- |
| `ollama-<prompt-slug>-<yyyymmdd-hhmmss>.csv` | one row per model |
| `ollama-<prompt-slug>-<yyyymmdd-hhmmss>.done` | completion marker with counts |
| `ollama-<prompt-slug>-<yyyymmdd-hhmmss>-failed.txt` | failed runs and models that would not unload |
| `ollama-<prompt-slug>-<yyyymmdd-hhmmss>-outputs\` | cleaned `--verbose` text per model |

## CSV columns

- `run_index`, `timestamp`, `model`, `prompt`, `prompt_chars`, `exit_code`
- `verbose_total_duration_s`, `verbose_load_duration_s`
- `verbose_prompt_eval_count`, `verbose_prompt_eval_duration_s`, `verbose_prompt_eval_rate`
- `verbose_eval_count`, `verbose_eval_duration_s`, `verbose_eval_rate`
- `ps_running`, `ps_size_bytes`, `ps_size_vram_bytes`, `ps_processor_derived`
- `ps_context_length`, `ps_runner`, `ps_expires_at`, `ps_parent_model`
- `ps_parameter_size`, `ps_quantization`
- `output_chars`, `output_path`, `notes`

Durations are converted to seconds; the rate columns stay in tokens/second.
`ps_processor_derived` is computed from `size_vram`: `100% CPU` means nothing
was placed in VRAM, `100% GPU` means it all fit, anything in between is split.

## Reading the results

- Sort by `verbose_eval_rate` for generation speed, `verbose_load_duration_s` for
  how long each model takes to become usable.
- Compare models only within the same prompt and the same context length; a
  different prompt changes `prompt_eval_count` and the timings with it.
- Think-style models can emit hundreds or thousands of tokens for a "short"
  request, so total duration is often output length rather than model speed.

## Notes

- Timings are hardware-specific. Numbers from one machine say nothing about
  another, and a single run per model is indicative, not statistically sound.
- Nothing is sent anywhere. The scripts only talk to `http://127.0.0.1:11434`
  and write files locally.
- No license file is included. Add one if you want others to reuse this.
