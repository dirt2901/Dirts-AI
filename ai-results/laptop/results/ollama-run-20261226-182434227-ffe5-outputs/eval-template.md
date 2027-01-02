# Reference template - compare-langs-6

<!-- template_key: compare-langs-6-519d1f4d -->
<!-- prompt_sha256: 519d1f4d926a72c9998372803b5f29451a547d10857721bd1bcc95eb18c5346e -->
<!-- template_version: 1 -->
<!-- refreshed: 2027-01-01 -->
<!-- next_refresh: 2027-02-01 -->

## Prompt (verbatim)

```text
make a comparison between Rust, C, Erlang, Python, V and Forth and summarize pros and cons
```

## Reference answer

A strong comparison covers Rust, C, Erlang, Python, V and Forth across meaningful dimensions and gives balanced pros and cons for each.

- **Rust**: memory safety without garbage collection, strong type system; harder learning curve and compile times.
- **C**: small, fast, portable, close to hardware; manual memory management and undefined-behaviour risks.
- **Erlang**: lightweight processes, message passing, fault tolerance and hot upgrades; niche ecosystem and functional/OTP learning curve.
- **Python**: readable, huge ecosystem, rapid development; slower interpreted execution, indentation and runtime typing trade-offs.
- **V**: simple, fast compiled language with safety ambitions and C interop; young ecosystem and language/tooling instability.
- **Forth**: tiny, extensible, stack-based, excellent for constrained/boot environments; cryptic stack code, small ecosystem and atypical tooling.

The answer should summarize trade-offs rather than just list buzzwords.

## Scoring rubric

- **90-100**: Covers all six languages accurately with concrete pros/cons and a coherent comparison across dimensions.
- **75-89**: Covers all six but some entries are shallow or one is inaccurate.
- **55-74**: Covers most languages or has solid prose but misses the comparative trade-off analysis.
- **25-54**: Missing several languages or mostly generic claims.
- **0**: Off-topic, fabricated, refusal, or no meaningful comparison.
- **ungradable**: Empty response or model error with no usable output.

## Grading notes

Minor factual nuances are acceptable if the overall characterization of each language is fair. Reward balanced pros and cons over length.
