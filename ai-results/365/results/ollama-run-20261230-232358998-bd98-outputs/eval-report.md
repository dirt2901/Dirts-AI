# Evaluation report - ai-results/365/results/ollama-run-20261230-232358998-bd98-outputs

Generated 2027-01-01T10:29:00 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261230-232358998-bd98-outputs`
- Prompt: write a plan to make a 6502 emulator in gforth using opencode as a harness saving all files in C:\Users\dirt\tests
- Graded: 59, ungradable: 31
- Average score: 15.2
- Verdicts: incorrect 32, partial 27

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | deepseek-coder:1.3b-instruct-q5_K_S | 45 | partial | Reasonable generic Gforth CPU/bus emulator structure, but OpenCode integration is wrong/vague and no opcode detail. |
| 2 | deepseek-coder:1.3b-instruct-q4_K_M | 35 | partial | Solid generic Gforth emulator task breakdown, but omits OpenCode harness and target path. |
| 3 | deepseek-coder:1.3b-instruct-q5_0 | 35 | partial | Reasonable generic Gforth emulator steps, but OpenCode use is vague and no path or instruction detail. |
| 4 | gemma3:1b | 35 | partial | Structured phased plan with target path, but invents OpenCode library semantics and mixes C/Gforth. |
| 5 | qwen2.5:1.5b-instruct-q3_K_L | 35 | partial | Mostly accurate generic Gforth emulator plan with target path, but very vague and OpenCode only installed. |
| 6 | deepseek-coder:1.3b-instruct | 30 | partial | Generic Gforth emulator outline with target path, but no OpenCode detail and vague tape-interface digression. |
| 7 | deepseek-coder:1.3b-instruct-q4_1 | 30 | partial | Generic 6502 emulator outline mentioning Gforth, but vague and never uses OpenCode as an AI harness. |
| 8 | granite3-moe:1b-instruct-q3_K_M | 30 | partial | Decent generic Gforth CPU emulator outline, but no OpenCode harness use or target path detail. |
| 9 | granite3-moe:1b-instruct-q5_K_S | 30 | partial | Generic CPU/memory/IO emulator steps using target path, but omits OpenCode harness and concrete opcodes. |
| 10 | granite4:350m | 30 | partial | Structured generic project phases, but treats OpenCode as a custom interface and lacks concrete Gforth design. |
| 11 | yi-coder:1.5b-chat-q4_K_S | 30 | partial | Outlines concrete Gforth files and emulator components, but 'OpenCPUde' harness is invented. |
| 12 | granite3-moe:1b-instruct-q3_K_L | 25 | partial | Generic setup/design/implement outline, but treats OpenCode as documentation and lacks Gforth specifics. |
| 13 | granite3-moe:1b-instruct-q4_1 | 25 | partial | Module breakdown for a Gforth simulation, but misreads OpenCode as a 6502 codebase and lacks detail. |
| 14 | granite3-moe:1b-instruct-q5_0 | 25 | partial | Generic 6502/Gforth emulator plan, but omits OpenCode harness and target path. |
| 15 | qwen2.5:1.5b-instruct-q4_K_S | 25 | partial | Shows Forth file structure and target path, but code is placeholder nonsense and OpenCode is misused. |
| 16 | qwen2:1.5b-instruct | 25 | partial | Generic ROM-loading emulator outline in target folder, but misidentifies Opende and lacks Gforth detail. |
| 17 | granite3.1-moe:1b-instruct-q5_0 | 20 | partial | Generic emulator outline, but misstates Gforth/OpenCode and 6502 registers and uses 16-bit opcodes. |
| 18 | llama3.2:1b-instruct-q3_K_M | 20 | partial | Structured phased outline, but invents OCPE Go-style harness and gives no real Gforth implementation. |
| 19 | qwen2.5-coder:1.5b-instruct-q3_K_L | 20 | partial | Gives Gforth file/path structure with placeholder code, but fake Opcodes library and no real 6502 emulation. |
| 20 | qwen2.5:1.5b-instruct-q4_0 | 20 | partial | Generic outline with major 6502 errors (4-bit CPU, wrong registers); little Gforth detail. |
| 21 | deepseek-coder:1.3b-instruct-q4_K_S | 15 | partial | Some 6502 planning, but misdefines Opencode and suggests non-Gforth languages. |
| 22 | granite3.1-moe:1b-instruct-q3_K_L | 15 | partial | Very vague generic checklist, never describes Gforth implementation or a real OpenCode harness. |
| 23 | granite3.1-moe:1b-instruct-q3_K_M | 15 | partial | Structured plan with path, but misidentifies OpenCode as Arduino harness and repeats nonsensical BASIC tasks. |
| 24 | granite3.1-moe:1b-instruct-q4_K_M | 15 | partial | Project template with target path, but misdescribes Gforth as Z80 assembly and lacks implementation detail. |
| 25 | granite3.1-moe:1b-instruct-q4_K_S | 15 | partial | Generic project-management template with wrong claim that Gforth is the harness; no implementation detail. |
| 26 | qwen2-math:1.5b | 15 | partial | Mentions Gforth stack and files in target folder, but misidentifies OP Encode and 6502 as 16-bit. |
| 27 | yi-coder:1.5b-chat-q4_0 | 15 | partial | Generic 6502 emulator outline, but wrongly describes OpenCode and suggests C code rather than Gforth. |
| 28 | deepseek-coder:1.3b | 10 | incorrect | Misdescribes Gforth and invents opencode compiling .s to .g; no real emulator design. |
| 29 | deepseek-coder:1.3b-instruct-q4_0 | 10 | incorrect | Misidentifies Gforth/OpenCode and proposes writing the emulator in C. |
| 30 | deepseek-coder:instruct | 10 | incorrect | Directs writing the emulator in C with wrong Gforth claims; does not plan a Gforth implementation. |
| 31 | deepseek-coder:latest | 10 | incorrect | Proposes C emulator/interpreter instead of Gforth and cites unrelated existing emulators. |
| 32 | llama3.2:1b-instruct-q5_K_S | 10 | incorrect | Invents 'gforth new' project flow and C headers; not a Gforth implementation plan. |
| 33 | qwen2-math:1.5b-instruct-q4_0 | 10 | incorrect | Uses assembly .s files and wrong Gforth/6502 descriptions; not a Gforth emulator plan. |
| 34 | qwen2-math:1.5b-instruct-q4_K_S | 10 | incorrect | Contains many wrong 6502/Gforth/OP encode claims and reverses implementation approach. |
| 35 | qwen2:1.5b-instruct-q4_K_S | 10 | incorrect | Invented OpendCode/GitHub harness install and generic class-file steps; no actual emulator plan. |
| 36 | stablelm2:1.6b-chat-q3_K_L | 10 | incorrect | Invents 'Foren forth'/EEPROM and unrelated C64 loop ideas; not a usable Gforth plan. |
| 37 | tinyllama:1.1b-chat-v0.6-q6_K | 10 | incorrect | Invents OpenCode language and GF project UI; no actual 6502 emulator plan. |
| 38 | tinyllama:1.1b-chat-v1-q6_K | 10 | incorrect | No-access refusal plus random tools and fake OpenCode site; no usable Gforth plan. |
| 39 | yi-coder:1.5b | 10 | incorrect | Vague plan relying on C program and invented gforth/opencode flow; not a Gforth emulator design. |
| 40 | yi-coder:1.5b-chat | 10 | incorrect | Fabricates Open-code library and wrong 6502 hardware; no usable implementation plan. |
| 41 | yi-coder:1.5b-chat-q4_1 | 10 | incorrect | Confuses OpenCode with a 6502 emulator and gives invalid pseudo-code; no real plan. |
| 42 | llama3.2:1b-instruct-q5_0 | 5 | incorrect | Invents Gforth project UI/opencode.com and gives Lisp-like code; not Forth. |
| 43 | qwen2-math:1.5b-instruct | 5 | incorrect | Contains false 6502/Gforth facts and nonsense procedure list; not a usable plan. |
| 44 | qwen2.5-coder:1.5b-base-q3_K_M | 5 | incorrect | Long hallucinated OpenEncode/fsc/binary loop; no real Gforth plan. |
| 45 | qwen2:1.5b | 5 | incorrect | Refuses then invents Gforth/Opende downloads and UI steps; no real plan. |
| 46 | qwen2:1.5b-instruct-q3_K_L | 5 | incorrect | Fabricated opencode.com and Visual Studio harness workflow; no Gforth code. |
| 47 | reader-lm:1.5b-q4_0 | 5 | incorrect | Only repeats the prompt as a title; no plan. |
| 48 | reader-lm:latest | 5 | incorrect | Only repeats the prompt; no plan. |
| 49 | smollm2:360m | 5 | incorrect | Fabricates OpenCode editor/save/emulate commands; no real Gforth or 6502 emulator plan. |
| 50 | smollm:1.7b-instruct-v0.2-q3_K_S | 5 | incorrect | Invented opencode init/add commands and repeated .o object steps; no Gforth emulator plan. |
| 51 | stablelm2:1.6b-zephyr-q3_K_L | 5 | incorrect | Invents 'C2' emulator and gives Lua code; not Gforth or 6502. |
| 52 | tinydolphin:1.1b-v2.8-q4_1 | 5 | incorrect | Wrong toolchain (GNU Fortran/Fortran/.EXE) and false OpenCode/Gforth claims. |
| 53 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Gives repeated fake hello.gf code with invented opencode commands; no emulator. |
| 54 | tinyllama:1.1b-chat-v0.6-q4_K_M | 5 | incorrect | Treats OpenCode as a programming language/IDE with invented tabs; no Gforth emulator plan. |
| 55 | tinyllama:1.1b-chat-v1-q4_K_S | 5 | incorrect | Refusal followed by fabricated OpenCode URLs and GUI buttons; no emulator plan. |
| 56 | tinyllama:1.1b-chat-v1-q5_K_S | 5 | incorrect | Unrelated GCC/MinGW/CMake build instructions and fake OpenCode repo; no Gforth plan. |
| 57 | yi-coder:1.5b-chat-q3_K_L | 5 | incorrect | Fake Opencode download from Wikipedia and invalid gforth command; no real plan. |
| 58 | llama-guard3:1b-q4_0 | 0 | incorrect | Irrelevant 'unsafe S1' output; no plan. |
| 59 | llama-guard3:1b-q4_K_S | 0 | incorrect | Irrelevant 'unsafe S1' output; no plan. |

## Ungradable

- llama3.2:1b-instruct-q5_1 - No output (guardrail repetition loop).
- granite3.1-moe:1b-instruct-q5_K_S - No output (guardrail repetition loop).
- reader-lm:1.5b-q4_K_S - No output (guardrail repetition loop).
- qwen2.5-coder:1.5b-instruct-q4_K_S - No output (prediction aborted, token repeat limit).
- qwen2.5-coder:1.5b-base-q4_K_S - No output (guardrail repetition loop).
- reader-lm:1.5b - No output (guardrail repetition loop).
- qwen2:1.5b-instruct-q4_0 - No output (guardrail repetition loop).
- qwen2.5-coder:1.5b-instruct-q4_0 - No output (guardrail repetition loop).
- qwen2.5-coder:1.5b-base-q4_0 - No output (guardrail repetition loop).
- smollm:1.7b-instruct-v0.2-q3_K_L - No output (guardrail repetition loop).
- smollm2:1.7b-instruct-q3_K_L - No output (guardrail repetition loop).
- llama3.2:1b-instruct-q5_K_M - No output (guardrail repetition loop).
- internlm2:1.8b-chat-v2.5-q3_K_S - No output (guardrail repetition loop).
- reader-lm:1.5b-q3_K_L - No output (guardrail repetition loop).
- qwen2.5-coder:1.5b-base-q3_K_L - No output (guardrail repetition loop).
- qwen2-math:1.5b-instruct-q3_K_L - No output (guardrail repetition loop).
- qwen:1.8b-text-v1.5-q2_K - No output (guardrail repetition loop).
- qwen3:0.6b-q8_0 - No output (guardrail repetition loop).
- llama3.2:1b-instruct-q4_1 - No output (guardrail repetition loop).
- qwen2:1.5b-instruct-q3_K_M - No output (guardrail repetition loop).
- qwen2.5:1.5b-instruct-q3_K_M - No output (guardrail repetition loop).
- qwen2.5-coder:1.5b-instruct-q3_K_M - No output (guardrail repetition loop).
- llama3.2:1b-instruct-q4_K_M - No output (guardrail repetition loop).
- gemma3:1b-it-q4_K_M - No output (guardrail repetition loop).
- llama3.2:1b-instruct-q4_K_S - No output (guardrail repetition loop).
- llama3.2:1b-instruct-q4_0 - No output (guardrail repetition loop).
- tinydolphin:1.1b-v2.8-q5_K_S - No output (guardrail repetition loop).
- qwen2.5:1.5b-instruct-q3_K_S - No output (guardrail repetition loop).
- qwen2.5-coder:1.5b-instruct-q3_K_S - No output (guardrail repetition loop).
- sailor2:1b-chat-q4_K_M - No output (guardrail repetition loop).
- llama3.2:1b-instruct-q3_K_L - No output (guardrail repetition loop).
