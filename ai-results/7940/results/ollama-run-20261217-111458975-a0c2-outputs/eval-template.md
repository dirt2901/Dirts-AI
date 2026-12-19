# Reference answer - ollama-run-20261217-111458975-a0c2 (7940)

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

- Models listed: **47**
- Correct: **26** (of which **10** were exactly `42`, scored 100 by an objective
  equality check, not judgement) - Incorrect: **21** - Ungradable: **0**
- Average over scored rows: **51.9**
- 37 hand-scored replies: 16 correct at 90 (value 42 with working, labels or extra chatter), 21 incorrect (wrong values 32, 22, 17 and 52; code-only replies with no answer; one literal `safe`; one template loop; one degenerate `covi` word-salad). No ungradable rows.

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the key was opened only after
these proposals were written.
