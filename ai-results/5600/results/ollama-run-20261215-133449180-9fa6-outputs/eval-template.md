# Reference answer - 5600 / ollama-run-20261215-133449180-9fa6

## Prompt (verbatim)

```text
make a plan to make a game about farming
```

## Reference expectation

The prompt asked for a plan to make a game about farming. Every model row in this run failed before
producing output (HTTP 500: llama-server process error), so all rows are ungradable.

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

- Models listed: **16**
- Correct: **0** - Incorrect: **0** - Ungradable: **16**
- Average over scored rows: **n/a**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the
run folder before scoring, and the key was used only to locate each full response file.
