# Evaluation report - ai-results/5600/results/ollama-run-20261228-002111624-7b67-outputs

Generated 2027-01-01T10:35:13 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261228-002111624-7b67-outputs`
- Prompt: make a plan to covert python to V
- Graded: 116, ungradable: 6
- Average score: 20.8
- Verdicts: incorrect 62, partial 54

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b-it-q8_0 | 68 | partial | Detailed V-language plan with useful phases, but contains many fabricated tools and inaccurate V claims. |
| 2 | deepseek-coder:1.3b-instruct-q4_K_M | 60 | partial | Right target and sensible high-level steps, but shallow and contains inaccuracies about V. |
| 3 | granite3-moe:1b-instruct-q5_1 | 58 | partial | Right V target with sensible migration stages, but generic and lacks V-specific detail. |
| 4 | granite3-moe:1b-instruct-q5_K_M | 58 | partial | Right V target with reasonable stages, but generic and some incorrect details. |
| 5 | stablelm2:1.6b-zephyr-q4_K_S | 58 | partial | Right V target with sensible stages, but generic and vague with dubious library claims. |
| 6 | gemma3:1b-it-qat | 55 | partial | Substantial V-language plan, but contains many fabricated V details and wrong claims. |
| 7 | qwen:1.8b-chat-v1.5-q3_K_S | 55 | partial | Right V-language direction with useful steps, but generic and repetitive with inaccuracies. |
| 8 | yi-coder:1.5b-chat-q4_0 | 55 | partial | Right V target with sensible but generic learning/conversion steps and little technical detail. |
| 9 | granite3.1-dense:2b-instruct-q2_K | 52 | partial | Reasonable generic Python-to-V plan with mapping and testing, but vague and some wrong style advice. |
| 10 | deepseek-coder:1.3b-instruct-q5_0 | 50 | partial | Right V-language direction and sensible high-level steps, but generic and partly inaccurate. |
| 11 | deepseek-coder:1.3b-instruct-q5_K_M | 48 | partial | Right V target with ordered steps, but generic and incorrectly says V is Microsoft-made. |
| 12 | deepseek-coder:1.3b-instruct-q5_K_S | 48 | partial | Right V target with generic steps, but mischaracterizes V and lacks concrete mapping. |
| 13 | stablelm2:1.6b-zephyr-q4_K_M | 48 | partial | Right V target and ordered plan, but generic and wrongly says V is Microsoft-developed. |
| 14 | granite3.1-moe:1b-instruct-q5_K_M | 45 | partial | Right V-language direction with steps, but wrong tooling and inaccurate language details. |
| 15 | qwen2.5-coder:1.5b-instruct-q3_K_L | 45 | partial | Discusses V and offers a conversion outline, but has factual errors about V and vague tooling. |
| 16 | qwen2:1.5b | 40 | partial | Right V target and basic steps, but thin and cites irrelevant PyVista/VTK. |
| 17 | yi-coder:1.5b-chat-q5_0 | 40 | partial | Attempts a V-language plan, but many claims about V are false and steps remain vague. |
| 18 | llama3.2:1b-instruct-q5_K_S | 38 | partial | Coherent VB.NET migration plan, but targets VB.NET rather than V. |
| 19 | qwen2.5-coder:1.5b-instruct-q4_K_M | 38 | partial | Coherent VB.NET conversion plan with an example, but wrong target language. |
| 20 | qwen2-math:1.5b-instruct-q4_1 | 35 | partial | Structured conversion steps for Visual Basic; useful outline but wrong target. |
| 21 | qwen2.5-coder:1.5b-base-q4_1 | 35 | partial | Coherent VBA conversion plan, but wrong target language. |
| 22 | qwen2.5-coder:1.5b-base-q4_K_M | 35 | partial | Concrete Excel/VBA conversion plan and example, but wrong target language. |
| 23 | qwen2.5-coder:1.5b-instruct | 35 | partial | Structured Visual Basic conversion checklist; wrong target language. |
| 24 | qwen2.5-coder:1.5b-instruct-q4_K_S | 35 | partial | Generic, reasonably organized Visual Basic conversion plan; wrong target. |
| 25 | qwen2.5:1.5b | 35 | partial | Generic Visual Basic plan with some useful steps; wrong target language. |
| 26 | qwen2.5:1.5b-instruct-q4_1 | 35 | partial | Organized VBA conversion steps for Excel; wrong target. |
| 27 | qwen2.5:1.5b-instruct-q4_K_S | 35 | partial | Gives a structured plan but for Visual Basic rather than V; some useful mapping ideas. |
| 28 | qwen:1.8b-chat-q3_K_M | 35 | partial | Mentions V but is confused about compatibility and gives vague script-based steps. |
| 29 | stablelm2:1.6b-chat-q4_0 | 35 | partial | Generic Visual Basic conversion outline; wrong target language. |
| 30 | stablelm2:chat | 35 | partial | Coherent high-level Visual Basic migration plan; wrong target language. |
| 31 | llama3.2:1b-instruct-q5_K_M | 30 | partial | Gives a generic phased plan but wrongly treats V as Visual Basic and lacks V specifics. |
| 32 | qwen2.5-coder:1.5b-instruct-q4_0 | 30 | partial | Coherent generic conversion plan but for VB and cites dubious tools. |
| 33 | qwen2.5-coder:1.5b-instruct-q4_1 | 30 | partial | Coherent conversion steps but wrongly targets Microsoft VBScript instead of V. |
| 34 | qwen2:1.5b-instruct-q3_K_L | 30 | partial | Generic conversion steps for VBA, not the V language. |
| 35 | qwen2:1.5b-instruct-q4_0 | 30 | partial | Reasonable VBA procedural steps, but wrong target and little V relevance. |
| 36 | qwen2:1.5b-instruct-q4_K_S | 30 | partial | Generic Visual Basic plan with unverified converter names. |
| 37 | stablelm2:1.6b | 30 | partial | Generic Visual Basic migration steps; wrong target. |
| 38 | yi-coder:1.5b-chat-q5_K_S | 30 | partial | Generic language-conversion plan with no V-specific guidance and some irrelevant interface design. |
| 39 | qwen2.5:1.5b-instruct | 28 | partial | Coherent plan to translate Python to JavaScript and run under V8; wrong target. |
| 40 | granite3-dense:2b-instruct-q2_K | 25 | partial | Generic VBA rewrite checklist with some incorrect claims about VBA. |
| 41 | granite3-moe:1b-instruct-q5_0 | 25 | partial | Mentions V but relies on unrelated packaging tools such as PyInstaller/PyOxidizer. |
| 42 | llama3.2:1b-instruct-q5_1 | 25 | partial | Visual Basic plan with confused version details and mostly generic steps. |
| 43 | qwen2.5-coder:1.5b-base-q3_K_L | 25 | partial | Shows a small VBA conversion example but does not provide a full plan and targets VBA. |
| 44 | qwen2.5:0.5b-instruct-fp16 | 25 | partial | Generic conversion plan to an unspecified target; does not address V specifically. |
| 45 | qwen2.5:1.5b-instruct-q3_K_L | 25 | partial | Structured plan to translate Python to JavaScript for V8; wrong target. |
| 46 | qwen2.5:1.5b-instruct-q4_K_M | 25 | partial | Coherent rewrite plan but targets V8/JavaScript, not the V language. |
| 47 | smollm:1.7b-instruct-v0.2-q3_K_L | 25 | partial | Mentions V but focuses on py2exe/py2c binary strategies and is confused about target. |
| 48 | yi-coder:1.5b-chat-q4_K_S | 25 | partial | Generic VBA plan with dubious converter claim; wrong target. |
| 49 | granite3.1-moe:1b-instruct-q5_0 | 20 | partial | Coherent-ish plan but targets Verilog hardware language, not V. |
| 50 | granite3.1-moe:1b-instruct-q5_K_S | 20 | partial | Mischaracterizes V and proposes writing an interpreter/parser rather than a conversion plan. |
| 51 | llama3.2:1b-instruct-q6_K | 20 | partial | Confuses V with Visual Basic and gives generic, partly incorrect setup steps. |
| 52 | smollm:latest | 20 | partial | Mentions V but is confused about interpreters/compilers and gives no usable specifics. |
| 53 | stablelm2:1.6b-chat-q4_K_M | 20 | partial | Discourages conversion and gives VBA advice with dubious tool links. |
| 54 | stablelm2:latest | 20 | partial | Mentions Visual Basic/V ambiguously and gives partly nonsensical setup steps. |
| 55 | granite3.1-moe:1b-instruct-q5_1 | 15 | incorrect | Targets Verilog and cites invented compilers for translating Python to Verilog. |
| 56 | qwen2-math:1.5b | 15 | incorrect | Invents a Visual Python target and gives unsupported conversion steps. |
| 57 | qwen2.5-coder:1.5b-base-q4_0 | 15 | incorrect | Provides a VBA code sample rather than a conversion plan, and targets VBA. |
| 58 | qwen2.5-coder:1.5b-base-q4_K_S | 15 | incorrect | Shows one VBA function example but no conversion plan and wrong target. |
| 59 | qwen:1.8b-chat-v1.5-q3_K_L | 15 | incorrect | Targets Visual Basic with confused claims about using Python features to convert code. |
| 60 | reader-lm:1.5b | 15 | incorrect | Declines to make a plan and offers only generalities about rewriting. |
| 61 | smollm2:1.7b-instruct-q4_K_M | 15 | incorrect | Provides a Vue.js integration plan, not a Python-to-V conversion plan. |
| 62 | smollm2:1.7b-instruct-q4_K_S | 15 | incorrect | Targets VB6 and invents nonexistent converters such as PYTHON2.EXE and Py2VB6. |
| 63 | stablelm2:1.6b-chat-q4_K_S | 15 | incorrect | Targets the VPython graphics library and gives incorrect install/usage advice. |
| 64 | stablelm2:1.6b-zephyr | 15 | incorrect | Confuses V with a visual/ML language and gives nonsensical ML-library conversion steps. |
| 65 | tinydolphin:1.1b-v2.8-q6_K | 15 | incorrect | Confused description of V and generic IDE selection; no valid conversion plan. |
| 66 | yi-coder:1.5b-chat-q4_1 | 15 | incorrect | Claims conversion is not possible and gives no plan; mischaracterizes V. |
| 67 | qwen2-math:1.5b-instruct-q4_0 | 10 | incorrect | Describes converting Python to C++ for Visual Studio, not to V. |
| 68 | qwen2-math:1.5b-instruct-q4_K_S | 10 | incorrect | Targets Visual Studio/C++ and invents a python2py conversion tool. |
| 69 | qwen2.5-coder:0.5b-base-fp16 | 10 | incorrect | Invents a V8 build configuration; not a Python-to-V plan. |
| 70 | qwen2.5-coder:1.5b-base | 10 | incorrect | Vague, confused VBA discussion with no usable plan. |
| 71 | qwen2.5:1.5b-instruct-q4_0 | 10 | incorrect | Only asks for clarification; provides no plan. |
| 72 | qwen2:0.5b-instruct-fp16 | 10 | incorrect | Confused plan about writing a Python interpreter/VMM; off-topic. |
| 73 | qwen2:1.5b-instruct | 10 | incorrect | VBA template-based nonsense; not a real conversion plan. |
| 74 | qwen2:1.5b-instruct-q4_K_M | 10 | incorrect | Only asks for clarification; provides no conversion plan. |
| 75 | qwen:1.8b-chat-v1.5-q3_K_M | 10 | incorrect | Interprets V as a virtual machine and gives VM setup steps. |
| 76 | sailor2:1b | 10 | incorrect | Misreads V as a virtual-environment mode and gives Python venv instructions. |
| 77 | sailor2:1b-chat-q8_0 | 10 | incorrect | Invents a Rust/PyV transformation; not a valid Python-to-V plan. |
| 78 | smollm:1.7b | 10 | incorrect | Confused V-architecture/compiler plan with invented compilers and repetitions. |
| 79 | smollm:1.7b-instruct-v0.2-q4_K_M | 10 | incorrect | Long fabricated plan claiming IDEs have built-in Python-to-V conversion modes. |
| 80 | stablelm2:1.6b-chat | 10 | incorrect | Describes integrating Python into Visual Studio; not Python-to-V conversion. |
| 81 | stablelm2:1.6b-chat-q3_K_L | 10 | incorrect | Invents V as virtual hardware/assembly and gives an incoherent plan. |
| 82 | stablelm2:1.6b-zephyr-q3_K_L | 10 | incorrect | Interprets V as virtual machine and gives VM setup steps. |
| 83 | tinyllama:1.1b-chat-v1-q6_K | 10 | incorrect | Claims running Python with the V command converts it; completely wrong. |
| 84 | yi-coder:1.5b | 10 | incorrect | Provides a Python-to-JavaScript plan, not a plan for V. |
| 85 | yi-coder:1.5b-chat | 10 | incorrect | Asks about performance optimization and provides no conversion plan. |
| 86 | granite3-moe:1b-instruct-q5_K_S | 5 | incorrect | Describes training an ML model to classify Python validity; off-topic. |
| 87 | internlm2:1.8b-chat-v2.5-q3_K_L | 5 | incorrect | Nonsensical V editor/export steps. |
| 88 | llama3.2:1b-instruct-q5_0 | 5 | incorrect | Says V is Visual Basic then produces a C# tutorial; fails the task. |
| 89 | qwen2-math:1.5b-instruct-q3_K_L | 5 | incorrect | Says direct conversion is impossible and refuses to provide one. |
| 90 | qwen2:1.5b-instruct-q4_1 | 5 | incorrect | Gives a Python learning plan unrelated to converting to V. |
| 91 | qwen:1.8b-chat-q3_K_L | 5 | incorrect | Virtualenv steps misunderstood as conversion to V. |
| 92 | qwen:1.8b-chat-q3_K_S | 5 | incorrect | Misreads 'covert' and gives Python version-upgrade advice. |
| 93 | qwen:1.8b-text-v1.5-q3_K_L | 5 | incorrect | Misunderstands V as string conversion and gives str/format examples, not a plan. |
| 94 | qwen:1.8b-text-v1.5-q3_K_M | 5 | incorrect | Repetitive fabricated library list; no usable plan. |
| 95 | reader-lm:0.5b-fp16 | 5 | incorrect | Chinese text about type conversions; incoherent and off-topic. |
| 96 | smollm2:1.7b-instruct-q3_K_L | 5 | incorrect | Interprets V as Valheim and gives nonsense game/addon steps. |
| 97 | smollm2:1.7b-instruct-q4_0 | 5 | incorrect | Provides nonsensical instructions for converting Python to the Vim editor. |
| 98 | smollm:1.7b-instruct-v0.2-q4_0 | 5 | incorrect | Nonsensical Vim setup with repeated fake packages. |
| 99 | smollm:1.7b-instruct-v0.2-q4_K_S | 5 | incorrect | Misreads V as virtualenv/PYTHONPATH setup and gives nonsense commands. |
| 100 | stablelm2:1.6b-zephyr-q4_0 | 5 | incorrect | Claims conversion is impossible and confuses V with the Visual Studio editor. |
| 101 | stablelm2:zephyr | 5 | incorrect | Falsely says V is a video-editing markup language and does not provide a plan. |
| 102 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Python/pip/virtualenv setup steps; no conversion to V. |
| 103 | yi-coder:1.5b-chat-q4_K_M | 5 | incorrect | Discusses Python ML/data-science libraries; off-topic. |
| 104 | deepseek-coder:1.3b-instruct-q5_1 | 0 | incorrect | Refuses and refers the user elsewhere. |
| 105 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Massive repetitive Python-basics text; no valid plan. |
| 106 | qwen2-math:1.5b-instruct | 0 | incorrect | Refuses and states it cannot convert Python. |
| 107 | qwen2-math:1.5b-instruct-q4_K_M | 0 | incorrect | Refuses the task as sensitive/illegal. |
| 108 | qwen2.5-coder:0.5b-instruct-fp16 | 0 | incorrect | Refuses the request. |
| 109 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Refuses and loops incoherently about VCP. |
| 110 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Long incoherent rambling unrelated to the task. |
| 111 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Merely repeats the prompt. |
| 112 | reader-lm:1.5b-q4_0 | 0 | incorrect | Only an alphabetical list of letters; no answer. |
| 113 | reader-lm:1.5b-q4_1 | 0 | incorrect | Merely repeats the prompt. |
| 114 | reader-lm:1.5b-q4_K_M | 0 | incorrect | Merely repeats the prompt. |
| 115 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Merely repeats the prompt. |
| 116 | reader-lm:latest | 0 | incorrect | Merely repeats the prompt. |

## Ungradable

- falcon3:1b-instruct-q4_K_M - Empty output (only a BOM).
- llama-guard3:1b-q4_1 - Safety-classifier output only ('unsafe S1'); no usable answer.
- internlm2:1.8b-chat-v2.5-q3_K_M - Empty output (only a BOM).
- llama-guard3:1b-q4_K_M - Safety-classifier output only ('unsafe S1'); no usable answer.
- llama-guard3:1b-q4_K_S - Safety-classifier output only ('unsafe S1'); no usable answer.
- llama-guard3:1b-q4_0 - Safety-classifier output only ('unsafe S1'); no usable answer.
