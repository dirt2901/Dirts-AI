# Evaluation report - ai-results/laptop/results/ollama-run-20270101-010812292-d585-outputs

Generated 2027-01-01T22:37:01 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20270101-010812292-d585-outputs`
- Prompt: write a plan to make a 6502 emulator in gforth using opencode as a harness saving all files in C:\Users\dirt\tests
- Template snapshot: `eval-template.md` (canonical key `gforth-6502-b3c83126`, version 1)
- Graded: 82, ungradable: 27
- Average score: 25.3
- Verdicts: incorrect 48, partial 34

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite4:350m | 66 | partial | Covers registers flags memory layout opcodes addressing modes interrupts and unit tests; vague on Gforth and OpenCode details |
| 2 | granite3-moe:1b-instruct-q4_1 | 62 | partial | Covers 6502 registers memory/IO map opcodes addressing modes interrupts and simple tests; lacks concrete Gforth/OpenCode implementation |
| 3 | yi-coder:1.5b-chat-q4_K_S | 58 | partial | Covers 64K memory CPU registers fetch/decode/execute and unit tests; lacks addressing modes and Gforth specifics |
| 4 | gemma3:1b-it-q4_K_M | 56 | partial | Phase plan covers opcode definitions memory map fetch/decode/execute GForth and tests; missing registers/addressing and has fabrications |
| 5 | granite3.1-moe:1b-instruct-q4_K_S | 55 | partial | Covers address space registers instruction set memory access and tests; many repeated/nonsense steps and little Gforth detail |
| 6 | qwen2.5:1.5b-instruct-q3_K_L | 55 | partial | Steps cover memory layout CPU state fetch/decode/execute and testing; lacks opcode table addressing modes and harness detail |
| 7 | deepseek-coder:1.3b-instruct-q4_K_S | 52 | partial | Covers architecture memory VM instruction encoding interrupts and tests; lacks addressing modes Gforth details and save path |
| 8 | deepseek-coder:1.3b | 48 | partial | Covers 6502 components instruction set decode tests and docs; omits OpenCode harness and save path and has errors |
| 9 | granite3-moe:1b-instruct-q5_0 | 48 | partial | Sensible high-level steps include registers memory map instruction set test harness and save dir; little technical depth |
| 10 | gemma3:1b | 45 | partial | Detailed phase plan but misreads OpenCode as data encoding; weak 6502 CPU/addressing design |
| 11 | granite3-moe:1b-instruct-q5_K_M | 45 | partial | Concise lifecycle plan covers CPU core memory access harness testing; lacks specifics on opcodes/addressing |
| 12 | granite3-moe:1b-instruct-q5_K_S | 45 | partial | Generic lifecycle plan includes instruction decode and test harness; very thin on 6502 and Gforth details |
| 13 | qwen2.5:1.5b-instruct-q3_K_M | 45 | partial | Structured setup memory opcode stack interrupt harness and tests; uses fabricated module and lacks CPU detail |
| 14 | yi-coder:1.5b | 45 | partial | Brief plan covers CPU registers/flags/instructions harness and Gforth tests; too thin on memory and opcodes |
| 15 | qwen2.5-coder:1.5b-instruct-q3_K_M | 44 | partial | Structured C/Gforth file plan with opcode stubs and tests; not a real Gforth 6502 design |
| 16 | qwen2.5-coder:1.5b-instruct-q4_0 | 42 | partial | Structured Gforth/C harness plan with build/test steps; 6502 core mostly stubbed |
| 17 | granite3.1-moe:1b-instruct-q4_K_M | 40 | partial | Outline of plan sections including memory instruction set stack and test harness; mostly meta and non-specific |
| 18 | granite3.1-moe:1b-instruct-q5_K_S | 40 | partial | Initial file structure OpenCode init and test items then 40 filler documentation items; minimal 6502 design |
| 19 | qwen2.5-coder:1.5b-instruct-q3_K_S | 38 | partial | Mentions Opencode harness and C 6502 registers/memory/I/O; very incomplete and not in Gforth |
| 20 | sailor2:1b-chat-q4_K_M | 38 | partial | Long detailed plan but fabricated Gforth/OpenCode commands; weak 6502 fidelity |
| 21 | deepseek-coder:1.3b-instruct-q4_0 | 35 | partial | High-level setup harness C emulator integration and test steps; wrong translator premise and thin |
| 22 | deepseek-coder:latest | 35 | partial | Project structure and Gforth/opencode file outline with test mention; largely fabricated and thin |
| 23 | qwen2.5-coder:1.5b-instruct-q3_K_L | 35 | partial | Organized steps with tests and save path but treats OpenCode as C-to-6502 compiler; no real 6502 design |
| 24 | qwen2.5:1.5b-instruct-q3_K_S | 35 | partial | Gforth project layout and file loading with tests; lacks CPU memory and opcode design |
| 25 | llama3.2:1b-instruct-q5_K_S | 32 | partial | C++/Gforth project outline with harness/emulator skeleton; no 6502 CPU or opcode design |
| 26 | qwen3:0.6b-q8_0 | 32 | partial | Structured plan with bogus Gforth functions and compile/test steps; no real 6502 core |
| 27 | tinydolphin:1.1b-v2.8-q4_1 | 32 | partial | Mentions memory layout and register set plus save path; otherwise generic and uses fabricated commands |
| 28 | internlm2:1.8b-chat-v2.5-q3_K_M | 30 | partial | Five minimal steps mention project opencode save path and test; no emulator architecture |
| 29 | qwen2.5-coder:1.5b-base | 30 | partial | Setup and directory steps plus hello-world; no emulator architecture or 6502 logic |
| 30 | qwen2:1.5b-instruct-q4_K_S | 30 | partial | Vague steps create project and parse opcodes with fabricated example; no real 6502 core |
| 31 | smollm2:1.7b-instruct-q3_K_L | 30 | partial | Disclaimer plus generic setup file and testing advice; no 6502 architecture or opcodes |
| 32 | yi-coder:1.5b-chat | 30 | partial | Generic steps mentioning opcode library and harness; no CPU memory or opcode details |
| 33 | yi-coder:1.5b-chat-q4_0 | 30 | partial | Generic setup load interact save steps with wrong links; no emulator design |
| 34 | yi-coder:1.5b-chat-q4_K_M | 30 | partial | Steps modify/copy OpenCode library and run tests; vague and no 6502 architecture |
| 35 | deepseek-coder:instruct | 28 | incorrect | Mistakes task for GForth-to-6502 translator; no emulator or harness plan |
| 36 | qwen2:1.5b-instruct-q3_K_M | 28 | incorrect | Setup steps tell OpenCode to generate code; no emulator architecture or tests |
| 37 | qwen2.5-coder:1.5b-base-q3_K_L | 26 | incorrect | C harness with fabricated opencode API; no 6502 CPU or memory design |
| 38 | llama3.2:1b-instruct-q3_K_L | 24 | incorrect | Fabricated Gforth/OpenCode script for 6502; mostly invalid and lacks real emulator design |
| 39 | deepseek-coder:1.3b-instruct-q4_K_M | 22 | incorrect | Generic Gforth project and ISR steps with invalid syntax; no 6502 design |
| 40 | deepseek-coder:1.3b-instruct-q5_0 | 22 | incorrect | Vague parser/code-generator/C-interpreter plan; no valid Gforth 6502 emulator |
| 41 | deepseek-coder:1.3b-instruct-q5_K_S | 22 | incorrect | Generic Gforth syntax and bytecode translation steps with wrong examples; no 6502 plan |
| 42 | llama3.2:1b-instruct-q4_1 | 22 | incorrect | Focuses on assembler/language choices and fabricated files; no 6502 emulator or harness plan |
| 43 | tinydolphin:1.1b-v2.8-q6_K | 22 | incorrect | Confused harness pseudo-code listing registers/memory; no real 6502 emulator plan |
| 44 | yi-coder:1.5b-chat-q3_K_L | 22 | incorrect | Generic install/copy/run steps with fabricated links; no emulator design |
| 45 | yi-coder:1.5b-chat-q4_1 | 22 | incorrect | Creates an add/print program rather than a 6502 emulator plan |
| 46 | granite3-moe:1b-instruct-q3_K_M | 20 | incorrect | Generic goals/plan with CPython and cloud references; no 6502 implementation detail |
| 47 | llama3.2:1b-instruct-q4_K_S | 20 | incorrect | OCaml harness plan with invalid code; no Gforth 6502 emulator design |
| 48 | llama3.2:1b-instruct-q5_0 | 20 | incorrect | Fabricated C# Gforth wrapper and recursive code; no 6502 design |
| 49 | qwen2.5-coder:1.5b-base-q4_K_M | 20 | incorrect | Five vague steps about installing a simulator; no emulator design |
| 50 | qwen2.5:1.5b-instruct-q4_0 | 20 | incorrect | Wrong 6502/OpenCode/Gforth facts and very shallow steps |
| 51 | deepseek-coder:1.3b-instruct | 18 | incorrect | Confuses emulator with assembler/translator and RIFT; no coherent 6502 plan |
| 52 | tinyllama:1.1b-chat-v0.6-q6_K | 18 | incorrect | Fabricated Gforth GUI project outline with images; no 6502 implementation plan |
| 53 | granite3.1-moe:1b-instruct-q3_K_M | 15 | incorrect | Confuses Gforth with Z80 VM and 6502-on-Z80; no usable plan |
| 54 | llama3.2:1b-instruct-q4_K_M | 15 | incorrect | Fabricated OC++/Gforth project steps; no 6502 emulator design |
| 55 | qwen2-math:1.5b-instruct-q3_K_L | 15 | incorrect | Wrong 6502 facts and OPencode translation premise; no valid plan |
| 56 | qwen2-math:1.5b-instruct-q4_0 | 15 | incorrect | Fabricated gforth module/opencode command steps; no 6502 emulator design |
| 57 | qwen2:1.5b | 15 | incorrect | Contradictory refusal with vague C harness steps; no useful 6502 plan |
| 58 | qwen2:1.5b-instruct-q4_0 | 15 | incorrect | Fabricated OpenCode header/function definitions; no 6502 emulator plan |
| 59 | qwen:1.8b-chat-q3_K_S | 15 | incorrect | Fabricated GFORTE download and hello-world modules; no Gforth 6502 plan |
| 60 | smollm2:360m | 15 | incorrect | Confuses OpenCode with OpenCL and invents build steps; no 6502 emulator plan |
| 61 | qwen2-math:1.5b-instruct-q4_K_M | 12 | incorrect | Wrong 6502 facts and C-to-Gforth conversion premise; no valid plan |
| 62 | reader-lm:latest | 12 | incorrect | Fabricated GFort/Opencode steps and links; no 6502 emulator design |
| 63 | stablelm2:1.6b-zephyr-q4_0 | 12 | incorrect | Off-topic Rice2 emulator plan; no 6502 design |
| 64 | tinyllama:1.1b-chat-v1-q4_K_S | 12 | incorrect | Refusal plus opencode/openocd/gdb confusion; no usable plan |
| 65 | tinyllama:1.1b-chat-v1-q6_K | 12 | incorrect | Starts with refusal and gfortran/C++ confusion; no usable 6502 plan |
| 66 | deepseek-coder:1.3b-instruct-q4_1 | 10 | incorrect | Off-topic download/install steps; no usable 6502 Gforth plan |
| 67 | stablelm2:1.6b-chat | 10 | incorrect | Off-topic x86/MIPS 2Emulator plan; no 6502 emulator |
| 68 | stablelm2:1.6b-chat-q4_0 | 10 | incorrect | Off-topic x86 2Emulator plan; Gforth misdescribed as Scheme; no 6502 plan |
| 69 | stablelm2:chat | 10 | incorrect | Off-topic 2 emulator DOS/Windows plan; no 6502 |
| 70 | stablelm2:1.6b | 8 | incorrect | Off-topic 286/8086 assembly plan; no 6502 |
| 71 | stablelm2:1.6b-chat-q3_K_L | 8 | incorrect | Off-topic Foren forth/x86 nonsense; no 6502 plan |
| 72 | stablelm2:1.6b-zephyr | 8 | incorrect | Off-topic Rosir2 emulator plan; no 6502 |
| 73 | stablelm2:latest | 8 | incorrect | Off-topic MVS/COB/COFF 2-emulator plan; no 6502 |
| 74 | stablelm2:1.6b-zephyr-q3_K_L | 5 | incorrect | Off-topic C#/OpenEmu Recid2 emulator; no 6502 |
| 75 | stablelm2:zephyr | 5 | incorrect | Off-topic ROS2 emulator plan; no 6502 |
| 76 | qwen:1.8b-text-v1.5-q2_K | 3 | incorrect | Announces a plan but provides none |
| 77 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only unsafe S1; no plan |
| 78 | llama-guard3:1b-q4_K_M | 0 | incorrect | Output is only unsafe S1; no plan |
| 79 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only unsafe S1; no plan |
| 80 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Only repeats the prompt; no plan |
| 81 | reader-lm:1.5b-q4_0 | 0 | incorrect | Only repeats the prompt; no plan |
| 82 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Only repeats the prompt; no plan |

## Ungradable

- qwen:1.8b-text-v1.5-q3_K_S - Model error; no output (repetition loop)
- qwen:1.8b-chat-v1.5-q3_K_S - Model error; no output (repetition loop)
- granite3.1-moe:1b-instruct-q5_K_M - Model error; no output (repetition loop)
- llama3.2:1b-instruct-q5_1 - Model error; no output (repetition loop)
- granite3.1-moe:1b-instruct-q5_0 - Model error; no output (repetition loop)
- qwen2.5:1.5b-instruct-q4_K_S - Model error; no output (repetition loop)
- qwen2.5-coder:1.5b-instruct-q4_K_S - Model error; no output (repetition loop)
- qwen2.5-coder:1.5b-base-q4_K_S - Model error; no output (repetition loop)
- qwen2-math:1.5b-instruct-q4_K_S - Model error; no output (repetition loop)
- reader-lm:1.5b - Model error; no output (repetition loop)
- qwen2:1.5b-instruct - Model error; no output (repetition loop)
- qwen2.5-coder:1.5b-base-q4_0 - Model error; no output (repetition loop)
- qwen2-math:1.5b-instruct - Model error; no output (repetition loop)
- qwen2-math:1.5b - Model error; no output (repetition loop)
- smollm:1.7b-instruct-v0.2-q3_K_L - Model error; no output (token repeat limit)
- llama3.2:1b-instruct-q5_K_M - Model error; no output (repetition loop)
- internlm2:1.8b-chat-v2.5-q3_K_S - Model error; timed out with no usable response
- qwen2:1.5b-instruct-q3_K_L - Model error; no output (repetition loop)
- qwen2.5-coder:1.5b-base-q3_K_M - Model error; no output (repetition loop)
- smollm:1.7b-instruct-v0.2-q3_K_S - Model error; no output (repetition loop)
- llama3.2:1b-instruct-q4_0 - Model error; no output (repetition loop)
- tinyllama:1.1b-chat-v1-q5_K_S - Model error; no output (repetition loop)
- tinydolphin:1.1b-v2.8-q5_K_S - Model error; no output (repetition loop)
- granite3.1-moe:1b-instruct-q3_K_L - Model error; no output (repetition loop)
- granite3-moe:1b-instruct-q3_K_L - Model error; no output (repetition loop)
- llama3.2:1b-instruct-q3_K_M - Model error; no output (repetition loop)
- tinyllama:1.1b-chat-v0.6-q4_K_M - Model error; no output (repetition loop)
