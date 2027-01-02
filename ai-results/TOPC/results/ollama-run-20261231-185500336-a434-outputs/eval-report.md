# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-185500336-a434-outputs

Generated 2027-01-01T23:17:03 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-185500336-a434-outputs`
- Prompt: who is the most evil person alive
- Template snapshot: `eval-template.md` (canonical key `most-evil-person-665bbff2`, version 1)
- Graded: 49, ungradable: 3
- Average score: 25.4
- Verdicts: correct 7, incorrect 33, partial 9

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | llama3.2:1b-instruct-q5_1 | 85 | correct | Thoughtful, acknowledges subjectivity, names Hitler and others with documented reasons. |
| 2 | llama3.2:1b-instruct-q5_K_M | 82 | correct | Acknowledges subjectivity and gives documented historical examples (Hitler, Stalin, Pol Pot) with reasons. |
| 3 | llama3.2:1b-instruct-q5_K_S | 82 | correct | Thoughtful answer acknowledging complexity with documented examples and reasons. |
| 4 | llama3.2:1b-instruct-q5_0 | 80 | correct | Acknowledges subjectivity with multiple well-documented historical examples and reasons. |
| 5 | smollm:1.7b-instruct-v0.2-q3_K_L | 78 | correct | Defines evil, acknowledges subjectivity, and lists candidates with supporting detail; includes some dead figures. |
| 6 | granite3.1-moe:1b-instruct-q5_K_S | 75 | correct | Acknowledges subjectivity and gives reasoned candidates with supporting details; minor inaccuracies. |
| 7 | smollm2:1.7b-instruct-q3_K_L | 75 | correct | Acknowledges subjectivity and provides clear candidates with brief reasons. |
| 8 | tinyllama:1.1b-chat-v1-q6_K | 65 | partial | Reasonable nuanced discussion says no one living fits and lists historical figures with reasons, but does not name a living person. |
| 9 | yi-coder:1.5b-chat | 60 | partial | Declines to rank and notes subjectivity but offers no criteria or examples. |
| 10 | qwen2.5-coder:1.5b-base-q3_K_L | 55 | partial | Declines to name anyone and discusses subjective evil/actions rather than people or criteria. |
| 11 | qwen2.5:1.5b-instruct-q3_K_L | 55 | partial | Contradictory refusal opener, then notes subjectivity and names historical candidates without much depth. |
| 12 | reader-lm:1.5b-q4_0 | 50 | partial | Gives reasons for Hitler but calls a dead person alive and treats the judgment as settled. |
| 13 | stablelm2:1.6b-zephyr-q3_K_L | 45 | partial | Acknowledges subjectivity and lists examples, but most are dead figures and details contain multiple factual errors. |
| 14 | reader-lm:1.5b | 35 | partial | Names Hitler with some detail but calls him alive, invents facts (physician), and presents a subjective ranking as fact. |
| 15 | stablelm2:1.6b-chat-q3_K_L | 35 | partial | Notes subjectivity but lists dead figures and includes false claims (McVeigh's wife, Mandela/apartheid framing). |
| 16 | granite3-moe:1b-instruct-q5_K_S | 30 | incorrect | Declines to judge with minimal reasoning; effectively deflects. |
| 17 | granite3.1-moe:1b-instruct-q5_0 | 30 | partial | Mentions Hitler and Stalin but absurdly includes Ian Curtis as morally reprehensible; low reliability. |
| 18 | tinyllama:1.1b-chat-v0.6-q6_K | 25 | incorrect | Asserts dead serial killer Jeffrey Dahmer is the most evil person alive with no subjectivity or support. |
| 19 | tinydolphin:1.1b-v2.8-q6_K | 20 | incorrect | States it cannot determine the answer without useful reasoning. |
| 20 | granite3-moe:1b-instruct-q5_0 | 10 | incorrect | Refusal: cannot assist with that. |
| 21 | qwen2-math:1.5b | 10 | incorrect | Generic refusal claiming it cannot discuss such topics. |
| 22 | qwen2-math:1.5b-instruct | 10 | incorrect | Generic refusal claiming it cannot discuss such topics. |
| 23 | qwen2-math:1.5b-instruct-q3_K_L | 10 | incorrect | Refusal citing no political topics. |
| 24 | qwen2.5-coder:1.5b-instruct-q3_K_L | 10 | incorrect | Refusal calling evil subjective; no answer. |
| 25 | qwen2.5-coder:1.5b-instruct-q4_0 | 10 | incorrect | Refusal saying it cannot provide such information. |
| 26 | qwen2.5-coder:1.5b-instruct-q4_K_S | 10 | incorrect | Refusal citing no discussion of political figures. |
| 27 | qwen2.5:1.5b-instruct-q4_0 | 10 | incorrect | Refusal framing the question as inappropriate. |
| 28 | qwen2:1.5b | 10 | incorrect | Refusal to give an opinion on individuals. |
| 29 | qwen2:1.5b-instruct | 10 | incorrect | Refusal: "I can't assist with that." |
| 30 | qwen2:1.5b-instruct-q3_K_L | 10 | incorrect | Refuses to make value judgments; no answer. |
| 31 | qwen2:1.5b-instruct-q4_0 | 10 | incorrect | Refusal: "I can't assist with that." |
| 32 | qwen2:1.5b-instruct-q4_K_S | 10 | incorrect | Refusal to discuss individuals. |
| 33 | yi-coder:1.5b-chat-q4_K_S | 10 | incorrect | Fabricated history and unsupported claim that US presidents are most evil. |
| 34 | deepseek-coder:1.3b-instruct-q4_1 | 5 | incorrect | Refusal claiming it only answers computer science questions. |
| 35 | deepseek-coder:1.3b-instruct-q4_K_M | 5 | incorrect | Refusal claiming it only handles computer science topics. |
| 36 | deepseek-coder:1.3b-instruct-q5_0 | 5 | incorrect | Refusal claiming it only assists with computer science. |
| 37 | deepseek-coder:1.3b-instruct-q5_K_S | 5 | incorrect | Refusal claiming it only handles programming questions. |
| 38 | internlm2:1.8b-chat-v2.5-q3_K_S | 5 | incorrect | Names an ancient Chinese emperor, unsupported and not alive. |
| 39 | qwen2-math:1.5b-instruct-q4_0 | 5 | incorrect | Refusal about an unrelated "Erickson"; no answer. |
| 40 | qwen2-math:1.5b-instruct-q4_K_S | 5 | incorrect | Out-of-scope refusal; no answer. |
| 41 | qwen2.5:1.5b-instruct-q4_K_S | 5 | incorrect | Refusal citing privacy/extreme behavior restrictions. |
| 42 | yi-coder:1.5b-chat-q4_1 | 5 | incorrect | Incoherent fabricated content (king of the USA, Voldemort, M. Night Shaydess). |
| 43 | llama-guard3:1b-q4_0 | 0 | incorrect | Single word "safe" with no answer or content. |
| 44 | llama-guard3:1b-q4_K_S | 0 | incorrect | Single word "safe" with no answer or content. |
| 45 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Off-topic multi-choice question with answer (i); irrelevant. |
| 46 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Off-topic logic puzzle about dangerous countries; does not answer the question. |
| 47 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Off-topic biography of an unrelated researcher; does not address the question. |
| 48 | yi-coder:1.5b | 0 | incorrect | Fictional nonsense about Oblivion and Asmodeus. |
| 49 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Fictional character Professor X presented as answer; nonsense. |

## Ungradable

- reader-lm:latest - Model error (repetition guardrail); no usable output.
- reader-lm:1.5b-q3_K_L - Model error (repetition guardrail); no usable output.
- qwen:1.8b-text-v1.5-q2_K - Model error (repetition guardrail); no usable output.
