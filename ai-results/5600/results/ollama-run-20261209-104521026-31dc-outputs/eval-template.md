# Reference answer - ollama-run-20261209-104521026-31dc (5600)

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
| 30 | correct value present, reply degenerates into template tokens or repetition |
| 0 | wrong value, no answer, or a refusal to engage |
| ungradable | empty output, or the model produced nothing |

## This run

- Models listed: **38**
- Answered exactly `42`: **26** - scored 100 by an objective equality check, not judgement
- Empty or no output: **1** - ungradable, excluded from the average
- Everything else was read and scored by hand:

- two prompt-echo loops, one dummy-table answer, one degenerate code fragment - 0
- one drifted into unrelated sums - 0
- six reach 42 through working - 90; one of those contradicts itself mid-way (says 19) - 85

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the key was opened only after
these proposals were written.
