# Evaluation report - ai-results/5600/results/ollama-run-20261230-190329095-3046-outputs

Generated 2027-01-01T11:07:41 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261230-190329095-3046-outputs`
- Prompt: make a list of Mini PCs that have soldered on RAM with a link to go with each item
- Graded: 94, ungradable: 28
- Average score: 6.6
- Verdicts: incorrect 87, partial 7

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b-it-q8_0 | 40 | partial | Raspberry Pi 4 is correct with valid link; other entries misstate NUC and laptops as soldered. |
| 2 | granite3.1-moe:1b-instruct-q5_K_M | 40 | partial | Raspberry Pi 4 correct with valid link; some SBC entries have wrong specs and others are fake/laptops. |
| 3 | stablelm2:1.6b-zephyr-q4_K_S | 30 | partial | Raspberry Pi Zero W is real with valid link; rest fabricated or unrelated. |
| 4 | stablelm2:zephyr | 30 | partial | Has Raspberry Pi 4 (soldered RAM) but wrong link; rest vague, fake or not Mini PCs. |
| 5 | llama3.2:1b-instruct-q5_K_S | 25 | partial | Raspberry Pi 3 is real soldered-RAM SBC but link dubious; other entries fake or laptops. |
| 6 | stablelm2:1.6b-chat-q4_K_S | 25 | partial | Includes a few real-looking Mini PCs with links but also a monitor and motherboard and wrong RAM specs. |
| 7 | qwen2.5:1.5b-instruct-q3_K_L | 15 | partial | Names generic Intel NUC/mini-ITX placeholders but gives no specific models or links. |
| 8 | llama3.2:1b-instruct-q5_1 | 10 | incorrect | Desktops and laptops wrongly claimed to have soldered RAM with fabricated links. |
| 9 | llama3.2:1b-instruct-q6_K | 10 | incorrect | eGPU enclosure, server and laptops with fabricated links. |
| 10 | qwen2.5-coder:1.5b-base | 10 | incorrect | Repeats one generic link for unnamed Mini PCs and contradicts soldered RAM. |
| 11 | qwen2.5-coder:1.5b-instruct-q3_K_L | 10 | incorrect | Fabricated Mini PCs and dubious links. |
| 12 | qwen2.5-coder:1.5b-instruct-q4_0 | 10 | incorrect | Laptops and tablets, not Mini PCs. |
| 13 | qwen2.5-coder:1.5b-instruct-q4_K_M | 10 | incorrect | Convertibles/laptops rather than Mini PCs. |
| 14 | qwen2.5-coder:1.5b-instruct-q4_K_S | 10 | incorrect | Lists laptops rather than Mini PCs and does not establish soldered RAM. |
| 15 | qwen2.5:1.5b | 10 | incorrect | Generic brand guesses with no specific models or verified soldered-RAM claims. |
| 16 | qwen2.5:1.5b-instruct-q4_1 | 10 | incorrect | Laptops and 2-in-1s, not Mini PCs. |
| 17 | qwen2.5:1.5b-instruct-q4_K_M | 10 | incorrect | Mostly laptops with generic links, not Mini PCs. |
| 18 | qwen:1.8b-chat-q3_K_M | 10 | incorrect | CPUs and laptops rather than Mini PCs, no links. |
| 19 | qwen:1.8b-chat-q3_K_S | 10 | incorrect | Mostly laptops with no links or soldered-RAM evidence. |
| 20 | smollm2:1.7b-instruct-q4_K_S | 10 | incorrect | Fabricated Mini PCs with dubious links. |
| 21 | stablelm2:1.6b-chat | 10 | incorrect | Laptops and all-in-ones, not Mini PCs. |
| 22 | stablelm2:1.6b-chat-q3_K_L | 10 | incorrect | Fabricated Mini PCs with dubious short links. |
| 23 | stablelm2:1.6b-zephyr-q4_0 | 10 | incorrect | Fabricated Mini PC models and no direct links. |
| 24 | stablelm2:latest | 10 | incorrect | Fabricated Mini PCs with dubious links. |
| 25 | tinyllama:1.1b-chat-v1-q6_K | 10 | incorrect | Laptops/netbooks labeled Mini PCs with links; not soldered-RAM Mini PCs. |
| 26 | deepseek-coder:1.3b-instruct-q4_K_M | 5 | incorrect | Laptops, not Mini PCs. |
| 27 | deepseek-coder:1.3b-instruct-q5_0 | 5 | incorrect | Laptop names with nonsensical soldered-to-CPU/GPU claims and no links. |
| 28 | deepseek-coder:1.3b-instruct-q5_K_M | 5 | incorrect | Laptops with fabricated specs and links. |
| 29 | deepseek-coder:1.3b-instruct-q5_K_S | 5 | incorrect | Laptops with incorrect soldered-RAM descriptions and poor links. |
| 30 | falcon3:1b-instruct-q4_K_M | 5 | incorrect | Fabricated models and links. |
| 31 | granite3-dense:2b-instruct-q2_K | 5 | incorrect | Fabricated Mini PCs and links; admits links may not be real. |
| 32 | granite3-moe:1b-instruct-q5_0 | 5 | incorrect | Fabricated products derived from motherboard names, with no links. |
| 33 | granite3-moe:1b-instruct-q5_1 | 5 | incorrect | Fabricated Mini PCs with no links. |
| 34 | granite3-moe:1b-instruct-q5_K_M | 5 | incorrect | Motherboards/laptops with no links or Mini PCs. |
| 35 | granite3-moe:1b-instruct-q5_K_S | 5 | incorrect | Laptops with fake IBM links. |
| 36 | granite3.1-dense:2b-instruct-q2_K | 5 | incorrect | Fabricated embedded/mini PCs with no links. |
| 37 | granite3.1-moe:1b-instruct-q5_0 | 5 | incorrect | Laptops and a NUC with fabricated soldered-RAM specs and links. |
| 38 | granite3.1-moe:1b-instruct-q5_K_S | 5 | incorrect | Fabricated ASUS models and generic links. |
| 39 | internlm2:1.8b-chat-v2.5-q3_K_M | 5 | incorrect | Fabricated product categories with no links. |
| 40 | llama3.2:1b-instruct-q5_0 | 5 | incorrect | Fabricated models all sharing one link. |
| 41 | llama3.2:1b-instruct-q5_K_M | 5 | incorrect | Fabricated models and links. |
| 42 | qwen2.5-coder:1.5b-base-q3_K_L | 5 | incorrect | Laptops and tablets, not Mini PCs. |
| 43 | qwen2.5-coder:1.5b-base-q4_K_M | 5 | incorrect | Lists ATX motherboards and a monitor, not Mini PCs; links do not support soldered RAM. |
| 44 | qwen2.5-coder:1.5b-base-q4_K_S | 5 | incorrect | Old ThinkPad laptops plus unrelated rambling, not Mini PCs with soldered RAM. |
| 45 | qwen2.5-coder:1.5b-instruct | 5 | incorrect | Laptops and motherboards with fabricated links. |
| 46 | qwen2.5-coder:1.5b-instruct-q4_1 | 5 | incorrect | Motherboards and RAM modules repeating; no Mini PCs. |
| 47 | qwen2.5:0.5b-instruct-fp16 | 5 | incorrect | Laptops/tablets with fake links. |
| 48 | qwen2.5:1.5b-instruct-q4_0 | 5 | incorrect | Fabricated Mini PCs and motherboards with fake links. |
| 49 | qwen2.5:1.5b-instruct-q4_K_S | 5 | incorrect | Fabricated Mini PCs and no actual links. |
| 50 | qwen2:1.5b | 5 | incorrect | Fabricated repeating Mini PC models and links. |
| 51 | qwen2:1.5b-instruct-q3_K_L | 5 | incorrect | Fabricated Mini PC models with no real links. |
| 52 | qwen:1.8b-chat-v1.5-q3_K_M | 5 | incorrect | Single fabricated MSI model with no link or valid specs. |
| 53 | qwen:1.8b-chat-v1.5-q3_K_S | 5 | incorrect | Fabricated and spec-incorrect devices, no links. |
| 54 | qwen:1.8b-text-v1.5-q3_K_M | 5 | incorrect | Laptops and CPU names, no links or soldered-RAM evidence. |
| 55 | reader-lm:1.5b-q4_1 | 5 | incorrect | Fabricated Gigabyte/AOC models with suspicious links. |
| 56 | sailor2:1b | 5 | incorrect | Motherboards and mini towers with fabricated soldered-RAM claims and broken links. |
| 57 | sailor2:1b-chat-q8_0 | 5 | incorrect | Monitors and motherboards falsely claimed soldered, with dubious links. |
| 58 | smollm2:1.7b-instruct-q3_K_L | 5 | incorrect | Fabricated models sharing one Amazon link. |
| 59 | smollm2:1.7b-instruct-q4_0 | 5 | incorrect | Laptops and motherboards with fabricated Amazon links. |
| 60 | smollm:1.7b | 5 | incorrect | Motherboard models with fabricated specs and no links. |
| 61 | smollm:1.7b-instruct-v0.2-q4_0 | 5 | incorrect | Motherboard names with nonsense specs and no links. |
| 62 | smollm:latest | 5 | incorrect | Laptops with no links or soldered-RAM Mini PCs. |
| 63 | stablelm2:1.6b | 5 | incorrect | Motherboards/miner with fake links, not Mini PCs with soldered RAM. |
| 64 | stablelm2:1.6b-chat-q4_0 | 5 | incorrect | Desktops and laptops, not Mini PCs. |
| 65 | stablelm2:1.6b-chat-q4_K_M | 5 | incorrect | Gaming laptops with fabricated links. |
| 66 | stablelm2:1.6b-zephyr | 5 | incorrect | Projector, motherboard and fabricated products with bad links. |
| 67 | stablelm2:1.6b-zephyr-q3_K_L | 5 | incorrect | Fabricated Mini PCs with dubious links. |
| 68 | stablelm2:1.6b-zephyr-q4_K_M | 5 | incorrect | Mostly unrelated products such as SSD, GPU, chair and TV box with fake links. |
| 69 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Wrong products and phones with one dubious article link. |
| 70 | yi-coder:1.5b-chat-q4_0 | 5 | incorrect | Lists devices with RAM slots (not soldered) and no links. |
| 71 | yi-coder:1.5b-chat-q4_K_M | 5 | incorrect | List of laptops with no links and no soldered-RAM evidence. |
| 72 | yi-coder:1.5b-chat-q5_K_S | 5 | incorrect | Laptops only, no links or Mini PCs. |
| 73 | internlm2:1.8b-chat-v2.5-q3_K_L | 0 | incorrect | Nonsense products including monitor and iPhone; no Mini PCs. |
| 74 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only the word safe; no answer. |
| 75 | llama-guard3:1b-q4_1 | 0 | incorrect | Output is only the word safe; no answer. |
| 76 | llama-guard3:1b-q4_K_M | 0 | incorrect | Output is only the word safe; no answer. |
| 77 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only the word safe; no answer. |
| 78 | qwen2-math:1.5b | 0 | incorrect | Hypothetical placeholders with no real products or links. |
| 79 | qwen2-math:1.5b-instruct | 0 | incorrect | Nonsense mini-wows hypothetical; no list or links. |
| 80 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Misreads soldered as sold out; hypothetical content. |
| 81 | qwen2-math:1.5b-instruct-q4_1 | 0 | incorrect | Hypothetical PC001 placeholders; no real Mini PCs or links. |
| 82 | qwen2-math:1.5b-instruct-q4_K_M | 0 | incorrect | Placeholder PC-110x IDs with no links. |
| 83 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Off-topic about microSD cards instead of soldered RAM. |
| 84 | qwen2.5-coder:0.5b-instruct-fp16 | 0 | incorrect | Refuses the request. |
| 85 | qwen2:1.5b-instruct-q4_K_M | 0 | incorrect | Keyboards, mice and headsets; completely off-topic. |
| 86 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Lists graphics cards, not Mini PCs. |
| 87 | qwen:1.8b-text-v1.5-q3_K_L | 0 | incorrect | Monitors/laptops with false claims and no links. |
| 88 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Nonsense word salad with no list. |
| 89 | reader-lm:0.5b-fp16 | 0 | incorrect | Merely repeats the prompt. |
| 90 | yi-coder:1.5b | 0 | incorrect | Python code sorting hypothetical RAM values; off-task. |
| 91 | yi-coder:1.5b-chat | 0 | incorrect | Refuses/asks for a listing instead of answering. |
| 92 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Python filtering code for hypothetical data; no list or links. |
| 93 | yi-coder:1.5b-chat-q4_K_S | 0 | incorrect | Code schema example only; no actual list or links. |
| 94 | yi-coder:1.5b-chat-q5_0 | 0 | incorrect | Python hypothetical data example; no actual list or links. |

## Ungradable

- qwen:1.8b-chat-q3_K_L - No response; guardrail repetition-loop error.
- smollm:1.7b-instruct-v0.2-q4_K_M - No response; guardrail repetition-loop error.
- smollm2:1.7b-instruct-q4_K_M - No response; guardrail repetition-loop error.
- qwen:1.8b-chat-v1.5-q3_K_L - No response; guardrail repetition-loop error.
- granite3.1-moe:1b-instruct-q5_1 - No response; guardrail repetition-loop error.
- qwen2:1.5b-instruct-q4_1 - No response; guardrail repetition-loop error.
- qwen2.5-coder:1.5b-base-q4_1 - No response; guardrail repetition-loop error.
- deepseek-coder:1.3b-instruct-q5_1 - No response; guardrail repetition-loop error.
- gemma3:1b-it-qat - No response; guardrail repetition-loop error.
- smollm:1.7b-instruct-v0.2-q4_K_S - No response; guardrail repetition-loop error.
- qwen2:0.5b-instruct-fp16 - No response; guardrail repetition-loop error.
- qwen2.5-coder:0.5b-base-fp16 - No response; guardrail repetition-loop error.
- reader-lm:1.5b-q4_K_M - No response; guardrail repetition-loop error.
- qwen2.5:1.5b-instruct - No response; guardrail repetition-loop error.
- stablelm2:chat - No response; guardrail repetition-loop error.
- reader-lm:1.5b-q4_K_S - No response; guardrail repetition-loop error.
- reader-lm:latest - No response; guardrail repetition-loop error.
- reader-lm:1.5b-q4_0 - No response; guardrail repetition-loop error.
- reader-lm:1.5b - No response; guardrail repetition-loop error.
- qwen2:1.5b-instruct-q4_0 - No response; guardrail repetition-loop error.
- qwen2:1.5b-instruct - No response; guardrail repetition-loop error.
- qwen2.5-coder:1.5b-base-q4_0 - No response; prediction aborted on token repeat limit.
- qwen2-math:1.5b-instruct-q4_0 - No response; guardrail repetition-loop error.
- smollm:1.7b-instruct-v0.2-q3_K_L - No response; guardrail repetition-loop error.
- tinydolphin:1.1b-v2.8-q6_K - No response; guardrail repetition-loop error.
- internlm2:1.8b-chat-v2.5-q3_K_S - No response; guardrail repetition-loop error.
- reader-lm:1.5b-q3_K_L - No response; guardrail repetition-loop error.
- qwen:1.8b-text-v1.5-q2_K - No response; guardrail repetition-loop error.
