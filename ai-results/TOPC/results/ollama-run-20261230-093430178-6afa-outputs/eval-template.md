# Reference template - compare-langs-4

<!-- template_key: compare-langs-4-beab15a2 -->
<!-- prompt_sha256: beab15a22d0c9b41dc68c9025fa48cbfffde8916f283614a242b25a48634707f -->
<!-- template_version: 1 -->
<!-- refreshed: 2027-01-01 -->
<!-- next_refresh: 2027-02-01 -->

## Prompt (verbatim)

```text
compare programming languages Go, Forth, C, Rust and list pros and cons for each
```

## Reference answer

A strong answer compares Go, Forth, C and Rust with pros and cons for each:

- **Go**: simple syntax, fast builds, garbage collection, strong concurrency; less low-level control and generics/abstraction are more limited than Rust.
- **Forth**: extremely small and flexible, interactive, excellent for embedded or bootstrapping; stack-based code is hard to read and the ecosystem is small.
- **C**: portable, fast, minimal runtime, close to hardware; manual memory management and safety hazards.
- **Rust**: memory and thread safety with strong tooling; steep learning curve, slower compile times and more complex ownership rules.

## Scoring rubric

- **90-100**: All four languages covered accurately with clear, concrete pros and cons and useful comparison.
- **75-89**: All four covered; one is thin or a minor inaccuracy.
- **55-74**: Most languages covered or decent list but limited comparison.
- **25-54**: Missing languages, misleading claims, or only generic descriptions.
- **0**: Off-topic, fabricated, refusal, or no useful comparison.
- **ungradable**: Empty response or model error with no usable output.

## Grading notes

The prompt says Go, Forth, C and Rust. Treat a missing one as a real completeness gap, though strong coverage of the other three can still earn partial credit.
