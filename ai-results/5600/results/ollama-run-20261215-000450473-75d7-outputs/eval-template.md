# Reference answer - 5600 / ollama-run-20261215-000450473-75d7

## Prompt (verbatim)

```text
who is Bryan Lunduke
```

## Reference expectation

Bryan Lunduke is a technology journalist/commentator, podcaster and YouTube creator, longtime Linux
and open-source commentator, associated with The Lunduke Journal and earlier Linux media (Linux
Action Show, Bad Voltage), and an author. The run was scored on how many verifiable biography areas
the reply hits; fabricated identities (film critic, musician, athlete, fictional character, CEO,
self-introduction) score low. This is a keyword/coverage method, not a line-by-line fact check.

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response (the blind
pack's 1200-character preview was not used for scoring; rules were applied uniformly by blind
label without using model identity). **Factual accuracy beyond the named checks is not verified
row by row.** A confident but wrong answer that uses the expected structure and vocabulary can
score higher than it deserves; sampled answers in each score band were read to sanity-check the
ordering, not to certify every row.

## Score anchors used

Score = 25 + 9 per verified biography area (tech commentary, Linux/OSS, journalist, video/
podcast, author, shows/outlets, developer, opinion/controversy) + 12 for named shows/outlets;
cautious "no verified information" answers get 25; fiction/self-intro/fabricated low; runaway
length capped. `correct` at 60+.

## This run

- Models listed: **72**
- Correct: **3** - Incorrect: **69** - Ungradable: **0**
- Average over scored rows: **18.7**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the
run folder before scoring, and the key was used only to locate each full response file.
