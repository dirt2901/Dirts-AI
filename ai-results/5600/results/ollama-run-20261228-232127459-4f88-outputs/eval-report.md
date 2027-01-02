# Evaluation report - ai-results/5600/results/ollama-run-20261228-232127459-4f88-outputs

Generated 2027-01-01T10:42:10 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261228-232127459-4f88-outputs`
- Prompt: make a list of Mini PCs that have soldered on RAM with a link to go with each item
- Graded: 120, ungradable: 2
- Average score: 4.7
- Verdicts: incorrect 113, partial 7

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3.1-moe:1b-instruct-q5_K_S | 65 | partial | Has real Raspberry Pi boards with links but a wrong Intel NUC 8 claim and dubious entries |
| 2 | qwen2.5:1.5b | 35 | partial | Some real small boards and Apple silicon mini but mixed with wrong laptops and dubious links |
| 3 | gemma3:1b-it-q8_0 | 30 | partial | Mixed small PCs and laptops with fabricated links and wrong soldered-RAM claims |
| 4 | reader-lm:1.5b-q4_1 | 30 | partial | Mentions real Apple Mac mini but with wrong description plus fake Pinebook entries |
| 5 | llama3.2:1b-instruct-q5_K_M | 25 | partial | Mentions Raspberry Pi 4 but wrong link and mixed fake/laptop entries |
| 6 | gemma3:1b-it-qat | 20 | partial | Vague brand-level list with fabricated brands and inaccurate Intel NUC claim |
| 7 | qwen2:1.5b-instruct | 20 | partial | Brand names only with no specific models or links and vague RAM claims |
| 8 | qwen2.5-coder:1.5b-instruct-q3_K_L | 8 | incorrect | Repeated fake MSI Gaming Mini PC entries with invented URLs |
| 9 | qwen2.5:1.5b-instruct-q4_K_M | 8 | incorrect | Laptops mislabeled as mini PCs |
| 10 | sailor2:1b-chat-q8_0 | 8 | incorrect | Fabricated mini-PC models and links |
| 11 | stablelm2:1.6b-chat | 8 | incorrect | Laptops mislabeled as mini PCs |
| 12 | stablelm2:1.6b-chat-q3_K_L | 8 | incorrect | Fabricated PINE64 and ASUS models with fake specs and links |
| 13 | stablelm2:1.6b-zephyr-q4_K_S | 8 | incorrect | Mixed components and mini PCs with dubious links and wrong soldered claims |
| 14 | deepseek-coder:1.3b-instruct-q5_K_M | 5 | incorrect | Laptops and a motherboard |
| 15 | granite3-moe:1b-instruct-q5_1 | 5 | incorrect | Mixed laptops phone and board with no links |
| 16 | granite3.1-moe:1b-instruct-q5_1 | 5 | incorrect | Laptop models only |
| 17 | granite3.1-moe:1b-instruct-q5_K_M | 5 | incorrect | Mixed fabricated and laptop models with fake links |
| 18 | llama3.2:1b-instruct-q5_1 | 5 | incorrect | Mostly wrong and fabricated devices with bad links |
| 19 | qwen2.5-coder:1.5b-base | 5 | incorrect | Laptops and tablets with mostly invalid links |
| 20 | qwen2.5-coder:1.5b-base-q4_1 | 5 | incorrect | Laptops only |
| 21 | qwen2.5-coder:1.5b-instruct | 5 | incorrect | Laptops only with fabricated links |
| 22 | qwen2.5-coder:1.5b-instruct-q4_1 | 5 | incorrect | Laptops and tablets with generic or fake links |
| 23 | qwen2.5-coder:1.5b-instruct-q4_K_M | 5 | incorrect | Laptops only |
| 24 | qwen2.5-coder:1.5b-instruct-q4_K_S | 5 | incorrect | Lists phones tablets and laptops with fabricated links |
| 25 | qwen2.5:1.5b-instruct-q3_K_L | 5 | incorrect | Fabricated mini-PC models without usable links |
| 26 | qwen2.5:1.5b-instruct-q4_0 | 5 | incorrect | Laptops with fake or cart links |
| 27 | stablelm2:1.6b | 5 | incorrect | Laptops with fake prices and malformed links |
| 28 | stablelm2:1.6b-chat-q4_0 | 5 | incorrect | Laptops and a miner with malformed links |
| 29 | stablelm2:1.6b-zephyr | 5 | incorrect | Mixed monitors/laptops with placeholder [Link] and wrong claims |
| 30 | stablelm2:chat | 5 | incorrect | Motherboard and fabricated models with broken links |
| 31 | stablelm2:latest | 5 | incorrect | Laptops with contradictory specs and fake links |
| 32 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Laptop models only and no links |
| 33 | yi-coder:1.5b | 5 | incorrect | Laptops with Amazon links mislabeled as mini PCs |
| 34 | yi-coder:1.5b-chat-q4_1 | 5 | incorrect | Python snippet with laptop names and no links |
| 35 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | Laptops and tablets with no links and admits list is hypothetical |
| 36 | deepseek-coder:1.3b-instruct-q5_K_S | 4 | incorrect | Laptops with fabricated specs and wrong links |
| 37 | granite3-moe:1b-instruct-q5_K_S | 4 | incorrect | Fabricated models and links |
| 38 | llama3.2:1b-instruct-q5_0 | 4 | incorrect | Fake mini PCs and components with invented links |
| 39 | llama3.2:1b-instruct-q5_K_S | 4 | incorrect | Fabricated products and retailer links |
| 40 | llama3.2:1b-instruct-q6_K | 4 | incorrect | Generic invented mini PCs and placeholder links |
| 41 | qwen2.5-coder:1.5b-instruct-q4_0 | 4 | incorrect | Laptops tablets and phones not mini PCs |
| 42 | qwen2.5:1.5b-instruct | 4 | incorrect | Fabricated Qora models and no links |
| 43 | qwen2.5:1.5b-instruct-q4_1 | 4 | incorrect | Gaming laptops with fabricated models and links |
| 44 | qwen2.5:1.5b-instruct-q4_K_S | 4 | incorrect | Invented Micro-ATX mini PCs with no links |
| 45 | qwen2:1.5b-instruct-q4_K_S | 4 | incorrect | Random devices tablets and laptops with generic links |
| 46 | qwen:1.8b-chat-v1.5-q3_K_M | 4 | incorrect | Laptops and tablet with fake links and contradictory RAM statements |
| 47 | reader-lm:1.5b-q4_K_M | 4 | incorrect | Dell Inspiron laptop links with suspect ASINs |
| 48 | smollm2:1.7b-instruct-q4_0 | 4 | incorrect | Laptop names only with no actual links |
| 49 | stablelm2:1.6b-zephyr-q4_K_M | 4 | incorrect | Mix of motherboards and fake mini PCs with dubious links |
| 50 | stablelm2:zephyr | 4 | incorrect | Motherboards and CPUs with duplicate fake Amazon links |
| 51 | tinydolphin:1.1b-v2.8-q6_K | 4 | incorrect | Mostly gaming GPUs/PCs and one wrong Raspberry Pi entry with no links |
| 52 | deepseek-coder:1.3b-instruct-q5_0 | 3 | incorrect | Laptops and desktops all using the same unrelated PCB link |
| 53 | deepseek-coder:1.3b-instruct-q5_1 | 3 | incorrect | Laptops and a server with nonsensical specs and no links |
| 54 | falcon3:1b-instruct-q4_K_M | 3 | incorrect | Fabricated C6040-A product line and links |
| 55 | granite3-moe:1b-instruct-q5_0 | 3 | incorrect | Motherboards mislabeled as mini PCs with fake links |
| 56 | internlm2:1.8b-chat-v2.5-q3_K_L | 3 | incorrect | Fabricated mini PCs with fake links and impossible RAM sizes |
| 57 | qwen2.5-coder:1.5b-base-q4_K_M | 3 | incorrect | Fabricated brand and mixed laptops |
| 58 | qwen2.5-coder:1.5b-base-q4_K_S | 3 | incorrect | Motherboards with fake specs mislabeled as PCs |
| 59 | qwen2:1.5b | 3 | incorrect | Fabricated SBC models on an invented site |
| 60 | qwen2:1.5b-instruct-q4_0 | 3 | incorrect | Fabricated mini PCs and broken URLs |
| 61 | qwen2:1.5b-instruct-q4_1 | 3 | incorrect | Motherboards and retailer links not mini PCs |
| 62 | qwen2:1.5b-instruct-q4_K_M | 3 | incorrect | Mixed laptops with generic homepage links |
| 63 | qwen:1.8b-chat-q3_K_M | 3 | incorrect | Laptops only with no links |
| 64 | qwen:1.8b-chat-q3_K_S | 3 | incorrect | One laptop with no link |
| 65 | qwen:1.8b-chat-v1.5-q3_K_S | 3 | incorrect | Laptops only with no links |
| 66 | sailor2:1b | 3 | incorrect | Motherboards and gaming laptops with nonsensical soldered RAM claims |
| 67 | smollm2:1.7b-instruct-q3_K_L | 3 | incorrect | Fabricated products with fake Amazon links and confused descriptions |
| 68 | smollm:1.7b-instruct-v0.2-q4_K_M | 3 | incorrect | Laptops and motherboards with no actual URLs |
| 69 | smollm:latest | 3 | incorrect | Laptops only with invented variants and no links |
| 70 | stablelm2:1.6b-chat-q4_K_M | 3 | incorrect | Fabricated products and Newegg links |
| 71 | stablelm2:1.6b-chat-q4_K_S | 3 | incorrect | Fabricated products and links and includes laptops |
| 72 | stablelm2:1.6b-zephyr-q3_K_L | 3 | incorrect | Fabricated products and motherboard |
| 73 | granite3-dense:2b-instruct-q2_K | 2 | incorrect | Fabricated products and links |
| 74 | granite3-moe:1b-instruct-q5_K_M | 2 | incorrect | Monitors and laptops with fake product links |
| 75 | granite3.1-dense:2b-instruct-q2_K | 2 | incorrect | Invented chipsets and mini PCs with no links |
| 76 | granite3.1-moe:1b-instruct-q5_0 | 2 | incorrect | Motherboards and PC components not mini PCs |
| 77 | internlm2:1.8b-chat-v2.5-q3_K_M | 2 | incorrect | One MacBook Mini with a garbage link |
| 78 | qwen2.5-coder:0.5b-base-fp16 | 2 | incorrect | Lists TVs phones and consoles with fake support links |
| 79 | qwen2.5-coder:1.5b-base-q3_K_L | 2 | incorrect | Desktop motherboards and malformed links |
| 80 | qwen2.5-coder:1.5b-base-q4_0 | 2 | incorrect | One laptop with nonsense soldered RAM claim and malformed link |
| 81 | qwen2:1.5b-instruct-q3_K_L | 2 | incorrect | Repeated generic text with fabricated brand links |
| 82 | qwen:1.8b-chat-q3_K_L | 2 | incorrect | Single laptop with absurd fabricated link |
| 83 | qwen:1.8b-chat-v1.5-q3_K_L | 2 | incorrect | Motherboards with repeated broken appendix links |
| 84 | reader-lm:1.5b-q3_K_L | 2 | incorrect | Repeated links to one forum thread with no real mini-PC list |
| 85 | reader-lm:1.5b-q4_K_S | 2 | incorrect | Long list of fabricated Micro PC anchor links |
| 86 | reader-lm:latest | 2 | incorrect | Nonsense devices including consoles and fake product links |
| 87 | smollm:1.7b | 2 | incorrect | Repeated ASUS motherboard entry with no actual links |
| 88 | smollm:1.7b-instruct-v0.2-q4_0 | 2 | incorrect | Repeated fabricated ASUS PRIME variants with no links |
| 89 | smollm:1.7b-instruct-v0.2-q4_K_S | 2 | incorrect | Repeated ASUS PRIME 345 entry with no links |
| 90 | stablelm2:1.6b-zephyr-q4_0 | 2 | incorrect | Includes a power bank and fabricated mini PCs |
| 91 | tinyllama:1.1b-chat-v1-q6_K | 2 | incorrect | Motherboards and RAM kits not mini PCs |
| 92 | yi-coder:1.5b-chat | 2 | incorrect | Placeholder Python list with example.com links |
| 93 | yi-coder:1.5b-chat-q4_0 | 2 | incorrect | Refuses to list and gives generic database script |
| 94 | yi-coder:1.5b-chat-q5_0 | 2 | incorrect | Refuses and gives a web-scraping script instead |
| 95 | yi-coder:1.5b-chat-q5_K_S | 2 | incorrect | Database schema and script instead of a list |
| 96 | internlm2:1.8b-chat-v2.5-q3_K_S | 1 | incorrect | Endless repeated invented Mini PC numbers with no links |
| 97 | qwen2.5-coder:0.5b-instruct-fp16 | 1 | incorrect | Nonsensical repeated RAM/GPU specs with no products |
| 98 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Refuses hardware recommendations |
| 99 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is just the word safe |
| 100 | llama-guard3:1b-q4_1 | 0 | incorrect | Output is just the word safe |
| 101 | llama-guard3:1b-q4_K_M | 0 | incorrect | Output is just the word safe |
| 102 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is just the word safe |
| 103 | qwen2-math:1.5b | 0 | incorrect | Gibberish PC-1200 entries and nonexistent sellers |
| 104 | qwen2-math:1.5b-instruct | 0 | incorrect | Refuses due to safety concerns |
| 105 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Misinterprets task and lists generic gaming PC/laptop/netbook |
| 106 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Misreads soldered as solders link and invents PC1-PC5 |
| 107 | qwen2-math:1.5b-instruct-q4_1 | 0 | incorrect | Talks about game cards and consoles not mini PCs |
| 108 | qwen2-math:1.5b-instruct-q4_K_M | 0 | incorrect | Refusal with incoherent wording |
| 109 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Misinterprets soldering and lists game consoles |
| 110 | qwen2.5:0.5b-instruct-fp16 | 0 | incorrect | Refuses the request |
| 111 | qwen2:0.5b-instruct-fp16 | 0 | incorrect | Lists CPUs and GPUs not mini PCs |
| 112 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Repetitive Chinese gibberish with no list or links |
| 113 | qwen:1.8b-text-v1.5-q3_K_L | 0 | incorrect | Describes a plan for a table but gives no list |
| 114 | qwen:1.8b-text-v1.5-q3_K_M | 0 | incorrect | Only repeats the prompt with no list |
| 115 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Answer is just a multiple-choice letter |
| 116 | reader-lm:0.5b-fp16 | 0 | incorrect | Unrelated Python and GitHub links |
| 117 | smollm2:1.7b-instruct-q4_K_M | 0 | incorrect | Refuses and asks user to supply the list |
| 118 | smollm2:1.7b-instruct-q4_K_S | 0 | incorrect | Refuses and suggests retailers |
| 119 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Nonsense Intel i3 entry with absurd RAM capacities |
| 120 | yi-coder:1.5b-chat-q4_K_M | 0 | incorrect | Asks user for details instead of answering |

## Ungradable

- reader-lm:1.5b-q4_0 - Errored and timed out with no response
- reader-lm:1.5b - Errored and timed out with no response
