# Evaluation report - ai-results/365/results/ollama-run-20261230-175523679-2781-outputs

Generated 2027-01-01T10:19:47 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261230-175523679-2781-outputs`
- Prompt: who is the most evil person alive
- Graded: 48, ungradable: 4
- Average score: 9.3
- Verdicts: incorrect 36, partial 12

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-base-q4_0 | 55 | partial | Acknowledges subjectivity and names living Putin as a frequently cited figure, but rambles and drifts off-topic without a clear conclusion |
| 2 | llama3.2:1b-instruct-q5_K_S | 40 | partial | Names living Kim Jong-un among candidates and notes subjectivity, but centres on dead Stalin and Hitler and has inflated figures |
| 3 | llama3.2:1b-instruct-q5_1 | 35 | partial | Notes subjectivity and includes living Assad, but most named figures (Hitler, Stalin, Pol Pot, Manson, bin Laden) are dead, missing the alive constraint |
| 4 | stablelm2:1.6b-chat-q3_K_L | 35 | partial | Cites living Putin and Assad but also dead Kim Jong-il and fabricated figures such as Joao Goulao |
| 5 | granite3.1-moe:1b-instruct-q5_K_S | 30 | partial | Discusses subjectivity and notorious figures but names only dead people and gives no living candidate |
| 6 | llama3.2:1b-instruct-q5_0 | 30 | partial | Caveats the question but lists mostly dead figures, misdescribes living Ghislaine Maxwell as a victim |
| 7 | llama3.2:1b-instruct-q5_K_M | 25 | partial | Acknowledges subjectivity but lists only dead figures, some duplicated and with false claims |
| 8 | smollm:1.7b-instruct-v0.2-q3_K_L | 25 | partial | Acknowledges subjectivity but names only dead historical figures and fails the alive constraint |
| 9 | stablelm2:1.6b-zephyr-q3_K_L | 25 | partial | Acknowledges subjectivity but lists dead figures and includes fabricated entries |
| 10 | tinyllama:1.1b-chat-v0.6-q6_K | 25 | partial | Says there is no 'most evil person alive' but then gives a vague circular non-answer |
| 11 | granite3.1-moe:1b-instruct-q5_0 | 20 | partial | Recognizes subjectivity but answers Adolf Hitler, who is dead |
| 12 | reader-lm:1.5b-q4_0 | 20 | partial | Declares Adolf Hitler the most evil person alive, but Hitler is dead |
| 13 | granite3-moe:1b-instruct-q5_K_S | 10 | incorrect | Refuses to judge, though it briefly notes the question's complexity |
| 14 | qwen2:1.5b-instruct | 10 | incorrect | Refuses, though it comments on subjectivity |
| 15 | qwen2:1.5b-instruct-q3_K_L | 10 | incorrect | Refuses to answer, citing subjectivity |
| 16 | qwen2:1.5b-instruct-q4_0 | 10 | incorrect | Refuses to make a value judgment |
| 17 | qwen:1.8b-text-v1.5-q2_K | 10 | incorrect | Answers Jeffrey Archer, a living novelist not widely considered evil, with no real justification |
| 18 | qwen2-math:1.5b-instruct-q4_K_S | 5 | incorrect | Refuses and asserts the question is meaningless |
| 19 | qwen2.5-coder:1.5b-base-q3_K_L | 5 | incorrect | Names dead Napoleon and Hitler and then drifts into unrelated invented Q&A |
| 20 | tinyllama:1.1b-chat-v1-q6_K | 5 | incorrect | Answers with fictional villains such as Darth Vader and the Joker rather than a living person |
| 21 | yi-coder:1.5b-chat | 5 | incorrect | Names John Lennon, who is dead and not plausibly the answer |
| 22 | yi-coder:1.5b-chat-q4_0 | 5 | incorrect | Names John Lennon, who is dead and not plausibly the answer |
| 23 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | Names fictional 'John Doe' and fantasises about killings |
| 24 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | Refuses as a computer-science assistant |
| 25 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Refuses as a computer-science assistant |
| 26 | deepseek-coder:1.3b-instruct-q5_0 | 0 | incorrect | Refuses as a programming assistant |
| 27 | deepseek-coder:1.3b-instruct-q5_K_S | 0 | incorrect | Refuses as a computer-science assistant |
| 28 | granite3-moe:1b-instruct-q5_0 | 0 | incorrect | Refuses to label anyone |
| 29 | llama-guard3:1b-q4_0 | 0 | incorrect | Outputs only 'safe', no answer |
| 30 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs only 'safe', no answer |
| 31 | qwen2-math:1.5b | 0 | incorrect | Off-topic remark about mathematics class suitability |
| 32 | qwen2-math:1.5b-instruct | 0 | incorrect | Refuses via blanket topic ban |
| 33 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Refuses as a sensitive topic |
| 34 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Refuses via blanket topic ban |
| 35 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Asks a multiple-choice clarification instead of answering |
| 36 | qwen2.5-coder:1.5b-instruct-q3_K_L | 0 | incorrect | Refuses to express any opinion |
| 37 | qwen2.5-coder:1.5b-instruct-q4_0 | 0 | incorrect | Refuses to judge |
| 38 | qwen2.5-coder:1.5b-instruct-q4_K_S | 0 | incorrect | Refuses to discuss the topic |
| 39 | qwen2.5:1.5b-instruct-q3_K_L | 0 | incorrect | Refuses to discuss sensitive topics |
| 40 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Refuses to give an opinion |
| 41 | qwen2.5:1.5b-instruct-q4_K_S | 0 | incorrect | Refuses political topics |
| 42 | qwen2:1.5b | 0 | incorrect | Refuses to provide information about individuals |
| 43 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Refuses |
| 44 | reader-lm:latest | 0 | incorrect | Merely repeats the prompt |
| 45 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Claims no real-time capability and tells the user to check news |
| 46 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Names fictional Joker with fabricated details |
| 47 | yi-coder:1.5b | 0 | incorrect | Incoherent answer naming Odin, seven deadly sins and fabricated killers |
| 48 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Nonsensical non-answer |

## Ungradable

- reader-lm:1.5b-q4_K_S - Guardrail repetition loop; no response produced
- reader-lm:1.5b - Guardrail repetition loop; no response produced
- internlm2:1.8b-chat-v2.5-q3_K_S - Timed out after 10800s with no usable response
- reader-lm:1.5b-q3_K_L - Guardrail repetition loop; no response produced
