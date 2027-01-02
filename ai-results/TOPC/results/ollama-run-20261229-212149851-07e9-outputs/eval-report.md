# Evaluation report - ai-results/TOPC/results/ollama-run-20261229-212149851-07e9-outputs

Generated 2027-01-01T22:46:56 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261229-212149851-07e9-outputs`
- Prompt: make a list of Mini PCs that have soldered on RAM with a link to go with each item
- Template snapshot: `eval-template.md` (canonical key `mini-pcs-soldered-ram-60c8f30f`, version 1)
- Graded: 37, ungradable: 3
- Average score: 9.0
- Verdicts: incorrect 33, partial 4

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | stablelm2:1.6b-zephyr-q3_K_L | 30 | partial | Raspberry Pi 400 is a credible soldered-RAM example with official link but other entries fabricated |
| 2 | llama3.2:1b-instruct-q5_K_M | 28 | partial | Tinker Board is a valid soldered-RAM SBC but rest are laptops/desktops or fabricated |
| 3 | qwen2.5-coder:1.5b-base-q4_K_S | 25 | partial | Soldered-RAM devices with real links but all are laptops/tablets not Mini PCs |
| 4 | reader-lm:1.5b | 25 | partial | Real-looking Mini PC links but no model names or soldered-RAM evidence and heavy duplication |
| 5 | llama3.2:1b-instruct-q5_0 | 12 | incorrect | Fabricated mini PC models (plus GPU enclosure) with invented links |
| 6 | qwen2:1.5b-instruct | 12 | incorrect | Generic unlabeled Amazon links with no soldered-RAM evidence |
| 7 | stablelm2:1.6b-chat-q3_K_L | 12 | incorrect | Largely fabricated listings (incl. crypto miner) with bogus Newegg links |
| 8 | deepseek-coder:1.3b-instruct-q5_0 | 10 | incorrect | Laptops with wrong specs and fabricated links |
| 9 | deepseek-coder:1.3b-instruct-q5_K_S | 10 | incorrect | Laptops mislabeled as Mini PCs with dubious soldered claims |
| 10 | granite3.1-moe:1b-instruct-q5_0 | 10 | incorrect | Motherboards mislabeled as Mini PCs with invented links |
| 11 | granite3.1-moe:1b-instruct-q5_K_S | 10 | incorrect | Laptops mostly repeated with fabricated links |
| 12 | qwen2.5-coder:1.5b-instruct-q4_0 | 10 | incorrect | Mostly laptops and fabricated models with invented links |
| 13 | qwen2:1.5b | 10 | incorrect | Refusal plus unlinked speculative list of laptops/mini PCs |
| 14 | qwen2:1.5b-instruct-q4_0 | 10 | incorrect | Laptops/desktops with fabricated or recycled Amazon links |
| 15 | llama3.2:1b-instruct-q5_1 | 8 | incorrect | Desktops/laptops/monitor mislabeled and fabricated links |
| 16 | reader-lm:1.5b-q4_K_S | 8 | incorrect | Vendor list pointing to generic micro-server pages not specific models |
| 17 | smollm2:1.7b-instruct-q3_K_L | 8 | incorrect | Fabricated models and invented brand links |
| 18 | smollm:1.7b-instruct-v0.2-q3_K_L | 8 | incorrect | Huge repeated fabricated list with no URLs at all |
| 19 | tinyllama:1.1b-chat-v1-q6_K | 8 | incorrect | Fabricated product names and invented URLs |
| 20 | granite3-moe:1b-instruct-q5_0 | 5 | incorrect | Fabricated models with no links at all |
| 21 | granite3-moe:1b-instruct-q5_K_S | 5 | incorrect | Fabricated models with no links provided |
| 22 | internlm2:1.8b-chat-v2.5-q3_K_S | 5 | incorrect | Nonsensical 4KX4 procedure with no real list or links |
| 23 | llama3.2:1b-instruct-q5_K_S | 5 | incorrect | Hallucinated models with broken invented URLs |
| 24 | qwen2-math:1.5b | 5 | incorrect | Generic PC-1000 style filler with no real models or links |
| 25 | qwen2-math:1.5b-instruct | 5 | incorrect | Confused procedure mentioning tablets/consoles with no real list or links |
| 26 | qwen2-math:1.5b-instruct-q4_0 | 5 | incorrect | Garbled solderprimitive text with no real list or links |
| 27 | qwen2-math:1.5b-instruct-q4_K_S | 5 | incorrect | Generic PC-1001 ownram filler with no real list or links |
| 28 | qwen2.5-coder:1.5b-instruct-q4_K_S | 5 | incorrect | Fabricated products including headphones and mice |
| 29 | qwen2.5:1.5b-instruct-q4_0 | 5 | incorrect | Motherboards/monitors mislabeled as Mini PCs with bogus links |
| 30 | qwen2.5:1.5b-instruct-q4_K_S | 5 | incorrect | Fabricated mini PC models and no links |
| 31 | qwen2:1.5b-instruct-q4_K_S | 5 | incorrect | Desktop parts mislabeled as Mini PCs with no real links |
| 32 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Garbage/repeated entries with mismatched invented ASUS links |
| 33 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Fabricated MicroATX model list with no links |
| 34 | yi-coder:1.5b-chat-q4_1 | 5 | incorrect | Hypothetical placeholders and no links |
| 35 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | Refuses to make the list and gives generic instructions |
| 36 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only the word safe |
| 37 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only the word safe |

## Ungradable

- reader-lm:latest - Timed out with no response output
- reader-lm:1.5b-q4_0 - Timed out with no response output
- qwen2.5-coder:1.5b-base-q4_0 - Timed out with no response output
