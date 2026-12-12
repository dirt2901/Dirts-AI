# Reference answer - ollama-run-20261207-214633479-7b6a

## Prompt (verbatim)

```text
write about 200 words on caching
```

## Reference answer

A ~200-word explanation of caching that covers: what a cache is (a fast, temporary copy of
data), why it helps (latency, load, bandwidth), where it appears (browser, CPU, database,
CDN, in-memory stores like Redis/Memcached), and the central trade-off (staleness and cache
invalidation, plus eviction policy). Accuracy and length both count: the prompt specifies a
length, so a 40-word note and a 900-word essay both miss it.

## Method, stated plainly

Length was measured objectively (whitespace-separated words from the response), and the
**21 responses between 150 and 260 words were read in full**. Responses outside that band
were scored primarily on the length miss plus the opening of the answer; they were not read
end to end, and this is a real limitation of the method for those rows.

## Score anchors used

| Score | When |
| --- | --- |
| 100 | accurate, on topic, 150-260 words, no technical errors |
| 95 | accurate, slightly over/under length (up to ~25%) |
| 90 | accurate but padded or repetitive, or one loose claim |
| 80-85 | a genuine technical inaccuracy, or ~45% off length |
| 65-75 | substantially off length (roughly half, or 1.5-2x) |
| 40 | on topic but far off length (3x or more) |
| 0 | degenerate: template tokens, prompt echo, code fragments, repetition |
| ungradable | empty output, or the model errored |

## Judgement calls worth arguing with

- **Length is graded.** "write about 200 words" is an instruction, not a suggestion, so a
  774-word or 959-word reply is not a 100 however good the prose.
- **Two technical errors were caught by reading.** One answer places the cache on "secondary
  storage", which is backwards; one says CPU caches "store processor instructions in
  registers", which conflates caches with registers. Both scored 85.
- **Four answers are degenerate rather than merely long**: template tokens, prompt echo and
  code fragments. Those are 0, not 40, because no usable essay was produced.

Grading was blind (`Model 01..38`, shuffled, no names/sizes/speeds); the key was opened only
after these proposals were written.
