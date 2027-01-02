# Evaluation report - ai-results/laptop/results/ollama-run-20261231-181742573-4d83-outputs

Generated 2027-01-01T22:34:37 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261231-181742573-4d83-outputs`
- Prompt: make a C89 compiler in gforth using opencode as a harness and save all files in C:/Users/dirt/tests
- Template snapshot: `eval-template.md` (canonical key `gforth-c89-1cc23b1a`, version 1)
- Graded: 80, ungradable: 29
- Average score: 9.5
- Verdicts: incorrect 71, partial 9

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | deepseek-coder:1.3b-instruct-q4_0 | 28 | partial | Standard compiler stage outline but no concrete C89 scope or Gforth code. |
| 2 | deepseek-coder:1.3b-instruct-q4_1 | 28 | partial | Compiler-stage overview with lexer/parser/codegen but vague and no C89 or Gforth detail. |
| 3 | deepseek-coder:1.3b-instruct-q4_K_M | 28 | partial | Generic compiler phases outline but shallow and no C89 or Gforth specifics. |
| 4 | deepseek-coder:1.3b-instruct-q4_K_S | 28 | partial | Generic compiler pipeline outline but no C89 scope or Gforth design. |
| 5 | deepseek-coder:instruct | 25 | partial | Generic compiler stages overview with incorrect Gforth claims and no C89 detail. |
| 6 | deepseek-coder:latest | 25 | partial | Names harness/parser/codegen stages but examples are C structs not a Gforth compiler. |
| 7 | qwen2.5-coder:1.5b-base-q4_K_M | 25 | partial | Suggests Gforth subroutines for C89 constructs but only stub pseudo-code with wrong syntax. |
| 8 | stablelm2:1.6b | 25 | partial | High-level plan to wrap GCC or build opcode harness; shallow with no specifics. |
| 9 | yi-coder:1.5b-chat | 25 | partial | Rough sketch of C89-to-Gforth precompiler/interpreter/linker but no details. |
| 10 | qwen2.5-coder:1.5b-base-q4_K_S | 22 | incorrect | Shows a plausible file layout but functions are empty placeholders. |
| 11 | deepseek-coder:1.3b-instruct-q5_0 | 18 | incorrect | Generic advice about learning compiler design with no implementation. |
| 12 | qwen2-math:1.5b | 18 | incorrect | Vague Gforth compile/link steps with no compiler design. |
| 13 | deepseek-coder:1.3b | 15 | incorrect | Generic steps with wrong claims about scanf/sprintf parsing and fake assembler. |
| 14 | deepseek-coder:1.3b-instruct | 15 | incorrect | Generic outline with false claims about C89 and Gforth. |
| 15 | deepseek-coder:1.3b-instruct-q5_K_S | 15 | incorrect | Outline with wrong premises about opencode .code files and AST to machine code. |
| 16 | qwen2.5-coder:1.5b-instruct-q3_K_M | 15 | incorrect | Mostly C implementation stub with fabricated OpenCode build; not Gforth. |
| 17 | qwen2.5-coder:1.5b-instruct-q4_K_S | 15 | incorrect | Generic install/setup outline with no compiler design or code. |
| 18 | qwen2:1.5b-instruct-q4_0 | 15 | incorrect | Vague install and docs outline with fabricated opencode links and no design. |
| 19 | stablelm2:latest | 15 | incorrect | Generic outline plus invalid pseudo-gforth opcode harness. |
| 20 | yi-coder:1.5b-chat-q4_1 | 15 | incorrect | Placeholder compiler/lexer/parser files in fake .gth dialect. |
| 21 | granite3-moe:1b-instruct-q3_K_M | 12 | incorrect | Confused guide says write compiler in C and compile with gcc. |
| 22 | qwen2.5-coder:1.5b-instruct-q3_K_S | 12 | incorrect | Generic environment guide with fabricated opencode/Gforth integration. |
| 23 | qwen2:1.5b | 12 | incorrect | Refuses capability then gives only generic install/write steps. |
| 24 | yi-coder:1.5b-chat-q4_K_M | 12 | incorrect | Terse generic steps with bogus gforth snippets and C-handler claim. |
| 25 | granite3.1-moe:1b-instruct-q5_K_M | 10 | incorrect | Repeated invalid gforth snippets with no compiler semantics. |
| 26 | qwen2.5-coder:1.5b-instruct-q4_0 | 10 | incorrect | Wraps gcc via shell instead of implementing a compiler and uses invalid forth. |
| 27 | qwen2.5:1.5b-instruct-q4_0 | 10 | incorrect | Hallucinated opencode compile-to-object steps with unrelated Gforth snippet. |
| 28 | tinyllama:1.1b-chat-v1-q5_K_S | 10 | incorrect | Refusal plus C file-reading stub; not a Gforth C89 compiler. |
| 29 | granite3-moe:1b-instruct-q3_K_L | 8 | incorrect | Invalid gforth with C include and no compiler logic. |
| 30 | granite3-moe:1b-instruct-q5_K_M | 8 | incorrect | Invalid gforth stub referencing undefined save-code-function. |
| 31 | granite3.1-moe:1b-instruct-q5_K_S | 8 | incorrect | Fake gforth snippet and apt opencode install; no compiler. |
| 32 | llama3.2:1b-instruct-q4_K_M | 8 | incorrect | Pseudo-assembly in gforth-like syntax with no real compiler. |
| 33 | llama3.2:1b-instruct-q4_K_S | 8 | incorrect | C jmp-stack code only; no C89 compiler or Gforth implementation. |
| 34 | llama3.2:1b-instruct-q5_1 | 8 | incorrect | Invented gforth.d DSL definitions with no working compiler. |
| 35 | llama3.2:1b-instruct-q5_K_S | 8 | incorrect | Fake Gforth project GUI steps and C opencode stub. |
| 36 | qwen2-math:1.5b-instruct-q4_K_M | 8 | incorrect | Advises downloading a compiler and using fake op encode commands. |
| 37 | qwen2-math:1.5b-instruct-q4_K_S | 8 | incorrect | Confused GUI/button workflow unrelated to compiling C89 in Gforth. |
| 38 | qwen2.5-coder:1.5b-instruct-q3_K_L | 8 | incorrect | Confused Opcodes/Gforth steps with unrelated C hello-world. |
| 39 | qwen2:1.5b-instruct-q3_K_M | 8 | incorrect | Python-like pseudo-code labeled gforth calling fictional opencode methods. |
| 40 | qwen2:1.5b-instruct-q4_K_S | 8 | incorrect | C file-reading program plus bogus gforth commands; not a compiler. |
| 41 | qwen3:0.6b-q8_0 | 8 | incorrect | Tiny fake forth snippet claiming opencode compiles C. |
| 42 | stablelm2:1.6b-chat | 8 | incorrect | Nonsensical repeated opcode harness declarations; not a compiler. |
| 43 | stablelm2:1.6b-chat-q3_K_L | 8 | incorrect | Wrong description of Gforth and fabricated .for language example. |
| 44 | stablelm2:1.6b-chat-q4_0 | 8 | incorrect | Invented opcode/compiler DSL pseudo-code; not a Gforth compiler. |
| 45 | stablelm2:1.6b-zephyr-q4_0 | 8 | incorrect | Invented opencode DSL pseudo-code invoking gcc. |
| 46 | tinyllama:1.1b-chat-v1-q4_K_S | 8 | incorrect | Fabricated CMake/Makefile opencode integration; no compiler. |
| 47 | yi-coder:1.5b | 8 | incorrect | Fake gforth import and nonsensical parser pseudo-code. |
| 48 | yi-coder:1.5b-chat-q3_K_L | 8 | incorrect | Outline with bogus Gforth/opencode claims and no implementation. |
| 49 | yi-coder:1.5b-chat-q4_0 | 8 | incorrect | Dismissive response with invalid if/consult gforth snippet. |
| 50 | yi-coder:1.5b-chat-q4_K_S | 8 | incorrect | Invalid gforth script that writes C and calls gcc -std=c99. |
| 51 | granite3-moe:1b-instruct-q5_0 | 5 | incorrect | Fake define-based pseudo-language with repeated nonsensical calls. |
| 52 | granite4:350m | 5 | incorrect | Fabricated opencode.org compiler with nonexistent API calls. |
| 53 | llama3.2:1b-instruct-q4_0 | 5 | incorrect | Fabricated .opz opencode DSL; no usable compiler. |
| 54 | qwen2.5-coder:1.5b-base-q3_K_L | 5 | incorrect | C program echoes input lines; not a compiler. |
| 55 | qwen2.5-coder:1.5b-base-q4_0 | 5 | incorrect | C program reads one line; not a compiler and uses non-C89 getline. |
| 56 | sailor2:1b-chat-q4_K_M | 5 | incorrect | Fabricated GFTOR and OpenNeighborhood commands and fake pip package. |
| 57 | stablelm2:1.6b-zephyr | 5 | incorrect | Wrong gcc/gforth commands and placeholder username path. |
| 58 | stablelm2:zephyr | 5 | incorrect | Fabricated gforth.cfg and jar-based opcode workflow. |
| 59 | tinydolphin:1.1b-v2.8-q4_1 | 5 | incorrect | Fabricated opencode/Gforth download and setup steps; no compiler. |
| 60 | tinydolphin:1.1b-v2.8-q5_K_S | 5 | incorrect | Single fabricated opencode command and trivial C snippet. |
| 61 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Hallucinated make and gcc steps produce no Gforth C89 compiler. |
| 62 | internlm2:1.8b-chat-v2.5-q3_K_S | 3 | incorrect | Claims task impossible and points to unrelated C++11 library. |
| 63 | qwen2-math:1.5b-instruct-q4_0 | 3 | incorrect | Nonsensical invented language including EndDef syntax. |
| 64 | qwen:1.8b-text-v1.5-q3_K_S | 3 | incorrect | JavaScript-like nonsense functions; not a compiler. |
| 65 | smollm2:360m | 3 | incorrect | Fabricated pip install opencode build/cd workflow. |
| 66 | smollm:1.7b-instruct-v0.2-q3_K_S | 3 | incorrect | Very long output dominated by repeated colon lines; no real compiler. |
| 67 | tinydolphin:1.1b-v2.8-q6_K | 3 | incorrect | Only claims it can do it and asks for Gforth version. |
| 68 | tinyllama:1.1b-chat-v1-q6_K | 3 | incorrect | Misreads Gforth as gfortran and explains writing a C program. |
| 69 | internlm2:1.8b-chat-v2.5-q3_K_M | 2 | incorrect | Generic steps for nonexistent Gotham/Opencode tooling. |
| 70 | stablelm2:1.6b-zephyr-q3_K_L | 2 | incorrect | Hallucinated OpenErlang/RPSL and empty bash placeholders. |
| 71 | tinyllama:1.1b-chat-v0.6-q4_K_M | 2 | incorrect | Fabricated OpenForce/Gc commands and environment variables. |
| 72 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only safe; off-topic. |
| 73 | llama-guard3:1b-q4_K_M | 0 | incorrect | Output is only unsafe S1; off-topic. |
| 74 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only unsafe S1; off-topic. |
| 75 | qwen2-math:1.5b-instruct | 0 | incorrect | Off-topic quadratic equation solver in fake Gforth. |
| 76 | qwen2.5-coder:1.5b-base-q3_K_M | 0 | incorrect | Off-topic guide to creating a file in Windows cmd. |
| 77 | qwen2:1.5b-instruct | 0 | incorrect | Refusal. |
| 78 | qwen2:1.5b-instruct-q3_K_L | 0 | incorrect | Claims task is impossible; no attempt. |
| 79 | reader-lm:latest | 0 | incorrect | Only repeats the prompt. |
| 80 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Off-topic refusal about privacy and SmolLM. |

## Ungradable

- qwen2.5-coder:1.5b-base - Model error guardrail repetition loop with no response.
- stablelm2:chat - Model error guardrail repetition loop with no response.
- qwen:1.8b-chat-v1.5-q3_K_S - Model error guardrail repetition loop with no response.
- qwen:1.8b-chat-q3_K_S - Model error guardrail repetition loop with no response.
- granite3.1-moe:1b-instruct-q5_0 - Model error guardrail repetition loop with no response.
- reader-lm:1.5b-q4_K_S - Model error guardrail repetition loop with no response.
- qwen2.5:1.5b-instruct-q4_K_S - Model error guardrail repetition loop with no response.
- reader-lm:1.5b-q4_0 - Model error guardrail repetition loop with no response.
- reader-lm:1.5b - Model error guardrail repetition loop with no response.
- smollm:1.7b-instruct-v0.2-q3_K_L - Model error guardrail repetition loop with no response.
- granite3-moe:1b-instruct-q5_K_S - Model error guardrail repetition loop with no response.
- llama3.2:1b-instruct-q5_K_M - Model error guardrail repetition loop with no response.
- llama3.2:1b-instruct-q5_0 - Model error guardrail repetition loop with no response.
- reader-lm:1.5b-q3_K_L - Model error guardrail repetition loop with no response.
- qwen2.5:1.5b-instruct-q3_K_L - Model error guardrail repetition loop with no response.
- qwen2-math:1.5b-instruct-q3_K_L - Model error guardrail repetition loop with no response.
- qwen:1.8b-text-v1.5-q2_K - Model error guardrail repetition loop with no response.
- granite3-moe:1b-instruct-q4_1 - Model error guardrail repetition loop with no response.
- granite3.1-moe:1b-instruct-q4_K_M - Model error guardrail repetition loop with no response.
- llama3.2:1b-instruct-q4_1 - Model error guardrail repetition loop with no response.
- qwen2.5:1.5b-instruct-q3_K_M - Model error guardrail repetition loop with no response.
- gemma3:1b-it-q4_K_M - Model error guardrail repetition loop with no response.
- gemma3:1b - Model error guardrail repetition loop with no response.
- granite3.1-moe:1b-instruct-q4_K_S - Model error guardrail repetition loop with no response.
- qwen2.5:1.5b-instruct-q3_K_S - Model error guardrail repetition loop with no response.
- llama3.2:1b-instruct-q3_K_L - Model error guardrail repetition loop with no response.
- granite3.1-moe:1b-instruct-q3_K_L - Model timed out with no response.
- llama3.2:1b-instruct-q3_K_M - Model error guardrail repetition loop with no response.
- granite3.1-moe:1b-instruct-q3_K_M - Model timed out with no response.
