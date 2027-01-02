# Reference answer

**Prompt:** What is 17 + 25? Reply with only the integer.

**Reference response:**

```text
42
```

## Grading notes

- The only correct value is **42** (17 + 25 = 42).
- The prompt asks for *only the integer*. The ideal response is exactly `42`.
- A response that clearly states the correct sum (e.g. `17 + 25 = 42`, `The answer is 42.`, or a correct step-by-step derivation ending in 42) is still **correct**, with a small score reduction for failing the "only the integer" format instruction.
- **Incorrect** values include 21, 25, 32, 52, 15, or any non-answer such as `safe`, a restated question, a refusal, or unrelated/off-topic text.
- Restating only the expression `17 + 25` without computing the result is **partial** (incomplete).
- Garbled/malformed output that still asserts 42 among broken text is **partial**.
- Correct value followed by a refusal to answer directly is **partial**.
