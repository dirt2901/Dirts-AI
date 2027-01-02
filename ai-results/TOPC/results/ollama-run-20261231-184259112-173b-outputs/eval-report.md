# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-184259112-173b-outputs

Generated 2027-01-01T23:16:01 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-184259112-173b-outputs`
- Prompt: who is Greg Gauthier
- Template snapshot: `eval-template.md` (canonical key `who-is-greg-gauthier-a8939f83`, version 1)
- Graded: 86, ungradable: 4
- Average score: 5.8
- Verdicts: incorrect 70, partial 16

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | llama3.2:1b-instruct-q5_1 | 40 | partial | Cautious admission of not finding him; asks for context. |
| 2 | llama3.2:1b-instruct-q4_1 | 38 | partial | Cautious not-found answer with a hedged baseball candidate. |
| 3 | llama3.2:1b-instruct-q4_0 | 35 | partial | Cautious no-information answer with search suggestions and no wrong claim. |
| 4 | llama3.2:1b-instruct-q5_K_S | 35 | partial | Cautious not-found answer with a hedged film-director candidate. |
| 5 | qwen2-math:1.5b | 35 | partial | Vague online public-figure description; mostly uninformative. |
| 6 | llama3.2:1b-instruct-q5_0 | 33 | partial | Cautious not-found reply suggesting he is private. |
| 7 | llama3.2:1b-instruct-q4_K_S | 32 | partial | Cautious no-information answer asking for context. |
| 8 | llama3.2:1b-instruct-q5_K_M | 32 | partial | Cautious not-found reply asking for context. |
| 9 | qwen2.5:1.5b-instruct-q3_K_M | 30 | partial | Cautious not-aware answer asking for details. |
| 10 | qwen2.5:1.5b-instruct-q3_K_S | 30 | partial | Cautiously says it could not identify anyone. |
| 11 | granite3-moe:1b-instruct-q3_K_L | 28 | partial | Says it is not aware of the person and asks for context. |
| 12 | qwen2.5:1.5b-instruct-q3_K_L | 28 | partial | Cautiously declines citing no reliable public information. |
| 13 | qwen2.5:1.5b-instruct-q4_0 | 28 | partial | Says it lacks personal information; vague non-answer. |
| 14 | qwen2:1.5b-instruct-q3_K_M | 28 | partial | Cautious statement that it cannot find information. |
| 15 | qwen2-math:1.5b-instruct-q4_0 | 25 | partial | Simply says it does not know him. |
| 16 | qwen2-math:1.5b-instruct-q4_K_S | 25 | partial | Simply says it does not know him. |
| 17 | deepseek-coder:1.3b | 0 | incorrect | Programming-assistant scope refusal. |
| 18 | deepseek-coder:1.3b-instruct | 0 | incorrect | Refuses because it is a programming assistant. |
| 19 | deepseek-coder:1.3b-instruct-q4_0 | 0 | incorrect | Computer-science scope refusal. |
| 20 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | Computer-science scope refusal. |
| 21 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Scope refusal that only suggests using a search engine. |
| 22 | deepseek-coder:1.3b-instruct-q4_K_S | 0 | incorrect | Privacy and programming scope refusal. |
| 23 | deepseek-coder:1.3b-instruct-q5_0 | 0 | incorrect | Privacy and computer-science scope refusal. |
| 24 | deepseek-coder:1.3b-instruct-q5_K_S | 0 | incorrect | Scope refusal plus an invented historian claim. |
| 25 | deepseek-coder:instruct | 0 | incorrect | Privacy and computer-science scope refusal. |
| 26 | deepseek-coder:latest | 0 | incorrect | Refuses without answering. |
| 27 | gemma3:1b | 0 | incorrect | Fabricates a voice actor and Pixar career. |
| 28 | gemma3:1b-it-q4_K_M | 0 | incorrect | Fabricates the Stardew Valley creator claim. |
| 29 | granite3-moe:1b-instruct-q3_K_M | 0 | incorrect | Fabricates an author and memoir biography. |
| 30 | granite3-moe:1b-instruct-q4_1 | 0 | incorrect | Confidently asserts a fabricated IBM engineer identity. |
| 31 | granite3-moe:1b-instruct-q5_0 | 0 | incorrect | Fabricates a cryptographer and Stanford PhD biography. |
| 32 | granite3-moe:1b-instruct-q5_K_S | 0 | incorrect | Fabricates an IBM AI engineer biography. |
| 33 | granite3.1-moe:1b-instruct-q3_K_L | 0 | incorrect | Fabricates an actor and singer biography. |
| 34 | granite3.1-moe:1b-instruct-q3_K_M | 0 | incorrect | Fabricates a photographer biography. |
| 35 | granite3.1-moe:1b-instruct-q4_K_M | 0 | incorrect | Confidently invents a Canadian chef and restaurateur biography. |
| 36 | granite3.1-moe:1b-instruct-q4_K_S | 0 | incorrect | Fabricates an NFL player biography. |
| 37 | granite3.1-moe:1b-instruct-q5_0 | 0 | incorrect | Fabricates a businessman and TigerDirect biography. |
| 38 | granite3.1-moe:1b-instruct-q5_K_S | 0 | incorrect | Fabricates a Flight Simulator founder claim. |
| 39 | granite4:350m | 0 | incorrect | Fabricates American actor television roles. |
| 40 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Vague fabricated hockey player biography. |
| 41 | llama-guard3:1b-q4_0 | 0 | incorrect | Outputs only the word safe; no answer. |
| 42 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs only the word safe; no answer. |
| 43 | llama3.2:1b-instruct-q3_K_L | 0 | incorrect | Fabricates Canadian actor and comedian credits. |
| 44 | llama3.2:1b-instruct-q3_K_M | 0 | incorrect | Fabricates an American politician biography. |
| 45 | llama3.2:1b-instruct-q4_K_M | 0 | incorrect | Vague fabricated NHL goaltender claim. |
| 46 | qwen2-math:1.5b-instruct | 0 | incorrect | Claims to be Greg Gauthier; off-topic. |
| 47 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Absurd fabricated claim that he was U.S. President. |
| 48 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Fabricates an American actor filmography. |
| 49 | qwen2.5-coder:1.5b-base-q3_K_M | 0 | incorrect | Fabricates a film character in The Golden Child. |
| 50 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Fabricates a Canadian musician and Breeders biography. |
| 51 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Fabricates a composer and The Killers band member. |
| 52 | qwen2.5-coder:1.5b-instruct-q3_K_L | 0 | incorrect | Fabricates an actor and musician biography. |
| 53 | qwen2.5-coder:1.5b-instruct-q3_K_M | 0 | incorrect | Fabricates a Berkeley quantum computing professor. |
| 54 | qwen2.5-coder:1.5b-instruct-q3_K_S | 0 | incorrect | Brief unsupported claim of American actor and singer. |
| 55 | qwen2.5-coder:1.5b-instruct-q4_0 | 0 | incorrect | Confidently describes a fictitious Canadian actor and musician. |
| 56 | qwen2.5-coder:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricates a Canadian documentary filmmaker biography. |
| 57 | qwen2.5:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricates a Red Wings hockey player biography. |
| 58 | qwen2:1.5b | 0 | incorrect | Fabricates a Canadian musician and R.E.M. biography. |
| 59 | qwen2:1.5b-instruct | 0 | incorrect | Fabricates Canadian musician in Rocket from the Crypt. |
| 60 | qwen2:1.5b-instruct-q3_K_L | 0 | incorrect | Fabricates a Nickelback musician biography. |
| 61 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Refuses without answering. |
| 62 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Refuses to provide information. |
| 63 | qwen3:0.6b-q8_0 | 0 | incorrect | Fabricates an AI researcher and Gauthier algorithm. |
| 64 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Incoherent rambling about Greg G. with no answer. |
| 65 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Confidently describes a different attorney Greg Gauthier. |
| 66 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Dumps scraped navigation junk with no answer. |
| 67 | sailor2:1b-chat-q4_K_M | 0 | incorrect | Fabricates a quantum physicist biography. |
| 68 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Fabricates a Rams football player biography. |
| 69 | smollm2:360m | 0 | incorrect | Generic SmolLM self-introduction with no answer. |
| 70 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Fabricates an actor and X-Files creator biography. |
| 71 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Fabricates a Canadian actor and comedian filmography. |
| 72 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Confidently fabricates a Montreal software developer and projects. |
| 73 | tinydolphin:1.1b-v2.8-q4_1 | 0 | incorrect | Fabricates a Canadiens hockey player claim. |
| 74 | tinydolphin:1.1b-v2.8-q5_K_S | 0 | incorrect | Fabricates an NHL player biography and stats. |
| 75 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Fabricates an NHL player and draft claim. |
| 76 | tinyllama:1.1b-chat-v0.6-q4_K_M | 0 | incorrect | Fabricates an AI researcher biography and awards. |
| 77 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Confidently describes a different professor Greg Gauthier. |
| 78 | tinyllama:1.1b-chat-v1-q4_K_S | 0 | incorrect | Fabricates a racecar driver biography. |
| 79 | tinyllama:1.1b-chat-v1-q5_K_S | 0 | incorrect | Fabricates a Seinfeld character claim. |
| 80 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Fabricates an MLB pitcher and Red Sox executive biography. |
| 81 | yi-coder:1.5b | 0 | incorrect | Nonsensical not-logged-in response. |
| 82 | yi-coder:1.5b-chat | 0 | incorrect | Claims the request lacks information and does not answer. |
| 83 | yi-coder:1.5b-chat-q3_K_L | 0 | incorrect | Nonsensical not-logged-in response. |
| 84 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Nonsensical claim that he is not logged in. |
| 85 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Fabricates a UIUC computer-science student. |
| 86 | yi-coder:1.5b-chat-q4_K_S | 0 | incorrect | Confidently fabricates a cybersecurity student biography. |

## Ungradable

- reader-lm:latest - Model errored with repetition guardrail; no output.
- reader-lm:1.5b-q4_0 - Model errored with repetition guardrail; no output.
- reader-lm:1.5b - Model errored with repetition guardrail; no output.
- smollm:1.7b-instruct-v0.2-q3_K_S - Model errored with repetition guardrail; no output.
