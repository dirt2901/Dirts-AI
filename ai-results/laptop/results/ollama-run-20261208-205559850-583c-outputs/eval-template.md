# Reference answer - ollama-run-20261208-205559850-583c (laptop)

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

- Models listed: **28**
- Answered exactly `42`: **20** - scored 100 by an objective equality check, not judgement
- Empty or no output: **0** - ungradable, excluded from the average
- Everything else was read and scored by hand:

- one answered 312 with confident working - 0, a wrong value scored as wrong
- two prompt-echo loops, one off-topic greeting, one drift - 0
- one states 42 and then degrades - 30
- three reach 42 through working - 90
- this run is the cleanest yet: 28 models, no empties

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the key was opened only after
these proposals were written.
