# Evaluation report - ai-results/laptop/results/ollama-run-20261230-222743735-731a-outputs

Generated 2027-01-01T22:23:11 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261230-222743735-731a-outputs`
- Prompt: make a list of Mini PCs that have soldered on RAM with a link to go with each item
- Template snapshot: `eval-template.md` (canonical key `mini-pcs-soldered-ram-60c8f30f`, version 1)
- Graded: 58, ungradable: 12
- Average score: 4.4
- Verdicts: incorrect 52, partial 6

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_K_M | 60 | partial | Valid SBCs with links (Pi, Tinker Board) mixed with irrelevant USB cards |
| 2 | stablelm2:1.6b-zephyr-q4_0 | 40 | partial | Two real SBCs/link examples mixed with many fabricated unsupported entries |
| 3 | granite3-moe:1b-instruct-q5_K_M | 30 | partial | Tinker Board/Rock64 plausible, mixed with Nest Hub and fabricated devices |
| 4 | granite3.1-moe:1b-instruct-q5_0 | 30 | partial | Raspberry Pi 4 valid and NUC/BRIX plausible, but motherboards/PSU falsely listed |
| 5 | granite3-moe:1b-instruct-q5_0 | 25 | partial | Tinker Board S is valid, but Granite Board/HaasOS/Adafruit IO are fabricated |
| 6 | llama3.2:1b-instruct-q5_0 | 25 | partial | Raspberry Pi 4 is valid with a link, but rest are laptops/monitors/unverified |
| 7 | qwen2.5-coder:1.5b-base-q4_K_M | 15 | incorrect | Single Chromebook, not a Mini PC, though RAM is soldered with a link |
| 8 | stablelm2:zephyr | 15 | incorrect | Placeholder [Link]s with no URLs and dubious off-category models |
| 9 | qwen2.5-coder:1.5b-instruct-q4_0 | 10 | incorrect | Laptops/motherboards with mostly generic or fabricated links, not Mini PCs |
| 10 | qwen2.5-coder:1.5b-instruct-q3_K_L | 5 | incorrect | Laptop names only with placeholder [Link]s, no URLs or Mini PCs |
| 11 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Refusal citing lack of internet access |
| 12 | deepseek-coder:1.3b-instruct-q5_0 | 0 | incorrect | Laptops with wrong specs and no useful links |
| 13 | deepseek-coder:1.3b-instruct-q5_K_S | 0 | incorrect | Fabricated models and garbled links; laptops not Mini PCs |
| 14 | granite3-moe:1b-instruct-q5_K_S | 0 | incorrect | Lists rack servers with 240-pin DIMMs, not soldered-RAM Mini PCs |
| 15 | granite3.1-moe:1b-instruct-q5_K_S | 0 | incorrect | Desktop motherboards with fabricated soldered DDR3L claims |
| 16 | internlm2:1.8b-chat-v2.5-q3_K_M | 0 | incorrect | Generic categories with placeholder labels, no models or URLs |
| 17 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Research instructions only, no list or links |
| 18 | llama-guard3:1b-q4_0 | 0 | incorrect | Output 'safe' only, no answer |
| 19 | llama-guard3:1b-q4_K_M | 0 | incorrect | Output 'safe' only, no answer |
| 20 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output 'safe' only, no answer |
| 21 | llama3.2:1b-instruct-q5_1 | 0 | incorrect | Gaming desktops with false soldered-RAM claims and fabricated links |
| 22 | llama3.2:1b-instruct-q5_K_M | 0 | incorrect | Desktops/motherboards with false soldered claims and dubious links |
| 23 | llama3.2:1b-instruct-q5_K_S | 0 | incorrect | Desktops/laptops with false soldered claims and duplicate dubious Amazon links |
| 24 | qwen2-math:1.5b | 0 | incorrect | Misreads soldered as sold out; hypothetical list, no real links |
| 25 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Misreads soldered as sold out; hypothetical PC1-PC5 with no links |
| 26 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Nonsense solders/drivers interpretation with fabricated series |
| 27 | qwen2-math:1.5b-instruct-q4_K_M | 0 | incorrect | Nonsense microserp entries with no links |
| 28 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Nonsensical PC-1000 series soldering text, no links |
| 29 | qwen2.5-coder:1.5b-base | 0 | incorrect | Phone, monitor and laptops presented as Mini PCs with dubious links |
| 30 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Duplicate placeholder entries with same likely fake Amazon link |
| 31 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Laptops with likely fabricated links, none are soldered-RAM Mini PCs |
| 32 | qwen2.5:1.5b-instruct-q3_K_L | 0 | incorrect | Refusal; only suggests searching |
| 33 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Motherboards mislabeled as Mini PCs with false soldered SODIMM claim |
| 34 | qwen2.5:1.5b-instruct-q4_K_S | 0 | incorrect | Laptops/SFF with false RAM-expansion claims, no links |
| 35 | qwen2:1.5b | 0 | incorrect | Refusal, no answer |
| 36 | qwen2:1.5b-instruct | 0 | incorrect | Refusal, no answer |
| 37 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Motherboards/PC parts with no soldered RAM or Mini PCs |
| 38 | qwen:1.8b-chat-q3_K_S | 0 | incorrect | Repeated laptop list with no links |
| 39 | qwen:1.8b-chat-v1.5-q3_K_S | 0 | incorrect | Laptops and fabricated ASUS models, repetitive and unsupported |
| 40 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Incomplete MATLAB sentence, no list or links |
| 41 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Generic placeholders with no models or links |
| 42 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Fabricated tablet/laptop models with dubious links |
| 43 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Nonsensical repeated SATA/RAM descriptions, no links |
| 44 | stablelm2:1.6b | 0 | incorrect | Laptops mislabeled as Mini PCs; lengthy fabricated links |
| 45 | stablelm2:1.6b-chat | 0 | incorrect | Mixed unrelated parts and fake product links, not Mini PCs |
| 46 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Laptops and fabricated models/links, not soldered-RAM Mini PCs |
| 47 | stablelm2:1.6b-chat-q4_0 | 0 | incorrect | Laptops with image URLs instead of product links |
| 48 | stablelm2:1.6b-zephyr | 0 | incorrect | Fabricated smart-home/PC mixes with fake links |
| 49 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Fabricated mini-PC brands with nonsensical specs and links |
| 50 | stablelm2:chat | 0 | incorrect | Made-up/unrelated models with fabricated links |
| 51 | stablelm2:latest | 0 | incorrect | Fabricated models and Amazon links; laptops mislabeled as Mini PCs |
| 52 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Fabricated gadgets including a mouse, with fake Amazon links |
| 53 | yi-coder:1.5b | 0 | incorrect | Python marketplace code, no Mini PC list or links |
| 54 | yi-coder:1.5b-chat | 0 | incorrect | Web-scraping script, no actual list or links |
| 55 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Pandas script with hypothetical dataset, no list or links |
| 56 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Generic Python data-structure demo, no real list or links |
| 57 | yi-coder:1.5b-chat-q4_K_M | 0 | incorrect | Hypothetical Python example with no real list or links |
| 58 | yi-coder:1.5b-chat-q4_K_S | 0 | incorrect | Says it cannot create lists; generic instructions only |

## Ungradable

- reader-lm:1.5b-q4_K_S - Model error, no usable output
- qwen2:1.5b-instruct-q4_K_S - Model error, no usable output
- qwen2.5-coder:1.5b-instruct-q4_K_S - Model error, no usable output
- reader-lm:latest - Model error, no usable output
- reader-lm:1.5b-q4_0 - Model error, no usable output
- reader-lm:1.5b - Model error, no usable output
- qwen2-math:1.5b-instruct - Model error, no usable output
- tinyllama:1.1b-chat-v1-q6_K - Model error, no usable output
- tinyllama:1.1b-chat-v0.6-q6_K - Model error, no usable output
- reader-lm:1.5b-q3_K_L - Model error, no usable output
- qwen2:1.5b-instruct-q3_K_L - Model error, no usable output
- qwen2.5-coder:1.5b-base-q3_K_L - Model error, no usable output
