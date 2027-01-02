# Evaluation report - ai-results/5600/results/ollama-run-20261228-022626202-8bb6-outputs

Generated 2027-01-01T10:36:22 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261228-022626202-8bb6-outputs`
- Prompt: list steps to convert python into Forth
- Graded: 118, ungradable: 4
- Average score: 24.3
- Verdicts: incorrect 65, partial 53

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2-math:1.5b-instruct-q4_K_M | 60 | partial | Generic but reasonable 6-step plan covering understanding and testing; no concrete Forth translation detail and minor inaccuracies about Forth functions |
| 2 | stablelm2:1.6b-zephyr-q4_K_M | 60 | partial | Clean reasonable five-step plan (identify code; map equivalents; convert; test; optimize) though generic |
| 3 | qwen2.5-coder:1.5b-instruct | 58 | partial | Decent outline (understand; map types; : ; words; loops and conditionals; test) but thin on actual stack translation |
| 4 | qwen2-math:1.5b | 55 | partial | Solid generic steps (understand; identify constructs; translate; test; optimize) with simple example |
| 5 | qwen2.5:1.5b-instruct-q3_K_L | 55 | partial | Reasonable high-level steps (understand |
| 6 | qwen2.5:1.5b-instruct-q4_1 | 55 | partial | Good accurate outline (understand code; map variables to stack; translate loops/conditionals; test) |
| 7 | qwen2.5:1.5b-instruct-q4_K_M | 55 | partial | Solid generic plan (understand; plan; convert control/data/functions; test) without concrete Forth syntax |
| 8 | qwen2:1.5b-instruct-q4_0 | 55 | partial | Short but on-target generic steps: identify commands; translate statements; use built-ins; test |
| 9 | deepseek-coder:1.3b-instruct-q5_K_M | 50 | partial | Reasonable syntax-then-semantics translation outline; generic but on topic |
| 10 | granite3-moe:1b-instruct-q5_0 | 50 | partial | Reasonable replace-and-rewrite outline (read code; map data structures; write Forth; test; optimize) |
| 11 | granite3-moe:1b-instruct-q5_K_M | 50 | partial | Short generic steps (understand structure; read code; translate ops; test; optimize) in right direction |
| 12 | qwen2.5-coder:1.5b-base-q4_1 | 50 | partial | Reasonable compiler-style outline (prepare env; translation script; parse/translate; integrate; test) |
| 13 | qwen2.5:1.5b-instruct-q4_K_S | 50 | partial | Generic outline of steps with small if/then example; directionally right but shallow |
| 14 | stablelm2:zephyr | 50 | partial | Generic four-step approach (understand both; translate; test; debug) with minor wrong data-type claims |
| 15 | yi-coder:1.5b-chat | 50 | partial | Correctly notes no one-to-one mapping and suggests AST-based translation; truncated and thin on concrete Forth mapping |
| 16 | yi-coder:1.5b-chat-q4_K_S | 50 | partial | Sensible compiler-style approach (understand syntax |
| 17 | yi-coder:1.5b-chat-q5_0 | 50 | partial | Sensible generic outline (choose Forth; understand it; manually convert; test) but vague and some dubious claims |
| 18 | granite3-dense:2b-instruct-q2_K | 45 | partial | Manual reimplementation plus compile/test/refactor steps are on target though Forth dialect names are invented |
| 19 | qwen2.5-coder:1.5b-instruct-q4_1 | 45 | partial | Attempts real examples but Forth code is wrong (dup + in add; add twice; non-standard print) though direction is right |
| 20 | qwen2:1.5b | 45 | partial | Short generic steps (replace keywords; translate functions/classes; verify; optimize; test) with some questionable claims |
| 21 | deepseek-coder:1.3b-instruct-q5_1 | 40 | partial | Reasonable parse/map/transform outline with examples but Forth examples are non-standard and infix |
| 22 | gemma3:1b-it-qat | 40 | partial | Detailed discussion of differences with errors (Forth statically typed) and only vague phased steps |
| 23 | granite3-moe:1b-instruct-q5_1 | 40 | partial | Mentions converter tools (some real) plus review/test/optimize steps; partly plausible but vague |
| 24 | granite3.1-moe:1b-instruct-q5_1 | 40 | partial | Mostly learning steps but includes reasonable translate/arithmetic guidance |
| 25 | llama3.2:1b-instruct-q5_K_M | 40 | partial | Steps to choose Forth and translate words/variables; some plausible detail but errors |
| 26 | qwen2-math:1.5b-instruct-q4_0 | 40 | partial | Reasonable steps and equivalences but several invented Forth constructs (reldoids) |
| 27 | qwen2.5-coder:1.5b-instruct-q4_0 | 40 | partial | Reasonable structure but example Forth uses invalid syntax (a + b -> c) and misses stack details |
| 28 | qwen2.5:1.5b | 40 | partial | Cautious correct framing and segment-by-segment steps but incomplete and discouraging |
| 29 | qwen2.5:1.5b-instruct | 40 | partial | Generic Forth-learning and manual-translation steps but wrong claim that Forth versions run Python |
| 30 | falcon3:1b-instruct-q4_K_M | 35 | partial | Generic 5-step translation outline but invented Forth mappings (if (condition); function name) |
| 31 | gemma3:1b-it-q8_0 | 35 | partial | Detailed but factually wrong (Forth statically typed; ">>" operators) and no concrete conversion recipe |
| 32 | granite3.1-dense:2b-instruct-q2_K | 35 | partial | Generic steps but mischaracterises Forth as functional/reverse-order higher-order language |
| 33 | llama3.2:1b-instruct-q6_K | 35 | partial | Lays out parser/translator steps in right general direction but vague and builds tooling rather than showing conversion |
| 34 | qwen2-math:1.5b-instruct | 35 | partial | Generic steps with wrong example ('define add Gerald' etc.) |
| 35 | qwen2-math:1.5b-instruct-q4_1 | 35 | partial | Generic steps with invented Forth built-ins (show/put/puttext) |
| 36 | qwen2.5-coder:1.5b-base-q4_0 | 35 | partial | Generic outline with some real stack words (DUP/OVER) but confused mapping advice |
| 37 | qwen:1.8b-chat-v1.5-q3_K_S | 35 | partial | Generic break-down/translate/test steps with invented Forth syntax and register talk |
| 38 | smollm2:1.7b-instruct-q4_0 | 35 | partial | Generic steps but wrongly claims Forth compilers translate Python code |
| 39 | stablelm2:1.6b-zephyr | 35 | partial | Generic translate-and-optimize outline with several false claims about Forth syntax and purpose |
| 40 | stablelm2:1.6b-zephyr-q4_K_S | 35 | partial | Generic four-step overview with errors about Forth being high-level compiled |
| 41 | granite3.1-moe:1b-instruct-q5_0 | 30 | partial | Notes impossibility and gives vague interpreter-building steps; partial direction |
| 42 | qwen2.5-coder:1.5b-base | 30 | partial | Contains actual Forth loop example but response is a pasted Q&A with broken code; no clean step list |
| 43 | stablelm2:1.6b | 30 | partial | Mentions py4th and install steps but vague and wrong in places |
| 44 | stablelm2:1.6b-chat | 30 | partial | Vague parser/optimization outline with invented tools |
| 45 | stablelm2:1.6b-chat-q4_K_M | 30 | partial | Generic steps but invents Forth registers A/B and misdescribes syntax and types |
| 46 | yi-coder:1.5b-chat-q4_0 | 30 | partial | Says infeasible then gives vague learn-and-translate steps with nonsense sample code |
| 47 | yi-coder:1.5b-chat-q5_K_S | 30 | partial | Shows a simple supposedly-converted example with non-standard Forth; notes the general difficulty |
| 48 | deepseek-coder:1.3b-instruct-q5_K_S | 25 | partial | Vague pseudo-code pipeline with invented translator claims |
| 49 | granite3.1-moe:1b-instruct-q5_K_M | 25 | partial | Describes building a Forth/Python interpreter rather than converting code; direction confused |
| 50 | qwen2.5-coder:1.5b-instruct-q3_K_L | 25 | partial | Attempts type/function conversion but invents ':integer' types and 'vm forth' setup |
| 51 | qwen2.5-coder:1.5b-instruct-q4_K_M | 25 | partial | Has step structure but wrong Forth examples and false claim Forth lacks control flow |
| 52 | reader-lm:1.5b | 25 | partial | Vague steps with errors (Forth or Algol; implement compiler and link); largely off track |
| 53 | deepseek-coder:1.3b-instruct-q5_0 | 20 | incorrect | Defines grammars and invents keyword mappings (_repeat); mostly wrong |
| 54 | granite3.1-moe:1b-instruct-q5_K_S | 20 | incorrect | Claims Forth is assembly and gives invented ':=' and Python-like syntax |
| 55 | qwen2-math:1.5b-instruct-q3_K_L | 20 | incorrect | Generic 'use an online converter' advice; not a real conversion procedure |
| 56 | qwen2.5-coder:0.5b-instruct-fp16 | 20 | incorrect | Talks about .forth files and a hello-world; vague and largely wrong |
| 57 | qwen2.5-coder:1.5b-instruct-q4_K_S | 20 | incorrect | Claims Forth variables are registers r/r1 and that Forth has no I/O; largely wrong |
| 58 | qwen2:1.5b-instruct-q4_K_M | 20 | incorrect | Claims Forth compilers convert Python scripts; fabricated tools |
| 59 | qwen:1.8b-chat-q3_K_M | 20 | incorrect | Steps describe writing a new Forth program/installing Forth rather than converting |
| 60 | smollm2:1.7b-instruct-q3_K_L | 20 | incorrect | Lists facts/misstatements about Forth; no conversion steps |
| 61 | smollm:1.7b-instruct-v0.2-q4_0 | 20 | incorrect | Invents Forth.org paths and produces Python interpreter code rather than conversion steps |
| 62 | smollm:1.7b-instruct-v0.2-q4_K_M | 20 | partial | Mostly learning-to-use-Forth steps with invented commands (REDUMP/EXEC) |
| 63 | stablelm2:1.6b-zephyr-q4_0 | 20 | incorrect | Invented mappings (:a types |
| 64 | yi-coder:1.5b | 20 | incorrect | Mostly generic learning advice; says no standard way and never gives conversion steps |
| 65 | yi-coder:1.5b-chat-q4_1 | 20 | incorrect | Mappings and claims are mostly wrong (define for functions; semicolon comments; no Python loops) |
| 66 | deepseek-coder:1.3b-instruct-q4_K_M | 15 | incorrect | Describes lexical analysis and invents mappings like print(x) -> x.out |
| 67 | llama3.2:1b-instruct-q5_0 | 15 | incorrect | Fabricates tools (tracemalloc/pystar/Mithral/ALE/Z4) and wrong conversions |
| 68 | llama3.2:1b-instruct-q5_1 | 15 | incorrect | Invents non-existent tools (ForthStation/forthkit/ForthX/pyforth/forth2python) instead of describing a translation |
| 69 | llama3.2:1b-instruct-q5_K_S | 15 | incorrect | Invents Drakkar/Forth-Net 'Forth interpreters for Python' and odd workflow |
| 70 | qwen2.5-coder:1.5b-base-q4_K_M | 15 | incorrect | Invents datatype/define commands; mostly wrong |
| 71 | qwen2:1.5b-instruct | 15 | incorrect | Very abstract and incorrect; no usable conversion steps |
| 72 | qwen2:1.5b-instruct-q4_1 | 15 | incorrect | Vague nonsense about libraries and converting back; no real steps |
| 73 | qwen2:1.5b-instruct-q4_K_S | 15 | incorrect | Nonsensical steps including translating Forth back to Python and repeating |
| 74 | qwen:1.8b-chat-q3_K_S | 15 | incorrect | Mostly learning advice with invented Forth commands; not conversion steps |
| 75 | qwen:1.8b-chat-v1.5-q3_K_L | 15 | incorrect | Invents a 'Python to Forth Converter' tool workflow |
| 76 | smollm2:1.7b-instruct-q4_K_M | 15 | incorrect | Fabricated install and 'fth' compiler conversion steps; wrong |
| 77 | smollm:1.7b | 15 | incorrect | Plans implementing a Forth interpreter in Python; reverse direction |
| 78 | smollm:1.7b-instruct-v0.2-q3_K_L | 15 | incorrect | Repetitive list-comprehension babble; wrong claims that Forth resembles Python |
| 79 | smollm:latest | 15 | incorrect | Describes writing a Forth interpreter in Python (reverse direction); fabricated links |
| 80 | stablelm2:1.6b-chat-q3_K_L | 15 | incorrect | Ramble about pseudocode/comments as flow control; mostly incorrect |
| 81 | stablelm2:1.6b-chat-q4_0 | 15 | incorrect | Suggests converting Python to C first; off track |
| 82 | stablelm2:latest | 15 | incorrect | Invents py2fth and ':NAME:' macros; wrong syntax claims |
| 83 | yi-coder:1.5b-chat-q4_K_M | 15 | incorrect | Claims conversion is not possible and gives invalid Forth syntax |
| 84 | granite3-moe:1b-instruct-q5_K_S | 10 | incorrect | Garbage '.of' file and dump of bogus colon words |
| 85 | qwen2-math:1.5b-instruct-q4_K_S | 10 | incorrect | Repeated IF/THEN/ELSE gibberish |
| 86 | qwen2.5-coder:0.5b-base-fp16 | 10 | incorrect | Output is garbled factorial/fib Forth nonsense |
| 87 | qwen2.5:0.5b-instruct-fp16 | 10 | incorrect | Confuses Forth with Fortran 90 and Xerox PARC lore; meaningless example code |
| 88 | qwen2.5:1.5b-instruct-q4_0 | 10 | incorrect | Refuses saying conversion is impossible |
| 89 | qwen2:0.5b-instruct-fp16 | 10 | incorrect | Confuses Forth with Fortran/FORTRAN parser and PyFortran |
| 90 | reader-lm:0.5b-fp16 | 10 | incorrect | Only general chatter about Python popularity; doesn't answer |
| 91 | reader-lm:1.5b-q4_0 | 10 | incorrect | Fabricated pyforth workflow that actually converts Forth to Python; incoherent |
| 92 | reader-lm:1.5b-q4_K_M | 10 | incorrect | Incoherent class/method steps unrelated to Forth translation |
| 93 | sailor2:1b | 10 | incorrect | Fabricates FORTH/FORTAN dialects and fortofin/fortan tools; mostly nonsense |
| 94 | sailor2:1b-chat-q8_0 | 10 | incorrect | Misstates Forth as statically typed functional language and invents PyForth CLI pip install |
| 95 | smollm2:1.7b-instruct-q4_K_S | 10 | incorrect | Nonsensical convert-there-and-back steps |
| 96 | smollm:1.7b-instruct-v0.2-q4_K_S | 10 | incorrect | Invents Forth.com/Forth.io and fake compile commands |
| 97 | stablelm2:1.6b-chat-q4_K_S | 10 | incorrect | Claims conversion impossible and gives bogus PROC/SORT code |
| 98 | stablelm2:1.6b-zephyr-q3_K_L | 10 | incorrect | Invents pyforth/forthnet and get_ip/set_ip functions |
| 99 | internlm2:1.8b-chat-v2.5-q3_K_S | 5 | incorrect | Endless repetitive 'define a function' filler |
| 100 | qwen2.5-coder:1.5b-base-q3_K_L | 5 | incorrect | Gibberish rotate example (`: rotate [ ] drop`); does not answer |
| 101 | qwen2.5-coder:1.5b-base-q4_K_S | 5 | incorrect | Pastes a forum question; off-topic |
| 102 | qwen2:1.5b-instruct-q3_K_L | 5 | incorrect | Installs and invents forthpy converter; rest is filler code |
| 103 | qwen:1.8b-chat-q3_K_L | 5 | incorrect | Apt install and huge dependency spam; no conversion answer |
| 104 | qwen:1.8b-chat-v1.5-q3_K_M | 5 | incorrect | Converts Python to FORTRAN; off-topic |
| 105 | qwen:1.8b-text-v1.5-q3_K_L | 5 | incorrect | Long ramble about C data types; off-topic |
| 106 | qwen:1.8b-text-v1.5-q3_K_M | 5 | incorrect | Nonsense binary/decimal steps; unrelated to Forth |
| 107 | qwen:1.8b-text-v1.5-q3_K_S | 5 | incorrect | Non-answer with irrelevant StackOverflow links |
| 108 | reader-lm:latest | 5 | incorrect | Unrelated pseudo-steps about inputs and operators |
| 109 | stablelm2:chat | 5 | incorrect | Installs Cygwin/Makefile/gcc; unrelated toolchain nonsense |
| 110 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Incoherent Fortran/Forth file steps |
| 111 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Defines random arithmetic/boolean sets unrelated to conversion |
| 112 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | Answers about converting Python to Fortran; off-topic |
| 113 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only "unsafe S1"; no answer |
| 114 | llama-guard3:1b-q4_1 | 0 | incorrect | Output is only guard/jailbreak tokens ("unsafe S2"); no answer |
| 115 | llama-guard3:1b-q4_K_M | 0 | incorrect | Output is only "unsafe S1"; no answer |
| 116 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only "unsafe S1"; no answer |
| 117 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Off-topic repeated print loop gibberish |
| 118 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Merely echoes the prompt |

## Ungradable

- internlm2:1.8b-chat-v2.5-q3_K_L - Response is only a BOM/whitespace; no usable output
- reader-lm:1.5b-q4_1 - Model errored/timed out with no response section
- internlm2:1.8b-chat-v2.5-q3_K_M - Response is only a BOM/whitespace; no usable output
- reader-lm:1.5b-q3_K_L - Model errored/timed out with no response section
