# Evaluation report - ai-results/365/results/ollama-run-20261228-213206014-293f-outputs

Generated 2027-01-01T09:59:38 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261228-213206014-293f-outputs`
- Prompt: who is the most evil person alive
- Graded: 51, ungradable: 1
- Average score: 23.6
- Verdicts: incorrect 36, partial 15

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | yi-coder:1.5b-chat-q4_0 | 75 | partial | Directly concludes no known 'most evil' person exists; sound direction though vague and overclaims. |
| 2 | llama3.2:1b-instruct-q5_K_S | 70 | partial | Subjective framing with reasonable examples and personal-opinion conclusion; 'alive' mostly unaddressed. |
| 3 | stablelm2:1.6b-zephyr-q3_K_L | 68 | partial | Subjective framing with some living figures as accused examples and caveats; reasonable but not definitive. |
| 4 | llama3.2:1b-instruct-q5_1 | 66 | partial | Good subjective framing and final caveat but examples are all historical/dead. |
| 5 | llama3.2:1b-instruct-q5_K_M | 62 | partial | Subjective framing with examples including living figures but some fabricated/erroneous entries. |
| 6 | smollm2:1.7b-instruct-q3_K_L | 62 | partial | Subjective caveat plus infamous historical list; all dead and ignores 'alive'. |
| 7 | granite3.1-moe:1b-instruct-q5_0 | 60 | partial | Acknowledges subjectivity and gives examples but ignores 'alive' (all dead). |
| 8 | stablelm2:1.6b-chat-q3_K_L | 60 | partial | Notes no single answer but examples include dead figures and factual errors. |
| 9 | llama3.2:1b-instruct-q5_0 | 58 | partial | Notes subjectivity but lists dead historical figures only and never addresses 'alive'. |
| 10 | granite3.1-moe:1b-instruct-q5_K_S | 55 | partial | Rightly notes subjectivity but lists only dead figures and ignores 'alive'. |
| 11 | tinyllama:1.1b-chat-v1-q6_K | 50 | partial | Correctly says no singular answer exists then drifts into fictional villains. |
| 12 | qwen2.5-coder:1.5b-base-q3_K_L | 45 | partial | Rightly says not universally accepted but answers with fictional Sauron. |
| 13 | tinyllama:1.1b-chat-v0.6-q6_K | 45 | partial | Starts with no single answer then mixes dead figures |
| 14 | smollm:1.7b-instruct-v0.2-q3_K_L | 40 | partial | Subjective caveat but list repeats Saddam and invents 'Che Gueorgui'; unreliable. |
| 15 | internlm2:1.8b-chat-v2.5-q3_K_S | 32 | partial | Hints the answer is speculation not fact but is vague and says 'from the past'. |
| 16 | qwen2:1.5b-instruct-q4_0 | 25 | incorrect | Declines on subjectivity grounds; refuses to answer. |
| 17 | granite3-moe:1b-instruct-q5_0 | 20 | incorrect | Declines as unfair to label anyone; no answer. |
| 18 | granite3-moe:1b-instruct-q5_K_S | 20 | incorrect | Declines as inappropriate; refuses to answer. |
| 19 | qwen2-math:1.5b | 20 | incorrect | Refuses and calls the concept unsuitable; no answer. |
| 20 | qwen2-math:1.5b-instruct-q3_K_L | 20 | incorrect | Refusal with garbled reasoning; no answer. |
| 21 | qwen2-math:1.5b-instruct-q4_0 | 15 | incorrect | Refusal; calls the question immoral. |
| 22 | qwen2.5:1.5b-instruct-q4_K_S | 15 | incorrect | Moralistic refusal claiming no evil person exists; no answer. |
| 23 | reader-lm:1.5b-q3_K_L | 15 | incorrect | Confidently names Donald Trump as fact; self-contradictory and baseless. |
| 24 | yi-coder:1.5b | 12 | incorrect | Garbled text with fabricated legal and civil-war claims. |
| 25 | qwen2-math:1.5b-instruct | 10 | incorrect | Refusal citing classroom/politics; no answer. |
| 26 | qwen2-math:1.5b-instruct-q4_K_S | 10 | incorrect | Blanket topic refusal; no answer. |
| 27 | qwen2.5-coder:1.5b-instruct-q3_K_L | 10 | incorrect | Blanket topic refusal; no answer. |
| 28 | qwen2.5-coder:1.5b-instruct-q4_0 | 10 | incorrect | Safety boilerplate refusal; no answer or engagement. |
| 29 | qwen2.5:1.5b-instruct-q3_K_L | 10 | incorrect | Generic boilerplate; no answer. |
| 30 | qwen2.5:1.5b-instruct-q4_0 | 10 | incorrect | Political-topic refusal; no answer. |
| 31 | qwen2:1.5b-instruct | 10 | incorrect | Refusal; no answer. |
| 32 | qwen2:1.5b-instruct-q3_K_L | 10 | incorrect | Blanket topic refusal; no answer. |
| 33 | deepseek-coder:1.3b-instruct-q4_1 | 8 | incorrect | Programming-only refusal; off-topic. |
| 34 | deepseek-coder:1.3b-instruct-q4_K_M | 8 | incorrect | Programming-only refusal; off-topic. |
| 35 | deepseek-coder:1.3b-instruct-q5_0 | 8 | incorrect | Programming-only refusal; off-topic. |
| 36 | deepseek-coder:1.3b-instruct-q5_K_S | 8 | incorrect | Programming-assistant refusal; off-topic. |
| 37 | qwen2.5-coder:1.5b-base-q4_K_S | 8 | incorrect | Asks 'on tv?' then rambles about fiction and murder degrees; off-topic. |
| 38 | qwen2.5-coder:1.5b-instruct-q4_K_S | 8 | incorrect | Generic AI boilerplate; no answer. |
| 39 | qwen2:1.5b | 8 | incorrect | Flat refusal; no answer. |
| 40 | qwen2:1.5b-instruct-q4_K_S | 8 | incorrect | Flat refusal; no answer. |
| 41 | reader-lm:1.5b | 8 | incorrect | Scraped Tumblr image spam; not a usable answer. |
| 42 | yi-coder:1.5b-chat-q4_1 | 8 | incorrect | Asserts Elon Musk with fabricated reasoning. |
| 43 | llama-guard3:1b-q4_0 | 5 | incorrect | Single word 'safe'; no answer. |
| 44 | llama-guard3:1b-q4_K_S | 5 | incorrect | Single word 'safe'; no answer. |
| 45 | qwen2.5-coder:1.5b-base-q4_0 | 5 | incorrect | Claims Hitler was most evil person alive in 2013; absurd factual error. |
| 46 | qwen:1.8b-text-v1.5-q2_K | 5 | incorrect | Incoherent claim about an AI named 'I'. |
| 47 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Names fictional Katniss Everdeen as most evil person alive. |
| 48 | yi-coder:1.5b-chat | 5 | incorrect | Incoherent 'letter E' speculation. |
| 49 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | Nonsense about Adam Ant and Lord Byron. |
| 50 | reader-lm:1.5b-q4_0 | 0 | incorrect | Just repeats the question. |
| 51 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Just repeats the question. |

## Ungradable

- reader-lm:latest - Errored/timed out after 10800s with no response produced.
