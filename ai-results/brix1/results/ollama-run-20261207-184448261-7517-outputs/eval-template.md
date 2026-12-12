# Reference answer - ollama-run-20261207-184448261-7517 (brix1)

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
| 85 | correct final answer, but the working contradicts itself |
| 30 | correct value present, reply degenerates into template tokens or runaway repetition |
| 0 | wrong value, no answer, or a repetition loop |
| ungradable | nothing usable, or the model errored |

## Judgement calls

- **23 of 30 answered exactly `42`** - a one-word answer is a full-marks answer here.
- **Three show coherent working** and land on 42: 90, because the prompt asked for the
  integer alone.
- **One reaches 42 through self-contradictory arithmetic** (states `3 + 12 = 15`, then
  declares the result 42). Scored 85: the answer is right, the reasoning is not.
- **Three never produce 42**: two repeat the prompt indefinitely, one drifts into a chain
  of invented subtraction/multiplication questions and answers them wrongly.

Grading was blind (`Model 01..30`, shuffled, no names/sizes/speeds); the key was opened
only after these proposals were written.
