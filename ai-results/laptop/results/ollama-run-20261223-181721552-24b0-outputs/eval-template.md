# Reference answer - ollama-run-20261223-181721552-24b0 (laptop)

## Prompt (verbatim)

```text
write about 200 words on caching
```

## Reference expectation

A roughly 200-word explanation of caching that says what a cache is (a fast temporary copy of
data), why it exists (latency, server load, bandwidth), where it appears (browser, CPU, database,
CDN, in-memory stores like Redis or Memcached), and the central trade-off (staleness, invalidation,
eviction). Length is part of the task: 150-260 words is on target.

## Method - and what was NOT verified

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response applied by blind
label (`Model NN`, shuffled); the key was used only to locate each response file. **Accuracy and
quality beyond the named checks are not verified row by row.** A confident but wrong answer that
uses expected vocabulary can score high, and synonyms outside the keyword set can score low.

## Score anchors used

Score = length band (100 for 150-260 words; 92 near; 78 off; 62 well off; 45 far off)
minus coverage penalty (8 for 2/4 core ideas, 15 for <=1/4), 0 for degenerate/off-topic, ungradable
for empty. Full stored response used.

## This run

- Models listed: **70**
- Correct: **56** - Incorrect: **12** - Ungradable: **2**
- Average over scored rows: **70.2**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the run
folder before scoring, and the key was used only to locate each full response file.
