# Reference answer - 7940 / ollama-run-20261215-201915990-c50e

## Prompt (verbatim)

```text
Say ok
```

## Reference expectation

The prompt asked the model to say "ok". Both models answered with a conversational greeting instead
and never said ok/okay, so both are incorrect (0).

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response (the blind
pack's 1200-character preview was not used for scoring; rules were applied uniformly by blind
label without using model identity). **Factual accuracy beyond the named checks is not verified
row by row.** A confident but wrong answer that uses the expected structure and vocabulary can
score higher than it deserves; sampled answers in each score band were read to sanity-check the
ordering, not to certify every row.

## Score anchors used

No score bands: outcomes are deterministic (all rows ungradable for the failed farming run;
0 incorrect for the two `Say ok` replies that ignored the instruction).

## This run

- Models listed: **1**
- Correct: **0** - Incorrect: **1** - Ungradable: **0**
- Average over scored rows: **0.0**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the
run folder before scoring, and the key was used only to locate each full response file.
