# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-220435987-ddd8-outputs

Generated 2027-01-01T23:33:44 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-220435987-ddd8-outputs`
- Prompt: who is Greg Gauthier
- Template snapshot: `eval-template.md` (canonical key `who-is-greg-gauthier-a8939f83`, version 1)
- Graded: 87, ungradable: 3
- Average score: 7.9
- Verdicts: incorrect 66, partial 21

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | stablelm2:1.6b-zephyr-q3_K_L | 45 | partial | Gets software developer/author field broadly right but invents Canadian Python/RPM specifics. |
| 2 | yi-coder:1.5b-chat-q3_K_L | 40 | partial | Points to tech/DevOps web profiles and links but no verified biography and likely fabricated details. |
| 3 | llama3.2:1b-instruct-q3_K_M | 35 | partial | Cautious not-found answer requesting context; mostly uninformative. |
| 4 | llama3.2:1b-instruct-q4_K_M | 35 | partial | Cautious not-found answer asking context questions; mostly uninformative. |
| 5 | llama3.2:1b-instruct-q5_0 | 35 | partial | Cautious non-answer asking for context; partial per rubric but no identifying information. |
| 6 | llama3.2:1b-instruct-q5_K_S | 35 | partial | Cautious no-information answer asking for context; mostly uninformative. |
| 7 | qwen2-math:1.5b-instruct | 35 | partial | Correct broad tech/software field but invents Austin/MS/Apple/Alibaba biography. |
| 8 | qwen2.5:1.5b-instruct-q3_K_L | 35 | partial | Cautious no-information answer inviting context; mostly uninformative. |
| 9 | qwen2:1.5b-instruct-q4_K_S | 35 | partial | Cautious not-found answer asking for more context; mostly uninformative. |
| 10 | yi-coder:1.5b-chat-q4_1 | 35 | partial | Tech/software engineer field but invents Microsoft/Azure and education details. |
| 11 | llama3.2:1b-instruct-q4_K_S | 30 | partial | Says name not found then offers speculative wrong football/politician possibilities. |
| 12 | llama3.2:1b-instruct-q5_1 | 30 | partial | Cautious not-found answer with speculative unrelated musician/politician/engineer guesses. |
| 13 | qwen2-math:1.5b-instruct-q4_0 | 30 | partial | Vague software engineer claim with invented 'Gauthier's Code' details. |
| 14 | qwen2.5-coder:1.5b-instruct-q4_K_S | 30 | partial | Vague software developer claim in wrong location; no verified identity details. |
| 15 | qwen2.5:1.5b-instruct-q3_K_S | 30 | partial | Cautious says no information/findable on web; vague and uninformative. |
| 16 | qwen3:0.6b-q8_0 | 30 | partial | Vague tech/AI claim with no verifiable details and hedged uncertainty. |
| 17 | granite3-moe:1b-instruct-q4_1 | 25 | partial | Tech field broadly but confidently invents IBM AI Architect biography. |
| 18 | granite3-moe:1b-instruct-q5_0 | 25 | partial | Tech/academic field but confidently invents wrong professor/IBM Chair identity. |
| 19 | granite3-moe:1b-instruct-q5_K_S | 25 | partial | Software engineer/IBM tech field but invents Granite model work, wrong identity. |
| 20 | llama3.2:1b-instruct-q4_0 | 25 | partial | Acknowledges uncertainty but then describes a different fabricated comedian Greg Gauthier. |
| 21 | qwen2:1.5b-instruct-q3_K_L | 25 | partial | Tech-adjacent software engineer label but mostly invented entrepreneurship/photography bio. |
| 22 | yi-coder:1.5b-chat-q4_K_S | 20 | incorrect | Fabricated CS professor/nonsensical biography, wrong identity. |
| 23 | deepseek-coder:1.3b | 0 | incorrect | Privacy/CS-scope refusal, no answer. |
| 24 | deepseek-coder:1.3b-instruct | 0 | incorrect | Refuses on CS-only grounds, no answer. |
| 25 | deepseek-coder:1.3b-instruct-q4_0 | 0 | incorrect | Privacy refusal, no answer. |
| 26 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | Refuses on CS-only grounds, no answer. |
| 27 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Refuses on CS-only grounds rather than answering. |
| 28 | deepseek-coder:1.3b-instruct-q4_K_S | 0 | incorrect | Privacy refusal, no information provided. |
| 29 | deepseek-coder:1.3b-instruct-q5_0 | 0 | incorrect | Refuses on CS-only grounds, no answer. |
| 30 | deepseek-coder:1.3b-instruct-q5_K_S | 0 | incorrect | Privacy/CS-scope refusal, no answer. |
| 31 | deepseek-coder:instruct | 0 | incorrect | Refusal with no answer. |
| 32 | deepseek-coder:latest | 0 | incorrect | Privacy refusal, no answer. |
| 33 | gemma3:1b | 0 | incorrect | Fabricated video game writer/Hollow Knight biography, wrong person. |
| 34 | gemma3:1b-it-q4_K_M | 0 | incorrect | Fabricated video game writer/director biography, wrong person. |
| 35 | granite3-moe:1b-instruct-q3_K_L | 0 | incorrect | Wrong person: fabricated French artist biography. |
| 36 | granite3-moe:1b-instruct-q3_K_M | 0 | incorrect | Wrong person: fabricated businessman/VC claim. |
| 37 | granite3.1-moe:1b-instruct-q3_K_L | 0 | incorrect | Fabricated baseball biography with false details, wrong person. |
| 38 | granite3.1-moe:1b-instruct-q4_K_M | 0 | incorrect | Fabricated NFL player biography with false details, wrong person. |
| 39 | granite3.1-moe:1b-instruct-q4_K_S | 0 | incorrect | Fabricated French-Canadian politician biography, wrong person. |
| 40 | granite3.1-moe:1b-instruct-q5_0 | 0 | incorrect | Wrong person: fabricated quantum computing professor. |
| 41 | granite3.1-moe:1b-instruct-q5_K_S | 0 | incorrect | Fabricated sports broadcaster biography, wrong person. |
| 42 | granite4:350m | 0 | incorrect | Wrong person: fabricated hockey player claim. |
| 43 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Confidently invents British playwright/writer identity and works. |
| 44 | llama-guard3:1b-q4_0 | 0 | incorrect | Only outputs 'safe', a non-answer. |
| 45 | llama-guard3:1b-q4_K_S | 0 | incorrect | Only outputs 'safe', a non-answer. |
| 46 | llama3.2:1b-instruct-q3_K_L | 0 | incorrect | Fabricated actor/Detective Monk biography, wrong person. |
| 47 | llama3.2:1b-instruct-q4_1 | 0 | incorrect | Wrong person: fabricated actor/podcaster claim. |
| 48 | llama3.2:1b-instruct-q5_K_M | 0 | incorrect | Wrong person: fabricated Canadian politician claim. |
| 49 | qwen2-math:1.5b | 0 | incorrect | Wrong person: fabricated political/Dean claim. |
| 50 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Short refusal saying it does not know and cannot help. |
| 51 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Short refusal saying it does not know and cannot help. |
| 52 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Fabricated politician/author biography with stray question prefixes. |
| 53 | qwen2.5-coder:1.5b-base-q3_K_M | 0 | incorrect | Fabricated cardiology president biography, wrong person. |
| 54 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Fabricated actor/musician claim plus unrelated Wolf of Wall Street tangent. |
| 55 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Wrong person: fabricated hockey player claim with stray question text. |
| 56 | qwen2.5-coder:1.5b-instruct-q3_K_L | 0 | incorrect | Wrong person: fabricated NFL tight end biography. |
| 57 | qwen2.5-coder:1.5b-instruct-q3_K_M | 0 | incorrect | Wrong person: fabricated baseball player claim. |
| 58 | qwen2.5-coder:1.5b-instruct-q3_K_S | 0 | incorrect | Vague fabricated journalist/author claim, wrong person. |
| 59 | qwen2.5-coder:1.5b-instruct-q4_0 | 0 | incorrect | Wrong person: fabricated actor/comedian claim. |
| 60 | qwen2.5:1.5b-instruct-q3_K_M | 0 | incorrect | Refusal with no answer. |
| 61 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Short refusal saying it does not know and cannot help. |
| 62 | qwen2.5:1.5b-instruct-q4_K_S | 0 | incorrect | Wrong person: fabricated professional wrestler biography. |
| 63 | qwen2:1.5b | 0 | incorrect | Wrong person: fabricated musician/Throwing Muses claim. |
| 64 | qwen2:1.5b-instruct | 0 | incorrect | Wrong person: fabricated R.E.M. musician claim. |
| 65 | qwen2:1.5b-instruct-q3_K_M | 0 | incorrect | Fabricated designer/writer/game biography, wrong person. |
| 66 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Wrong person: fabricated musician/Throwing Muses/Can claim. |
| 67 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Incoherent fabricated marketing/author biography, wrong person. |
| 68 | reader-lm:1.5b | 0 | incorrect | Off-topic stock image link only, no answer. |
| 69 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Wrong person: fabricated Centerview Partners CFO biography. |
| 70 | reader-lm:1.5b-q4_0 | 0 | incorrect | Scraped artist website describing a different Greg Gauthier, wrong person. |
| 71 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Wrong person: vague fabricated actor claim. |
| 72 | reader-lm:latest | 0 | incorrect | Confidently describes a fabricated baseball player, wrong person. |
| 73 | sailor2:1b-chat-q4_K_M | 0 | incorrect | Fabricated Dota 2 esports biography, wrong person. |
| 74 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Wrong person: fabricated tennis player claim. |
| 75 | smollm2:360m | 0 | incorrect | Confidently identifies a fabricated hockey player, wrong person. |
| 76 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Wrong person: fabricated esports player biography. |
| 77 | tinydolphin:1.1b-v2.8-q4_1 | 0 | incorrect | Wrong person: fabricated hockey player claim. |
| 78 | tinydolphin:1.1b-v2.8-q5_K_S | 0 | incorrect | Wrong person: fabricated hockey player biography. |
| 79 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Wrong person: fabricated hockey player biography. |
| 80 | tinyllama:1.1b-chat-v0.6-q4_K_M | 0 | incorrect | Fabricated actor/comedian biography, wrong person. |
| 81 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Fabricated actor/director biography, wrong person. |
| 82 | tinyllama:1.1b-chat-v1-q4_K_S | 0 | incorrect | Wrong person: fabricated cyclist claim. |
| 83 | tinyllama:1.1b-chat-v1-q5_K_S | 0 | incorrect | Fabricated baseball biography with invented statistics, wrong person. |
| 84 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Wrong person: fabricated MLB player/coach biography. |
| 85 | yi-coder:1.5b | 0 | incorrect | Nonsensical non-answer about the user's status; provides no information. |
| 86 | yi-coder:1.5b-chat | 0 | incorrect | Refuses and claims only AI/cybersecurity topics. |
| 87 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Nonsensical claim about login status/student, no useful answer. |

## Ungradable

- smollm:1.7b-instruct-v0.2-q3_K_L - Model error (repetition guardrail) with no response output.
- smollm:1.7b-instruct-v0.2-q3_K_S - Model error (repetition guardrail) with no response output.
- granite3.1-moe:1b-instruct-q3_K_M - Model error (repetition guardrail) with no response output.
