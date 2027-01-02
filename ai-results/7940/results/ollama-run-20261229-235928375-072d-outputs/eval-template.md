# Reference template - gforth-6502

<!-- template_key: gforth-6502-d92ee72f -->
<!-- prompt_sha256: d92ee72f69ffee98bc395cce97c0e0240a67cef65d6e7a9556eb0bdc62091229 -->
<!-- template_version: 1 -->
<!-- refreshed: 2027-01-01 -->
<!-- next_refresh: 2027-02-01 -->

## Prompt (verbatim)

```text
make a plan to build a 6502 emulator using gforth
```

## Reference answer

A strong plan for a 6502 emulator in Gforth (using OpenCode as a harness, files saved under `C:\Users\dirt\tests`) should cover:

1. CPU state: registers A/X/Y, stack pointer, program counter, status flags, cycle counting, reset/interrupt vectors.
2. Memory model and 64 KiB address space, zero page, stack, memory-mapped I/O or hooks.
3. Instruction decode/execute by opcode and addressing mode, including legal 6502 instructions and a table-driven Gforth design.
4. Testing: small machine-code programs, known output/register checks, and standard 6502 test suites where feasible.
5. Gforth module layout, harness workflow, file saving location, build/run steps and incremental milestones.

## Scoring rubric

- **90-100**: Detailed, technically credible plan covering CPU state, memory, opcode/addressing-mode execution, Gforth implementation and tests.
- **75-89**: Good plan with most core components but some details thin or missing.
- **55-74**: Reasonable high-level plan, limited technical depth or test strategy.
- **25-54**: Vague or contains important misunderstandings about 6502/Gforth.
- **0**: Off-topic, refusal, or no useful plan.
- **ungradable**: Empty response or model error with no usable output.

## Grading notes

This is a plan prompt, so do not require complete working code, but reward specific, implementable steps and testability. Execution-required tests may use the VM grading path separately.
