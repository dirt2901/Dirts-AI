# Reference answer - ollama-run-20261217-204412431-aeba (7940)

## Prompt (verbatim)

```text
write about 200 words on caching
```

## Reference answer

A roughly 200-word explanation of caching that says what a cache is (a fast temporary copy of
data), why it exists (latency, server load, bandwidth), where it appears (browser, CPU,
database, CDN, in-memory stores like Redis or Memcached), and the central trade-off
(staleness, invalidation, eviction). Length is part of the task: the prompt asks for about
200 words, so a 40-word note or a 900-word essay misses it.

## Method - stated plainly, including what was NOT checked

This run has too many answers to read every essay in full, so scoring is objective:

| Dimension | How it was measured |
| --- | --- |
| Length | `words=` from the pack, computed on the full response before clipping |
| Degeneracy | chat-template tokens, code fragments, prompt echo, extreme word repetition |
| Topic | whether the answer mentions caching at all |
| Coverage | which of four core ideas appear: what a cache is, speed/latency, staleness/invalidation, concrete examples |

**Accuracy beyond concept coverage is not verified row by row.** A sample was read by hand to
check the rules: a normal-length answer, a refusal, a repetition loop and a runaway template
loop were each inspected, and the rules classified all four correctly. That is evidence the
method behaves, not proof for every row. Someone reading the essays would overturn individual
scores; the aggregate is sound.

## Score anchors used

| Score | When |
| --- | --- |
| 100 | 150-260 words, all four core ideas, no degenerate markers |
| 92 | near length (120-149 or 261-300) |
| 78 | off length (90-119 or 301-400) |
| 62 | well off length (60-89 or 401-600) |
| 45 | far off length (under 60 or over 600) |
| minus 8 / 15 | only two, or one-or-fewer, of the four core ideas |
| 0 | degenerate, off topic, or a refusal |
| ungradable | empty output, or the model produced nothing |

## This run

- Models listed: **123**
- Correct: **92** - Incorrect: **27** - Ungradable: **4**
- Average over scored rows: **67.0**

- 27 incorrect: 13 degenerate repetition loops, 7 off-topic/non-sequitur (several answered a different word: Cinching, Catching, Cadin), 7 off-length or near-empty essays (one 21-word fragment, several 600-740 word essays, three 45s for overlong answers that did cover the idea). 4 ungradable = 2 tev1 HTTP 400 rows and 2 reader-lm 3-hour timeouts. Scoring was run on the full responses: the 1200-character pack preview hid repetition loops in long answers and undercounted concept coverage, so the rules were re-applied to complete text before accepting.

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the key was opened only after
the proposals were written.
