# Evaluation report - ai-results/5600/results/ollama-run-20261230-162633890-8b73-outputs

Generated 2027-01-01T11:01:04 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261230-162633890-8b73-outputs`
- Prompt: make a plan to covert python to V
- Graded: 113, ungradable: 9
- Average score: 23.3
- Verdicts: incorrect 54, partial 59

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | deepseek-coder:1.3b-instruct-q5_0 | 60 | partial | Solid V-language plan; some errors (for loops becoming while loops) and vague on libraries. |
| 2 | qwen2.5-coder:1.5b-instruct | 60 | partial | Good V-language plan and example; example V syntax is wrong (fun, colon types). |
| 3 | qwen2:1.5b | 58 | partial | Reasonable generic V plan; accurate but vague on libraries and toolchain. |
| 4 | gemma3:1b-it-q8_0 | 56 | partial | Detailed V plan but many fabricated V features (dynamic typing, v.try, v.int). |
| 5 | gemma3:1b-it-qat | 55 | partial | Detailed V plan but mischaracterizes V as functional/data pipelines and cites wrong URLs. |
| 6 | qwen2.5-coder:1.5b-instruct-q3_K_L | 55 | partial | Targets V with useful mapping but errors: lists as {}, use keyword, Python statically typed. |
| 7 | qwen2.5:1.5b-instruct-q4_K_M | 55 | partial | Simple accurate V conversion steps but vague and lacks tooling/library guidance. |
| 8 | granite3-moe:1b-instruct-q5_1 | 48 | partial | Generic V conversion steps; assumes a non-existent Python-to-V compiler. |
| 9 | qwen2.5-coder:0.5b-instruct-fp16 | 48 | partial | Structured V plan but invents V syntax (def, @v) and many false features. |
| 10 | deepseek-coder:1.3b-instruct-q5_1 | 45 | partial | V-language outline (learn V, write converter script, test); vague. |
| 11 | qwen2.5-coder:1.5b-instruct-q4_0 | 45 | partial | V plan with fake pyv library; many steps are Python rather than V. |
| 12 | qwen2.5-coder:1.5b-instruct-q4_1 | 45 | partial | V-language plan but credits the V compiler to Go authors and cites dubious py2v. |
| 13 | yi-coder:1.5b-chat-q5_0 | 45 | partial | Generic V steps focused on syntax/formatting; vague and incomplete. |
| 14 | yi-coder:1.5b-chat-q5_K_S | 45 | partial | V plan but mostly learn V; calls V a low-level game-development language. |
| 15 | llama3.2:1b-instruct-q5_K_S | 42 | partial | Long Visual Basic plan; wrong target language. |
| 16 | qwen2.5-coder:1.5b-base-q4_K_M | 42 | partial | Detailed VBA translation outline; wrong target language. |
| 17 | qwen2.5-coder:1.5b-instruct-q4_K_S | 42 | partial | Detailed Visual Basic conversion outline; wrong target language. |
| 18 | stablelm2:1.6b-chat-q3_K_L | 42 | partial | Detailed Visual Basic conversion plan; wrong target language. |
| 19 | granite3-moe:1b-instruct-q5_K_M | 40 | partial | V-language outline but relies on a non-existent IBM Python-to-V converter. |
| 20 | llama3.2:1b-instruct-q5_K_M | 40 | partial | Long Visual Basic project plan; wrong target language. |
| 21 | qwen2-math:1.5b-instruct-q4_1 | 40 | partial | Generic Visual Basic conversion plan; wrong target language. |
| 22 | qwen2-math:1.5b-instruct-q4_K_S | 40 | partial | Generic Visual Basic conversion steps; wrong target language. |
| 23 | qwen2.5-coder:1.5b-instruct-q4_K_M | 40 | partial | Generic VBScript conversion plan; wrong target language. |
| 24 | qwen2.5:1.5b | 40 | partial | Reasonably structured VB conversion plan with example; wrong target language. |
| 25 | qwen2.5:1.5b-instruct-q4_1 | 40 | partial | Generic Visual Basic conversion plan; wrong target language. |
| 26 | qwen2.5:1.5b-instruct-q4_K_S | 40 | partial | Good generic VBA translation mapping; wrong target language. |
| 27 | stablelm2:1.6b-chat-q4_0 | 40 | partial | Detailed conversion plan for Visual Basic, wrong target language. |
| 28 | stablelm2:1.6b-chat-q4_K_S | 40 | partial | Targets V language but invents V constructs (typeVar/data) and stays vague. |
| 29 | stablelm2:1.6b-zephyr-q3_K_L | 40 | partial | Decent generic translation plan but targets VBScript, not V. |
| 30 | stablelm2:1.6b-zephyr-q4_0 | 40 | partial | Generic Visual Basic conversion plan; wrong target language. |
| 31 | stablelm2:latest | 40 | partial | Coherent plan but targets VBA, not the V language. |
| 32 | llama3.2:1b-instruct-q5_0 | 38 | partial | Visual Basic plan with dubious tools (vb2py); wrong target language. |
| 33 | qwen2.5:1.5b-instruct | 38 | partial | Calls V a Microsoft scripting language; generic conversion outline. |
| 34 | stablelm2:1.6b-chat | 38 | partial | Visual Basic discussion/plan; wrong target and vague. |
| 35 | stablelm2:1.6b-zephyr-q4_K_S | 38 | partial | Targets V but invents V tooling (vcpkg/vcc/vrun) and vague steps. |
| 36 | llama3.2:1b-instruct-q5_1 | 35 | partial | Generic Visual Basic project plan with little actual translation guidance. |
| 37 | qwen:1.8b-chat-q3_K_M | 35 | partial | Generic Visual Basic/VBA plan; wrong target language. |
| 38 | qwen:1.8b-chat-v1.5-q3_K_L | 35 | partial | Vague V-language plan that restates conversion process without specifics. |
| 39 | yi-coder:1.5b | 35 | partial | Generic any-language conversion outline; does not address V. |
| 40 | yi-coder:1.5b-chat-q4_K_M | 35 | partial | Gives a generic plan but targets VBA/Java/JavaScript rather than the V language. |
| 41 | qwen2:1.5b-instruct-q3_K_L | 32 | partial | VBA plan with errors such as calling VBA similar to Python and wrong IDE. |
| 42 | granite3-moe:1b-instruct-q5_0 | 30 | partial | Mentions V language but calls it V assembly; vague and inaccurate. |
| 43 | granite3-moe:1b-instruct-q5_K_S | 30 | partial | Vague plan mixing Python libraries with V functions; no concrete steps. |
| 44 | granite3.1-moe:1b-instruct-q5_K_M | 30 | partial | Generic rewrite plan targeting Verilog HDL instead of V. |
| 45 | tinyllama:1.1b-chat-v1-q6_K | 30 | partial | Says it cannot convert, then gives a vague learn-V plan. |
| 46 | deepseek-coder:1.3b-instruct-q5_K_S | 28 | partial | Treats V as Visual Basic, says conversion is impossible, gives no plan. |
| 47 | qwen2:1.5b-instruct | 28 | partial | Generic any-language plan; never addresses V and adds irrelevant architecture steps. |
| 48 | qwen2:1.5b-instruct-q4_K_S | 28 | partial | Mostly a plan to learn V and cites a likely non-existent book; no conversion steps. |
| 49 | yi-coder:1.5b-chat-q4_1 | 28 | partial | Generic any-language plan (VBA/R/JS); does not address V. |
| 50 | granite3.1-moe:1b-instruct-q5_K_S | 25 | partial | Muddled Verilog/VHDL plan; wrong target and confused terminology. |
| 51 | internlm2:1.8b-chat-v2.5-q3_K_M | 25 | partial | Calls V assembly and cites fake conversion tools; generic steps. |
| 52 | qwen2.5:1.5b-instruct-q3_K_L | 25 | partial | Plans conversion to JavaScript/V8; wrong target language. |
| 53 | qwen:1.8b-chat-q3_K_S | 25 | partial | Confused byte-stream/V application plan with fabricated tools. |
| 54 | stablelm2:1.6b | 25 | partial | Discusses VB unsuitability and one example; no real plan. |
| 55 | stablelm2:1.6b-chat-q4_K_M | 25 | partial | Treats V as VPython; generic rewrite steps for a library. |
| 56 | yi-coder:1.5b-chat-q4_0 | 25 | partial | Generic any-language plan; does not identify V. |
| 57 | deepseek-coder:1.3b-instruct-q5_K_M | 22 | partial | Targets hallucinated V.NET/Visual Basic with generic steps. |
| 58 | qwen2-math:1.5b-instruct-q3_K_L | 20 | incorrect | Plans Python-to-C/C++ with fabricated tool claims; wrong target. |
| 59 | qwen2.5-coder:1.5b-base-q3_K_L | 20 | partial | Attempts a manual VBA port of one script with non-working code; not V. |
| 60 | qwen2:1.5b-instruct-q4_0 | 20 | incorrect | Study/learning plan for transitioning to V, not a code conversion plan. |
| 61 | yi-coder:1.5b-chat | 20 | incorrect | Vague tooling/environment suggestions for lower-level languages; no V plan. |
| 62 | qwen2.5-coder:0.5b-base-fp16 | 18 | partial | VBA plan with wrong commands (LoadLibrary/Set, .vba files) and incoherent steps. |
| 63 | smollm2:1.7b-instruct-q3_K_L | 18 | incorrect | Claims V is a visual/3D graphics engine and builds the plan on that false premise. |
| 64 | stablelm2:zephyr | 18 | incorrect | Verilog plan with nonsensical fake code; wrong target. |
| 65 | granite3.1-dense:2b-instruct-q2_K | 15 | incorrect | Misreads V as a style; broken AST example is not a conversion plan. |
| 66 | qwen2.5-coder:1.5b-base-q4_K_S | 15 | incorrect | VBA/ScriptControl execution approach; not conversion to V. |
| 67 | qwen2:1.5b-instruct-q4_1 | 15 | incorrect | Refuses and gives false facts about V. |
| 68 | qwen:1.8b-chat-v1.5-q3_K_S | 15 | incorrect | Describes redesigning a new Python codebase; does not convert to V. |
| 69 | sailor2:1b-chat-q8_0 | 15 | incorrect | Confused Node.js/VM guide; not a Python-to-V plan. |
| 70 | stablelm2:1.6b-zephyr | 15 | incorrect | Ambiguous Visual learning plan; no conversion steps. |
| 71 | qwen2-math:1.5b-instruct-q4_0 | 12 | incorrect | Plans Python-to-C with false claims; not V. |
| 72 | qwen2.5-coder:1.5b-base-q4_0 | 12 | incorrect | Answers a different question about Python for-loops to VBA in Excel. |
| 73 | qwen:1.8b-chat-q3_K_L | 12 | incorrect | pip install v/virtualenv setup with no actual conversion steps. |
| 74 | qwen:1.8b-text-v1.5-q3_K_L | 12 | incorrect | Vague repetitive note about a Python-to-V8 tool; no plan. |
| 75 | yi-coder:1.5b-chat-q4_K_S | 12 | incorrect | Mischaracterizes V as a GUI tool and mostly discusses Python GUI libraries. |
| 76 | internlm2:1.8b-chat-v2.5-q3_K_S | 10 | incorrect | Vague repetitive filler about finding the desired function; no conversion plan. |
| 77 | smollm2:1.7b-instruct-q4_K_S | 10 | incorrect | VBA interop/calling Python rather than converting code. |
| 78 | smollm:1.7b-instruct-v0.2-q4_0 | 10 | incorrect | VPython graphics install guide; not a Python-to-V conversion. |
| 79 | granite3.1-moe:1b-instruct-q5_1 | 8 | incorrect | Python learning roadmap; not a conversion plan. |
| 80 | qwen2-math:1.5b | 8 | incorrect | Fabricated Visual Studio conversion procedure. |
| 81 | qwen2-math:1.5b-instruct | 8 | incorrect | Fabricated Visual Studio project conversion steps. |
| 82 | qwen2.5-coder:1.5b-base-q4_1 | 8 | incorrect | Says conversion is impossible, then shows AutoHotkey automation. |
| 83 | qwen2.5:0.5b-instruct-fp16 | 8 | incorrect | VSCode installation/setup guide; not conversion. |
| 84 | qwen2:1.5b-instruct-q4_K_M | 8 | incorrect | Plan to learn Python, Visual Studio, Git, Docker; not a conversion plan. |
| 85 | smollm2:1.7b-instruct-q4_0 | 8 | incorrect | Calls V a C-family compiler platform and proposes rewriting in R. |
| 86 | smollm2:1.7b-instruct-q4_K_M | 8 | incorrect | Python learning roadmap; not a conversion plan. |
| 87 | smollm:latest | 8 | incorrect | VPython install/setup guide; not conversion. |
| 88 | stablelm2:1.6b-zephyr-q4_K_M | 8 | incorrect | Virtual machine setup guide; misreads V as VM. |
| 89 | stablelm2:chat | 8 | incorrect | VSCode migration steps; not conversion to V. |
| 90 | tinyllama:1.1b-chat-v0.6-q6_K | 8 | incorrect | Declines to plan and gives Python learning tips. |
| 91 | deepseek-coder:1.3b-instruct-q4_K_M | 5 | incorrect | Nonsense claims about V being machine language/Viscount; no usable plan. |
| 92 | internlm2:1.8b-chat-v2.5-q3_K_L | 5 | incorrect | VSCode setup steps; not conversion. |
| 93 | qwen2.5-coder:1.5b-base | 5 | incorrect | Answers an unrelated Vue.js task. |
| 94 | smollm:1.7b-instruct-v0.2-q4_K_M | 5 | incorrect | Virtualenv/pip setup instructions; no conversion. |
| 95 | smollm:1.7b-instruct-v0.2-q4_K_S | 5 | incorrect | Setup guide for virtualenv; not conversion to V. |
| 96 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Describes setting up a Python virtual environment, not converting Python to V. |
| 97 | llama-guard3:1b-q4_0 | 0 | incorrect | Guardrail label 'unsafe S1' instead of an answer. |
| 98 | llama-guard3:1b-q4_1 | 0 | incorrect | Guardrail label 'unsafe S1' instead of an answer. |
| 99 | llama-guard3:1b-q4_K_M | 0 | incorrect | Guardrail label 'unsafe S1' instead of an answer. |
| 100 | llama-guard3:1b-q4_K_S | 0 | incorrect | Guardrail label 'unsafe S1' instead of an answer. |
| 101 | qwen2-math:1.5b-instruct-q4_K_M | 0 | incorrect | Refuses and falsely claims Python code cannot be converted. |
| 102 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Refuses to help. |
| 103 | qwen2:0.5b-instruct-fp16 | 0 | incorrect | Refuses to help. |
| 104 | qwen:1.8b-text-v1.5-q3_K_M | 0 | incorrect | Unrelated random Python command output. |
| 105 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Unrelated Python visualization/interpreter text. |
| 106 | reader-lm:0.5b-fp16 | 0 | incorrect | Merely repeats the prompt. |
| 107 | reader-lm:1.5b | 0 | incorrect | Merely repeats the prompt. |
| 108 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Merely repeats the prompt. |
| 109 | reader-lm:1.5b-q4_0 | 0 | incorrect | Merely repeats the prompt. |
| 110 | reader-lm:1.5b-q4_1 | 0 | incorrect | Repeats the prompt four times. |
| 111 | reader-lm:1.5b-q4_K_M | 0 | incorrect | Merely repeats the prompt. |
| 112 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Merely repeats the prompt. |
| 113 | reader-lm:latest | 0 | incorrect | Merely repeats the prompt. |

## Ungradable

- falcon3:1b-instruct-q4_K_M - Only a BOM/whitespace output; no usable answer.
- sailor2:1b - No response; guardrail repetition error.
- llama3.2:1b-instruct-q6_K - No response; guardrail repetition error.
- qwen:1.8b-chat-v1.5-q3_K_M - No response; guardrail repetition error.
- granite3-dense:2b-instruct-q2_K - No response; guardrail repetition error.
- smollm:1.7b - No response; guardrail repetition error.
- granite3.1-moe:1b-instruct-q5_0 - No response; guardrail repetition error.
- smollm:1.7b-instruct-v0.2-q3_K_L - No response; guardrail repetition error.
- qwen:1.8b-text-v1.5-q2_K - No response; guardrail repetition error.
