# Evaluation report - ai-results/7940/results/ollama-run-20261229-235928375-072d-outputs

Generated 2027-01-01T21:51:12 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261229-235928375-072d-outputs`
- Prompt: make a plan to build a 6502 emulator using gforth
- Template snapshot: `eval-template.md` (canonical key `gforth-6502-d92ee72f`, version 1)
- Graded: 22, ungradable: 3
- Average score: 35.3
- Verdicts: incorrect 9, partial 13

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-instruct-q3_K_M | 62 | partial | Covers registers, flags, memory, instruction loop, Gforth integration and tests, but memory sizes are wrong and the example Forth code is broken. |
| 2 | granite3.1-moe:1b-instruct-q4_K_M | 56 | partial | Coherent high-level plan covers architecture, instruction fetch/decode, interrupts and testing, but omits concrete registers, addressing modes and Gforth detail. |
| 3 | llama3.2:1b-instruct-q4_K_S | 55 | partial | High-level plan covers decoder, addressing modes, memory and tests, but is vague and adds irrelevant graphics and memory-allocation details. |
| 4 | deepseek-coder:1.3b | 52 | partial | General steps cover instruction set, interrupts, I/O and testing, but rely on C/Makefile and omit concrete Gforth and 6502 CPU details. |
| 5 | granite3.1-moe:1b-instruct-q4_K_S | 50 | partial | Covers memory, registers, instruction decode/execution and tests, but contains factual errors like 6-bit registers and invented Gforth dialects. |
| 6 | deepseek-coder:1.3b-instruct-q4_K_S | 45 | partial | Reasonable high-level outline mentioning architecture, registers, Gforth and testing, but lacks decode/addressing-mode detail or concrete steps. |
| 7 | granite3-moe:1b-instruct-q4_1 | 45 | partial | Brief on-topic steps mention architecture, instruction set, addressing modes, memory and testing, but have no technical depth. |
| 8 | llama3.2:1b-instruct-q4_K_M | 45 | partial | Generic architecture, memory, execution and testing steps, but 6502/Gforth specifics are thin and the example Gforth code is invalid. |
| 9 | deepseek-coder:1.3b-instruct-q4_1 | 42 | partial | Generic modular emulator plan with registers, memory and addressing modes, but confused about adding Forth instructions and thin on 6502/Gforth specifics. |
| 10 | gemma3:1b-it-q4_K_M | 40 | partial | Detailed phases and testing, but confuses 6502 instructions with BASIC-like commands and invents a BASIC parser and wrong registers. |
| 11 | deepseek-coder:1.3b-instruct-q4_0 | 38 | partial | Very generic steps mention installing Gforth, learning 6502 and testing, but give no implementation detail and digress to picking a project. |
| 12 | gemma3:1b | 35 | partial | Detailed phased plan but invents non-6502 instructions like read/write/unload and Gforth input/output commands, missing real opcodes and registers. |
| 13 | deepseek-coder:latest | 32 | partial | Basic on-topic plan covers opcodes, bus, memory and tests, but misstates Gforth's target and says 6502 memory is 8KB. |
| 14 | smollm:1.7b-instruct-v0.2-q3_K_S | 30 | incorrect | Focuses on writing 6502 machine code and assembly rather than a Gforth emulator, with repeated generic steps. |
| 15 | deepseek-coder:1.3b-instruct | 28 | incorrect | Confuses the task with building Gforth itself, invents gforthasm/glink, and proposes writing the emulator in Python/Ruby. |
| 16 | llama3.2:1b-instruct-q4_1 | 25 | incorrect | Mostly a fabricated file tree and extension layout with no real CPU, memory, opcode or Gforth implementation steps. |
| 17 | qwen2.5:1.5b-instruct-q3_K_M | 22 | incorrect | Treats it as a physical 6502 hardware/UART setup and wrongly calls Gforth a 6502 dialect rather than a software emulator plan. |
| 18 | deepseek-coder:instruct | 20 | incorrect | Mostly installation/build steps, invents a 6502 bus simulator, and treats building Gforth source as building the emulator. |
| 19 | llama3.2:1b-instruct-q4_0 | 20 | incorrect | Wrongly calls Gforth a Prolog dialect, writes the emulator in C, and gives fabricated Gforth build commands. |
| 20 | yi-coder:1.5b-chat-q3_K_L | 15 | incorrect | Wrongly claims the 6502 uses a Z80 architecture and describes translating Z80 code; no credible Gforth emulator plan. |
| 21 | tinyllama:1.1b-chat-v1-q5_K_S | 12 | incorrect | Plans the emulator in Gfortran with a Gfortran IDE, missing the requested Gforth implementation. |
| 22 | qwen2:1.5b-instruct-q3_K_M | 8 | incorrect | Shows a C Hello World and endless .string declarations, then claims a 6502 emulator was built; not a plan. |

## Ungradable

- qwen3:0.6b-q8_0 - No response; timed out after 10800s still streaming.
- qwen2.5-coder:1.5b-base-q3_K_M - No response; timed out after 10800s still streaming.
- tinydolphin:1.1b-v2.8-q5_K_S - No response; prediction aborted on token repeat limit.
