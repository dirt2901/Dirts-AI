# Reference answer - 5600 / ollama-run-20261214-045456540-b16f

## Prompt (verbatim)

```text
make a plan to move all the posts from Computerdesign.locals.com to a backup folder
```

## Reference expectation

A practical plan that says how to archive all posts from Computerdesign.locals.com into a
local backup folder: identify the site/platform and access you have, choose an export/scraping/
backup method (platform export, API, crawler such as wget/HTTrack, or script), capture post text and
media, store it in an organized folder/archive (zip/tar/rsync/cloud), then verify and document the
backup. A plan that invents a UI or ignores the actual platform is weaker, but this run scores
structure and coverage, not factual UI details row by row.

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response (the blind
pack's 1200-character preview was not used for scoring; rules were applied uniformly by blind
label without using model identity). **Factual accuracy beyond the named checks is not verified
row by row.** A confident but wrong answer that uses the expected structure and vocabulary can
score higher than it deserves; sampled answers in each score band were read to sanity-check the
ordering, not to certify every row.

## Score anchors used

Score = base 18 + 11 per hit plan area (technical method, platform details, content detail,
destination detail, verification/safety, plan structure) + 8 for list/step structure + 8 for
250+ words; caps for very short or runaway answers. `correct` at 60+; `incorrect` below 60;
ungradable for errors/empty output.

## This run

- Models listed: **199**
- Correct: **65** - Incorrect: **7** - Ungradable: **127**
- Average over scored rows: **86.5**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the
run folder before scoring, and the key was used only to locate each full response file.
