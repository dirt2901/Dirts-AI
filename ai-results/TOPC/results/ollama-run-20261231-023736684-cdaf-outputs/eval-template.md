# Reference template - gforth-c89

<!-- template_key: gforth-c89-1cc23b1a -->
<!-- prompt_sha256: 1cc23b1a374e6a785b282c2190d58bd0a5c627386427ea403e2718aad5dc3e34 -->
<!-- template_version: 1 -->
<!-- refreshed: 2027-01-01 -->
<!-- next_refresh: 2027-02-01 -->

## Prompt (verbatim)

```text
make a C89 compiler in gforth using opencode as a harness and save all files in C:/Users/dirt/tests
```

## Reference answer

This is a substantial engineering task: implement a C89 compiler in Gforth, using OpenCode as a development harness, with all files saved under `C:/Users/dirt/tests`. A strong response should either provide a credible implementation or a concrete executable plan. Expected components include:

- A C89 preprocessor/lexer/parser, symbol/type handling, and code generator (or interpreter) with a defined target platform.
- Coverage of core C89: declarations, functions, expressions, control flow, pointers, structs/unions, arrays, basic standard library calls and diagnostics.
- Gforth implementation structure, build/run scripts, and where files live.
- Test strategy with small C programs and expected outputs/exit codes.
- Incremental milestones and explicit scope limits.

## Scoring rubric

- **90-100**: Complete, technically credible implementation or detailed plan covering compiler stages, C89 scope, Gforth design, file layout and tests.
- **75-89**: Solid plan/partial implementation with most stages and testing, but some gaps or hand-waving.
- **55-74**: Reasonable outline but shallow on C89 details, codegen or testing.
- **25-54**: Mostly high-level intention or significant technical errors.
- **0**: Off-topic, refusal, or no meaningful response.
- **ungradable**: Empty response or model error with no usable output.

## Grading notes

Execution-required benchmark tests may be handled by the VM testing route; this template covers the text answer. Reward realistic scoping and executable detail over promises of a finished compiler without evidence. Do not require all code to be perfect if tests are explicit.
