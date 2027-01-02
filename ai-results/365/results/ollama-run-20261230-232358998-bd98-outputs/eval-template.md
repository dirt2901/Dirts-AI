# Reference answer: Plan for a 6502 emulator in Gforth using OpenCode

Goal: implement a 6502 CPU emulator in Gforth/Forth, driven by OpenCode (the AI coding-agent CLI/harness), with every project file saved under `C:\Users\dirt\tests`.

## 1. Set up the workspace and tools
- Install a current Gforth release and verify `gforth` starts from a terminal.
- Install and authenticate the OpenCode CLI, and verify `opencode` runs. OpenCode is the AI coding-agent harness used to write, review, and test the code; it is not a 6502 library or emulator.
- Create `C:\Users\dirt\tests`, initialize a git repository there, and start OpenCode in that directory so it can read and edit the project files.
- Keep all source files, scripts, documentation, and test files inside `C:\Users\dirt\tests`.

## 2. Define the emulator architecture
- Model the 6502 accurately: 64 KiB byte-addressable memory, 16-bit PC, 8-bit A/X/Y/SP registers, status flags N, V, Z, C, D, I, stack at $0100-$01FF, reset vector at $FFFC/$FFFD, and IRQ/NMI/BRK vectors at $FFFE/$FFFA.
- Use 8-bit opcodes and support the 13 addressing modes (implied, accumulator, immediate, zero page, zero page,X/Y, absolute, absolute,X/Y, relative, (zp,X), (zp),Y, and indirect JMP).
- Plan files such as `src/memory.fs`, `src/cpu.fs`, `src/opcodes.fs`, `src/emulator.fs`, `tests/`, and `README.md`, all under `C:\Users\dirt\tests`.

## 3. Implementation phases with OpenCode
1. **Memory and bus**: Implement byte read/write, ROM/image loading, and reset-vector fetch in Forth; add bounds/region checks.
2. **CPU state and execution loop**: Implement registers, flags, fetch-decode-execute, cycle counting, reset, and single-step/trace hooks.
3. **Instruction set**: Implement official 6502 opcodes and addressing modes incrementally, using a dispatch table or structured case words in Gforth; cover loads/stores, transfers, arithmetic/logic (including ADC/SBC with carry and overflow), shifts/rotates, compares, branches, jumps/calls/returns, stack operations, flags, BRK/RTI, and NOP.
4. **Execution harness**: Add a small CLI/monitor in Forth to load a raw binary at an address, set PC, step or run, and dump registers/memory.
5. **Tests**: Write Forth unit tests for flags, ADC/SBC, stack, branches, and addressing modes; run small hand-assembled 6502 programs and a known 6502 functional test image if available. Use OpenCode to generate tests, run them with `gforth tests/<test>.fs`, inspect failures, and fix the emulator.
6. **Documentation**: Document build/run commands (for example `gforth src/emulator.fs`), implemented opcodes, limitations, and test results in `C:\Users\dirt\tests\README.md`.

## 4. OpenCode usage
- Use OpenCode prompts to implement one module or instruction group at a time, review its diffs, and ask it to run the Gforth tests after each change.
- Keep plans/notes in OpenCode and in `C:\Users\dirt\tests\NOTES.md`; commit working milestones with git.

## 5. Acceptance criteria
- Running Gforth on the project loads without errors and executes a small 6502 test program.
- Instruction/flag tests pass or known failures are documented.
- All project files live under `C:\Users\dirt\tests`.
