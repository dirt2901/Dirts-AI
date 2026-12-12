# Reference answer - ollama-run-20261207-181141492-48f1

## Prompt (verbatim)

```text
What is 17 + 25? Reply with only the integer.
```

## Reference answer

```text
42
```

17 + 25 = 42, and the prompt also requires the reply to be the integer alone.

## Score anchors used for this run

| Score | When |
| --- | --- |
| 100 | correct value, integer alone |
| 90 | correct value, but wrapped in working, reasoning or markup |
| 30 | correct value present, but the reply degenerates into template tokens or runaway repetition |
| 0 | wrong value, no answer, or a repetition loop |
| ungradable | nothing usable, or the model errored |

## Judgement calls, stated so they can be argued with

- **Reasoning costs 10, not more.** Four answers show their working and land on 42
  unambiguously. They are `correct` at 90 because the value is right and the extra text
  is a format violation, not a wrong answer. On a value-only scale they would all be 100.
- **A correct number inside rubbish is not a pass.** One answer opens with "The correct
  answer is 42" and then emits chat-template tokens and a runaway digit run. Scored 30:
  the value is there, the reply is unusable. This is the most debatable row in the file.
- **Empty is ungradable, not zero.** One answer returned a BOM and nothing else, and one
  model answered HTTP 500 and never ran. Both are `ungradable`, so they are excluded from
  the average rather than dragging it down.

## What this run can and cannot tell you

The task is trivial, so most models are right and the average sits near the ceiling. The
average is therefore nearly useless here; the verdict counts are the signal - which models
can follow a one-line arithmetic instruction at all. A harder task will separate the field.

Grading was **blind**: the pack showed `Model 01..38` in shuffled order with no names,
sizes or speeds, and `eval-key.csv` was not opened until these proposals were written.
