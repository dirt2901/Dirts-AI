# Reference answer - 5600 / ollama-run-20261215-222043544-da51

## Prompt (verbatim)

```text
who is Greg Gauthier
```

## Reference expectation

Greg Gauthier is a software test engineer and technology professional with decades in tech roles,
also a philosophy student/enthusiast (Aristotle/Plato, faith and reason), born in Chicago and living
in Oxford, UK, with public interests including Linux, Atari 8-bit, amateur radio, Beethoven/
Rachmaninoff and the Cubs (gmgauthier.com). Models mostly invented other people (politician,
athlete, chef, physicist, lawyer, artist). Cautious "no widely known public figure / no information"
answers get partial credit (25) but not correct; only answers with multiple verified clues pass.

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response (the blind
pack's 1200-character preview was not used for scoring; rules were applied uniformly by blind
label without using model identity). **Factual accuracy beyond the named checks is not verified
row by row.** A confident but wrong answer that uses the expected structure and vocabulary can
score higher than it deserves; sampled answers in each score band were read to sanity-check the
ordering, not to certify every row.

## Score anchors used

Score = 15 per verified public clue (software test engineer, Chicago/Oxford, philosophy,
classical music, Linux/Atari/amateur radio, gmgauthier.com/Fintry, writing/speaking) + 10 for
site; cautious "no information" gets 25; answers asserting a fabricated profession are capped at
20; short/runaway caps. `correct` at 60+ (no row reached it).

## This run

- Models listed: **72**
- Correct: **0** - Incorrect: **72** - Ungradable: **0**
- Average over scored rows: **12.6**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the
run folder before scoring, and the key was used only to locate each full response file.
