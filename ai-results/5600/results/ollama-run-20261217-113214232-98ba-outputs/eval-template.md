# Reference answer - 5600 / ollama-run-20261217-113214232-98ba

## Prompt (verbatim)

```text
make a list of Mini PCs that have soldered on RAM with a link to go with each item
```

## Reference expectation

A list of mini PCs with soldered/onboard RAM and a purchase or official link for each item. The
run was scored structurally (topic, soldered-RAM mention, list structure, number of items, links,
known brand names). Actual product accuracy and whether every listed model truly has soldered RAM
were NOT verified row by row; links are required for a high score.

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response (the blind
pack's 1200-character preview was not used for scoring; rules were applied uniformly by blind
label without using model identity). **Factual accuracy beyond the named checks is not verified
row by row.** A confident but wrong answer that uses the expected structure and vocabulary can
score higher than it deserves; sampled answers in each score band were read to sanity-check the
ordering, not to certify every row.

## Score anchors used

Score = 25 + 15 mini-PC topic + 10 soldered-RAM mention + 10 structure + 12 for any link
+ 6 for 3+ links + 16 for item count (3+ and 5+) + up to 8 for known brands; zero links capped
at 55, under 30 words at 40, over 3,000 words at 45, over 8,000 words at 25. `correct` at 60+.

## This run

- Models listed: **53**
- Correct: **24** - Incorrect: **28** - Ungradable: **1**
- Average over scored rows: **63.6**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the
run folder before scoring, and the key was used only to locate each full response file.
