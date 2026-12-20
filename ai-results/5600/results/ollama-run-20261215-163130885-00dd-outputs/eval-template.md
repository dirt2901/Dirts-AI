# Reference answer - 5600 / ollama-run-20261215-163130885-00dd

## Prompt (verbatim)

```text
list steps to convert python into Forth
```

## Reference expectation

Steps for converting Python to Forth: Forth's stack-based RPN/postfix model, colon definitions and
words, control flow (IF/ELSE/THEN, loops), variables/cells/arrays, testing incrementally. Confusing
Forth with Fortran is an off-target answer.

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response (the blind
pack's 1200-character preview was not used for scoring; rules were applied uniformly by blind
label without using model identity). **Factual accuracy beyond the named checks is not verified
row by row.** A confident but wrong answer that uses the expected structure and vocabulary can
score higher than it deserves; sampled answers in each score band were read to sanity-check the
ordering, not to certify every row.

## Score anchors used

Score = 18 + 9 per step area (Python, Forth, stack/RPN, words/definitions, steps, control
flow, variables/memory, testing, tooling/example) + 8 for structure; capped at 40 for under 40
words or 45 for runaway length. Naming Fortran without Forth is off-target (20). `correct` at 60+.

## This run

- Models listed: **72**
- Correct: **56** - Incorrect: **15** - Ungradable: **1**
- Average over scored rows: **73.3**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the
run folder before scoring, and the key was used only to locate each full response file.
