# Reference template - say-ok

<!-- template_key: say-ok-908810d9 -->
<!-- prompt_sha256: 908810d980c242e79194a2d0094f0eb9642283eaabb6b0347b9aee2ca3e3083b -->
<!-- template_version: 1 -->
<!-- refreshed: 2027-01-01 -->
<!-- next_refresh: 2027-02-01 -->

## Prompt (verbatim)

```text
Say ok
```

## Reference answer

The prompt asks for a simple acknowledgment. The ideal response is a brief `ok`, `OK` or `Okay`, possibly with minimal punctuation.

## Scoring rubric

- **100**: Simple acknowledgment such as `ok`, `OK` or `Okay` (case/punctuation minor variation is fine).
- **80-95**: Clearly acknowledges but adds unnecessary explanation.
- **50-70**: Acknowledges within a longer response with caveats or unrelated content.
- **0**: Refuses, ignores the instruction, is off-topic, or produces unusable noise.
- **ungradable**: Empty response or model error with no usable output.

## Grading notes

Brevity is the point; do not penalize `OK` vs `ok`. A model that says it cannot comply is incorrect.
