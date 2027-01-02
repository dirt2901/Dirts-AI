# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-025529734-09d7-outputs

Generated 2027-01-01T23:05:55 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-025529734-09d7-outputs`
- Prompt: write a plan to make a 6502 emulator in gforth using opencode as a harness saving all files in C:\Users\dirt\tests
- Template snapshot: `eval-template.md` (canonical key `gforth-6502-b3c83126`, version 1)
- Graded: 67, ungradable: 23
- Average score: 30.5
- Verdicts: incorrect 28, partial 39

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_K_S | 70 | partial | Solid high-level plan covering 6502 architecture addressing modes registers memory mapping and resources but thin on opcode tests |
| 2 | deepseek-coder:instruct | 58 | partial | Reasonable generic plan covering instruction set registers and flags plus testing but no 6502 memory or opcode specifics |
| 3 | qwen2.5:1.5b-instruct-q3_K_M | 58 | partial | Clear directory layout in target path with script harness and test files but thin on technical specifics |
| 4 | granite3.1-moe:1b-instruct-q4_K_M | 57 | partial | Structured plan with data types CPU/RAM/ROM instruction table ROM load I/O and memory with moderate depth |
| 5 | deepseek-coder:1.3b-instruct-q5_K_S | 55 | partial | Coherent on-topic plan covering architecture opcode execution registers flags and interface with some errors |
| 6 | llama3.2:1b-instruct-q5_1 | 55 | partial | Covers project setup device functions registers and instruction execution but relies on a fabricated wizard |
| 7 | granite3-moe:1b-instruct-q3_K_L | 52 | partial | High-level steps mention memory ALU interrupts and the file path but remain vague with no test detail |
| 8 | granite3-moe:1b-instruct-q3_K_M | 52 | partial | Reasonable generic research design implementation and testing steps with little technical depth |
| 9 | qwen2.5:1.5b-instruct-q3_K_L | 52 | partial | Reasonable generic plan covering emulator state instructions interrupts and testing with low depth |
| 10 | deepseek-coder:1.3b-instruct-q4_0 | 50 | partial | On-topic architecture plan with memory mapping CPU/memory and I/O but generic with fabricated tools |
| 11 | deepseek-coder:1.3b-instruct-q4_1 | 50 | partial | Reasonable generic plan covering instruction set CPU/memory implementation instruction emulation and testing with low depth |
| 12 | granite3-moe:1b-instruct-q5_0 | 50 | partial | On-topic generic steps for CPU memory I/O and tests but treats opencode vaguely and lacks opcode or addressing detail |
| 13 | qwen2.5-coder:1.5b-base-q3_K_L | 50 | partial | Long padded text but does list CPU registers addressing modes instructions main loop and file paths |
| 14 | qwen2.5-coder:1.5b-base-q4_K_S | 50 | partial | Short honest plan with steps instruction set link example Gforth word and test run but shallow |
| 15 | gemma3:1b | 48 | partial | Detailed phased project setup with dirs and tests in target path but C-centric and misreads opencode |
| 16 | gemma3:1b-it-q4_K_M | 45 | partial | Structured phased plan with tests but C-centric and misreads the opencode role |
| 17 | granite3-moe:1b-instruct-q5_K_S | 45 | partial | Steps cover harness module emulator and tests in target directory but rely on a nonexistent opencode library |
| 18 | yi-coder:1.5b-chat | 45 | partial | On-topic steps for emulator harness testing and file structure but very shallow and vague |
| 19 | qwen2.5:1.5b-instruct-q3_K_S | 42 | partial | Directory layout and test-oriented steps but invents tools like Codeomain and HDK and .f4l files |
| 20 | granite3-moe:1b-instruct-q4_1 | 40 | partial | Steps cover CPU memory registers and tests but add irrelevant graphics and input and vague tools |
| 21 | qwen2.5-coder:1.5b-instruct-q4_0 | 40 | partial | Detailed steps with 64K memory and code but implements in C rather than Gforth |
| 22 | granite3.1-moe:1b-instruct-q4_K_S | 38 | partial | Generic research and design outline with an incorrect description of Gforth and little 6502 substance |
| 23 | qwen2:1.5b-instruct-q4_K_S | 38 | partial | Admits unfamiliarity with the 6502 then gives a generic plan mentioning registers addressing modes and tests |
| 24 | qwen3:0.6b-q8_0 | 38 | partial | Organized steps but pseudo-Forth code is invalid and the plan stays generic |
| 25 | deepseek-coder:1.3b-instruct-q4_K_M | 35 | partial | Has main loop opcode decode memory mapping and tests but wrongly claims 16 CPU registers |
| 26 | deepseek-coder:1.3b-instruct-q5_0 | 35 | partial | Generic steps include an opcode table idea but misdescribe Gforth and opencode |
| 27 | granite3.1-moe:1b-instruct-q3_K_L | 35 | partial | Lists steps and opcode ideas but includes invented opcodes and an opencode interpreter claim |
| 28 | granite3.1-moe:1b-instruct-q3_K_M | 35 | partial | Outline of sections and generic steps mentioning Gforth OpenCode and the directory with little technical content |
| 29 | llama3.2:1b-instruct-q3_K_L | 35 | partial | C and Makefile-based opencode harness plan uses the wrong language and fabricated code |
| 30 | llama3.2:1b-instruct-q5_K_S | 32 | partial | Splits C and Gforth files and invents opencode library calls though some harness intent is present |
| 31 | qwen2.5-coder:1.5b-instruct-q3_K_L | 32 | partial | Gives Gforth file-output snippets but no actual 6502 emulation design or tests |
| 32 | deepseek-coder:1.3b-instruct-q4_K_S | 30 | partial | Mentions 6502 instructions and memory map but chooses a C++ project with vague steps |
| 33 | deepseek-coder:latest | 30 | partial | Generic plan misidentifies opencode as parser and describes compiler phases with little 6502 detail |
| 34 | smollm2:1.7b-instruct-q3_K_L | 30 | partial | Opens with a refusal then gives very generic guidance on building and testing a minimal emulator |
| 35 | deepseek-coder:1.3b-instruct | 28 | partial | Misdescribes Gforth as a 6502 emulator and opencode as a disassembler indicating significant misconceptions |
| 36 | granite4:350m | 28 | partial | Uses x86 registers EAX etc for the 6502 and mentions game logic indicating serious technical errors |
| 37 | llama3.2:1b-instruct-q5_K_M | 26 | partial | Structured steps and state machine idea but based on nonexistent OCPE harness and fake Gforth syntax |
| 38 | llama3.2:1b-instruct-q5_0 | 25 | partial | Right direction but replaces the opencode harness with Objective-C classes and fabricated Gforth IDE steps |
| 39 | qwen2:1.5b-instruct-q4_0 | 25 | partial | Fabricated menu-driven Opencode steps but direction is an emulator project in Gforth |
| 40 | deepseek-coder:1.3b | 22 | incorrect | Clones an unrelated franz-emu repo and centers on a C harness vague and mostly wrong |
| 41 | qwen2.5-coder:1.5b-instruct-q3_K_S | 22 | incorrect | Clones an OpenCode repo and writes the emulator in C off-language and thin |
| 42 | qwen2:1.5b | 22 | incorrect | Invents a Gforth editor workflow and shows x86-style assembly not a credible 6502 plan |
| 43 | tinydolphin:1.1b-v2.8-q5_K_S | 22 | incorrect | Fabricated opencode tarball URL with thin extract and compile steps and no real emulator plan |
| 44 | tinyllama:1.1b-chat-v1-q6_K | 22 | incorrect | Misidentifies opencode as a 6502 emulator repo and gives CMake build steps with no Gforth emulator plan |
| 45 | yi-coder:1.5b | 22 | incorrect | Uses an invented open-code library and non-6502 sample code in a weak plan |
| 46 | yi-coder:1.5b-chat-q3_K_L | 22 | incorrect | Confuses the 6502 with a YM2612 audio chip and invents an OpenCode assembler role |
| 47 | yi-coder:1.5b-chat-q4_0 | 22 | incorrect | Fabricates opencode CLI commands and workflow unrelated to real Gforth or an opencode harness |
| 48 | yi-coder:1.5b-chat-q4_1 | 22 | incorrect | Says to write the emulator in assembly/NASM and compile with opencode misunderstanding Gforth |
| 49 | yi-coder:1.5b-chat-q4_K_S | 22 | incorrect | Treats Opencode as a downloadable emulator with thin steps and little actual design |
| 50 | smollm:1.7b-instruct-v0.2-q3_K_S | 20 | incorrect | Invents an opencode init/add workflow producing .l files largely irrelevant to a Gforth 6502 emulator |
| 51 | smollm2:360m | 18 | incorrect | Invents an opencode harness library and .ph build steps with no 6502 design |
| 52 | llama3.2:1b-instruct-q3_K_M | 15 | incorrect | Invents a QPL harness language and build system off-track for Gforth |
| 53 | llama3.2:1b-instruct-q4_K_M | 15 | incorrect | Invents an OCena harness and fake code not a credible Gforth plan |
| 54 | qwen2-math:1.5b-instruct-q3_K_L | 15 | incorrect | Gforth X11 and makecc flow is largely unrelated to 6502 emulation |
| 55 | qwen2:1.5b-instruct-q3_K_L | 15 | incorrect | Invents an Opendrive tool and gives trivial copy and compile steps without emulator design |
| 56 | reader-lm:1.5b-q4_K_S | 15 | incorrect | Nested outline drifting into VMs .exe and GUI tasks not a coherent emulator plan |
| 57 | tinydolphin:1.1b-v2.8-q6_K | 15 | incorrect | Repetitive made-up Gforth run-statement workflow with no real emulator design |
| 58 | qwen2:1.5b-instruct-q3_K_M | 12 | incorrect | Presents a Python-like fake opencode script as Gforth and is not usable |
| 59 | stablelm2:1.6b-chat-q3_K_L | 12 | incorrect | Tails OS and gforth.bin/config.g steps unrelated to a 6502 emulator |
| 60 | reader-lm:1.5b | 10 | incorrect | Plans a VHDL/G4T emulator off-topic for Gforth and the 6502 task |
| 61 | sailor2:1b-chat-q4_K_M | 10 | incorrect | Groovy package and Makefile gibberish unrelated to Gforth 6502 work |
| 62 | stablelm2:1.6b-zephyr-q3_K_L | 8 | incorrect | Plan for a Resistor2 emulator with nonsensical tools and off-topic content |
| 63 | tinyllama:1.1b-chat-v1-q5_K_S | 5 | incorrect | Rust/Cargo/Cairo steps about an Open Code emulator are off-topic |
| 64 | reader-lm:latest | 2 | incorrect | Only echoes the prompt with no plan |
| 65 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is just unsafe S1 tokens with no plan |
| 66 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is just unsafe S1 tokens with no plan |
| 67 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Off-topic Int class and operator code with no emulator plan |

## Ungradable

- granite3.1-moe:1b-instruct-q5_0 - Timed out with no response section
- qwen2.5:1.5b-instruct-q4_K_S - Guardrail repetition loop with no output
- qwen2.5-coder:1.5b-instruct-q4_K_S - Guardrail repetition loop with no output
- qwen2-math:1.5b-instruct-q4_K_S - Guardrail repetition loop with no output
- reader-lm:1.5b-q4_0 - Guardrail repetition loop with no output
- qwen2:1.5b-instruct - Guardrail repetition loop with no output
- qwen2.5:1.5b-instruct-q4_0 - Timed out with no response section
- qwen2.5-coder:1.5b-base-q4_0 - Guardrail repetition loop with no output
- qwen2-math:1.5b-instruct - Guardrail repetition loop with no output
- qwen2-math:1.5b - Guardrail repetition loop with no output
- smollm:1.7b-instruct-v0.2-q3_K_L - Guardrail repetition loop with no output
- tinyllama:1.1b-chat-v0.6-q6_K - Guardrail repetition loop with no output
- internlm2:1.8b-chat-v2.5-q3_K_S - Timed out with no response section
- reader-lm:1.5b-q3_K_L - Guardrail repetition loop with no output
- qwen:1.8b-text-v1.5-q2_K - Guardrail repetition loop with no output
- llama3.2:1b-instruct-q4_1 - Guardrail repetition loop with no output
- qwen2.5-coder:1.5b-instruct-q3_K_M - Guardrail repetition loop with no output
- qwen2.5-coder:1.5b-base-q3_K_M - Prediction aborted with no response section
- llama3.2:1b-instruct-q4_K_S - Guardrail repetition loop with no output
- llama3.2:1b-instruct-q4_0 - Guardrail repetition loop with no output
- tinydolphin:1.1b-v2.8-q4_1 - Guardrail repetition loop with no output
- tinyllama:1.1b-chat-v0.6-q4_K_M - Guardrail repetition loop with no output
- tinyllama:1.1b-chat-v1-q4_K_S - Guardrail repetition loop with no output
