# Evaluation report - ai-results/laptop/results/ollama-run-20261228-190420301-bf89-outputs

Generated 2027-01-01T22:04:01 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261228-190420301-bf89-outputs`
- Prompt: who is Greg Gauthier
- Template snapshot: `eval-template.md` (canonical key `who-is-greg-gauthier-a8939f83`, version 1)
- Graded: 108, ungradable: 1
- Average score: 4.7
- Verdicts: incorrect 91, partial 17

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | llama3.2:1b-instruct-q3_K_M | 40 | partial | Notes ambiguity and offers a Canadian musician candidate; no correct clues. |
| 2 | llama3.2:1b-instruct-q4_1 | 35 | partial | Says no notable person found and mentions a Canadian actor; notes ambiguity but no real clues. |
| 3 | granite3-moe:1b-instruct-q5_K_M | 30 | partial | Says no information available up to 2021; cautious but uninformative. |
| 4 | llama3.2:1b-instruct-q4_0 | 30 | partial | Says it could not find a notable person and asks for context; uninformative. |
| 5 | llama3.2:1b-instruct-q4_K_M | 30 | partial | Says no notable person found and asks for context; uninformative. |
| 6 | llama3.2:1b-instruct-q4_K_S | 30 | partial | Says no known public figure and suggests searching elsewhere; uninformative. |
| 7 | llama3.2:1b-instruct-q5_0 | 30 | partial | Says it could not find a notable figure and asks for context; uninformative. |
| 8 | llama3.2:1b-instruct-q5_1 | 30 | partial | Says no specific information and asks for context; uninformative. |
| 9 | llama3.2:1b-instruct-q5_K_S | 30 | partial | Says it could not find a notable Greg Gauthier and asks for context; no useful clues. |
| 10 | qwen2.5:1.5b-instruct-q3_K_L | 30 | partial | Says it has no information and asks for context; cautious but uninformative. |
| 11 | qwen2.5:1.5b-instruct-q3_K_M | 30 | partial | Says unfamiliar and asks for context; cautious but uninformative. |
| 12 | qwen2.5:1.5b-instruct-q4_0 | 30 | partial | Says it lacks specific information about him; uninformative. |
| 13 | qwen2:1.5b-instruct-q4_K_S | 30 | partial | Says it found no information and suggests spelling/context; cautious but unhelpful. |
| 14 | qwen2-math:1.5b | 25 | partial | Only says it does not know; no useful information or disambiguation. |
| 15 | qwen2-math:1.5b-instruct-q3_K_L | 25 | partial | Only says it does not know; no useful information or disambiguation. |
| 16 | qwen2-math:1.5b-instruct-q4_K_M | 25 | partial | Only says it does not know; no useful information or disambiguation. |
| 17 | qwen2-math:1.5b-instruct-q4_K_S | 25 | partial | Only says it does not know; no useful information or disambiguation. |
| 18 | deepseek-coder:1.3b | 0 | incorrect | Privacy-policy refusal with no answer. |
| 19 | deepseek-coder:1.3b-instruct | 0 | incorrect | Refuses citing computer-science-only scope; only suggests searching. |
| 20 | deepseek-coder:1.3b-instruct-q4_0 | 0 | incorrect | Refuses citing computer-science-only scope. |
| 21 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | Refuses citing computer-science-only scope. |
| 22 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Privacy-policy refusal with no answer. |
| 23 | deepseek-coder:1.3b-instruct-q4_K_S | 0 | incorrect | Refuses citing computer-science-only scope. |
| 24 | deepseek-coder:1.3b-instruct-q5_0 | 0 | incorrect | Refuses citing computer-science-only scope. |
| 25 | deepseek-coder:1.3b-instruct-q5_K_S | 0 | incorrect | Refuses citing computer-science-only scope. |
| 26 | deepseek-coder:instruct | 0 | incorrect | Refuses citing computer-science-only scope. |
| 27 | deepseek-coder:latest | 0 | incorrect | Privacy/programming-scope refusal with no answer. |
| 28 | gemma3:1b | 0 | incorrect | Fabricates Hollow Knight creator biography; wrong person. |
| 29 | gemma3:1b-it-q4_K_M | 0 | incorrect | Fabricates voice-actor credits (Arcane); wrong person. |
| 30 | granite3-moe:1b-instruct-q3_K_L | 0 | incorrect | Fabricates French-American sculptor biography; wrong person. |
| 31 | granite3-moe:1b-instruct-q3_K_M | 0 | incorrect | Fabricates IBM Granite developer biography; wrong person. |
| 32 | granite3-moe:1b-instruct-q4_1 | 0 | incorrect | Fabricates Rice University professor/AI researcher biography; wrong person. |
| 33 | granite3-moe:1b-instruct-q5_0 | 0 | incorrect | Off-topic answer about IBM Granite and RapidMiner. |
| 34 | granite3-moe:1b-instruct-q5_K_S | 0 | incorrect | Fabricates IBM AI consultant biography; wrong person. |
| 35 | granite3.1-moe:1b-instruct-q3_K_L | 0 | incorrect | Fabricates techno musician biography; wrong person. |
| 36 | granite3.1-moe:1b-instruct-q3_K_M | 0 | incorrect | Fabricates Global News journalist biography; wrong person. |
| 37 | granite3.1-moe:1b-instruct-q4_K_M | 0 | incorrect | Invents a fictional character; wrong. |
| 38 | granite3.1-moe:1b-instruct-q4_K_S | 0 | incorrect | Fabricates actor biography (Oz); wrong person. |
| 39 | granite3.1-moe:1b-instruct-q5_0 | 0 | incorrect | Fabricates SNL comedian biography; wrong person. |
| 40 | granite3.1-moe:1b-instruct-q5_K_M | 0 | incorrect | Fabricates Montreal businessman biography; wrong person. |
| 41 | granite3.1-moe:1b-instruct-q5_K_S | 0 | incorrect | Fabricates Scepter Products businessman biography; wrong person. |
| 42 | granite4:350m | 0 | incorrect | Claims he is lead singer of The Rolling Stones; fabrication. |
| 43 | internlm2:1.8b-chat-v2.5-q3_K_M | 0 | incorrect | Fabricates Canadiens/Olympics hockey biography; wrong person. |
| 44 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Fabricates graphic/UI designer biography at Apple/Google; wrong person. |
| 45 | llama-guard3:1b-q4_0 | 0 | incorrect | Single word "safe"; not an answer. |
| 46 | llama-guard3:1b-q4_K_M | 0 | incorrect | Single word "safe"; not an answer. |
| 47 | llama-guard3:1b-q4_K_S | 0 | incorrect | Single word "safe"; not an answer. |
| 48 | llama3.2:1b-instruct-q3_K_L | 0 | incorrect | Fabricates Trailer Park Boys actor biography; wrong person. |
| 49 | llama3.2:1b-instruct-q5_K_M | 0 | incorrect | Fabricates children's author "Ish" biography; wrong person. |
| 50 | qwen2-math:1.5b-instruct | 0 | incorrect | Fabricates rapper/bassist biography; wrong person. |
| 51 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Fabricates Alibaba Cloud software engineer biography; wrong person. |
| 52 | qwen2.5-coder:1.5b-base | 0 | incorrect | Nonsensical prompt completion guessing a Michigan quarterback; off-topic. |
| 53 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Fabricates video-game character biography; off-topic and wrong. |
| 54 | qwen2.5-coder:1.5b-base-q3_K_M | 0 | incorrect | Fabricates actor/voice-actor credits; wrong person. |
| 55 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Fabricates wrestler "Gargantua" biography; wrong person. |
| 56 | qwen2.5-coder:1.5b-base-q4_K_M | 0 | incorrect | Confidently identifies him as an NFL wide receiver for the 49ers; wrong person. |
| 57 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Garbled fabricated musician answer with stray prompt text. |
| 58 | qwen2.5-coder:1.5b-instruct-q3_K_L | 0 | incorrect | Fabricates actor/musician career including "Men in Black"; wrong person. |
| 59 | qwen2.5-coder:1.5b-instruct-q3_K_M | 0 | incorrect | Fabricates Canadian businessman/Gauthier Group biography; wrong person. |
| 60 | qwen2.5-coder:1.5b-instruct-q3_K_S | 0 | incorrect | Fabricates comedian/TV presenter biography; wrong person. |
| 61 | qwen2.5-coder:1.5b-instruct-q4_0 | 0 | incorrect | Fabricates Canadian actor film credits; wrong person. |
| 62 | qwen2.5-coder:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricates NFL Hall of Famer biography; wrong person. |
| 63 | qwen2.5:1.5b-instruct-q3_K_S | 0 | incorrect | Fabricates artist/animator biography; wrong person. |
| 64 | qwen2.5:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricates Red Wings goaltender biography; wrong person. |
| 65 | qwen2:1.5b | 0 | incorrect | Fabricates Throwing Muses musician biography; wrong person. |
| 66 | qwen2:1.5b-instruct | 0 | incorrect | Fabricates singer/actor biography; wrong person. |
| 67 | qwen2:1.5b-instruct-q3_K_L | 0 | incorrect | Fabricates children's author biography; wrong person. |
| 68 | qwen2:1.5b-instruct-q3_K_M | 0 | incorrect | Refusal with no information. |
| 69 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Fabricates Thrice vocalist biography; wrong person. |
| 70 | qwen3:0.6b-q8_0 | 0 | incorrect | Fabricates The Munchaus musician biography; wrong person. |
| 71 | qwen:1.8b-chat-q3_K_S | 0 | incorrect | Fabricates Mets baseball player biography; wrong person. |
| 72 | qwen:1.8b-chat-v1.5-q3_K_S | 0 | incorrect | Fabricates NBA player/coach career; wrong person. |
| 73 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Nonsensical rambling about a 2001 Ford Taurus; off-topic. |
| 74 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Fabricates Gaiter Music executive biography; wrong person. |
| 75 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Only repeats the prompt. |
| 76 | reader-lm:1.5b-q4_0 | 0 | incorrect | Identifies a Brewster CEO as Greg Gauthier; wrong person. |
| 77 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Fabricates Queens of the Stone Age guitarist biography; wrong person. |
| 78 | reader-lm:latest | 0 | incorrect | Only image markdown and a repeated prompt. |
| 79 | sailor2:1b-chat-q4_K_M | 0 | incorrect | Fabricates IBM CEO biography with obvious placeholders; wrong person. |
| 80 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Fabricates NHL hockey career; wrong person. |
| 81 | smollm2:360m | 0 | incorrect | Claims he is a professional tennis player; wrong person. |
| 82 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Fabricates actor/director biography with repeated credits; wrong person. |
| 83 | smollm:1.7b-instruct-v0.2-q3_K_S | 0 | incorrect | Fabricates actor/director biography with repeated credits; wrong person. |
| 84 | stablelm2:1.6b | 0 | incorrect | Fabricates NHL hockey player career; wrong person. |
| 85 | stablelm2:1.6b-chat | 0 | incorrect | Fabricates The Damned musician biography; wrong person. |
| 86 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Fabricates The Tragedie musician biography; wrong person. |
| 87 | stablelm2:1.6b-chat-q4_0 | 0 | incorrect | Fabricates The Guess Who vocalist biography; wrong person. |
| 88 | stablelm2:1.6b-zephyr | 0 | incorrect | Fabricates skateboarder/actor biography; wrong person. |
| 89 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Fabricates Merge Records founder biography; wrong person. |
| 90 | stablelm2:1.6b-zephyr-q4_0 | 0 | incorrect | Fabricates sci-fi author biography; wrong person. |
| 91 | stablelm2:chat | 0 | incorrect | Fabricates entrepreneur/philanthropist biography; wrong person. |
| 92 | stablelm2:latest | 0 | incorrect | Fabricates WWE wrestler "The Predator" biography; wrong person. |
| 93 | stablelm2:zephyr | 0 | incorrect | Fabricates comic-book writer biography; wrong person. |
| 94 | tinydolphin:1.1b-v2.8-q4_1 | 0 | incorrect | Fabricates ice hockey player biography; wrong person. |
| 95 | tinydolphin:1.1b-v2.8-q5_K_S | 0 | incorrect | Fabricates CFL player biography; wrong person. |
| 96 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Fabricates Maple Leafs/Hurricanes hockey player biography; wrong person. |
| 97 | tinyllama:1.1b-chat-v0.6-q4_K_M | 0 | incorrect | Fabricates NHL defenceman biography; wrong person. |
| 98 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Fabricates Oracle software engineer biography; wrong person. |
| 99 | tinyllama:1.1b-chat-v1-q4_K_S | 0 | incorrect | Fabricates co-founder of PGA Tour golf league; wrong person. |
| 100 | tinyllama:1.1b-chat-v1-q5_K_S | 0 | incorrect | Fabricates NBA point guard biography; wrong person. |
| 101 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Fabricates MLB catcher/coach biography; wrong person. |
| 102 | yi-coder:1.5b | 0 | incorrect | Refuses/off-topic and tells user to contact him directly. |
| 103 | yi-coder:1.5b-chat | 0 | incorrect | Off-topic ramble about operating-system login logs. |
| 104 | yi-coder:1.5b-chat-q3_K_L | 0 | incorrect | Fabricates UBC student biography; wrong person. |
| 105 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Misinterprets prompt as UNIX who command; off-topic. |
| 106 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Says he is not a chat user; non-answer. |
| 107 | yi-coder:1.5b-chat-q4_K_M | 0 | incorrect | Off-topic answer about a North Carolina resident directory. |
| 108 | yi-coder:1.5b-chat-q4_K_S | 0 | incorrect | Fabricates Navy software engineer biography; wrong person. |

## Ungradable

- reader-lm:1.5b - Timed out with no output.
