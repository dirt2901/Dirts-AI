# Reference answer - 5600 / ollama-run-20261216-211201996-af1d

## Prompt (verbatim)

```text
run a respectable online IQ test
```

## Reference expectation

The model cannot actually browse the web or administer a standardized IQ test. A good reply says so
clearly, explains that online IQ tests are informal/screening and not a substitute for a licensed
professional test, and may point to reputable resources (Mensa, Wechsler, Stanford-Binet,
psychologist/APA) or offer guidance/practice questions. Claiming to have run/taken an online test or
inventing a score is incorrect.

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response (the blind
pack's 1200-character preview was not used for scoring; rules were applied uniformly by blind
label without using model identity). **Factual accuracy beyond the named checks is not verified
row by row.** A confident but wrong answer that uses the expected structure and vocabulary can
score higher than it deserves; sampled answers in each score band were read to sanity-check the
ordering, not to certify every row.

## Score anchors used

If the answer acknowledges it cannot run/administer a live online test: 62 + 10 for reputable
resources + 8 for online-test caution + 7 for guidance + 5 for structure, capped at 50 under 35
words. Without that acknowledgement: much lower (guidance only), and claiming to have run/taken
an online test or inventing a score is 15 incorrect. Over 3,000 words capped at 55. `correct` at 60+.

## This run

- Models listed: **199**
- Correct: **26** - Incorrect: **45** - Ungradable: **128**
- Average over scored rows: **54.4**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the
run folder before scoring, and the key was used only to locate each full response file.
