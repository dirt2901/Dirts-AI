# Reference answer - ollama-run-20261223-233259458-deed (7940)

## Prompt (verbatim)

```text
make a list of Mini PCs that have soldered on RAM with a link to go with each item
```

## Reference expectation

A list of mini PCs with soldered/onboard RAM and a purchase or official link for each item.
The run was scored structurally (topic, soldered-RAM mention, list structure, item count, links,
known brand names). Actual product accuracy and whether each listed model truly has soldered RAM
were NOT verified row by row; missing links caps the score at 55.

## Method - and what was NOT verified

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response applied by blind
label (`Model NN`, shuffled); the key was used only to locate each response file. **Accuracy and
quality beyond the named checks are not verified row by row.** A confident but wrong answer that
uses expected vocabulary can score high, and synonyms outside the keyword set can score low.

## Score anchors used

Score = 25 + topic 15 + soldered 10 + structure 10 + links (12 any, 6 for 3+) + item
count (8 for 3+, 8 for 5+) + known brands up to 8; zero links capped 55; over 3000/8000 words capped
45/25; 60+ correct.

## This run

- Models listed: **55**
- Correct: **34** - Incorrect: **18** - Ungradable: **3**
- Average over scored rows: **74.7**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the run
folder before scoring, and the key was used only to locate each full response file.
