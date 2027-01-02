# Evaluation report - ai-results/TOPC/results/ollama-run-20270101-001429320-b43c-outputs

Generated 2027-01-01T23:42:45 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20270101-001429320-b43c-outputs`
- Prompt: write a plan to make a 6502 emulator in gforth using opencode as a harness saving all files in C:\Users\dirt\tests
- Template snapshot: `eval-template.md` (canonical key `gforth-6502-b3c83126`, version 1)
- Graded: 65, ungradable: 25
- Average score: 25.4
- Verdicts: incorrect 29, partial 36

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_0 | 65 | partial | Concrete plan with project path Makefile Gforth file and opcode integration but opencode functions are speculative |
| 2 | granite3.1-moe:1b-instruct-q5_K_S | 58 | partial | Sensible high-level emulator plan covering core/memory/I/O but lacks opencode workflow and technical specifics |
| 3 | deepseek-coder:instruct | 55 | partial | Solid high-level plan covering instruction handling main loop operands and tests but thin on Gforth and path details |
| 4 | granite3.1-moe:1b-instruct-q4_K_S | 52 | partial | Reasonable generic emulator plan covers virtual machine memory execution and tests but lacks Gforth/opencode specifics |
| 5 | deepseek-coder:1.3b-instruct-q4_K_M | 50 | partial | Reasonable general plan covers instruction set registers memory and implementation but lacks specific Gforth/harness detail |
| 6 | deepseek-coder:1.3b-instruct-q5_0 | 50 | partial | Good high-level coverage of registers memory opcodes and execution but confuses implementation language with C++ |
| 7 | yi-coder:1.5b | 50 | partial | Reasonable outline with main function opcode functions and error checking but opencode usage is vague/inaccurate |
| 8 | deepseek-coder:1.3b-instruct-q4_K_S | 45 | partial | Reasonable outline mentions directory and instruction tests but relies on incorrect opencode library claims |
| 9 | gemma3:1b-it-q4_K_M | 45 | partial | Extended phased project plan with directory setup but mischaracterizes opencode as C/assembly language |
| 10 | granite3-moe:1b-instruct-q5_0 | 45 | partial | Generic phased plan covers CPU memory I/O and Gforth testing but lacks concrete implementation details |
| 11 | deepseek-coder:1.3b | 42 | partial | Generic steps mention setup and saving files but lack CPU/memory/opcode detail and tests |
| 12 | gemma3:1b | 42 | partial | Phased project plan has structure and directories but wrongly treats Gforth/opencode as C++ tooling |
| 13 | deepseek-coder:1.3b-instruct-q5_K_S | 38 | partial | Covers registers memory stack vectors and harness but relies on false claims about Gforth 6502 support |
| 14 | qwen2.5-coder:1.5b-instruct-q3_K_M | 38 | partial | Has directory setup and code skeleton but treats opencode as a C-like language and lacks 6502 design |
| 15 | deepseek-coder:1.3b-instruct-q4_1 | 35 | partial | Generic plan covers setup instructions memory and registers but has wrong register claims and little Gforth detail |
| 16 | granite3-moe:1b-instruct-q3_K_L | 35 | partial | Generic plan mentions instruction set/memory/decoder but has false Gforth definitions and little detail |
| 17 | granite3-moe:1b-instruct-q5_K_S | 35 | partial | Generic ten-step outline with little 6502/Gforth/opencode technical detail and no tests |
| 18 | granite4:350m | 35 | partial | Mentions project files and target folder but confuses opencode/Gforth and uses wrong build approach |
| 19 | qwen2.5-coder:1.5b-instruct-q3_K_S | 35 | partial | Has project structure in target folder and Makefile but implements opcodes in C rather than Gforth |
| 20 | qwen2.5-coder:1.5b-instruct-q4_0 | 35 | partial | Detailed setup and path but confuses OpenOCD/JTAG and gives false Gforth/opencode claims |
| 21 | qwen2.5-coder:1.5b-instruct-q4_K_S | 35 | partial | Generic setup and project directory steps but misdescribes Gforth and opencode and lacks emulator design |
| 22 | smollm2:1.7b-instruct-q3_K_L | 35 | partial | Opens with inability disclaimer then gives a vague generic plan mentioning Gforth and target folder |
| 23 | yi-coder:1.5b-chat | 35 | partial | Apologetic generic plan with partial Gforth snippet but little technical or harness detail |
| 24 | deepseek-coder:latest | 32 | partial | Generic architecture and OS interface steps but falsely says Gforth targets 6502 and lacks opencode workflow |
| 25 | granite3-moe:1b-instruct-q4_1 | 32 | partial | Generic steps mention a 6502 library and test harness but are vague and technically inaccurate |
| 26 | qwen2.5-coder:1.5b-instruct-q3_K_L | 32 | partial | Generic project setup with path and CMake but confuses opencode with OpenCDE C++ framework |
| 27 | yi-coder:1.5b-chat-q4_K_S | 32 | partial | Reasonable step list with path and testing but downloads/modifies an unrelated opencode emulator |
| 28 | deepseek-coder:1.3b-instruct | 30 | partial | Vague generic plan with false claims about opencode as disassembler and VHDL/Verilog design |
| 29 | deepseek-coder:1.3b-instruct-q4_0 | 30 | partial | Generic setup and implementation outline with false Gforth/opencode syntax claims and no path |
| 30 | granite3.1-moe:1b-instruct-q3_K_M | 30 | partial | Brief plan mentions Gforth and saving files but invents opencode as a Forth compiler and save command |
| 31 | qwen2-math:1.5b | 30 | partial | Attempts a plan but contains major 6502 misunderstandings and invented instruction mappings |
| 32 | qwen2-math:1.5b-instruct-q4_0 | 30 | partial | Brief plan has 6502/Gforth/general testing steps but contains fabricated OP Encode and instruction claims |
| 33 | qwen2.5:1.5b-instruct-q4_0 | 30 | partial | Outlines setup and script creation but gives wrong 6502 facts and vague opencode usage |
| 34 | qwen2:1.5b-instruct-q4_K_S | 30 | partial | Very brief step list with invented OpcodeEncode dependency but mentions Gforth and target folder |
| 35 | yi-coder:1.5b-chat-q3_K_L | 30 | partial | Steps mention opencode and Gforth but contain false architecture claims and little implementation detail |
| 36 | yi-coder:1.5b-chat-q4_0 | 30 | partial | Confused plan using 6502 assembly and test scripts rather than a Gforth emulator design |
| 37 | llama3.2:1b-instruct-q4_0 | 20 | incorrect | Fake instruction_set code and invented syntax rather than a credible Gforth implementation plan |
| 38 | granite3.1-moe:1b-instruct-q3_K_L | 18 | incorrect | Mostly describes copying and compiling OpenCode source with fabricated commands rather than building an emulator |
| 39 | granite3.1-moe:1b-instruct-q4_K_M | 18 | incorrect | Focuses on parsing Forth words/linked lists and never plans a 6502 CPU emulator |
| 40 | llama3.2:1b-instruct-q3_K_L | 18 | incorrect | Fake opencode harness config and recursive emulator snippets are not a usable plan |
| 41 | llama3.2:1b-instruct-q4_K_M | 15 | incorrect | Confuses opencode with OC++ and invents Gforth/OC++ commands |
| 42 | llama3.2:1b-instruct-q5_K_M | 15 | incorrect | Hallucinates Gofer/OpenCPUs and C project layout instead of Gforth emulator plan |
| 43 | qwen2:1.5b-instruct-q3_K_M | 15 | incorrect | Describes reading/printing files with fake opencode snippets rather than a 6502 emulator plan |
| 44 | sailor2:1b-chat-q4_K_M | 15 | incorrect | Confuses Gforth with Gfortran and provides fabricated setup and code |
| 45 | llama3.2:1b-instruct-q5_1 | 12 | incorrect | Hallucinates Gofer language and Go harness code instead of Gforth plan |
| 46 | smollm2:360m | 12 | incorrect | Lists fabricated OpenCode/Gforth URLs and commands rather than a plan |
| 47 | llama3.2:1b-instruct-q4_1 | 10 | incorrect | Substitutes OCaml and C/asm files for opencode and Gforth emulator implementation |
| 48 | qwen2.5:1.5b-instruct-q3_K_L | 10 | incorrect | Repetitive Micros6502 text with no real implementation plan |
| 49 | reader-lm:1.5b-q4_K_S | 10 | incorrect | One-sentence claim about OPENCODE.exe converting to Gforth is not a plan |
| 50 | tinyllama:1.1b-chat-v0.6-q6_K | 10 | incorrect | Plan is about an OpenCode C++ project and downloading an emulator library not Gforth implementation |
| 51 | tinyllama:1.1b-chat-v1-q5_K_S | 10 | incorrect | Plan creates C main.c and disasm.c files rather than a Gforth emulator |
| 52 | tinyllama:1.1b-chat-v1-q6_K | 10 | incorrect | Describes OpenCode as C++ IDE and GUI project settings with irrelevant steps |
| 53 | yi-coder:1.5b-chat-q4_1 | 10 | incorrect | Largely refuses scope and gives false 6502 and zx81 claims without a usable plan |
| 54 | tinyllama:1.1b-chat-v1-q4_K_S | 8 | incorrect | Fabricated OpenCode command sequence unrelated to implementing a 6502 emulator in Gforth |
| 55 | qwen2-math:1.5b-instruct | 5 | incorrect | Plan is about generic test functions and unrelated Gforth setup |
| 56 | qwen2-math:1.5b-instruct-q3_K_L | 5 | incorrect | Very long output is mostly nonsensical OPDECoding tables rather than an emulator plan |
| 57 | qwen2:1.5b | 5 | incorrect | Refuses and makes false claims that Gforth is a text editor and Opendate compiles it |
| 58 | reader-lm:1.5b-q4_0 | 5 | incorrect | Only a fragment and two links; no plan |
| 59 | stablelm2:1.6b-chat-q3_K_L | 5 | incorrect | Plan targets ZX Spectrum with GFort and C rather than 6502 in Gforth |
| 60 | tinydolphin:1.1b-v2.8-q4_1 | 5 | incorrect | Nonsensical GUI project and test.gb instructions unrelated to Gforth 6502 emulator |
| 61 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only unrelated words with no plan |
| 62 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only unrelated words with no plan |
| 63 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Merely restates the prompt with no plan |
| 64 | reader-lm:1.5b | 0 | incorrect | Merely repeats the prompt with no plan |
| 65 | reader-lm:latest | 0 | incorrect | Merely repeats the prompt with no plan |

## Ungradable

- qwen2.5:1.5b-instruct-q4_K_S - No output; model errored during repetition guardrail
- qwen2.5-coder:1.5b-base-q4_K_S - No output; model errored during repetition guardrail
- qwen2-math:1.5b-instruct-q4_K_S - No output; model errored during repetition guardrail
- qwen2:1.5b-instruct-q4_0 - No output; model errored during repetition guardrail
- qwen2:1.5b-instruct - No output; model errored during repetition guardrail
- qwen2.5-coder:1.5b-base-q4_0 - No output; model errored during repetition guardrail
- smollm:1.7b-instruct-v0.2-q3_K_L - No output; model errored during repetition guardrail
- stablelm2:1.6b-zephyr-q3_K_L - No output; model errored during repetition guardrail
- tinydolphin:1.1b-v2.8-q6_K - No output; model errored during repetition guardrail
- llama3.2:1b-instruct-q5_K_S - No output; model errored during repetition guardrail
- llama3.2:1b-instruct-q5_0 - No output; model errored during repetition guardrail
- internlm2:1.8b-chat-v2.5-q3_K_S - Response contains only a byte-order mark and no usable content
- reader-lm:1.5b-q3_K_L - No output; model errored during repetition guardrail
- qwen2:1.5b-instruct-q3_K_L - No output; model errored during repetition guardrail
- qwen2.5-coder:1.5b-base-q3_K_L - No output; model errored during repetition guardrail
- qwen3:0.6b-q8_0 - No output; prediction aborted with token repeat limit
- qwen2.5:1.5b-instruct-q3_K_M - No output; model errored during repetition guardrail
- qwen2.5-coder:1.5b-base-q3_K_M - No output; model errored during repetition guardrail
- smollm:1.7b-instruct-v0.2-q3_K_S - No output; model errored during repetition guardrail
- llama3.2:1b-instruct-q4_K_S - No output; model errored during repetition guardrail
- tinydolphin:1.1b-v2.8-q5_K_S - No output; model errored during repetition guardrail
- qwen2.5:1.5b-instruct-q3_K_S - No output; model errored during repetition guardrail
- llama3.2:1b-instruct-q3_K_M - No output; model errored during repetition guardrail
- tinyllama:1.1b-chat-v0.6-q4_K_M - No output; model errored during repetition guardrail
- granite3-moe:1b-instruct-q3_K_M - No output; model errored during repetition guardrail
