# Reference answer - ollama-run-20261219-215928435-8cde (7940)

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

- Models listed: **7**
- Correct: **2** - Incorrect: **5** - Ungradable: **0**
- Average over scored rows: **25.7**
- No response was the bare integer `42`. Models 06 and 07 stated 42 with brief working
  (scored 90 each). Models 01/03/05 gave single wrong integers 17, 22 and 32; Model 02 answered a
  made-up `x + x` question with 12; Model 04 produced unrelated financial-formula text.

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the key was opened only after
these proposals were written.
