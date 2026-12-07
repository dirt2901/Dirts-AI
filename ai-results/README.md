# ai-results

Outputs from the earlier local Ollama benchmark runs, kept as reference data.
They were produced on 2026-12-04 and 2026-12-05 by the original cmd-based
`enter-prompt-*-models-spreadsheet-unload.bat` scripts against a local Ollama
server on this Windows machine, before the hardened runners in the repository
root replaced them.

## Layout

```
ai-results/
  <group>/
    <prompt-slug>/
      ollama-<prompt-slug>-<timestamp>.csv          timings, one row per model
      ollama-<prompt-slug>-<timestamp>.done         run marker and counts
      ollama-<prompt-slug>-<timestamp>-outputs/
        1-<model>.txt                              reply text per model
        2-<model>.txt
        ...
```

- `<group>` is the run label used at the time (context length or host name):
  `365`, `6500`, `7940`, `brix1`, `laptop`.
- `<prompt-slug>` is derived from the prompt, so the prompt itself is visible in
  every path here. The prompts were generic test prompts, e.g. "write about 200
  words on caching" and "make a plan to build a 6502 emulator using gforth".
- `<timestamp>` is `yyyyMMdd-HHmmss`, one per run. There are seven runs in total.
- `<model>` in the reply file names is the model name with `:` and `/` replaced
  by `_`.

## File types

| File | Contents |
| --- | --- |
| `.csv` | one row per model: timestamp, model, **prompt**, exit code, `--verbose` timings, `ollama ps` fields |
| `.done` | completion marker, prompt text, counts, output paths |
| `-outputs/*.txt` | the model's reply, as printed by `ollama run --verbose` at the time |

The `-failed.txt` lists were deliberately removed when this folder was curated;
failures are still visible as non-zero `exit_code` values in the CSVs.

## Caveats

- These are **old-format** results: the CSV columns differ from the current 27
  column schema (`run_id`, `request_mode`, `resident_after`, …), and timings were
  scraped from `--verbose` text rather than read from the API's numeric fields.
  Do not mix them with results from the current runners.
- Timings are hardware-specific to the machine that produced them.
- Reply texts are model output: they may be wrong, may echo the prompt, and may
  contain code or commands that should not be executed.
- Paths inside the `.done` files are absolute Windows paths from the machine that
  produced them and will not resolve elsewhere.
