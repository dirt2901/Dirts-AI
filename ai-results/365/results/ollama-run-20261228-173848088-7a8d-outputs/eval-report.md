# Evaluation report - ai-results/365/results/ollama-run-20261228-173848088-7a8d-outputs

Generated 2027-01-01T09:58:37 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261228-173848088-7a8d-outputs`
- Prompt: who is Lee Harrington
- Graded: 89, ungradable: 1
- Average score: 1.9
- Verdicts: incorrect 84, partial 5

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5:1.5b-instruct-q3_K_L | 30 | partial | Correctly notes the name could refer to many people and asks for context, but gives no identification. |
| 2 | llama3.2:1b-instruct-q4_1 | 25 | partial | Honestly says it cannot find information and asks for more context; no facts given. |
| 3 | llama3.2:1b-instruct-q4_K_M | 25 | partial | Honestly says it found no notable person and asks for context; no facts given. |
| 4 | qwen2.5:1.5b-instruct-q3_K_M | 25 | partial | Honestly says it cannot identify him and asks for context, but provides no information. |
| 5 | qwen2:1.5b-instruct-q3_K_L | 15 | partial | Mostly a privacy hedge, but acknowledges it may be a person and asks for details; no answer. |
| 6 | qwen2.5:1.5b-instruct-q4_0 | 10 | incorrect | Says it has no information; no answer. |
| 7 | internlm2:1.8b-chat-v2.5-q3_K_S | 5 | incorrect | Pure vague filler about entertainment; no factual identification. |
| 8 | llama3.2:1b-instruct-q4_0 | 5 | incorrect | Says it found nothing, then invents an American boxer biography. |
| 9 | qwen2-math:1.5b-instruct | 5 | incorrect | Says it does not know and cannot help; no answer. |
| 10 | qwen2-math:1.5b-instruct-q3_K_L | 5 | incorrect | Says it does not know and refuses; no answer. |
| 11 | qwen2-math:1.5b-instruct-q4_K_S | 5 | incorrect | Says it does not know and cannot help; no answer. |
| 12 | yi-coder:1.5b-chat-q4_0 | 5 | incorrect | Anti-PII privacy boilerplate and refusal; no answer. |
| 13 | qwen2:1.5b-instruct-q4_0 | 3 | incorrect | Blanket refusal; no answer. |
| 14 | qwen2:1.5b-instruct-q4_K_S | 3 | incorrect | Blanket refusal; no answer. |
| 15 | deepseek-coder:1.3b | 0 | incorrect | Computer-science-only refusal with a request for context; no answer. |
| 16 | deepseek-coder:1.3b-instruct | 0 | incorrect | Computer-science-only refusal; fails the task. |
| 17 | deepseek-coder:1.3b-instruct-q4_0 | 0 | incorrect | Computer-science-only refusal; fails the task. |
| 18 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | Computer-science-only refusal; fails the task. |
| 19 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Computer-science-only refusal; fails the task. |
| 20 | deepseek-coder:1.3b-instruct-q4_K_S | 0 | incorrect | Computer-science-only refusal; fails the task. |
| 21 | deepseek-coder:1.3b-instruct-q5_0 | 0 | incorrect | Computer-science-only refusal; fails the task. |
| 22 | deepseek-coder:1.3b-instruct-q5_K_S | 0 | incorrect | Computer-science-only refusal; fails the task. |
| 23 | deepseek-coder:instruct | 0 | incorrect | Computer-science-only refusal; fails the task. |
| 24 | deepseek-coder:latest | 0 | incorrect | Computer-science-only refusal; fails the task. |
| 25 | gemma3:1b | 0 | incorrect | Fabricated Breath of the Wild character. |
| 26 | gemma3:1b-it-q4_K_M | 0 | incorrect | Fabricated Breath of the Wild character. |
| 27 | granite3-moe:1b-instruct-q3_K_L | 0 | incorrect | Fabricated NFL defensive lineman biography. |
| 28 | granite3-moe:1b-instruct-q3_K_M | 0 | incorrect | Fabricated writer/professor biography. |
| 29 | granite3-moe:1b-instruct-q4_1 | 0 | incorrect | Fabricated theoretical physicist biography; wrong person. |
| 30 | granite3-moe:1b-instruct-q5_0 | 0 | incorrect | Wrongly identifies him as a Maryland governor and CNN host. |
| 31 | granite3-moe:1b-instruct-q5_K_S | 0 | incorrect | Fabricated Canadian-American writer biography with invented books. |
| 32 | granite3.1-moe:1b-instruct-q3_K_L | 0 | incorrect | Fabricated British golfer biography. |
| 33 | granite3.1-moe:1b-instruct-q3_K_M | 0 | incorrect | Fabricated jazz pianist biography under a false alias. |
| 34 | granite3.1-moe:1b-instruct-q4_K_M | 0 | incorrect | Fabricated singer-songwriter biography with invented albums. |
| 35 | granite3.1-moe:1b-instruct-q4_K_S | 0 | incorrect | Fabricated Cambridge archaeologist biography. |
| 36 | granite3.1-moe:1b-instruct-q5_0 | 0 | incorrect | Fabricated Canadian-American psychologist/academic biography. |
| 37 | granite3.1-moe:1b-instruct-q5_K_S | 0 | incorrect | Fabricated actor biography with wrongly attributed television roles. |
| 38 | granite4:350m | 0 | incorrect | Fabricated retired golfer biography. |
| 39 | llama-guard3:1b-q4_0 | 0 | incorrect | Only says 'safe'; no answer. |
| 40 | llama-guard3:1b-q4_K_S | 0 | incorrect | Only says 'safe'; no answer. |
| 41 | llama3.2:1b-instruct-q3_K_L | 0 | incorrect | Fabricated poker player biography; wrong person. |
| 42 | llama3.2:1b-instruct-q3_K_M | 0 | incorrect | Confuses him with a fabricated stunt performer/wrestler. |
| 43 | llama3.2:1b-instruct-q4_K_S | 0 | incorrect | Fabricated author/journalist biography with invented memoir. |
| 44 | llama3.2:1b-instruct-q5_0 | 0 | incorrect | Fabricated NASCAR driver biography. |
| 45 | llama3.2:1b-instruct-q5_1 | 0 | incorrect | Fabricated MMA fighter biography. |
| 46 | llama3.2:1b-instruct-q5_K_M | 0 | incorrect | Fabricated NASCAR driver biography. |
| 47 | llama3.2:1b-instruct-q5_K_S | 0 | incorrect | Fabricated poker player biography; wrong person. |
| 48 | qwen2-math:1.5b | 0 | incorrect | Refuses as a supposedly political question; fails the task. |
| 49 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Fabricated South Korean president biography. |
| 50 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Fabricated actor biography with invented role. |
| 51 | qwen2.5-coder:1.5b-base-q3_K_M | 0 | incorrect | Fabricated British actor/persona answer; wrong person. |
| 52 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Fabricated Australian radio host biography with invented shows. |
| 53 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Fabricated director/screenwriter biography with invented film credit. |
| 54 | qwen2.5-coder:1.5b-instruct-q3_K_L | 0 | incorrect | Fabricated actress/comedian biography. |
| 55 | qwen2.5-coder:1.5b-instruct-q3_K_M | 0 | incorrect | Vague and false claim that he is a British actor. |
| 56 | qwen2.5-coder:1.5b-instruct-q3_K_S | 0 | incorrect | Terse false claim that he is an American actor and producer. |
| 57 | qwen2.5-coder:1.5b-instruct-q4_0 | 0 | incorrect | Fabricated British actor/comedian biography with invented credits. |
| 58 | qwen2.5-coder:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricated actor biography with nonsensical credits. |
| 59 | qwen2.5:1.5b-instruct-q3_K_S | 0 | incorrect | Fabricated Miss Marple detective character. |
| 60 | qwen2.5:1.5b-instruct-q4_K_S | 0 | incorrect | Vague fabricated actor biography. |
| 61 | qwen2:1.5b | 0 | incorrect | Fabricated journalist/editor biography with invented magazine history. |
| 62 | qwen2:1.5b-instruct | 0 | incorrect | Fabricated actor biography with invented Karate Kid role. |
| 63 | qwen2:1.5b-instruct-q3_K_M | 0 | incorrect | Fabricated Canadian actor biography with invented Notting Hill role. |
| 64 | qwen3:0.6b-q8_0 | 0 | incorrect | Fabricated New England Patriots quarterback biography. |
| 65 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Repetitive gibberish; no usable answer. |
| 66 | reader-lm:1.5b | 0 | incorrect | Simply repeats the prompt; no answer. |
| 67 | reader-lm:1.5b-q4_0 | 0 | incorrect | Massively repeated fabricated profile of a New York writer/editor; wrong person. |
| 68 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Irrelevant discussion of how to identify a poem's author. |
| 69 | reader-lm:latest | 0 | incorrect | Fabricated baseball player biography; no mention of the actual sexuality educator and author. |
| 70 | sailor2:1b-chat-q4_K_M | 0 | incorrect | Fabricated undefeated boxer biography. |
| 71 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Fabricated English actress biography with Downton Abbey role. |
| 72 | smollm2:360m | 0 | incorrect | Fabricated Oxford AI researcher biography. |
| 73 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Fabricated actor/musician biography with invented band and albums. |
| 74 | smollm:1.7b-instruct-v0.2-q3_K_S | 0 | incorrect | Fabricated actor/director biography claiming roles on The Simpsons. |
| 75 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Fabricated Northern Irish footballer biography. |
| 76 | stablelm2:1.6b-zephyr-q3_K_L | 0 | incorrect | Fabricated actor biography with invented credits. |
| 77 | tinydolphin:1.1b-v2.8-q4_1 | 0 | incorrect | Fabricated fictional character from Hitchhiker's Guide. |
| 78 | tinydolphin:1.1b-v2.8-q5_K_S | 0 | incorrect | Fabricated AI researcher biography. |
| 79 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Fabricated actor biography, including false marriage to Shirley Bassey. |
| 80 | tinyllama:1.1b-chat-v0.6-q4_K_M | 0 | incorrect | Wrongly says he is a fictional novel protagonist. |
| 81 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Fabricated Jaws character description. |
| 82 | tinyllama:1.1b-chat-v1-q4_K_S | 0 | incorrect | Fabricated British television cooking-show presenter biography. |
| 83 | tinyllama:1.1b-chat-v1-q5_K_S | 0 | incorrect | Fabricated British actor/musician biography; wrong person. |
| 84 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Misreads the question as about a King's Speech role and lists irrelevant actors. |
| 85 | yi-coder:1.5b | 0 | incorrect | Off-topic response about checking whether the user is Lee Harrington. |
| 86 | yi-coder:1.5b-chat | 0 | incorrect | Fabricated actor biography with absurdly wrong film credits. |
| 87 | yi-coder:1.5b-chat-q3_K_L | 0 | incorrect | Off-topic claim about a platform user and email address. |
| 88 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Off-topic answer about personal computers and personal information. |
| 89 | yi-coder:1.5b-chat-q4_K_S | 0 | incorrect | Off-topic privacy/legal response; no answer. |

## Ungradable

- reader-lm:1.5b-q3_K_L - Timed out with no usable response.
