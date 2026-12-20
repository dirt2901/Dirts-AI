# Reference answer - 5600 / ollama-run-20261214-113613667-5de7

## Prompt (verbatim)

```text
make a comparison between Rust, C, Erlang, Python, V and Forth and summarize pros and cons
```

## Reference expectation

A comparison of all six requested languages - Rust, C, Erlang, Python, V and Forth - with pros
and cons for each and at least some concrete comparison dimensions (performance, memory, safety,
typing, concurrency, ecosystem, tooling, typical use). Forth is often confused with Fortran; a reply
that drops Forth for Fortran is penalized.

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

- Models listed: **199**
- Correct: **50** - Incorrect: **22** - Ungradable: **127**
- Average over scored rows: **69.8**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the
run folder before scoring, and the key was used only to locate each full response file.
