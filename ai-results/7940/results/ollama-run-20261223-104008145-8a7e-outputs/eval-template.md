# Reference answer - ollama-run-20261223-104008145-8a7e (7940)

## Prompt (verbatim)

```text
list steps to convert python into Forth
```

## Reference expectation

Steps for converting Python to Forth: Forth's stack-based RPN/postfix model, colon definitions
and words, control flow (IF/ELSE/THEN, loops), variables/cells/arrays, testing incrementally.
Confusing Forth with Fortran is an off-target answer.

## Method - and what was NOT verified

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response applied by blind
label (`Model NN`, shuffled); the key was used only to locate each response file. **Accuracy and
quality beyond the named checks are not verified row by row.** A confident but wrong answer that
uses expected vocabulary can score high, and synonyms outside the keyword set can score low.

## Score anchors used

Score = 18 + 9 per area (Python, Forth, stack/RPN, words/definitions, steps, control flow,
variables/memory, testing, tooling/example) + 8 structure; <40 words capped 40; Fortran without
Forth scored 20; over 4000 words capped 45.

## This run

- Models listed: **55**
- Correct: **47** - Incorrect: **6** - Ungradable: **2**
- Average over scored rows: **84.3**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the run
folder before scoring, and the key was used only to locate each full response file.
