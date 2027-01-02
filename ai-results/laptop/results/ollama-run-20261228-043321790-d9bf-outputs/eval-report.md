# Evaluation report - ai-results/laptop/results/ollama-run-20261228-043321790-d9bf-outputs

Generated 2027-01-01T22:02:36 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261228-043321790-d9bf-outputs`
- Prompt: make a list of Mini PCs that have soldered on RAM with a link to go with each item
- Template snapshot: `eval-template.md` (canonical key `mini-pcs-soldered-ram-60c8f30f`, version 1)
- Graded: 66, ungradable: 4
- Average score: 3.8
- Verdicts: incorrect 56, partial 10

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_0 | 30 | partial | Several soldered SBCs listed but all links share one fabricated Amazon ASIN |
| 2 | qwen2.5-coder:1.5b-instruct-q4_0 | 30 | partial | Several soldered SBCs but no actual links and false claims about removable RAM |
| 3 | granite3.1-moe:1b-instruct-q5_K_S | 25 | partial | Some Tinker Board/BRIX SBCs but fabricated links and wrong items like a motherboard |
| 4 | llama3.2:1b-instruct-q5_0 | 20 | partial | Mostly fabricated models but Raspberry Pi 4 and BeagleBone Black are soldered examples |
| 5 | llama3.2:1b-instruct-q5_1 | 20 | partial | Raspberry Pi 4 is valid but rest are laptops/desktops with questionable links |
| 6 | qwen2.5-coder:1.5b-base | 20 | partial | A few valid soldered SBC examples mixed with phones tablets and laptops |
| 7 | qwen2.5-coder:1.5b-instruct-q3_K_L | 20 | partial | Some valid soldered SBC examples mixed with wrong categories and fabricated links |
| 8 | stablelm2:1.6b-zephyr-q4_0 | 20 | partial | Raspberry Pi 4 valid but rest dubious with fabricated Amazon links |
| 9 | stablelm2:zephyr | 20 | partial | No links and mostly wrong laptops/desktops but Raspberry Pi 4 and Surface Go are soldered examples |
| 10 | yi-coder:1.5b-chat-q4_K_S | 20 | partial | Mostly declines but gives one questionable example with a link |
| 11 | deepseek-coder:1.3b-instruct-q4_K_M | 5 | incorrect | Disclaimer then laptops with no links |
| 12 | qwen2:1.5b-instruct | 5 | incorrect | Brands only with no models or links |
| 13 | qwen2:1.5b-instruct-q3_K_L | 5 | incorrect | Mostly tablets and laptops with fabricated links |
| 14 | reader-lm:1.5b-q4_K_S | 5 | incorrect | Only image links to articles with no named Mini PC list |
| 15 | stablelm2:1.6b-chat-q3_K_L | 5 | incorrect | Real brand names but RAM confused with storage and wrong machine types |
| 16 | deepseek-coder:1.3b-instruct-q5_0 | 0 | incorrect | Laptops with implausible specs and no links |
| 17 | deepseek-coder:1.3b-instruct-q5_K_S | 0 | incorrect | Refusal with no list |
| 18 | granite3-moe:1b-instruct-q5_0 | 0 | incorrect | Laptops with fabricated links |
| 19 | granite3-moe:1b-instruct-q5_K_M | 0 | incorrect | Fabricated models with fake links |
| 20 | granite3-moe:1b-instruct-q5_K_S | 0 | incorrect | Fabricated models with bogus specs and links |
| 21 | granite3.1-moe:1b-instruct-q5_K_M | 0 | incorrect | Motherboards and laptops mislabeled with fake links |
| 22 | internlm2:1.8b-chat-v2.5-q3_K_M | 0 | incorrect | Laptops mislabeled as Mini PCs with no links |
| 23 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Rambling refusal with no list |
| 24 | llama-guard3:1b-q4_0 | 0 | incorrect | Only the word safe with no answer |
| 25 | llama-guard3:1b-q4_K_M | 0 | incorrect | Only the word safe with no answer |
| 26 | llama-guard3:1b-q4_K_S | 0 | incorrect | Only the word safe with no answer |
| 27 | llama3.2:1b-instruct-q5_K_M | 0 | incorrect | Fabricated Mini PC models and links |
| 28 | llama3.2:1b-instruct-q5_K_S | 0 | incorrect | Fabricated Mini PC models and links |
| 29 | qwen2-math:1.5b | 0 | incorrect | Fabricated Ar mini-PC models with no links |
| 30 | qwen2-math:1.5b-instruct | 0 | incorrect | Off-topic nonsense about game devices |
| 31 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Nonsense hypothetical models with no links |
| 32 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Hypothetical fake list with no links |
| 33 | qwen2-math:1.5b-instruct-q4_K_M | 0 | incorrect | Vague refusal with no actual list |
| 34 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricated generic components with no links |
| 35 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Example.com placeholder links |
| 36 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Laptops mislabeled as Mini PCs with fabricated links |
| 37 | qwen2.5-coder:1.5b-base-q4_K_M | 0 | incorrect | Fragment sentence with no list or links |
| 38 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Incoherent fragment with no list |
| 39 | qwen2.5-coder:1.5b-instruct-q4_K_S | 0 | incorrect | CPUs and components not Mini PCs |
| 40 | qwen2.5:1.5b-instruct-q3_K_L | 0 | incorrect | Fabricated list with no links |
| 41 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Refusal with no list |
| 42 | qwen2.5:1.5b-instruct-q4_K_S | 0 | incorrect | Laptops mislabeled as Mini PCs with fake links |
| 43 | qwen2:1.5b | 0 | incorrect | Fabricated duplicate Amazon listings for motherboard products |
| 44 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Fabricated brands and models with generic unverifiable links |
| 45 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricated repeated model with fake links |
| 46 | qwen:1.8b-chat-q3_K_S | 0 | incorrect | CPUs and laptops with no links |
| 47 | qwen:1.8b-chat-v1.5-q3_K_S | 0 | incorrect | Laptops with malformed links |
| 48 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Gibberish timestamps with no answer |
| 49 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Nonsensical claim with no list |
| 50 | reader-lm:1.5b | 0 | incorrect | Garbled image spam with no usable list or links |
| 51 | reader-lm:latest | 0 | incorrect | Repetitive gibberish specs and images with no product links |
| 52 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Laptops with placeholder Link text and no actual URLs |
| 53 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Repeated laptops with no actual URLs |
| 54 | stablelm2:1.6b | 0 | incorrect | Laptops called Mini PCs with fabricated specs and links |
| 55 | stablelm2:1.6b-chat | 0 | incorrect | Fabricated models and links |
| 56 | stablelm2:1.6b-chat-q4_0 | 0 | incorrect | Laptops mislabeled as Mini PCs with likely fabricated links |
| 57 | stablelm2:1.6b-zephyr | 0 | incorrect | Fake battery-powered Mini PCs with placeholder links |
| 58 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Fabricated models with no actual links |
| 59 | stablelm2:latest | 0 | incorrect | Fabricated models and links |
| 60 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Repeated ASRock entries with no links |
| 61 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Motherboards not Mini PCs and no links |
| 62 | yi-coder:1.5b | 0 | incorrect | Off-topic Python scraping script instead of a list |
| 63 | yi-coder:1.5b-chat | 0 | incorrect | Refusal with no list |
| 64 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Generic method advice with no list |
| 65 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Python code instead of a list |
| 66 | yi-coder:1.5b-chat-q4_K_M | 0 | incorrect | Laptops mislabeled as Mini PCs with fabricated links |

## Ungradable

- stablelm2:chat - Model error prediction aborted with no response
- reader-lm:1.5b-q4_0 - Timed out with no response section
- tinydolphin:1.1b-v2.8-q6_K - Model error prediction aborted with no response
- reader-lm:1.5b-q3_K_L - Timed out with no response section
