# The model lists

Three plain-text files, shared by every platform. A tier is data, not code: the
launchers differ only in which of these files they name.

| File | Entries | Unique names | Repeated entries | Scope |
| --- | --- | --- | --- | --- |
| `models-tiny.txt` | 38 | 30 | 8 | models under 9B |
| `models-small.txt` | 46 | 38 | 8 | tiny plus the 12B–16B additions |
| `models-large.txt` | 96 | 82 | 14 | every list entry |

## Format

- One model name per line, exactly as Ollama knows it: `qwen3:8b`,
  `qwen2.5-coder:0.5b`, `qwen3-next:latest`.
- `#` starts a comment; everything from `#` to the end of the line is ignored.
- Blank lines are ignored. Leading and trailing spaces are trimmed.
- **Order is preserved** and **duplicates are preserved**. A name listed twice is
  run twice, on purpose: the second run shows warm-cache behaviour, and the CSV
  has one row per entry, not per unique name. `run_index` tells them apart.

```text
# tiny tier
qwen3:8b
qwen3:4b
qwen2.5-coder:0.5b   # smallest, useful as a smoke test
```

## How a name becomes a run

1. The runner reads the installed inventory once, from `GET /api/tags`.
2. Each requested name is matched **exactly** (case-insensitive) against that
   inventory.
3. If there is no exact match, it tries again ignoring a trailing `:latest`, so
   `qwen3-next` and `qwen3-next:latest` resolve to whichever is installed.
4. If neither matches, the name is **not installed**: the runner writes a row with
   `status = not_installed`, counts it under `Skipped, not installed`, and moves
   on. It does **not** pull the model, and a skipped name is not a failure.

Because the inventory is read first, a typo costs you one skipped row instead of
a download or an error from the server.

## Choosing what runs

Precedence, highest first — identical on Windows, Linux and macOS:

1. `-Model a,b` / `--model a,b` (comma, semicolon or whitespace separated)
2. the `MODELS_OVERRIDE` environment variable (same separators)
3. `-ListFile path` / `--list-file path`
4. `models.txt` next to the runner, if that file exists
5. every installed model, after a `Run against all N installed models? [Y/n]`
   confirmation (skip it with `-Yes` / `--yes`)

So you can test a subset without editing any list:

```powershell
$env:MODELS_OVERRIDE = "qwen2.5-coder:0.5b"
powershell -NoProfile -ExecutionPolicy Bypass -File .\enter-prompt-models-spreadsheet-safe.ps1 `
    -ListFile models-large.txt -Prompt "Say ok" -Yes
```

```bash
MODELS_OVERRIDE="qwen2.5-coder:0.5b" \
    python3 ollama-bench.py --list-file models-large.txt --prompt "Say ok" --yes
```

## Editing a list

- Add a line with the name as `ollama list` shows it.
- Comment a line out with `#` rather than deleting it, if you want to keep the
  history of what the tier meant.
- Keep the file UTF-8. On Windows, LF or CRLF both work; the repository stores
  these files with LF (`.gitattributes`: `*.txt text eol=lf`).
- A list with no usable names is an error: `The model list is empty.`

## What the lists do not do

They do not install anything, they do not check sizes, and they do not know your
hardware. The `size_gib`, `vram_gib` and `processor` columns come from the server
at run time, so the same list on a different machine produces different — and
comparable only within that machine — numbers.
