# Evaluation report - ai-results/365/results/ollama-run-20261230-115445042-a4a2-outputs

Generated 2027-01-01T10:16:41 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261230-115445042-a4a2-outputs`
- Prompt: make a list of Mini PCs that have soldered on RAM with a link to go with each item
- Graded: 39, ungradable: 12
- Average score: 8.6
- Verdicts: incorrect 31, partial 8

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-base-q4_0 | 45 | partial | Lists mostly single-board computers rather than mini PCs and gets several RAM capacities wrong but includes real devices and relevant links. |
| 2 | granite3-moe:1b-instruct-q5_K_S | 35 | partial | Mix of real SBCs and fabricated items with weak links and some wrong product details. |
| 3 | llama3.2:1b-instruct-q5_K_M | 30 | partial | Includes real SBCs such as Tinker Board and Raspberry Pi but most items and links are fabricated. |
| 4 | qwen2.5:1.5b-instruct-q4_K_S | 25 | partial | Includes real ASUS TinkerBoard but most other items are fabricated brand knockoffs with unreliable links. |
| 5 | granite3-moe:1b-instruct-q5_0 | 20 | partial | Includes real ASUS Tinker Board but mixes in laptops and hallucinated products and links. |
| 6 | qwen2.5-coder:1.5b-base-q4_K_S | 20 | partial | Off-topic forum fragment naming a few old mini PCs with links but not a proper sourced soldered-RAM list. |
| 7 | qwen2.5:1.5b-instruct-q4_0 | 20 | partial | Vague brand-level list with no specific models; generic or wrong links and unsupported soldered-RAM claims. |
| 8 | reader-lm:1.5b-q3_K_L | 20 | partial | Only one relevant article link duplicated; provides no list of individual models. |
| 9 | deepseek-coder:1.3b-instruct-q4_K_M | 5 | incorrect | Lists laptops rather than mini PCs and admits no product links are provided. |
| 10 | deepseek-coder:1.3b-instruct-q5_0 | 5 | incorrect | Explicit mockup of laptops all sharing one Amazon link; not a real answer. |
| 11 | deepseek-coder:1.3b-instruct-q5_K_S | 5 | incorrect | Lists laptops and desktops with nonsensical soldered-RAM claims. |
| 12 | granite3.1-moe:1b-instruct-q5_0 | 5 | incorrect | Lists laptops and motherboards plus a nonexistent Microsoft product with fabricated links. |
| 13 | granite3.1-moe:1b-instruct-q5_K_S | 5 | incorrect | Lists laptops and desktops plus a motherboard rather than mini PCs; links are fabricated. |
| 14 | llama3.2:1b-instruct-q5_0 | 5 | incorrect | Lists desktops and an eGPU rather than mini PCs with soldered RAM; links are generic or fabricated. |
| 15 | llama3.2:1b-instruct-q5_1 | 5 | incorrect | Lists laptops and desktops with fake specs and links rather than soldered-RAM mini PCs. |
| 16 | llama3.2:1b-instruct-q5_K_S | 5 | incorrect | Fabricated mini PCs with fake retail links and no solid evidence of soldered RAM. |
| 17 | qwen2.5-coder:1.5b-instruct-q3_K_L | 5 | incorrect | Lists laptops rather than mini PCs and uses fabricated product links. |
| 18 | qwen2.5-coder:1.5b-instruct-q4_0 | 5 | incorrect | Lists laptops tablets and phones with generic vendor homepages rather than product links. |
| 19 | qwen2.5-coder:1.5b-instruct-q4_K_S | 5 | incorrect | Lists laptops and desktops not mini PCs and provides no links. |
| 20 | qwen2.5:1.5b-instruct-q3_K_L | 5 | incorrect | Mostly invented products and suspicious links. |
| 21 | qwen2:1.5b | 5 | incorrect | Fabricated mini PCs mixing RAM kits motherboards and SSDs with bogus links. |
| 22 | qwen2:1.5b-instruct-q3_K_L | 5 | incorrect | Invented mini PCs and laptops with fabricated links. |
| 23 | qwen2:1.5b-instruct-q4_0 | 5 | incorrect | Fabricated M3 mini-PC model series for many brands; no evidence of soldered RAM. |
| 24 | qwen2:1.5b-instruct-q4_K_S | 5 | incorrect | Bare list of mostly nonexistent models with no links. |
| 25 | qwen:1.8b-text-v1.5-q2_K | 5 | incorrect | Only an introductory sentence; no list or links. |
| 26 | stablelm2:1.6b-chat-q3_K_L | 5 | incorrect | Mostly nonexistent or non-mini-PC products with fabricated links and contradictory RAM claims. |
| 27 | stablelm2:1.6b-zephyr-q3_K_L | 5 | incorrect | Fabricated brands and products with questionable links. |
| 28 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Mostly fabricated mini PC names and links; only Raspberry Pi is real. |
| 29 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Lists servers and laptops with no product links. |
| 30 | yi-coder:1.5b-chat | 5 | incorrect | Says the task is impossible and provides SQLite code instead of a list. |
| 31 | yi-coder:1.5b-chat-q4_1 | 5 | incorrect | Returns a fake Python data table with no real mini PCs or product links. |
| 32 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | Lists laptops and explicitly illustrative fake links. |
| 33 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only the word safe and does not answer the prompt. |
| 34 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only the word safe and does not answer the prompt. |
| 35 | qwen2-math:1.5b | 0 | incorrect | Hypothetical PC1-PC5 placeholders with no real models or links. |
| 36 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Hypothetical PC1-PC5 steps with no real products or links. |
| 37 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Gibberish list of phones and regional devices with fake products and links. |
| 38 | yi-coder:1.5b | 0 | incorrect | Placeholder L1/L2/L3 manufacturers with no real products or links. |
| 39 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Refuses to make the list and gives only a generic JSON template. |

## Ungradable

- reader-lm:1.5b-q4_K_S - Model errored with a repetition guardrail and produced no response.
- qwen2-math:1.5b-instruct-q4_K_S - Model errored with a repetition guardrail and produced no response.
- reader-lm:latest - Model errored with a repetition guardrail and produced no response.
- reader-lm:1.5b-q4_0 - Model errored with a repetition guardrail and produced no response.
- reader-lm:1.5b - Model timed out without producing a usable response.
- qwen2:1.5b-instruct - Model errored with a repetition guardrail and produced no response.
- qwen2-math:1.5b-instruct - Model errored with a repetition guardrail and produced no response.
- smollm:1.7b-instruct-v0.2-q3_K_L - Model errored with a repetition guardrail and produced no response.
- tinyllama:1.1b-chat-v1-q6_K - Model errored with a repetition guardrail and produced no response.
- internlm2:1.8b-chat-v2.5-q3_K_S - Model errored with a repetition guardrail and produced no response.
- qwen2.5-coder:1.5b-base-q3_K_L - Model errored with a repetition guardrail and produced no response.
- qwen2-math:1.5b-instruct-q3_K_L - Model errored with a repetition guardrail and produced no response.
