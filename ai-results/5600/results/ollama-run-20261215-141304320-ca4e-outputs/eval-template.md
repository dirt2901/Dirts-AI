# Reference answer - 5600 / ollama-run-20261215-141304320-ca4e

## Prompt (verbatim)

```text
compare programming languages Go, Forth, C, Rust and list pros and cons for each
```

## Reference expectation

A comparison of the four requested languages - Go, Forth, C and Rust - listing pros and cons
for each and covering concrete comparison dimensions. Forth is sometimes confused with other
languages; missing languages reduce the score.

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response (the blind
pack's 1200-character preview was not used for scoring; rules were applied uniformly by blind
label without using model identity). **Factual accuracy beyond the named checks is not verified
row by row.** A confident but wrong answer that uses the expected structure and vocabulary can
score higher than it deserves; sampled answers in each score band were read to sanity-check the
ordering, not to certify every row.

## Score anchors used

Score = 25 + 45 x fraction of requested languages named + 15 for pros/cons language + 10 for
structure + up to 15 for comparison dimensions (performance, memory, safety, concurrency,
ecosystem, syntax, tooling, etc.); capped at 45 for answers under 60 words or over 3,000 words,
and minus 20 for substituting Fortran for Forth. `correct` at 60+.

## This run

- Models listed: **72**
- Correct: **48** - Incorrect: **24** - Ungradable: **0**
- Average over scored rows: **68.5**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the
run folder before scoring, and the key was used only to locate each full response file.
