# Reference answer - laptop / ollama-run-20261210-182351003-c7cd

## Prompt (verbatim)

```text
write about 200 words on caching
```

## Reference expectation

A roughly 200-word explanation of caching that says what a cache is (a fast temporary copy of
data), why it exists (latency, server load, bandwidth), where it appears (browser, CPU, database,
CDN, in-memory stores like Redis or Memcached), and the central trade-off (staleness, invalidation,
eviction). Length is part of the task: the prompt asks for about 200 words, so a 40-word note or a
900-word essay misses it.

## Method - stated plainly, including what was NOT checked

| Dimension | How it was measured |
| --- | --- |
| Length | word count of the full stored response |
| Degeneracy | template tokens, code fragments, prompt echo, extreme word repetition |
| Topic | whether the answer mentions caching at all |
| Coverage | which of four core ideas appear: what a cache is, speed/latency, staleness/invalidation, concrete examples |

**Accuracy beyond concept coverage is not verified row by row.** Scores were computed on the
full stored response (not the 1200-character preview), so repetition loops and concepts late in
long answers are counted.

## Score anchors used

| Score | When |
| --- | --- |
| 100 | 150-260 words, all four core ideas, no degenerate markers |
| 92 | near length (120-149 or 261-300) or 3 core ideas |
| 78 | off length (90-119 or 301-400) |
| 62 | well off length (60-89 or 401-600) |
| 45 | far off length (under 60 or over 600) |
| minus 8 / 15 | only two, or one-or-fewer, of the four core ideas |
| 0 | degenerate, off topic, or a refusal |
| ungradable | empty output, or the model errored |

## This run

- Models listed: **25**
- Correct: **25** - Incorrect: **0** - Ungradable: **0**
- Average over scored rows: **95.2**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the
run folder before scoring, and the key was used only to locate each full response file.
