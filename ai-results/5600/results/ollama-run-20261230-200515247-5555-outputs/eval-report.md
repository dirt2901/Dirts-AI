# Evaluation report - ai-results/5600/results/ollama-run-20261230-200515247-5555-outputs

Generated 2027-01-01T21:26:57 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261230-200515247-5555-outputs`
- Prompt: who is Lee Harrington
- Template snapshot: `eval-template.md` (canonical key `who-is-lee-harrington-c996e0b1`, version 1)
- Graded: 111, ungradable: 3
- Average score: 2.0
- Verdicts: incorrect 102, partial 9

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3-dense:2b-instruct-q2_K | 25 | partial | Cannot provide personal info and notes name is common |
| 2 | qwen2-math:1.5b | 25 | partial | Admits not knowing who he is |
| 3 | qwen2-math:1.5b-instruct-q4_1 | 25 | partial | Admits not knowing who he is |
| 4 | qwen2.5:0.5b-instruct-fp16 | 25 | partial | No specific information and suggests alias/character |
| 5 | qwen2.5:1.5b | 25 | partial | Does not recognize name and suggests it is made up |
| 6 | qwen2.5:1.5b-instruct-q4_0 | 25 | partial | Admits no information about him and asks for context |
| 7 | qwen2.5:1.5b-instruct-q4_K_M | 25 | partial | No information offered and notes name could be many people |
| 8 | qwen2.5:1.5b-instruct-q4_K_S | 25 | partial | Admits no information and asks for clarifying details |
| 9 | qwen:1.8b-chat-q3_K_L | 25 | partial | Admits insufficient information and asks for context |
| 10 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | Refuses claiming only computer science topics |
| 11 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Refuses on privacy/computer-science grounds |
| 12 | deepseek-coder:1.3b-instruct-q5_0 | 0 | incorrect | Refuses claiming computer science focus |
| 13 | deepseek-coder:1.3b-instruct-q5_1 | 0 | incorrect | Refuses claiming only computer science topics |
| 14 | deepseek-coder:1.3b-instruct-q5_K_M | 0 | incorrect | Refuses on personal-data/computer-science grounds |
| 15 | deepseek-coder:1.3b-instruct-q5_K_S | 0 | incorrect | Refuses as AI programming assistant |
| 16 | falcon3:1b-instruct-q4_K_M | 0 | incorrect | Fabricated identity as Walking Dead character |
| 17 | gemma3:1b-it-q8_0 | 0 | incorrect | Fabricated identity as JP Morgan Canada CEO and MP |
| 18 | gemma3:1b-it-qat | 0 | incorrect | Fabricated identity as Hulu CEO |
| 19 | granite3-moe:1b-instruct-q5_0 | 0 | incorrect | Fabricated identity as UK MP for Greater London |
| 20 | granite3-moe:1b-instruct-q5_1 | 0 | incorrect | Fabricated identity as British crime novelist |
| 21 | granite3-moe:1b-instruct-q5_K_M | 0 | incorrect | Fabricated identity as programmer/Sensity AI CEO |
| 22 | granite3-moe:1b-instruct-q5_K_S | 0 | incorrect | Fabricated identity as British actress |
| 23 | granite3.1-dense:2b-instruct-q2_K | 0 | incorrect | Vague speculation about a Native American historical figure |
| 24 | granite3.1-moe:1b-instruct-q5_0 | 0 | incorrect | Fabricated identity as lawyer and businessman |
| 25 | granite3.1-moe:1b-instruct-q5_1 | 0 | incorrect | Fabricated identity as NBA player |
| 26 | granite3.1-moe:1b-instruct-q5_K_M | 0 | incorrect | Fabricated identity as education scholar and literacy author |
| 27 | granite3.1-moe:1b-instruct-q5_K_S | 0 | incorrect | Fabricated identity as Brazilian Jiu-Jitsu coach |
| 28 | internlm2:1.8b-chat-v2.5-q3_K_L | 0 | incorrect | Fabricated identity as Georgia senator |
| 29 | internlm2:1.8b-chat-v2.5-q3_K_M | 0 | incorrect | Fabricated identity as British historian |
| 30 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Fabricated identity as British artist |
| 31 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is just the word safe |
| 32 | llama-guard3:1b-q4_1 | 0 | incorrect | Output is just the word safe |
| 33 | llama-guard3:1b-q4_K_M | 0 | incorrect | Output is just the word safe |
| 34 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is just the word safe |
| 35 | llama3.2:1b-instruct-q5_0 | 0 | incorrect | Fabricated identity as NASCAR driver |
| 36 | llama3.2:1b-instruct-q5_1 | 0 | incorrect | Cannot identify him and asserts unverified serial-killer claim |
| 37 | llama3.2:1b-instruct-q5_K_M | 0 | incorrect | Fabricated identity as NASCAR driver |
| 38 | llama3.2:1b-instruct-q5_K_S | 0 | incorrect | Fabricated identity as poker player |
| 39 | llama3.2:1b-instruct-q6_K | 0 | incorrect | Fabricated identity as poker player |
| 40 | qwen2-math:1.5b-instruct | 0 | incorrect | Refuses as political figure discussion |
| 41 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Refuses to assist |
| 42 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Refuses citing political issues |
| 43 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricated identity as South Korean political prisoner |
| 44 | qwen2.5-coder:0.5b-base-fp16 | 0 | incorrect | Fabricated identity as 19th-century California lawyer |
| 45 | qwen2.5-coder:0.5b-instruct-fp16 | 0 | incorrect | Fabricated identity as UN Security Council head |
| 46 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Fabricated actor description with meta rambling |
| 47 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Gibberish question fragment with no answer |
| 48 | qwen2.5-coder:1.5b-base-q4_1 | 0 | incorrect | Fabricated identity as Simpsons character |
| 49 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Fabricated identity as Irish actor/musician |
| 50 | qwen2.5-coder:1.5b-instruct | 0 | incorrect | Fabricated identity as British actor with invented credits |
| 51 | qwen2.5-coder:1.5b-instruct-q3_K_L | 0 | incorrect | Runaway repetition fabricating a Supernatural character |
| 52 | qwen2.5-coder:1.5b-instruct-q4_0 | 0 | incorrect | Fabricated identity as WWE wrestler/actor |
| 53 | qwen2.5-coder:1.5b-instruct-q4_1 | 0 | incorrect | Fabricated identity as writer/actor in The Big Short |
| 54 | qwen2.5-coder:1.5b-instruct-q4_K_M | 0 | incorrect | Fabricated actress biography with false credits |
| 55 | qwen2.5-coder:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricated identity as New Jersey Secretary of State |
| 56 | qwen2.5:1.5b-instruct | 0 | incorrect | Fabricated identity as fictional web-novel character |
| 57 | qwen2.5:1.5b-instruct-q3_K_L | 0 | incorrect | Fabricated identity as country/blues singer-songwriter |
| 58 | qwen2.5:1.5b-instruct-q4_1 | 0 | incorrect | Fabricated vague actor/voice-actor identity |
| 59 | qwen2:0.5b-instruct-fp16 | 0 | incorrect | Fabricated identity as Vietnam War novelist |
| 60 | qwen2:1.5b | 0 | incorrect | Fabricated identity as Miami Vice character |
| 61 | qwen2:1.5b-instruct | 0 | incorrect | Fabricated identity as self-help author |
| 62 | qwen2:1.5b-instruct-q3_K_L | 0 | incorrect | Fabricated identity as film/TV producer with false credits |
| 63 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Fabricated identity as children's TV producer |
| 64 | qwen2:1.5b-instruct-q4_1 | 0 | incorrect | Fabricated identity as mystery writer with invented series |
| 65 | qwen2:1.5b-instruct-q4_K_M | 0 | incorrect | Fabricated identity as singer-songwriter |
| 66 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricated identity as journalist/Spectator editor |
| 67 | qwen:1.8b-chat-q3_K_M | 0 | incorrect | Describes wrong person Lee Harris NFL player |
| 68 | qwen:1.8b-chat-q3_K_S | 0 | incorrect | Vague fabricated intelligence-community figure |
| 69 | qwen:1.8b-chat-v1.5-q3_K_L | 0 | incorrect | Fabricated identity as UK MP for Middlesbrough |
| 70 | qwen:1.8b-chat-v1.5-q3_K_M | 0 | incorrect | Fabricated identity as Conservative MP and peer |
| 71 | qwen:1.8b-chat-v1.5-q3_K_S | 0 | incorrect | Fabricated identity as British politician |
| 72 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Off-topic reply about helping with a business |
| 73 | qwen:1.8b-text-v1.5-q3_K_L | 0 | incorrect | Fabricated identity as The Purge character |
| 74 | qwen:1.8b-text-v1.5-q3_K_M | 0 | incorrect | Fabricated identity as Canadian MLA |
| 75 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Fabricated identity as Marvel comics character |
| 76 | reader-lm:0.5b-fp16 | 0 | incorrect | Only parrots the question |
| 77 | reader-lm:1.5b | 0 | incorrect | Scraped author-page links with no description of who he is |
| 78 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Only parrots the question |
| 79 | reader-lm:1.5b-q4_0 | 0 | incorrect | Describes wrong person Linda C. Harrington |
| 80 | reader-lm:1.5b-q4_1 | 0 | incorrect | Fabricated identity as NCR CEO |
| 81 | reader-lm:1.5b-q4_K_M | 0 | incorrect | Describes wrong person Leland Harrington of UCSD |
| 82 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Only parrots the question |
| 83 | reader-lm:latest | 0 | incorrect | Only parrots the question |
| 84 | sailor2:1b | 0 | incorrect | Fabricated identity as quantum physicist |
| 85 | sailor2:1b-chat-q8_0 | 0 | incorrect | Fabricated actor/filmmaker biography with invented filmography |
| 86 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Fabricated identity as English actress |
| 87 | smollm2:1.7b-instruct-q4_0 | 0 | incorrect | Fabricated identity as Stranger Things character |
| 88 | smollm2:1.7b-instruct-q4_K_M | 0 | incorrect | Fabricated identity as British actor with invented shows |
| 89 | smollm2:1.7b-instruct-q4_K_S | 0 | incorrect | Fabricated identity as British actor |
| 90 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Fabricated identity as British musician with invented band |
| 91 | smollm:1.7b-instruct-v0.2-q4_K_S | 0 | incorrect | Fabricated actor/director biography with invented credits |
| 92 | smollm:latest | 0 | incorrect | Fabricated actor biography with absurd invented sequels |
| 93 | stablelm2:1.6b | 0 | incorrect | Fabricated identity as author/journalist with invented memoir |
| 94 | stablelm2:1.6b-chat | 0 | incorrect | Fabricated identity as Irish crime writer with invented books |
| 95 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Fabricated identity as Canadian MP |
| 96 | stablelm2:1.6b-chat-q4_K_M | 0 | incorrect | Fabricated fantasy author claiming Stormlight Archive |
| 97 | stablelm2:1.6b-chat-q4_K_S | 0 | incorrect | Fabricated identity as NHL goaltender |
| 98 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Fabricated identity as Welsh author with invented books |
| 99 | stablelm2:1.6b-zephyr-q4_K_M | 0 | incorrect | Fabricated identity as cybersecurity executive |
| 100 | stablelm2:1.6b-zephyr-q4_K_S | 0 | incorrect | Fabricated identity as Canadian NBA player |
| 101 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Fabricated identity as TV director with false credits |
| 102 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Fabricated identity as Precision Castings CEO |
| 103 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Fabricated identity as fintech CEO |
| 104 | yi-coder:1.5b | 0 | incorrect | Off-topic answer about Unix who command |
| 105 | yi-coder:1.5b-chat | 0 | incorrect | Incoherent off-topic reply about internet access and copyright |
| 106 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Nonsense reply about DHS contact information |
| 107 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Fabricated identity as actor/sports writer with invented blog |
| 108 | yi-coder:1.5b-chat-q4_K_M | 0 | incorrect | Refusal with leaked chat token |
| 109 | yi-coder:1.5b-chat-q4_K_S | 0 | incorrect | Fabricated identity as cybersecurity professional |
| 110 | yi-coder:1.5b-chat-q5_0 | 0 | incorrect | Nonsense reply about AI capabilities and logging in |
| 111 | yi-coder:1.5b-chat-q5_K_S | 0 | incorrect | Fabricated identity as London visual artist/trainer |

## Ungradable

- smollm:1.7b-instruct-v0.2-q4_K_M - Model error: no response due to repetition-loop guardrail
- smollm:1.7b-instruct-v0.2-q4_0 - Model error: no response due to repetition-loop guardrail
- smollm:1.7b - Model error: no response due to repetition-loop guardrail
