# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-183020343-023e-outputs

Generated 2027-01-01T23:14:40 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-183020343-023e-outputs`
- Prompt: make a list of Mini PCs that have soldered on RAM with a link to go with each item
- Template snapshot: `eval-template.md` (canonical key `mini-pcs-soldered-ram-60c8f30f`, version 1)
- Graded: 36, ungradable: 15
- Average score: 3.2
- Verdicts: incorrect 34, partial 2

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_0 | 30 | partial | Some genuinely soldered-RAM boards like Raspberry Pi 4 and ODROID but includes a Wi-Fi adapter and bogus links. |
| 2 | qwen2.5-coder:1.5b-base-q3_K_L | 25 | partial | Includes some genuinely soldered-RAM single-board computers but not Mini PCs; also pads list with unrelated parts and weak links. |
| 3 | granite3-moe:1b-instruct-q5_K_S | 15 | incorrect | One plausible Tinker Board entry but mostly fabricated laptops/devices all sharing the same bogus Amazon link. |
| 4 | llama3.2:1b-instruct-q5_K_S | 15 | incorrect | Mixed netbooks/tablets/laptops with fabricated Amazon links and little support for soldered RAM. |
| 5 | deepseek-coder:1.3b-instruct-q5_K_S | 10 | incorrect | Lists mostly laptops marked not soldered with only one dubious yes and no usable links. |
| 6 | stablelm2:1.6b-chat-q3_K_L | 10 | incorrect | Mostly fabricated NUC/motherboard model numbers and fake product links with dubious soldered claims. |
| 7 | qwen2.5:1.5b-instruct-q3_K_L | 5 | incorrect | Says no accurate list exists then names questionable models without any links. |
| 8 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | Lists laptops rather than Mini PCs with generic unverified links and no soldered evidence. |
| 9 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Refuses the task and gives no list or links. |
| 10 | deepseek-coder:1.3b-instruct-q5_0 | 0 | incorrect | Lists laptops with duplicate entries and no links at all. |
| 11 | granite3-moe:1b-instruct-q5_0 | 0 | incorrect | Fabricated Mini PC names all pointing to fake IBM product links. |
| 12 | granite3.1-moe:1b-instruct-q5_K_S | 0 | incorrect | Lists ordinary laptops/desktops as Mini PCs with fabricated links and no soldered RAM evidence. |
| 13 | llama3.2:1b-instruct-q5_0 | 0 | incorrect | Fabricated Mini PC models with fake links and laptops mixed in. |
| 14 | llama3.2:1b-instruct-q5_1 | 0 | incorrect | Fabricated Mini PC list with bogus product/motherboard links and no soldered-RAM evidence. |
| 15 | llama3.2:1b-instruct-q5_K_M | 0 | incorrect | Fabricated mixed laptop/server/mini entries with wrong specs and fake links. |
| 16 | qwen2-math:1.5b | 0 | incorrect | Hypothetical PC1-PC4 placeholders with made-up links to items A-D. |
| 17 | qwen2-math:1.5b-instruct | 0 | incorrect | Gibberish procedure about soldering RAM and external connectivity with no usable list or links. |
| 18 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Hypothetical generic MiniPC-A/B/C/D answer with no real models or links. |
| 19 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Nonsensical PC1200/PC1000 series with no links or Mini PC relevance. |
| 20 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Lists game consoles with no links and off-topic reasoning. |
| 21 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Fabricated companies and products with bogus links. |
| 22 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Lists desktop motherboards with fabricated Newegg links as Mini PCs. |
| 23 | qwen2.5-coder:1.5b-instruct-q3_K_L | 0 | incorrect | Claims cannot provide list and gives no models or links. |
| 24 | qwen2.5-coder:1.5b-instruct-q4_0 | 0 | incorrect | Lists laptops with fabricated links and no soldered-RAM verification. |
| 25 | qwen2.5-coder:1.5b-instruct-q4_K_S | 0 | incorrect | Lists laptops as Mini PCs with fabricated links and no soldered-RAM evidence. |
| 26 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Lists laptops as Mini PCs with fabricated links and unsupported soldered claims. |
| 27 | qwen2.5:1.5b-instruct-q4_K_S | 0 | incorrect | Lists laptops and absurdly labels interface types as links; no URLs or soldered evidence. |
| 28 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Lists CPUs/motherboards/random components with irrelevant links and no RAM info. |
| 29 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Refuses/no browsing claim and gives no list. |
| 30 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Fabricated model names with no actual URLs despite claiming links. |
| 31 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Lists laptops/MSI model codes with no links despite claiming them. |
| 32 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Fabricated laptops/motherboards as Mini PCs with no links. |
| 33 | yi-coder:1.5b | 0 | incorrect | Refuses the task and provides no list. |
| 34 | yi-coder:1.5b-chat | 0 | incorrect | Gives generic Python code with placeholder PC names and no links. |
| 35 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Gives Python code instead of a Mini PC list and links. |
| 36 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Gives a Python template with brand names and no real list or links. |

## Ungradable

- reader-lm:1.5b-q4_K_S - Model errored on repetition loop with no response output.
- reader-lm:latest - Model errored on repetition loop with no response output.
- reader-lm:1.5b-q4_0 - Model errored on repetition loop with no response output.
- reader-lm:1.5b - Model errored on repetition loop with no response output.
- qwen2:1.5b-instruct-q4_0 - Model errored on repetition loop with no response output.
- qwen2:1.5b-instruct - Model errored on repetition loop with no response output.
- qwen2:1.5b - Model errored on repetition loop with no response output.
- smollm:1.7b-instruct-v0.2-q3_K_L - Model errored on repetition loop with no response output.
- llama-guard3:1b-q4_K_S - Output is only the word safe with no usable answer.
- llama-guard3:1b-q4_0 - Output is only the word safe with no usable answer.
- tinydolphin:1.1b-v2.8-q6_K - Model errored on repetition loop with no response output.
- internlm2:1.8b-chat-v2.5-q3_K_S - Model errored on repetition loop with no response output.
- reader-lm:1.5b-q3_K_L - Model errored on repetition loop with no response output.
- qwen2:1.5b-instruct-q3_K_L - Model errored on repetition loop with no response output.
- qwen:1.8b-text-v1.5-q2_K - Model errored on repetition loop with no response output.
