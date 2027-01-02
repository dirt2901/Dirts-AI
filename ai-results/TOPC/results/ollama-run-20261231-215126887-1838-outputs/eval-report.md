# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-215126887-1838-outputs

Generated 2027-01-01T23:32:10 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-215126887-1838-outputs`
- Prompt: make a list of Mini PCs that have soldered on RAM with a link to go with each item
- Template snapshot: `eval-template.md` (canonical key `mini-pcs-soldered-ram-60c8f30f`, version 1)
- Graded: 36, ungradable: 15
- Average score: 5.3
- Verdicts: incorrect 32, partial 4

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | stablelm2:1.6b-zephyr-q3_K_L | 40 | partial | Plausible Mini PCs/SBCs with links but soldered-RAM claim unverified and several links likely invented |
| 2 | granite3.1-moe:1b-instruct-q5_0 | 30 | partial | Raspberry Pi 4 and BRIX are plausible but list is mostly laptops/tablets with generic invented links |
| 3 | deepseek-coder:1.3b-instruct-q5_K_S | 25 | partial | Lists laptops rather than Mini PCs but includes some genuinely soldered-RAM models with links |
| 4 | reader-lm:1.5b | 25 | partial | Some plausible small-PC examples with links but fabricated specs/models and questionable links |
| 5 | deepseek-coder:1.3b-instruct-q4_K_M | 15 | incorrect | Lists laptops rather than Mini PCs with no soldered-RAM detail; some real links |
| 6 | tinyllama:1.1b-chat-v0.6-q6_K | 10 | incorrect | Lists laptops rather than Mini PCs and gives no links; admits RAM may not be soldered |
| 7 | deepseek-coder:1.3b-instruct-q5_0 | 5 | incorrect | Motherboards/laptops mislabeled as Mini PCs with duplicated fabricated Amazon links |
| 8 | granite3.1-moe:1b-instruct-q5_K_S | 5 | incorrect | Fabricated Mini PC models with invented specification links |
| 9 | llama3.2:1b-instruct-q5_0 | 5 | incorrect | Fabricated Mini PC models with invented product links |
| 10 | llama3.2:1b-instruct-q5_1 | 5 | incorrect | Laptop/desktop models with fabricated links and no soldered-RAM evidence |
| 11 | llama3.2:1b-instruct-q5_K_M | 5 | incorrect | Fabricated Mini PC/laptop models with invented vendor links |
| 12 | qwen2.5-coder:1.5b-base-q4_K_S | 5 | incorrect | PC-104 standards with Wikipedia links; not Mini PCs with soldered RAM |
| 13 | qwen2.5:1.5b-instruct-q4_0 | 5 | incorrect | Fabricated Zotac model numbers with invented product links |
| 14 | qwen2:1.5b-instruct | 5 | incorrect | Refuses product list and only names generic brands without links |
| 15 | qwen2:1.5b-instruct-q3_K_L | 5 | incorrect | Fabricated laptop-derived models with fake specs, mixed language, no links |
| 16 | llama-guard3:1b-q4_0 | 0 | incorrect | Single word safe with no list or links |
| 17 | llama-guard3:1b-q4_K_S | 0 | incorrect | Single word safe with no list or links |
| 18 | llama3.2:1b-instruct-q5_K_S | 0 | incorrect | Fabricated Newegg listings for upgradable DIMM systems, not soldered RAM |
| 19 | qwen2-math:1.5b | 0 | incorrect | Off-topic nonsense misreading soldered without any real list or links |
| 20 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Off-topic nonsense about mini-Packs and sold-out RAM |
| 21 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Off-topic nonsense about PC games and soldering; no real Mini PCs or links |
| 22 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Fabricated products with nonsense specs and unrelated eBay links |
| 23 | qwen2.5-coder:1.5b-instruct-q3_K_L | 0 | incorrect | Placeholder Link entries and fabricated product names |
| 24 | qwen2.5-coder:1.5b-instruct-q4_0 | 0 | incorrect | Laptops and motherboards, not Mini PCs, with fabricated links; nonsense soldering claim |
| 25 | qwen2.5-coder:1.5b-instruct-q4_K_S | 0 | incorrect | Refuses to provide any list or links |
| 26 | qwen2.5:1.5b-instruct-q4_K_S | 0 | incorrect | Laptops with expansion slots (not soldered) and no links |
| 27 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Vague sentence with no list or links |
| 28 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Merely restates the prompt with no list or links |
| 29 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Fabricated non-product links presented as an item list |
| 30 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Fabricated products and invented vendor links |
| 31 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Component/laptop part names with no product links or soldered-RAM evidence |
| 32 | yi-coder:1.5b | 0 | incorrect | Off-topic Python class code with placeholder data and no links |
| 33 | yi-coder:1.5b-chat | 0 | incorrect | Python script with fake placeholder links and no real Mini PC list |
| 34 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Off-topic Python placeholder script with no real Mini PCs or links |
| 35 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Off-topic Python code with no Mini PC list or links |
| 36 | yi-coder:1.5b-chat-q4_K_S | 0 | incorrect | Says the information does not exist; no list or links |

## Ungradable

- qwen2:1.5b-instruct-q4_K_S - Guardrail repetition-loop error with no response
- reader-lm:latest - Guardrail repetition-loop error with no response
- reader-lm:1.5b-q4_0 - Guardrail repetition-loop error with no response
- qwen2:1.5b-instruct-q4_0 - Guardrail repetition-loop error with no response
- qwen2:1.5b - Guardrail repetition-loop error with no response
- qwen2-math:1.5b-instruct - Guardrail repetition-loop error with no response
- smollm:1.7b-instruct-v0.2-q3_K_L - Guardrail repetition-loop error with no response
- granite3-moe:1b-instruct-q5_K_S - Guardrail repetition-loop error with no response
- granite3-moe:1b-instruct-q5_0 - Guardrail repetition-loop error with no response
- tinydolphin:1.1b-v2.8-q6_K - Guardrail repetition-loop error with no response
- internlm2:1.8b-chat-v2.5-q3_K_S - Guardrail repetition-loop error with no response
- reader-lm:1.5b-q3_K_L - Guardrail repetition-loop error with no response
- qwen2.5:1.5b-instruct-q3_K_L - Guardrail repetition-loop error with no response
- qwen2.5-coder:1.5b-base-q3_K_L - Guardrail repetition-loop error with no response
- qwen2-math:1.5b-instruct-q3_K_L - Guardrail repetition-loop error with no response
