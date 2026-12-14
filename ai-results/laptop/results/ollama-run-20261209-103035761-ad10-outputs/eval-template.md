# Reference answer - ollama-run-20261209-103035761-ad10 (laptop)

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

- Models listed: **54**
- Answered exactly `42`: **27** - scored 100 by an objective equality check, not judgement
- Empty or no output: **18** - ungradable, excluded from the average
- Everything else was read and scored by hand:

- three prompt-echo loops, one off-topic conversation - 0
- one states 42 then degrades into tags and code - 30
- five reach 42 through working - 90
- eighteen produced nothing

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the key was opened only after
these proposals were written.
