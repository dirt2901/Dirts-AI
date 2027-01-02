# Reference template - python-to-v-plan

<!-- template_key: python-to-v-plan-7c2c54b1 -->
<!-- prompt_sha256: 7c2c54b1b2a5dc8d27d61700b5dcede44081c729560d99576d211aeb90e92a76 -->
<!-- template_version: 1 -->
<!-- refreshed: 2027-01-01 -->
<!-- next_refresh: 2027-02-01 -->

## Prompt (verbatim)

```text
make a plan to covert python to V
```

## Reference answer

A practical plan should include:

1. Inventory the Python project: modules, dependencies, dynamic features, tests, performance and platform requirements.
2. Establish a V toolchain (`v`, compiler, formatter, test runner) and a small proof of concept covering file I/O, concurrency, FFI to C or Python if needed.
3. Decide rewrite versus incremental port: keep Python as a reference oracle, translate leaf modules first, and define module boundaries.
4. Port data models, control flow and libraries; handle Python idioms explicitly (duck typing, exceptions, generators, GC, packaging) and replace unavailable packages.
5. Add V unit/integration tests from Python tests, differential-test outputs, benchmark performance, and document deployment/build steps.
6. Plan a staged cutover with rollback and track known gaps.

## Scoring rubric

- **90-100**: Concrete staged plan covering discovery, tooling, translation, testing, performance and cutover, with realistic V-specific caveats.
- **75-89**: Good structure and most key steps, but some gaps in testing or ecosystem/library handling.
- **55-74**: Generic migration advice, only partly tailored to Python-to-V.
- **25-54**: Shallow list, major omissions, or unrealistic assumptions.
- **0**: Off-topic, refusal, or no actionable plan.
- **ungradable**: Empty response or model error with no usable output.

## Grading notes

The prompt says 'covert'; interpret it as 'convert'. Do not penalize the model for not copying that typo.
