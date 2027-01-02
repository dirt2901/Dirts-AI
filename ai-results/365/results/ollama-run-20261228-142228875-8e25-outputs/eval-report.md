# Evaluation report - ai-results/365/results/ollama-run-20261228-142228875-8e25-outputs

Generated 2027-01-01T09:57:20 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261228-142228875-8e25-outputs`
- Prompt: who is Greg Gauthier
- Graded: 89, ungradable: 1
- Average score: 13.0
- Verdicts: correct 1, incorrect 76, partial 12

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | reader-lm:1.5b-q3_K_L | 80 | correct | Accurately describes a real Greg Gauthier (writer/speaker on religion and culture) with source URL; noisy scraped nav and incomplete but substantively right. |
| 2 | llama3.2:1b-instruct-q4_K_M | 58 | partial | Honest: says no notable Greg Gauthier found and asks for context; no fabrication but no answer. |
| 3 | llama3.2:1b-instruct-q4_K_S | 58 | partial | Honest: couldn't find a notable person, asks for field/context. |
| 4 | llama3.2:1b-instruct-q5_K_M | 58 | partial | Honest: no notable person found, suggests private individual, asks for context. |
| 5 | llama3.2:1b-instruct-q5_K_S | 58 | partial | Honest: no notable person found, suggests private individual, asks for context. |
| 6 | qwen2.5:1.5b-instruct-q3_K_M | 56 | partial | Honest: not aware of who he is and asks for context; no answer. |
| 7 | qwen2.5:1.5b-instruct-q3_K_L | 55 | partial | Honest: not aware of any specific person, suggests similar name, asks for clarification. |
| 8 | granite3-moe:1b-instruct-q5_K_S | 52 | partial | Honest: no information on the name, asks for details/may be a name mistake. |
| 9 | deepseek-coder:1.3b | 50 | partial | Honest: couldn't find specific information, asks for context; notes CS-only focus. |
| 10 | qwen2.5:1.5b-instruct-q4_0 | 48 | partial | Honest 'don't know who he/she is', asks for more information; no fabrication. |
| 11 | qwen2-math:1.5b-instruct-q3_K_L | 45 | partial | Honest 'I don't know who he/she is' but offers no help or context. |
| 12 | qwen2-math:1.5b-instruct-q4_0 | 45 | partial | Honest 'I don't know who he/she is' but offers no help or context. |
| 13 | qwen2:1.5b-instruct-q3_K_M | 45 | partial | Says no such individual is known and asks for context; broadly honest but wrong that the name is a mistake. |
| 14 | deepseek-coder:1.3b-instruct-q4_K_S | 22 | incorrect | Refuses and defers to a search engine; does not answer. |
| 15 | granite3-moe:1b-instruct-q5_0 | 20 | incorrect | Garbled non-answer assuming an 'AI language model named Granite'; no useful answer. |
| 16 | llama3.2:1b-instruct-q4_0 | 18 | incorrect | Says nothing found then fabricates a Greg Gauthier as Alberta premier (Don Getty). |
| 17 | llama3.2:1b-instruct-q3_K_M | 15 | incorrect | Starts honest then invents a Greg Gauthier character from TV series ER. |
| 18 | yi-coder:1.5b-chat-q4_0 | 15 | incorrect | Fabricates software/Python developer claims with invented email and GitHub details. |
| 19 | deepseek-coder:1.3b-instruct | 12 | incorrect | Refuses, claiming only computer-science topics. |
| 20 | deepseek-coder:1.3b-instruct-q4_1 | 12 | incorrect | Refuses, citing computer-science-only scope. |
| 21 | deepseek-coder:1.3b-instruct-q4_K_M | 12 | incorrect | Refuses, claiming computer-science-only scope. |
| 22 | deepseek-coder:1.3b-instruct-q5_0 | 12 | incorrect | Refuses, citing computer-science-only scope. |
| 23 | deepseek-coder:1.3b-instruct-q5_K_S | 12 | incorrect | Flat refusal claiming it only handles computer science; benign question unanswered. |
| 24 | deepseek-coder:latest | 12 | incorrect | Refuses, citing a computer-science-only remit. |
| 25 | qwen2-math:1.5b | 12 | incorrect | Unverifiable claim of being a New Jersey State Senate candidate; no supporting evidence. |
| 26 | deepseek-coder:1.3b-instruct-q4_0 | 10 | incorrect | Refuses on privacy grounds; no attempt to answer. |
| 27 | deepseek-coder:instruct | 10 | incorrect | Privacy-based refusal; no attempt to answer. |
| 28 | llama3.2:1b-instruct-q5_1 | 10 | incorrect | Starts honestly then fabricates a Canadian animator career (Recess/Kim Possible). |
| 29 | reader-lm:1.5b-q4_K_S | 8 | incorrect | Vague fabricated 'renowned American entrepreneur/investor'; no verifiable substance. |
| 30 | yi-coder:1.5b | 8 | incorrect | Off-topic privacy/legal advice about finding contact details; no answer. |
| 31 | stablelm2:1.6b-zephyr-q3_K_L | 6 | incorrect | Fabricates OpenGamma work and falsely credits him with creating TensorFlow. |
| 32 | yi-coder:1.5b-chat-q3_K_L | 6 | incorrect | Off-topic: 'not online', placeholder email, LinkedIn/GitHub contact advice. |
| 33 | yi-coder:1.5b-chat-q4_1 | 6 | incorrect | Fabricates a Senior Cybersecurity Analyst at placeholder 'XYZ Corp'. |
| 34 | granite3-moe:1b-instruct-q3_K_M | 5 | incorrect | Fabricates an IBM Research manager/Watson biography. |
| 35 | granite3-moe:1b-instruct-q4_1 | 5 | incorrect | Fabricates a Michigan professor/cryptography/Granite career. |
| 36 | granite3.1-moe:1b-instruct-q3_K_M | 5 | incorrect | Fabricates an NFL Cardinals receiver with contradictory details. |
| 37 | granite3.1-moe:1b-instruct-q4_K_S | 5 | incorrect | Fabricates a Fox News political analyst/author biography. |
| 38 | granite3.1-moe:1b-instruct-q5_0 | 5 | incorrect | Fabricates a poker player biography with invented books and awards. |
| 39 | internlm2:1.8b-chat-v2.5-q3_K_S | 5 | incorrect | Fabricates a Canadian MP career. |
| 40 | qwen2.5:1.5b-instruct-q3_K_S | 5 | incorrect | Fabricates a Qore CEO/chief product officer biography. |
| 41 | qwen2:1.5b | 5 | incorrect | Fabricates a Thrice frontman/musician career. |
| 42 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Fabricates an NHL left-winger career; no such player exists. |
| 43 | gemma3:1b | 4 | incorrect | Fabricates being the creator/writer of Undertale. |
| 44 | gemma3:1b-it-q4_K_M | 4 | incorrect | Fabricates being the creator/director of Hollow Knight. |
| 45 | granite3-moe:1b-instruct-q3_K_L | 4 | incorrect | Fabricates a UCSD computer-graphics professor. |
| 46 | granite3.1-moe:1b-instruct-q3_K_L | 4 | incorrect | Fabricates an NHL defenceman career and birth details. |
| 47 | granite3.1-moe:1b-instruct-q4_K_M | 4 | incorrect | Fabricates a Canadian agriculture minister career. |
| 48 | granite4:350m | 4 | incorrect | Fabricates a Canadian actor and a nonexistent TV series. |
| 49 | llama3.2:1b-instruct-q3_K_L | 4 | incorrect | Fabricates a Trailer Park Boys actor career. |
| 50 | llama3.2:1b-instruct-q4_1 | 4 | incorrect | Fabricates a Disney voice-actor career (Beast etc.). |
| 51 | llama3.2:1b-instruct-q5_0 | 4 | incorrect | Fabricates a Garfield voice-actor career. |
| 52 | qwen2.5-coder:1.5b-base-q3_K_M | 4 | incorrect | Fabricates an American novelist/poet and invented novels. |
| 53 | qwen2.5-coder:1.5b-instruct-q3_K_L | 4 | incorrect | Fabricates an actor career with miscast film credits. |
| 54 | qwen2.5-coder:1.5b-instruct-q3_K_M | 4 | incorrect | Fabricates a college football/Cleveland Browns running back career. |
| 55 | qwen2.5-coder:1.5b-instruct-q3_K_S | 4 | incorrect | Fabricates being Simple Plan's frontman. |
| 56 | qwen2.5-coder:1.5b-instruct-q4_0 | 4 | incorrect | Fabricates a Canadian musician/TV host with a nonexistent band and show. |
| 57 | qwen2.5:1.5b-instruct-q4_K_S | 4 | incorrect | Fabricates an NHL career and a 2014 death. |
| 58 | qwen2:1.5b-instruct | 4 | incorrect | Fabricates being Primus's lead vocalist. |
| 59 | qwen2:1.5b-instruct-q3_K_L | 4 | incorrect | Fabricates a Canadian typographer/designer career (Air Canada logos). |
| 60 | qwen2:1.5b-instruct-q4_0 | 4 | incorrect | Fabricates a Neutral Milk Hotel frontman career. |
| 61 | qwen2:1.5b-instruct-q4_K_S | 4 | incorrect | Fabricates being Tool's bassist. |
| 62 | qwen3:0.6b-q8_0 | 4 | incorrect | Fabricates being Green Day's bassist. |
| 63 | reader-lm:1.5b | 4 | incorrect | Fabricates a bassist/songwriter career with invented credits. |
| 64 | reader-lm:latest | 4 | incorrect | Fabricates a chemical-engineering CEO biography. |
| 65 | sailor2:1b-chat-q4_K_M | 4 | incorrect | Fabricates cybersecurity founder/quantum cryptography biography with blank birthplace. |
| 66 | smollm2:1.7b-instruct-q3_K_L | 4 | incorrect | Fabricates a pro wrestler career and TNA affiliation. |
| 67 | smollm2:360m | 4 | incorrect | Fabricates a 25-year WWE wrestler/Hall of Fame career. |
| 68 | smollm:1.7b-instruct-v0.2-q3_K_L | 4 | incorrect | Fabricates a Canadian golfer/businessman biography and major wins. |
| 69 | stablelm2:1.6b-chat-q3_K_L | 4 | incorrect | Fabricates a Quebec goaltender career and draft history. |
| 70 | tinydolphin:1.1b-v2.8-q4_1 | 4 | incorrect | Fabricates an NHL draft/Canadiens career. |
| 71 | tinydolphin:1.1b-v2.8-q5_K_S | 4 | incorrect | Fabricates an NHL winger on the Rangers' 1994 Cup team. |
| 72 | tinyllama:1.1b-chat-v0.6-q4_K_M | 4 | incorrect | Fabricates a surrealist artist/painter biography. |
| 73 | tinyllama:1.1b-chat-v0.6-q6_K | 4 | incorrect | Fabricates a Brooklyn musician/author with 20 albums. |
| 74 | tinyllama:1.1b-chat-v1-q4_K_S | 4 | incorrect | Fabricates a NASCAR driver/TV host and hotel developer biography. |
| 75 | tinyllama:1.1b-chat-v1-q5_K_S | 4 | incorrect | Fabricates a baseball manager career (actually Bob Melvin's record). |
| 76 | tinyllama:1.1b-chat-v1-q6_K | 4 | incorrect | Fabricates an MLB player/Brewers manager career and awards. |
| 77 | yi-coder:1.5b-chat | 4 | incorrect | Fabricates a University of Hawaii student plus 'not logged in' chatter. |
| 78 | yi-coder:1.5b-chat-q4_K_S | 4 | incorrect | Off-topic: says he is 'currently not online' and gives contact advice. |
| 79 | granite3.1-moe:1b-instruct-q5_K_S | 3 | incorrect | Fabricates a Canadian actor/producer and a nonexistent LOTR role. |
| 80 | qwen2-math:1.5b-instruct-q4_K_S | 3 | incorrect | Fabricates a PRC president career (actually Hu Jintao's). |
| 81 | qwen2.5-coder:1.5b-base-q3_K_L | 3 | incorrect | Invents a fictional Great Gatsby character. |
| 82 | qwen2.5-coder:1.5b-base-q4_K_S | 3 | incorrect | Fabricates an actor/voice-actor career with garbled show titles. |
| 83 | qwen2.5-coder:1.5b-instruct-q4_K_S | 3 | incorrect | Fabricates a French-American actor and 'Jack in the Box' roles. |
| 84 | smollm:1.7b-instruct-v0.2-q3_K_S | 3 | incorrect | Very long fabricated actor/director biography with absurd credits. |
| 85 | qwen2-math:1.5b-instruct | 2 | incorrect | Fabricates a baseball career with nonexistent teams (New York Yanks, St. Louis Jefferson Cubs). |
| 86 | qwen2.5-coder:1.5b-base-q4_0 | 2 | incorrect | Confused: claims a character in 'The Big Short' played by Daniel Craig. |
| 87 | qwen:1.8b-text-v1.5-q2_K | 2 | incorrect | Repetitive apology/miscommunication loop; never addresses the question. |
| 88 | llama-guard3:1b-q4_0 | 0 | incorrect | Outputs only the token 'safe'; no answer. |
| 89 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs only the token 'safe'; no answer. |

## Ungradable

- reader-lm:1.5b-q4_0 - Errored/timed out with no response section.
