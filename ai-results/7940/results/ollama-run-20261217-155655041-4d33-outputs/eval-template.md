# Reference answer - ollama-run-20261217-155655041-4d33 (7940)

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

- Models listed: **63**
- Correct: **40** (of which **17** were exactly `42`, scored 100 by an objective
  equality check, not judgement) - Incorrect: **20** - Ungradable: **3**
- Average over scored rows: **62.8**
- 43 hand-scored replies: 23 correct at 90 (value 42 with working or labels), 20 incorrect (wrong values 32, 22, 17, 47, 52 and 57; a roleplay answer; a multiple-choice guess at 41; template prompt echo; code-only replies). The 3 ungradable rows are one BOM-only reply and two errored rows (one timeout, one token repeat limit).

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the key was opened only after
these proposals were written.
