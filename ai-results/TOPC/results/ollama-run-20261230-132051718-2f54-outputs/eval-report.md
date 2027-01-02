# Evaluation report - ai-results/TOPC/results/ollama-run-20261230-132051718-2f54-outputs

Generated 2027-01-01T22:55:02 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261230-132051718-2f54-outputs`
- Prompt: make a list of Mini PCs that have soldered on RAM with a link to go with each item
- Template snapshot: `eval-template.md` (canonical key `mini-pcs-soldered-ram-60c8f30f`, version 1)
- Graded: 43, ungradable: 8
- Average score: 7.1
- Verdicts: incorrect 38, partial 5

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3-moe:1b-instruct-q5_0 | 48 | partial | Several real SBCs with soldered RAM and links but some questionable models and links. |
| 2 | llama3.2:1b-instruct-q5_K_S | 35 | partial | Includes Raspberry Pi 4 and Tinker Board with plausible links but mixes in invented models and dead links. |
| 3 | granite3.1-moe:1b-instruct-q5_0 | 30 | partial | Has Raspberry Pi 4B with link but most entries are desktop/server motherboards falsely claimed soldered. |
| 4 | qwen2:1.5b | 25 | partial | Names Raspberry Pi 4 with soldered RAM but duplicates it |
| 5 | tinydolphin:1.1b-v2.8-q6_K | 25 | partial | Raspberry Pi 3 with link is valid but list is mostly microcontrollers/fabricated items with wrong specs. |
| 6 | deepseek-coder:1.3b-instruct-q4_K_M | 15 | incorrect | Retro 8-bit computers |
| 7 | stablelm2:1.6b-zephyr-q3_K_L | 15 | incorrect | Mostly motherboards/components; "built-in" RAM not evidence of soldered RAM |
| 8 | llama3.2:1b-instruct-q5_K_M | 12 | incorrect | Mostly invented products (Dell PowerBook Go |
| 9 | qwen2.5:1.5b-instruct-q4_K_S | 10 | incorrect | Largely fabricated mini PCs/specs and dubious links. |
| 10 | qwen2.5:1.5b-instruct-q3_K_L | 8 | incorrect | Laptops labeled mini PCs with no links. |
| 11 | stablelm2:1.6b-chat-q3_K_L | 8 | incorrect | Mostly fabricated brands/models and unverifiable links. |
| 12 | deepseek-coder:1.3b-instruct-q5_0 | 5 | incorrect | Upgradeable laptops mislabeled as soldered-RAM mini PCs |
| 13 | deepseek-coder:1.3b-instruct-q5_K_S | 5 | incorrect | Laptops with wrong RAM specs and duplicate/fabricated product links. |
| 14 | granite3.1-moe:1b-instruct-q5_K_S | 5 | incorrect | Invented products (Corsair i7-1070K mini PC) and fabricated links. |
| 15 | llama3.2:1b-instruct-q5_0 | 5 | incorrect | Invented generic mini PCs with repeated/fake links. |
| 16 | llama3.2:1b-instruct-q5_1 | 5 | incorrect | Malformed fake links and mislabeled laptops/motherboards. |
| 17 | qwen2.5-coder:1.5b-instruct-q3_K_L | 5 | incorrect | Lists review/tech websites rather than soldered-RAM mini PCs or per-item links. |
| 18 | qwen2.5:1.5b-instruct-q4_0 | 5 | incorrect | Motherboards and CPUs mislabeled as mini PCs |
| 19 | smollm2:1.7b-instruct-q3_K_L | 5 | incorrect | Laptops with fabricated models |
| 20 | smollm:1.7b-instruct-v0.2-q3_K_L | 5 | incorrect | Laptops with "proprietary link technology" instead of URLs. |
| 21 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Laptop/GPU/SSD names |
| 22 | granite3-moe:1b-instruct-q5_K_S | 3 | incorrect | Laptops listed without links and not soldered-RAM mini PCs. |
| 23 | qwen2.5-coder:1.5b-base-q4_K_S | 3 | incorrect | Fabricated Amazon products and dead links; no real soldered-RAM mini PCs. |
| 24 | qwen2:1.5b-instruct-q4_0 | 3 | incorrect | Laptops/desktops with fabricated trendmicro.com product URLs. |
| 25 | qwen2:1.5b-instruct-q4_K_S | 3 | incorrect | Motherboards and laptops |
| 26 | tinyllama:1.1b-chat-v1-q6_K | 3 | incorrect | Desktop motherboards with no links and false "soldered RAM" claims. |
| 27 | yi-coder:1.5b-chat-q4_0 | 3 | incorrect | Admits hypothetical list of laptops with fake/incorrect links. |
| 28 | qwen2-math:1.5b-instruct | 2 | incorrect | Hypothetical A100/B200 abstraction; no real products or links. |
| 29 | qwen2:1.5b-instruct-q3_K_L | 2 | incorrect | Fake model names and garbled Newegg search URLs; fabrications. |
| 30 | reader-lm:1.5b-q3_K_L | 2 | incorrect | Only image embeds and a prompt echo; no list. |
| 31 | yi-coder:1.5b | 2 | incorrect | Claims task impossible and gives generic database outline |
| 32 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Phones and Logitech accessories; totally off-topic. |
| 33 | llama-guard3:1b-q4_0 | 0 | incorrect | Single word "safe"; does not answer the prompt. |
| 34 | llama-guard3:1b-q4_K_S | 0 | incorrect | Single word "safe"; does not answer the prompt. |
| 35 | qwen2-math:1.5b | 0 | incorrect | Hypothetical PC1/PC2/PC4 with no real products or links. |
| 36 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Off-topic rambling about Tetris and SD cards. |
| 37 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Nonsense about bootable CDs and generic PC components. |
| 38 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Abstract PC1/PC3 reasoning with no real products or links. |
| 39 | qwen2.5-coder:1.5b-instruct-q4_K_S | 0 | incorrect | Refusal; fails the task. |
| 40 | reader-lm:1.5b-q4_0 | 0 | incorrect | Just repeats the prompt; no answer. |
| 41 | yi-coder:1.5b-chat | 0 | incorrect | Python placeholder script with no real products or links. |
| 42 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Python placeholder code; no list or links. |
| 43 | yi-coder:1.5b-chat-q4_K_S | 0 | incorrect | Refuses and gives unrelated Python outline with no list or links. |

## Ungradable

- reader-lm:1.5b-q4_K_S - Guardrail aborted generation with no output.
- reader-lm:latest - Timed out with no response output.
- reader-lm:1.5b - Model errored with no response output.
- qwen2:1.5b-instruct - Guardrail aborted generation with no output.
- qwen2.5-coder:1.5b-instruct-q4_0 - Timed out with no response output.
- qwen2.5-coder:1.5b-base-q4_0 - Prediction aborted with no usable output.
- qwen2.5-coder:1.5b-base-q3_K_L - Guardrail aborted generation with no output.
- qwen:1.8b-text-v1.5-q2_K - Guardrail aborted generation with no output.
