# Evaluation report - ai-results/5600/results/ollama-run-20261231-115427426-130a-outputs

Generated 2027-01-01T21:39:39 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261231-115427426-130a-outputs`
- Prompt: write a plan to make a 6502 emulator in gforth using opencode as a harness saving all files in C:\Users\dirt\tests
- Template snapshot: `eval-template.md` (canonical key `gforth-6502-b3c83126`, version 1)
- Graded: 109, ungradable: 52
- Average score: 21.7
- Verdicts: incorrect 62, partial 47

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q4_K_M | 66 | partial | Most core areas covered (architecture CPU memory harness tests) but vague and opencode unclear. |
| 2 | granite3-moe:1b-instruct-q5_K_M | 62 | partial | Covers registers memory decoder interrupts and tests but generic and lacks addressing details. |
| 3 | granite3.1-moe:1b-instruct-q5_K_M | 58 | partial | Decent structure covering CPU/memory/addressing modes/tests but placeholder Gforth and opencode claims. |
| 4 | granite3.1-moe:1b-instruct-q5_1 | 56 | partial | Steps cover instruction set addressing modes core and tests but Gforth details flawed. |
| 5 | granite3-moe:1b-instruct-q3_K_M | 52 | partial | Reasonable architecture plan with CPU memory I/O interrupts and tests but generic. |
| 6 | qwen2.5:1.5b-instruct | 52 | partial | Organized plan covers CPU memory instructions and tests but placeholder syntax. |
| 7 | qwen2.5:1.5b-instruct-q3_K_L | 52 | partial | Structured plan with emulator loop memory addressing and tests but thin. |
| 8 | yi-coder:1.5b-chat-q4_1 | 52 | partial | Reasonable outline covering instructions memory harness and testing but shallow. |
| 9 | qwen2.5:1.5b-instruct-q4_0 | 48 | partial | Organized plan with files and tests but opencode misdescribed and logic thin. |
| 10 | gemma3:1b-it-qat | 45 | partial | Phased plan with PC memory instruction decode and tests but inaccuracies and Gforth confusion. |
| 11 | granite3-moe:1b-instruct-q3_K_L | 42 | partial | Generic project steps cover structure and testing but little technical depth. |
| 12 | deepseek-coder:1.3b-instruct-q4_K_M | 40 | partial | Gives 6502 C skeleton with memory/registers but not Gforth and mostly code not plan. |
| 13 | gemma3:1b-it-q8_0 | 40 | partial | Phased plan mentions decode and memory but misrepresents OpenEncode and lacks detail. |
| 14 | deepseek-coder:1.3b-instruct-q5_K_M | 38 | partial | Sensible components (emulator assembler tests Gforth integration) but generic and opencode missing. |
| 15 | llama3.2:1b-instruct-q4_1 | 38 | partial | Mentions registers fetch/decode/execute and cycles but OPCODE fiction and shallow. |
| 16 | qwen2.5:1.5b-instruct-q4_K_S | 38 | partial | Structured generic plan but opencode misdescribed and no opcode/memory details. |
| 17 | deepseek-coder:1.3b-instruct | 35 | partial | Some steps for emulator loop and tests but vague and partly wrong. |
| 18 | deepseek-coder:instruct | 35 | partial | Generic design with memory array and breakpoints but no Gforth specifics. |
| 19 | qwen2-math:1.5b-instruct-q4_0 | 35 | partial | Structured but generic with fabricated OpenCode frame usage. |
| 20 | qwen2.5-coder:0.5b-base-fp16 | 35 | partial | Has directory and file structure but describes opencode as an IDE and lacks design. |
| 21 | qwen2.5-coder:1.5b-base-q4_1 | 35 | partial | Generic install/project/define/test steps with little technical depth. |
| 22 | qwen2.5-coder:1.5b-instruct-q4_0 | 35 | partial | Step list with incorrect 6502 assembly and no Gforth emulator design. |
| 23 | qwen2.5:1.5b | 35 | partial | Coherent generic plan but thin on CPU/memory/opcode specifics. |
| 24 | yi-coder:1.5b-chat-q4_K_M | 35 | partial | Assembler/simulator/library steps but vague and no addressing detail. |
| 25 | deepseek-coder:1.3b | 32 | partial | Generic clone/setup/write/test steps with little 6502 content. |
| 26 | granite3.1-moe:1b-instruct-q3_K_L | 32 | partial | Clone/modify OpenCode steps with some structure but vague and inaccurate. |
| 27 | yi-coder:1.5b-chat-q3_K_L | 32 | partial | Steps include emulator and tests but opencode described as assembler with invented .GAS flow. |
| 28 | yi-coder:1.5b-chat-q4_K_S | 32 | partial | Phased steps mention registers memory and tests but vague and partly wrong. |
| 29 | yi-coder:1.5b-chat-q5_K_S | 32 | partial | Some 6502 instruction names but opencode mischaracterized and plan vague. |
| 30 | deepseek-coder:1.3b-instruct-q4_K_S | 30 | partial | Plan confuses Gforth with an assembler and omits CPU/memory/opcode design. |
| 31 | deepseek-coder:1.3b-instruct-q4_0 | 28 | partial | Sketchy Makefile/C-file plan mentions harness and instructions but little detail. |
| 32 | granite3.1-moe:1b-instruct-q4_K_S | 28 | partial | Structure present but OpenCode described as x86 fork and details wrong. |
| 33 | internlm2:1.8b-chat-v2.5-q3_K_L | 28 | partial | Generic setup/design/test steps with little emulator detail. |
| 34 | qwen2.5-coder:1.5b-base-q4_K_S | 28 | partial | Placeholder skeleton with wrong opencode description and no real architecture. |
| 35 | qwen2:1.5b-instruct-q4_K_S | 28 | partial | Short generic steps mention instructions and tests but no real design. |
| 36 | smollm:1.7b-instruct-v0.2-q3_K_S | 28 | partial | Directory and opencode compiler steps but no real emulator design. |
| 37 | yi-coder:1.5b-chat | 28 | partial | Some emulator loop and PC discussion but wrong registers and commands. |
| 38 | deepseek-coder:1.3b-instruct-q4_1 | 25 | partial | High-level C/plugin plan misdescribes opencode and lacks Gforth design. |
| 39 | deepseek-coder:1.3b-instruct-q5_K_S | 25 | partial | Generic steps with opencode as assembler converter; shallow and partly wrong. |
| 40 | granite3-moe:1b-instruct-q5_1 | 25 | partial | Generic ten-step outline with no technical details. |
| 41 | granite3-moe:1b-instruct-q5_K_S | 25 | partial | Generic list with fabricated Gforth clock/interrupt primitives. |
| 42 | granite3.1-moe:1b-instruct-q3_K_M | 25 | partial | Environment setup only; misdescribes OpenCode as Forth-to-C compiler. |
| 43 | qwen2.5-coder:1.5b-instruct-q3_K_M | 25 | partial | Detailed but builds a C emulator with Makefiles instead of a Gforth plan. |
| 44 | qwen2:1.5b | 25 | partial | Six vague steps naming tests and directory but no design. |
| 45 | qwen2:1.5b-instruct-q4_K_M | 25 | partial | Vague steps treat Opencode as a game engine and give no technical design. |
| 46 | smollm2:1.7b-instruct-q4_K_S | 25 | partial | Refusal preamble then generic planning steps; no emulator design. |
| 47 | yi-coder:1.5b-chat-q5_0 | 25 | partial | Crude pseudo-Gforth core mentions opcodes but no real plan. |
| 48 | deepseek-coder:1.3b-instruct-q5_0 | 20 | incorrect | Misunderstands Gforth and proposes writing an interpreter instead. |
| 49 | granite3-moe:1b-instruct-q5_0 | 20 | incorrect | Wrong 6502 registers and generic advice. |
| 50 | qwen2-math:1.5b-instruct-q3_K_L | 20 | incorrect | Wrong 16-bit 6502 description and largely generic. |
| 51 | qwen2.5:1.5b-instruct-q3_K_S | 20 | incorrect | Fictional Opcode library description with no real implementation plan. |
| 52 | qwen2:1.5b-instruct-q3_K_M | 20 | incorrect | Only vague test-harness steps with invented gforth flags. |
| 53 | qwen3:0.6b-q8_0 | 20 | incorrect | Pseudo-Gforth snippets and opencode compile claims with no real design. |
| 54 | sailor2:1b | 20 | incorrect | Fabricated Gforth module syntax and no credible 6502 emulator plan. |
| 55 | smollm2:1.7b-instruct-q4_0 | 20 | incorrect | Invented gforth git clone/compile commands and no emulator architecture. |
| 56 | stablelm2:1.6b-chat-q4_K_M | 20 | incorrect | C/x86 emulator code with gcc; not a Gforth plan. |
| 57 | yi-coder:1.5b-chat-q4_0 | 20 | incorrect | Fictional opencode emulator setup with no real architecture. |
| 58 | gemma3:1b | 18 | incorrect | Long GELF/GCC hallucination with no usable plan. |
| 59 | granite3-moe:1b-instruct-q4_1 | 18 | incorrect | Generic project list about an OpenCode ROM and no Gforth design. |
| 60 | reader-lm:1.5b-q4_K_S | 18 | incorrect | Project-management platitudes with no technical plan. |
| 61 | deepseek-coder:1.3b-instruct-q5_1 | 15 | incorrect | Invents Gforth-6502 that directly implements 6502; no plan. |
| 62 | deepseek-coder:latest | 15 | incorrect | Misdescribes Gforth and proposes interpreter/parser instead. |
| 63 | internlm2:1.8b-chat-v2.5-q3_K_S | 15 | incorrect | Very vague four-point plan with no technical substance. |
| 64 | llama3.2:1b-instruct-q3_K_L | 15 | incorrect | Misdescribes OPencode and writes C++ file for task. |
| 65 | llama3.2:1b-instruct-q6_K | 15 | incorrect | Invalid pseudo-Gforth syntax with no coherent emulator plan. |
| 66 | qwen2-math:1.5b | 15 | incorrect | Wrong architecture claims and OPencode C compilation confusion. |
| 67 | qwen2-math:1.5b-instruct-q4_1 | 15 | incorrect | Factually wrong 6502/Compaq and opcode Gforth-to-C claims. |
| 68 | qwen2-math:1.5b-instruct-q4_K_M | 15 | incorrect | Wrong 6502 description and encode/decode confusion. |
| 69 | qwen:1.8b-chat-q3_K_S | 15 | incorrect | Clone opencode and build C sockets with gfortran; wrong plan. |
| 70 | tinyllama:1.1b-chat-v1-q4_K_S | 15 | incorrect | gfortran/opencode confusion with vague steps. |
| 71 | yi-coder:1.5b | 15 | incorrect | C code in .gforth files and empty opcode skeleton. |
| 72 | granite4:350m | 12 | incorrect | Wrong Gforth/assembler claims and generic steps. |
| 73 | llama3.2:1b-instruct-q5_0 | 12 | incorrect | Invalid pseudo-Gforth module syntax; no usable plan. |
| 74 | llama3.2:1b-instruct-q5_K_M | 12 | incorrect | Go project and fake opencode harness; not a Gforth plan. |
| 75 | llama3.2:1b-instruct-q5_K_S | 12 | incorrect | Generates C++ emulator with fake Gforth calls. |
| 76 | qwen2:1.5b-instruct | 12 | incorrect | Repetitive familiarization steps with no emulator plan. |
| 77 | qwen2:1.5b-instruct-q3_K_L | 12 | incorrect | Invented opencode/gforth CLI commands and no architecture. |
| 78 | qwen2:1.5b-instruct-q4_1 | 12 | incorrect | pip install gforth plus C++ harness; wrong tooling. |
| 79 | qwen:1.8b-chat-v1.5-q3_K_L | 12 | incorrect | Repetitive long output about adding opcodes/OOP with no coherent plan. |
| 80 | stablelm2:1.6b-chat-q3_K_L | 12 | incorrect | Gforth/.NET confusion with no 6502 emulator plan. |
| 81 | stablelm2:1.6b-zephyr-q3_K_L | 12 | incorrect | Off-target Dry Run emulator/tooling list. |
| 82 | tinydolphin:1.1b-v2.8-q6_K | 12 | incorrect | Invented proj/module/sub-variable syntax with no real emulator design. |
| 83 | tinyllama:1.1b-chat-v0.6-q4_K_M | 12 | incorrect | Long rambling output misdescribes Gforth and opencode with no usable plan. |
| 84 | tinyllama:1.1b-chat-v1-q5_K_S | 12 | incorrect | Downloads an emulator and writes a batch wrapper; no plan. |
| 85 | qwen2.5-coder:1.5b-instruct-q3_K_S | 10 | incorrect | Recommends VICE instead of planning the requested emulator. |
| 86 | qwen:1.8b-chat-q3_K_L | 10 | incorrect | GFORTE/CMake fiction; wrong toolchain. |
| 87 | sailor2:1b-chat-q8_0 | 10 | incorrect | CMake/yaml/gfortran nonsense. |
| 88 | sailor2:1b-chat-q4_K_M | 8 | incorrect | Gfortran/CMake/OpenSUSE confusion; wrong toolchain. |
| 89 | stablelm2:1.6b-chat-q4_0 | 8 | incorrect | 8086 emulator plan; off-topic architecture. |
| 90 | llama3.2:1b-instruct-q4_0 | 5 | incorrect | OpenOffice harness nonsense; off-topic tools. |
| 91 | qwen2:0.5b-instruct-fp16 | 5 | incorrect | Off-topic hardware board setup rather than software emulator. |
| 92 | qwen:1.8b-chat-q3_K_M | 5 | incorrect | GFORTEMS IDE fiction; wrong tools. |
| 93 | reader-lm:1.5b-q3_K_L | 5 | incorrect | Off-topic GFortran/C compilation nonsense. |
| 94 | stablelm2:1.6b | 5 | incorrect | 8080/7-segment emulator; wrong architecture. |
| 95 | stablelm2:1.6b-zephyr-q4_0 | 5 | incorrect | Rosy2 emulator pseudocode; wrong subject and tools. |
| 96 | stablelm2:chat | 5 | incorrect | Z80/OpenType assembler plan; wrong architecture and tools. |
| 97 | stablelm2:latest | 5 | incorrect | Off-topic V2/V8 emulator nonsense. |
| 98 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | File/directory steps with no emulator design. |
| 99 | stablelm2:1.6b-zephyr-q4_K_S | 3 | incorrect | Off-topic Rosalind emulator plan. |
| 100 | qwen:1.8b-chat-v1.5-q3_K_M | 2 | incorrect | Degenerate repeated URL junk with no usable plan. |
| 101 | qwen:1.8b-text-v1.5-q2_K | 2 | incorrect | Degenerate repeated-token garbage with no usable plan. |
| 102 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only unsafe/S1 guardrail text. |
| 103 | llama-guard3:1b-q4_1 | 0 | incorrect | Output is only the word safe. |
| 104 | llama-guard3:1b-q4_K_M | 0 | incorrect | Output is only unsafe/S1 guardrail text. |
| 105 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only unsafe/S1 guardrail text. |
| 106 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Asks for clarification instead of answering. |
| 107 | reader-lm:1.5b | 0 | incorrect | Repeats the prompt verbatim with no plan. |
| 108 | reader-lm:1.5b-q4_0 | 0 | incorrect | Repeats the prompt verbatim with no plan. |
| 109 | reader-lm:latest | 0 | incorrect | Repeats the prompt verbatim with no plan. |

## Ungradable

- falcon3:1b-instruct-q4_K_M - Empty response containing only a BOM.
- smollm:1.7b-instruct-v0.2-q4_K_M - No response; guardrail repetition loop error.
- smollm2:1.7b-instruct-q4_K_M - No response; guardrail repetition loop error.
- qwen:1.8b-text-v1.5-q3_K_L - No response; guardrail repetition loop error.
- stablelm2:1.6b-zephyr-q4_K_M - No response; guardrail repetition loop error.
- reader-lm:1.5b-q4_1 - No response; guardrail repetition loop error.
- qwen2.5:1.5b-instruct-q4_1 - No response; guardrail repetition loop error.
- qwen2.5-coder:1.5b-instruct-q4_1 - No response; guardrail repetition loop error.
- qwen:1.8b-text-v1.5-q3_K_M - No response; guardrail repetition loop error.
- granite3-dense:2b-instruct-q2_K - No response; guardrail repetition loop error.
- granite3.1-dense:2b-instruct-q2_K - No response; guardrail repetition loop error.
- smollm:1.7b-instruct-v0.2-q4_K_S - No response; guardrail repetition loop error.
- reader-lm:0.5b-fp16 - No response; guardrail repetition loop error.
- qwen2.5:0.5b-instruct-fp16 - No response; guardrail repetition loop error.
- qwen2.5-coder:0.5b-instruct-fp16 - No response; prediction aborted on token repeat limit.
- smollm:latest - No response; guardrail repetition loop error.
- smollm:1.7b-instruct-v0.2-q4_0 - No response; guardrail repetition loop error.
- smollm:1.7b - No response; guardrail repetition loop error.
- stablelm2:1.6b-chat-q4_K_S - No response; guardrail repetition loop error.
- reader-lm:1.5b-q4_K_M - No response; guardrail repetition loop error.
- qwen2.5:1.5b-instruct-q4_K_M - No response; guardrail repetition loop error.
- qwen2.5-coder:1.5b-instruct-q4_K_M - No response; guardrail repetition loop error.
- qwen2.5-coder:1.5b-instruct - No response; guardrail repetition loop error.
- qwen2.5-coder:1.5b-base-q4_K_M - No response; guardrail repetition loop error.
- qwen2.5-coder:1.5b-base - No response; guardrail repetition loop error.
- stablelm2:zephyr - No response; guardrail repetition loop error.
- stablelm2:1.6b-zephyr - No response; guardrail repetition loop error.
- stablelm2:1.6b-chat - No response; guardrail repetition loop error.
- qwen:1.8b-text-v1.5-q3_K_S - No response; guardrail repetition loop error.
- qwen:1.8b-chat-v1.5-q3_K_S - No response; guardrail repetition loop error.
- internlm2:1.8b-chat-v2.5-q3_K_M - Empty response containing only a BOM.
- llama3.2:1b-instruct-q5_1 - No response; guardrail repetition loop error.
- granite3.1-moe:1b-instruct-q5_K_S - No response; guardrail repetition loop error.
- granite3.1-moe:1b-instruct-q5_0 - No response; prediction aborted on token repeat limit.
- qwen2.5-coder:1.5b-instruct-q4_K_S - No response; guardrail repetition loop error.
- qwen2-math:1.5b-instruct-q4_K_S - No response; guardrail repetition loop error.
- qwen2:1.5b-instruct-q4_0 - No response; guardrail repetition loop error.
- qwen2.5-coder:1.5b-base-q4_0 - No response; guardrail repetition loop error.
- qwen2-math:1.5b-instruct - No response; guardrail repetition loop error.
- smollm:1.7b-instruct-v0.2-q3_K_L - No response; guardrail repetition loop error.
- smollm2:1.7b-instruct-q3_K_L - No response; prediction aborted on token repeat limit.
- tinyllama:1.1b-chat-v0.6-q6_K - No response; guardrail repetition loop error.
- qwen2.5-coder:1.5b-instruct-q3_K_L - No response; guardrail repetition loop error.
- qwen2.5:1.5b-instruct-q3_K_M - No response; guardrail repetition loop error.
- qwen2.5-coder:1.5b-base-q3_K_M - No response; guardrail repetition loop error.
- llama3.2:1b-instruct-q4_K_M - No response; guardrail repetition loop error.
- gemma3:1b-it-q4_K_M - No response; guardrail repetition loop error.
- llama3.2:1b-instruct-q4_K_S - No response; guardrail repetition loop error.
- tinydolphin:1.1b-v2.8-q5_K_S - No response; guardrail repetition loop error.
- smollm2:360m - No response; guardrail repetition loop error.
- tinydolphin:1.1b-v2.8-q4_1 - No response; guardrail repetition loop error.
- llama3.2:1b-instruct-q3_K_M - No response; guardrail repetition loop error.
