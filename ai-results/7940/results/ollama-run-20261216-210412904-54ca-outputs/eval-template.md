# Reference answer - ollama-run-20261216-210412904-54ca (7940)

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

- Models listed: **13**
- Correct: **6** (of which **1** were exactly `42`, scored 100 by an objective
  equality check, not judgement) - Incorrect: **5** - Ungradable: **2**
- Average over scored rows: **50.0**
- 11 hand-scored replies: 5 correct at 90 (value 42 wrapped in a label or working), 5 incorrect (wrong values 26 and 32, one literal `safe`, one claims 17 + 25 is not an integer, one template-token ramble about being an assistant). The 2 ungradable rows are `tev1` HTTP 400 (embedding-only models, no chat).

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the key was opened only after
these proposals were written.
