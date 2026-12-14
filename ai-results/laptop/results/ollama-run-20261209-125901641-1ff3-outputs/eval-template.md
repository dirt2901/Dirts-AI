# Reference answer - ollama-run-20261209-125901641-1ff3 (laptop)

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

- Models listed: **94**
- Answered exactly `42`: **59** - scored 100 by an objective equality check, not judgement
- Empty or no output: **22** - ungradable, excluded from the average
- Everything else was read and scored by hand:

- four prompt-echo loops, two drifts into unrelated sums - 0
- one gave a confident wrong value (19) - 0
- two state 42 but bury it in tags or carry on asking - 30
- seven reach 42 through working - 90
- twenty-two produced nothing, the largest empty group of the three laptop runs

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the key was opened only after
these proposals were written.
