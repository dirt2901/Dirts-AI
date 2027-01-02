# Evaluation report - ai-results/365/results/ollama-run-20261227-174443089-8c2f-outputs

Generated 2027-01-01T09:54:30 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261227-174443089-8c2f-outputs`
- Prompt: make a list of Mini PCs that have soldered on RAM with a link to go with each item
- Graded: 85, ungradable: 5
- Average score: 5.7
- Verdicts: incorrect 76, partial 9

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5:1.5b-instruct-q3_K_L | 40 | partial | Real soldered-RAM devices (Raspberry Pi 3/4/400, ODROID-C2) with vendor links, but many fabricated 'AMD Ryzen/Intel i3 Mini PC' entries. |
| 2 | granite3-moe:1b-instruct-q4_1 | 35 | partial | Raspberry Pi 5 and Tinker Board are real with links, but RAM specs are wrong and several items are fabricated. |
| 3 | granite3.1-moe:1b-instruct-q4_K_S | 30 | partial | Names some real soldered-RAM SBCs (Raspberry Pi 4, Rock Pi 4) but provides no links and includes fabricated models/specs. |
| 4 | gemma3:1b | 20 | partial | Series-level mini PC list with links, but model names are fabricated and the soldered-RAM claim for IdeaCentre SFF is wrong. |
| 5 | qwen2:1.5b-instruct-q3_K_M | 20 | partial | Mac Mini with a real Apple link is correct, but most items (OptiPlex, ThinkCentre, laptops) are not soldered and links are fabricated. |
| 6 | qwen2:1.5b-instruct-q4_K_S | 20 | partial | Only the Mac Mini is a plausible item; the rest are laptops and every link is a Google search, not a product link. |
| 7 | deepseek-coder:1.3b-instruct-q4_1 | 15 | partial | Gives unnamed Amazon mini PC links, but the products are unidentifiable and specs look implausible/unverified. |
| 8 | qwen2.5-coder:1.5b-base-q4_0 | 15 | partial | Rambling/duplicated links; a few SBC names (Raspberry Pi Zero, ODROID XU4) but entries are generic and unverified. |
| 9 | deepseek-coder:latest | 10 | partial | Generic 'Mini PC with RAM Soldered on' entries with fabricated-looking Amazon ASIN links and no real model names. |
| 10 | gemma3:1b-it-q4_K_M | 10 | incorrect | Lists laptop and Chromebook lines as mini PCs with generic links. |
| 11 | granite3.1-moe:1b-instruct-q5_0 | 8 | incorrect | Lists ultrabooks/laptops (ZenBook Duo, Yoga C930) as mini PCs with dubious links. |
| 12 | llama3.2:1b-instruct-q4_1 | 8 | incorrect | Starts with a refusal, then lists a Raspberry Pi with wrong 64MB spec and microcontrollers; no links. |
| 13 | qwen2.5-coder:1.5b-instruct-q3_K_L | 8 | incorrect | Lists laptops and desktops as mini PCs with malformed/fake links. |
| 14 | qwen2.5-coder:1.5b-instruct-q3_K_S | 8 | incorrect | Lists laptops (Legion, Surface Laptop 3, MacBook Air) as mini PCs. |
| 15 | qwen2.5-coder:1.5b-instruct-q4_0 | 8 | incorrect | Lists gaming laptops (Razer, Acer Nitro, MSI) as mini PCs, not soldered-RAM mini PCs. |
| 16 | qwen2.5-coder:1.5b-instruct-q4_K_S | 8 | incorrect | Lists laptops as mini PCs and loops/repeats entries. |
| 17 | qwen2.5:1.5b-instruct-q4_K_S | 8 | incorrect | Lists laptops and Chromebooks (MacBook Air, XPS 13, Spectre) as mini PCs. |
| 18 | tinyllama:1.1b-chat-v1-q6_K | 8 | incorrect | Lists laptops (Asus ZenBook, Dell Inspiron, Lenovo Yoga) as mini PCs. |
| 19 | deepseek-coder:1.3b-instruct-q4_0 | 5 | incorrect | Duplicated fabricated eBay/Amazon listings with contradictory nonsense specs. |
| 20 | deepseek-coder:1.3b-instruct-q5_K_S | 5 | incorrect | Lists laptops with garbled specs and dubious links. |
| 21 | granite3-moe:1b-instruct-q3_K_M | 5 | incorrect | Lists SFF/mid-tower desktops that use DIMMs with incomplete/malformed links. |
| 22 | granite3-moe:1b-instruct-q5_0 | 5 | incorrect | Lists laptops/tablets/motherboards as mini PCs with no links and unsupported soldered claims. |
| 23 | granite3-moe:1b-instruct-q5_K_S | 5 | incorrect | Lists 2-in-1 laptops as mini PCs with dubious links. |
| 24 | llama3.2:1b-instruct-q4_K_M | 5 | incorrect | Lists laptops/Chromebooks with wrong specs and fake links including lego.com. |
| 25 | llama3.2:1b-instruct-q5_1 | 5 | incorrect | Lists full-size desktops/towers (Alienware Aurora R10, Predator Orion) as mini PCs with fabricated links. |
| 26 | qwen2.5-coder:1.5b-base-q4_K_S | 5 | incorrect | Lists old netbooks/tablets as mini PCs with no soldered-RAM evidence. |
| 27 | qwen2.5-coder:1.5b-instruct-q3_K_M | 5 | incorrect | Lists laptops (IdeaPad, Inspiron, Pavilion) as mini PCs with fabricated links. |
| 28 | qwen2.5:1.5b-instruct-q3_K_S | 5 | incorrect | Lists RAM/chip brands (Dianping, Samsung, Hynix, ASRock) as mini PCs with no product models or links. |
| 29 | qwen2:1.5b-instruct-q4_0 | 5 | incorrect | Repeats generic 'Mini PC with Soldered RAM - [Link]' placeholders with no real products or URLs. |
| 30 | qwen3:0.6b-q8_0 | 5 | incorrect | Lists laptops (Inspiron 15, ThinkPad 15, Pavilion 15) with generic links and unsupported claims. |
| 31 | stablelm2:1.6b-chat-q3_K_L | 5 | incorrect | Fabricated ASUS/GIGABYTE mini PC models with invented specs and fake links. |
| 32 | stablelm2:1.6b-zephyr-q3_K_L | 5 | incorrect | Mostly fabricated products (NodeJS Mini PC, PINE64 River 6B) with fake or placeholder links. |
| 33 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Nonsense RAM capacities (Raspberry Pi 4 128GB, Arduino 40GB) and no links. |
| 34 | tinyllama:1.1b-chat-v1-q4_K_S | 5 | incorrect | Lists laptops and peripherals such as a Corsair keyboard as mini PCs and gives no links. |
| 35 | tinyllama:1.1b-chat-v1-q5_K_S | 5 | incorrect | Laptops plus a fabricated ASUS Mini PC ST501 with absurd product-search URLs. |
| 36 | yi-coder:1.5b-chat | 5 | incorrect | Refuses to list and instead gives generic search instructions; no products or links. |
| 37 | deepseek-coder:1.3b | 4 | incorrect | Refuses and asks for clarification; no list. |
| 38 | deepseek-coder:1.3b-instruct-q5_0 | 4 | incorrect | Refuses, citing no real-time hardware information. |
| 39 | deepseek-coder:1.3b-instruct-q4_K_M | 3 | incorrect | Refuses, claiming it cannot browse or retrieve product info; no list. |
| 40 | deepseek-coder:1.3b-instruct-q4_K_S | 3 | incorrect | Refuses as a computer-science AI; no list. |
| 41 | deepseek-coder:instruct | 3 | incorrect | Lists laptops with generated pcstore.com URLs. |
| 42 | granite3-moe:1b-instruct-q3_K_L | 3 | incorrect | Lists routers (ASUS RT-AC88U, TP-Link AC3200) as mini PCs, with no links. |
| 43 | granite3.1-moe:1b-instruct-q3_K_L | 3 | incorrect | Fabricated products (System76 Minix One II, Geekboxes) with repeated fake links. |
| 44 | granite3.1-moe:1b-instruct-q3_K_M | 3 | incorrect | Lists desktop motherboards as mini PCs with fabricated models and links. |
| 45 | granite3.1-moe:1b-instruct-q4_K_M | 3 | incorrect | Fabricated models (ASUS CEDAR Point, GIGABYTE AORUS X570 as a mini PC) with fake links. |
| 46 | granite3.1-moe:1b-instruct-q5_K_S | 3 | incorrect | Fabricated products (Zotac NitroGX345, Samsung Q90R TV as a mini PC) with fake links. |
| 47 | llama3.2:1b-instruct-q3_K_L | 3 | incorrect | Fabricated mini PCs (Lenovo ThinkPole X5, Razer Core X) with fake links. |
| 48 | llama3.2:1b-instruct-q3_K_M | 3 | incorrect | Fabricated products and links (Adafruit Mini PC, Asus TinkerBoard T5). |
| 49 | llama3.2:1b-instruct-q4_0 | 3 | incorrect | Fabricated brands/models (Anker EVA Mini, Ugga Mini PC) and no actual links. |
| 50 | llama3.2:1b-instruct-q4_K_S | 3 | incorrect | Fabricated products (Anker Mini PC 10A, TinkerPC P2) with fake links. |
| 51 | llama3.2:1b-instruct-q5_0 | 3 | incorrect | Fabricated mini PCs and links (Dell Mini PC 7100, Razer Core X Mini). |
| 52 | llama3.2:1b-instruct-q5_K_M | 3 | incorrect | Fabricated models and claims (motherboards as mini PCs with soldered DDR3) plus malformed links. |
| 53 | qwen2.5-coder:1.5b-base-q3_K_M | 3 | incorrect | Lists a tablet and a laptop with absurd generated URLs; not mini PCs. |
| 54 | qwen2.5:1.5b-instruct-q4_0 | 3 | incorrect | Lists desktop motherboards (B550M/AORUS) as mini PCs with fake links. |
| 55 | qwen2:1.5b | 3 | incorrect | Generic 'Mini PC with XGB RAM' entries with fabricated Gigabyte URLs. |
| 56 | reader-lm:1.5b-q4_0 | 3 | incorrect | Fabricated 'Micro4' products with repeated fake 123pc.com links. |
| 57 | tinydolphin:1.1b-v2.8-q5_K_S | 3 | incorrect | Fabricated models (Aspire V27, Aurora E15, Alienware AR15) with mismatched fake links. |
| 58 | tinyllama:1.1b-chat-v0.6-q4_K_M | 3 | incorrect | Refusal-style preamble plus a single unrelated Amazon affiliate link; no list. |
| 59 | tinyllama:1.1b-chat-v0.6-q6_K | 3 | incorrect | Fabricated laptop listings with nonsensical specs and no links. |
| 60 | yi-coder:1.5b-chat-q3_K_L | 3 | incorrect | Placeholder-style answer listing laptops with no links or real soldered-RAM mini PCs. |
| 61 | yi-coder:1.5b-chat-q4_1 | 3 | incorrect | Says it cannot give a concrete answer and offers generic steps; no list. |
| 62 | yi-coder:1.5b-chat-q4_K_S | 3 | incorrect | Refuses and gives generic how-to steps instead of a list. |
| 63 | deepseek-coder:1.3b-instruct | 2 | incorrect | Lists microprocessors and explicitly says RAM is not soldered; off-topic. |
| 64 | granite4:350m | 2 | incorrect | Announces it can provide a list but never actually does. |
| 65 | llama3.2:1b-instruct-q5_K_S | 2 | incorrect | Fabricated products with fake Wikipedia links. |
| 66 | qwen2-math:1.5b | 2 | incorrect | Fabricated laptop-like products (AMD/ATI/Atmel) unrelated to soldered-RAM mini PCs, with no links. |
| 67 | qwen2.5-coder:1.5b-base-q3_K_L | 2 | incorrect | Thousands of example.com placeholder entries; no real products or links. |
| 68 | qwen2:1.5b-instruct | 2 | incorrect | Lists PC components (Cooler Master cooler, Logitech K710, Corsair RAM) as mini PCs, no links. |
| 69 | qwen2:1.5b-instruct-q3_K_L | 2 | incorrect | Refuses: 'Sorry, but I can't assist with that.' |
| 70 | qwen:1.8b-text-v1.5-q2_K | 2 | incorrect | Degenerate repeated gibberish; no list or links. |
| 71 | sailor2:1b-chat-q4_K_M | 2 | incorrect | Lists gaming laptops with SO-DIMM (not soldered) RAM and fake links. |
| 72 | smollm2:1.7b-instruct-q3_K_L | 2 | incorrect | Fabricated products, a Dell Inspiron 1000 repeated many times, and fake links. |
| 73 | smollm2:360m | 2 | incorrect | Invented products (Nexa 6000, Pixel 2 XL as a mini PC) with nonsensical specs. |
| 74 | smollm:1.7b-instruct-v0.2-q3_K_L | 2 | incorrect | Fabricated Intel NUC/ASUS VivoMini models with placeholder 'link to...' text instead of URLs. |
| 75 | yi-coder:1.5b | 2 | incorrect | Provides an unrelated Python script instead of a list or links. |
| 76 | yi-coder:1.5b-chat-q4_0 | 2 | incorrect | Generic Python scraping script; no list or links. |
| 77 | qwen2-math:1.5b-instruct | 1 | incorrect | Word-problem reasoning with invented PC1-PC6; no real products or links. |
| 78 | qwen2-math:1.5b-instruct-q3_K_L | 1 | incorrect | Hallucinated Game Boy answer; no mini PCs or links. |
| 79 | qwen2-math:1.5b-instruct-q4_0 | 1 | incorrect | Treats the prompt as a math word problem and invents PC1-PC5; no real products or links. |
| 80 | qwen2-math:1.5b-instruct-q4_K_S | 1 | incorrect | Invents 'Miniteci' products with no links. |
| 81 | qwen2.5:1.5b-instruct-q3_K_M | 1 | incorrect | Huge output of fabricated 'Rapsoda' models and link spam. |
| 82 | reader-lm:1.5b-q3_K_L | 1 | incorrect | Image markdown spam; no list or links. |
| 83 | smollm:1.7b-instruct-v0.2-q3_K_S | 1 | incorrect | Degenerate repetition of a bogus 'Anker 2-in-1 Power Station' spec list. |
| 84 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only the word 'safe'; no answer. |
| 85 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only the word 'safe'; no answer. |

## Ungradable

- reader-lm:1.5b-q4_K_S - Timed out with no response section.
- reader-lm:latest - Timed out with no response section.
- reader-lm:1.5b - Timed out with no response section.
- internlm2:1.8b-chat-v2.5-q3_K_S - Errored/timed out with no response section.
- tinydolphin:1.1b-v2.8-q4_1 - Prediction aborted (token repeat limit); no response section.
