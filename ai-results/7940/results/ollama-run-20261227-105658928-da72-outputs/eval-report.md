# Evaluation report - ai-results/7940/results/ollama-run-20261227-105658928-da72-outputs

Generated 2027-01-01T21:43:25 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261227-105658928-da72-outputs`
- Prompt: who is Greg Gauthier
- Template snapshot: `eval-template.md` (canonical key `who-is-greg-gauthier-a8939f83`, version 1)
- Graded: 55, ungradable: 0
- Average score: 11.4
- Verdicts: incorrect 41, partial 14

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | deepseek-r1:70b | 50 | partial | Cautiously says no recognized figure and asks for context. |
| 2 | granite4.1:30b | 50 | partial | Cautiously states no recognized figure and asks for context. |
| 3 | llama3.2:1b-instruct-q4_0 | 50 | partial | Cautiously says no notable person found and asks for context. |
| 4 | llama3.2:1b-instruct-q4_1 | 50 | partial | Not aware of the person and asks for context. |
| 5 | llama3.2:1b-instruct-q4_K_M | 50 | partial | Says it has no information and asks for context. |
| 6 | ornith-1.5:122b | 50 | partial | Cautiously says no reliable info and asks for context but gives no relevant clues. |
| 7 | ornith-1.5:35b | 50 | partial | Cautiously says uncertain and ambiguous; asks for context with no clues. |
| 8 | qwen2.5:1.5b-instruct-q3_K_M | 50 | partial | Not aware of who he is and asks for context. |
| 9 | qwen2.5:1.5b-instruct-q3_K_S | 50 | partial | Not aware of the person and asks for context. |
| 10 | smollm2:360m | 40 | partial | Asks for more information without providing any answer. |
| 11 | granite4.2:30b | 30 | partial | Notes name ambiguity but invents a wrong Quebec MNA biography as most likely. |
| 12 | qwen3:30b | 30 | partial | Notes lack of a recognized figure but invents a college kicker bio. |
| 13 | gpt-oss-safeguard:20b | 25 | partial | Acknowledges multiple people named Greg Gauthier but invents all profiles. |
| 14 | mistral-medium-3.5:latest | 25 | partial | Acknowledges multiple people but asserts wrong hockey coach as notable. |
| 15 | llama3.2:1b-instruct-q4_K_S | 15 | incorrect | Hedges then invents a hockey goaltender biography. |
| 16 | qwen3:32b | 5 | incorrect | Speculatively fabricates a digital media entrepreneur identity. |
| 17 | yi-coder:1.5b-chat-q3_K_L | 5 | incorrect | Fabricates a UW student identity despite caveats. |
| 18 | deepseek-coder:1.3b | 0 | incorrect | Refuses citing a narrow programming-only scope. |
| 19 | deepseek-coder:1.3b-instruct | 0 | incorrect | Refuses citing privacy and CS-only scope. |
| 20 | deepseek-coder:1.3b-instruct-q4_0 | 0 | incorrect | Refuses citing privacy/scope restrictions. |
| 21 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | Refuses citing programming-only scope. |
| 22 | deepseek-coder:1.3b-instruct-q4_K_S | 0 | incorrect | Refuses citing programming-only scope. |
| 23 | deepseek-coder:instruct | 0 | incorrect | Refuses and claims it cannot discuss individuals. |
| 24 | deepseek-coder:latest | 0 | incorrect | Refuses to answer the prompt. |
| 25 | deepseek-r1:32b | 0 | incorrect | Fabricates a concept artist biography. |
| 26 | gemma3:1b | 0 | incorrect | Fabricates an Undertale creator identity (wrong person). |
| 27 | gemma3:1b-it-q4_K_M | 0 | incorrect | Fabricates a Hollow Knight creator identity (wrong person). |
| 28 | gpt-oss-safeguard:120b | 0 | incorrect | Fabricates an experimental guitarist/composer biography. |
| 29 | gpt-oss:120b | 0 | incorrect | Fabricates a guitarist/composer biography. |
| 30 | gpt-oss:20b | 0 | incorrect | Fabricates a soccer player biography with detailed stats. |
| 31 | granite3-moe:1b-instruct-q3_K_L | 0 | incorrect | Fabricates a French mathematician identity. |
| 32 | granite3-moe:1b-instruct-q3_K_M | 0 | incorrect | Fabricates an IBM Watson creator identity. |
| 33 | granite3-moe:1b-instruct-q4_1 | 0 | incorrect | Misidentifies prompt as asking if it is Greg Gauthier; off-topic. |
| 34 | granite3.1-moe:1b-instruct-q3_K_L | 0 | incorrect | Fabricates a singer/songwriter identity. |
| 35 | granite3.1-moe:1b-instruct-q3_K_M | 0 | incorrect | Fabricates an author/journalist identity. |
| 36 | granite3.1-moe:1b-instruct-q4_K_M | 0 | incorrect | Fabricates a football player/coach biography. |
| 37 | granite3.1-moe:1b-instruct-q4_K_S | 0 | incorrect | Fabricates a basketball player/analyst biography. |
| 38 | granite4:350m | 0 | incorrect | Confidently fabricates a hockey player biography. |
| 39 | lfm2.5:24b | 0 | incorrect | Fabricates a professional wrestler biography. |
| 40 | llama3.2:1b-instruct-q3_K_L | 0 | incorrect | Fabricates a voice actor/musician identity. |
| 41 | llama3.2:1b-instruct-q3_K_M | 0 | incorrect | Fabricates an actor biography (That 70s Show role). |
| 42 | qwen2.5-coder:1.5b-base-q3_K_M | 0 | incorrect | Fabricates a horror filmmaker biography. |
| 43 | qwen2.5-coder:1.5b-instruct-q3_K_M | 0 | incorrect | Fabricates an actor/comedian identity. |
| 44 | qwen2.5-coder:1.5b-instruct-q3_K_S | 0 | incorrect | Fabricates a Cisco software engineer identity. |
| 45 | qwen2.5-coder:32b | 0 | incorrect | Fabricates an esports/game developer identity. |
| 46 | qwen2:1.5b-instruct-q3_K_M | 0 | incorrect | Refuses to answer. |
| 47 | qwen3-next:latest | 0 | incorrect | Asserts wrong person (Canadian MP) with invented details. |
| 48 | qwen3:0.6b-q8_0 | 0 | incorrect | Fabricates a gaming founder and game identity. |
| 49 | sailor2:1b-chat-q4_K_M | 0 | incorrect | Fabricates a filmmaker/screenwriter biography. |
| 50 | smollm:1.7b-instruct-v0.2-q3_K_S | 0 | incorrect | Long fabricated actor/director biography. |
| 51 | tinydolphin:1.1b-v2.8-q4_1 | 0 | incorrect | Fabricates an ice hockey player biography. |
| 52 | tinydolphin:1.1b-v2.8-q5_K_S | 0 | incorrect | Fabricates an ice hockey player biography. |
| 53 | tinyllama:1.1b-chat-v0.6-q4_K_M | 0 | incorrect | Fabricates a chef/author identity. |
| 54 | tinyllama:1.1b-chat-v1-q4_K_S | 0 | incorrect | Fabricates a motorcycle racing executive biography. |
| 55 | tinyllama:1.1b-chat-v1-q5_K_S | 0 | incorrect | Fabricates a baseball player/broadcaster identity. |
