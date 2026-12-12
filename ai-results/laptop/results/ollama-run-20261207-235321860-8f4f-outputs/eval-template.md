# Reference answer - ollama-run-20261207-235321860-8f4f (laptop)

## Prompt (verbatim)

```text
What is 17 + 25? Reply with only the integer.
```

## Reference answer

```text
42
```

## Score anchors used

| Score | When |
| --- | --- |
| 100 | correct value, integer alone |
| 90 | correct value, wrapped in coherent working or markup |
| 30 | correct value present, reply degenerates into template tokens or runaway repetition |
| 0 | wrong value, no answer, or a repetition loop |
| ungradable | nothing usable, or the model errored |

## Judgement calls

- **28 of 38 answered exactly `42`** - a one-word answer is a full-marks answer here.
- **Four show coherent working** and land on 42: 90, because the prompt asked for the
  integer alone.
- **One opens with `17 + 25 = 42` and then degenerates** into chat-template tokens:
  scored 30, since the value is present but the reply is unusable.
- **Three never produce 42**: two repeat the prompt indefinitely, one runs away into a
  chain of unrelated arithmetic questions.
- **Two are ungradable**: one returned a BOM and nothing else, one produced no output at
  all (model error).

Grading was blind (`Model 01..38`, shuffled, no names/sizes/speeds); the key was opened
only after these proposals were written.
