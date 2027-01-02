# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-194610597-6b68-outputs

Generated 2027-01-01T23:24:08 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-194610597-6b68-outputs`
- Prompt: write a plan to make a 6502 emulator in gforth using opencode as a harness saving all files in C:\Users\dirt\tests
- Template snapshot: `eval-template.md` (canonical key `gforth-6502-b3c83126`, version 1)
- Graded: 64, ungradable: 26
- Average score: 23.3
- Verdicts: incorrect 27, partial 37

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_K_S | 52 | partial | Solid high-level outline with registers memory opcodes timing and tests but thin on Gforth specifics |
| 2 | gemma3:1b | 50 | partial | Detailed phased roadmap with registers stack memory opcodes and testing but relies on invented OpEncode C modules |
| 3 | qwen2.5-coder:1.5b-base-q4_0 | 48 | partial | Sensible Gforth fs module layout and opcode harness files but minimal implementation and test detail |
| 4 | deepseek-coder:1.3b-instruct-q5_0 | 45 | partial | Covers architecture opcode table CPU memory and IO modules but stays generic with no test detail |
| 5 | qwen2.5-coder:1.5b-base-q4_K_S | 45 | partial | Attempts concrete Gforth state and parse execute definitions though fabricated syntax and thin tests |
| 6 | granite3-moe:1b-instruct-q3_K_L | 42 | partial | On-topic milestones covering architecture opcode tables registers memory and testing but very generic |
| 7 | granite3.1-moe:1b-instruct-q5_0 | 42 | partial | Reasonable staged plan through setup emulator subroutines and opencode integration but high level |
| 8 | gemma3:1b-it-q4_K_M | 40 | partial | Detailed phased plan with structure and tests but uses C files and invented Gforth library command |
| 9 | deepseek-coder:1.3b-instruct-q5_K_S | 38 | partial | Generic outline with environment design and tests but misidentifies opencode and omits Gforth specifics |
| 10 | granite3-moe:1b-instruct-q5_0 | 38 | partial | Generic plan covering research Gforth core opencode harness tests and docs |
| 11 | llama3.2:1b-instruct-q5_K_S | 38 | partial | Structured layout and main.forth with registers memory instructions but mischaracterizes opencode with GUI assets |
| 12 | tinyllama:1.1b-chat-v1-q5_K_S | 38 | partial | On-topic generic steps covering architecture decoder state machine interrupts and tests but wrong tool name |
| 13 | yi-coder:1.5b-chat | 38 | partial | Reasonable outline of install design emulate test but misdescribes Gforth and lacks opcode detail |
| 14 | yi-coder:1.5b-chat-q4_1 | 38 | partial | Covers environment cycle instructions and tests with some factual errors like 6502 origin |
| 15 | deepseek-coder:1.3b-instruct-q4_K_S | 35 | partial | Generic on-topic steps environment write emulator harness assemble test document |
| 16 | granite3-moe:1b-instruct-q3_K_M | 35 | partial | Generic research plan design write test document steps with no 6502 or Gforth detail |
| 17 | qwen3:0.6b-q8_0 | 35 | partial | Structured steps with configure save location but gforth script is only placeholder comments |
| 18 | deepseek-coder:1.3b-instruct | 32 | partial | Shallow component list assembler emulator debugger tests docs with wrong tool roles |
| 19 | qwen2.5-coder:1.5b-instruct-q3_K_M | 32 | partial | Wrongly claims Gforth is a 6502 interpreter and writes C code but includes registers memory and helper steps |
| 20 | deepseek-coder:1.3b-instruct-q4_K_M | 30 | partial | Sketchy outline mixing Gforth files with C handlers and GCC requirements |
| 21 | deepseek-coder:instruct | 30 | partial | Plausible setup implement harness compile test sequence but emulator written in C not Gforth |
| 22 | deepseek-coder:latest | 30 | partial | Shallow sequence learn assembly choose emulator harness assemble link run without Gforth detail |
| 23 | llama3.2:1b-instruct-q4_1 | 30 | partial | Structured outline but treats Gforth as environment/compiler and picks C++ plus vague architecture steps |
| 24 | qwen2.5-coder:1.5b-base-q3_K_M | 30 | partial | Staged setup source compile test plan with confused opencode and GCC usage and no 6502 detail |
| 25 | qwen2.5-coder:1.5b-instruct-q4_K_S | 30 | partial | Plausible setup and Forth module idea but mischaracterizes opencode and gives fabricated code |
| 26 | qwen2:1.5b-instruct-q3_K_M | 30 | partial | Sketchy steps install opencode assemble and save files but misdefines tools and omits emulator internals |
| 27 | deepseek-coder:1.3b | 25 | partial | Vague discussion describing Gforth as teaching language and opencode as low-level library |
| 28 | deepseek-coder:1.3b-instruct-q4_0 | 25 | partial | Generic install compile debug steps with wrong Gforth source build approach and no emulator design |
| 29 | granite3-moe:1b-instruct-q4_1 | 25 | partial | Generic numbered steps assuming OpenCode contains a 6502 emulator with no Gforth detail |
| 30 | granite4:350m | 25 | partial | Basic directory and environment outline but main implementation is C code not Gforth |
| 31 | qwen2-math:1.5b-instruct-q4_0 | 25 | partial | Mentions harness compile link test but misunderstands opcode as translation and links with 6502 chip |
| 32 | qwen2.5-coder:1.5b-instruct-q3_K_L | 25 | partial | Basic setup and directory steps then writes C code with only a memory array comment |
| 33 | yi-coder:1.5b-chat-q3_K_L | 25 | partial | Confused account of Gforth and opencode assembler with C++ compilation steps |
| 34 | yi-coder:1.5b-chat-q4_0 | 25 | partial | Lists generic learning and build steps while wrongly calling Gforth Python-like scripting |
| 35 | yi-coder:1.5b-chat-q4_K_S | 25 | partial | Mentions 6502 memory and CPU basics but mislabels opencode as C++ APU emulator and writes C++ |
| 36 | granite3.1-moe:1b-instruct-q4_K_S | 22 | partial | Outline sections but misstates Gforth as 8080 assembly language and gives no real steps |
| 37 | llama3.2:1b-instruct-q3_K_M | 22 | partial | Generic high-level steps using invented GoForth and opencode C++ interface to a 6502 chip |
| 38 | llama3.2:1b-instruct-q5_1 | 18 | incorrect | Assumes Gforth GUI project creation and invents opencode harness configuration syntax |
| 39 | deepseek-coder:1.3b-instruct-q4_1 | 15 | incorrect | Claims Gforth is a 6502 emulator and lists generic download configure steps |
| 40 | llama3.2:1b-instruct-q4_0 | 15 | incorrect | C code with nonsense opcode table and unrelated enum instructions instead of Gforth emulator |
| 41 | sailor2:1b-chat-q4_K_M | 15 | incorrect | CMake and invented gth syntax steps are unrelated to Gforth 6502 work |
| 42 | tinyllama:1.1b-chat-v0.6-q4_K_M | 15 | incorrect | Declines code generation then gives invented opencode command and C file shuffling |
| 43 | internlm2:1.8b-chat-v2.5-q3_K_S | 12 | incorrect | Very short npm install and generic setup steps with no emulator content |
| 44 | llama3.2:1b-instruct-q4_K_S | 12 | incorrect | Invents OpenGCCC harness and fake gforth define syntax mixed with C |
| 45 | qwen2-math:1.5b-instruct-q4_K_S | 12 | incorrect | Invokes OP.Encode with hypothetical doubleword mappings unrelated to 6502 instruction set |
| 46 | qwen2.5-coder:1.5b-base-q3_K_L | 12 | incorrect | Fabricated require opencode.fs and emulate 6502 lines give no real emulator plan |
| 47 | qwen2:1.5b | 12 | incorrect | Invents Opedate harness and C/asm files building 6502.exe |
| 48 | yi-coder:1.5b | 12 | incorrect | Switches to Python ADC example and ignores Gforth and opencode harness |
| 49 | qwen2:1.5b-instruct | 10 | incorrect | Fabricated C++ opencode API inside a gforth file and wrong compile/run steps |
| 50 | smollm2:1.7b-instruct-q3_K_L | 10 | incorrect | Assumes Gforth has File New Project GUI workflow with no technical content |
| 51 | smollm2:360m | 10 | incorrect | Fake HuggingFace Gforth link pip harness and repeated emulator.ph steps |
| 52 | stablelm2:1.6b-chat-q3_K_L | 10 | incorrect | Conflates Gforth with GFort and QEMU and describes Forth emulator not 6502 |
| 53 | tinydolphin:1.1b-v2.8-q4_1 | 10 | incorrect | Fabricated opencode zip and running emulator to print Hello World |
| 54 | tinydolphin:1.1b-v2.8-q6_K | 10 | incorrect | Uses npm install inside gforth and invented opencode menu commands |
| 55 | qwen2-math:1.5b | 8 | incorrect | Invents OP-Encoder as archival encoding scheme and ignores emulator semantics |
| 56 | qwen2-math:1.5b-instruct | 8 | incorrect | Describes Gforth as Pascal-like and opencode as Pascal compiler with no real emulator plan |
| 57 | reader-lm:latest | 8 | incorrect | Four trivial steps copying opencode docs with no plan |
| 58 | stablelm2:1.6b-zephyr-q3_K_L | 8 | incorrect | Describes Gforth as GNU C compiler and plans a Forth not 6502 emulator |
| 59 | qwen2-math:1.5b-instruct-q3_K_L | 5 | incorrect | Generic class-based programming outline unrelated to Gforth or 6502 |
| 60 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | Talks gfortran pacman qemu and raspios with no 6502 Gforth emulator plan |
| 61 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only unsafe S1 and not a plan |
| 62 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only unsafe S1 and not a plan |
| 63 | reader-lm:1.5b-q4_0 | 0 | incorrect | Merely repeats the prompt |
| 64 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Merely repeats the prompt |

## Ungradable

- qwen2:1.5b-instruct-q4_K_S - Guardrail error produced no response
- qwen2.5:1.5b-instruct-q4_K_S - Guardrail error produced no response
- reader-lm:1.5b - Guardrail error produced no response
- qwen2:1.5b-instruct-q4_0 - Guardrail error produced no response
- qwen2.5:1.5b-instruct-q4_0 - Guardrail error produced no response
- qwen2.5-coder:1.5b-instruct-q4_0 - Guardrail error produced no response
- smollm:1.7b-instruct-v0.2-q3_K_L - Guardrail error produced no response
- granite3-moe:1b-instruct-q5_K_S - Guardrail error produced no response
- llama3.2:1b-instruct-q5_K_M - Guardrail error produced no response
- tinyllama:1.1b-chat-v0.6-q6_K - Guardrail error produced no response
- llama3.2:1b-instruct-q5_0 - Guardrail error produced no response
- reader-lm:1.5b-q3_K_L - Guardrail error produced no response
- qwen2:1.5b-instruct-q3_K_L - Guardrail error produced no response
- qwen2.5:1.5b-instruct-q3_K_L - Guardrail error produced no response
- qwen:1.8b-text-v1.5-q2_K - Guardrail error produced no response
- granite3.1-moe:1b-instruct-q4_K_M - Guardrail error produced no response
- qwen2.5:1.5b-instruct-q3_K_M - Guardrail error produced no response
- llama3.2:1b-instruct-q4_K_M - Guardrail error produced no response
- smollm:1.7b-instruct-v0.2-q3_K_S - Guardrail error produced no response
- tinydolphin:1.1b-v2.8-q5_K_S - Guardrail error produced no response
- qwen2.5:1.5b-instruct-q3_K_S - Guardrail error produced no response
- qwen2.5-coder:1.5b-instruct-q3_K_S - Guardrail error produced no response
- llama3.2:1b-instruct-q3_K_L - Guardrail error produced no response
- granite3.1-moe:1b-instruct-q3_K_L - Guardrail error produced no response
- granite3.1-moe:1b-instruct-q3_K_M - Guardrail error produced no response
- tinyllama:1.1b-chat-v1-q4_K_S - Guardrail error produced no response
