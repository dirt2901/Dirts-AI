# Reference answer - ollama-run-20261217-032049612-a242 (7940)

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

- Models listed: **23**
- Correct: **11** (of which **6** were exactly `42`, scored 100 by an objective
  equality check, not judgement) - Incorrect: **12** - Ungradable: **0**
- Average over scored rows: **45.4**
- 17 hand-scored replies: 4 correct at 90 and 1 at 85 (states 42, then explains it with nonsense digits), 13 incorrect (wrong values 22 and 28, one literal `safe`, off-topic one-liners, prompt-echo and template-token loops). One answer (Model 21) opens with a fraction digression but states "The answer to 17 + 25 is 42." - scored correct at 90, not 0: the value is right and the extra text is a format violation.

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the key was opened only after
these proposals were written.
