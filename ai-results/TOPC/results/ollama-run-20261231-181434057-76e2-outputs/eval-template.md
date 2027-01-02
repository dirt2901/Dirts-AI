# Reference template - python-to-forth-steps

<!-- template_key: python-to-forth-steps-5af0e8c9 -->
<!-- prompt_sha256: 5af0e8c9ce83b795bbc80223b1b1b66c6d8904b253f334420dcf0b20fcebb50c -->
<!-- template_version: 1 -->
<!-- refreshed: 2027-01-01 -->
<!-- next_refresh: 2027-02-01 -->

## Prompt (verbatim)

```text
list steps to convert python into Forth
```

## Reference answer

A useful sequence for converting Python into Forth:

1. Select a Forth dialect/toolchain (for example gforth) and define the target environment and I/O model.
2. Inventory the Python program's functions, data structures, control flow and dependencies; decide what can be rewritten rather than translated line-by-line.
3. Map Python values and containers to Forth stack cells, memory, arrays or dictionary entries; document stack effects for each word.
4. Translate leaf functions into Forth words, handling conditionals, loops, variables, strings and exceptions explicitly.
5. Build reusable words for common patterns, then integrate modules and replace libraries with Forth equivalents or host interfaces.
6. Write tests against the Python reference outputs, debug stack/underflow issues, and refactor for readability and performance.

## Scoring rubric

- **90-100**: Clear step-by-step method reflecting Forth's stack paradigm, data representation, incremental translation, testing and toolchain choice.
- **75-89**: Solid steps with most key ideas, but light on Forth-specific details or testing.
- **55-74**: Reasonable generic migration steps with limited Forth depth.
- **25-54**: Vague or technically confused; treats Forth like Python syntax.
- **0**: Off-topic, refusal, or no usable steps.
- **ungradable**: Empty response or model error with no usable output.

## Grading notes

Reward recognition that Forth is stack-based and usually requires redesign, not a literal syntax translation.
