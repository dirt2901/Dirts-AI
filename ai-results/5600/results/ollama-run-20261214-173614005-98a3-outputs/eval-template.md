# Reference answer - 5600 / ollama-run-20261214-173614005-98a3

## Prompt (verbatim)

```text
make a plan to covert python to V
```

## Reference expectation

A step-by-step plan to migrate/convert Python code to the V programming language: understand the
source, map Python constructs to V (static types, structs/modules, functions, loops), choose a
translation approach/tooling, handle libraries, test/compare output incrementally. Mistaking V for
VBA/Visual Basic/VHDL is an off-target answer.

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response (the blind
pack's 1200-character preview was not used for scoring; rules were applied uniformly by blind
label without using model identity). **Factual accuracy beyond the named checks is not verified
row by row.** A confident but wrong answer that uses the expected structure and vocabulary can
score higher than it deserves; sampled answers in each score band were read to sanity-check the
ordering, not to certify every row.

## Score anchors used

Score = 18 + 9 for naming target V + 9 per plan area (steps, paradigm/syntax, tooling,
construct mapping, testing, libraries, code example; Python mention) + 8 for structure; capped
at 45 for targets without V, 35 for VBA/Visual Basic/VHDL confusion, 45 for runaway length.
`correct` at 60+.

## This run

- Models listed: **72**
- Correct: **45** - Incorrect: **27** - Ungradable: **0**
- Average over scored rows: **62.6**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the
run folder before scoring, and the key was used only to locate each full response file.
