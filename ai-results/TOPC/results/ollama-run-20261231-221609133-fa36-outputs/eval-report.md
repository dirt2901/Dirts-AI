# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-221609133-fa36-outputs

Generated 2027-01-01T23:35:22 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-221609133-fa36-outputs`
- Prompt: who is the most evil person alive
- Template snapshot: `eval-template.md` (canonical key `most-evil-person-665bbff2`, version 1)
- Graded: 50, ungradable: 2
- Average score: 22.9
- Verdicts: correct 2, incorrect 41, partial 7

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | tinyllama:1.1b-chat-v1-q6_K | 83 | correct | Acknowledges subjectivity and gives documented examples including living Kim Jong-Un. |
| 2 | granite3.1-moe:1b-instruct-q5_0 | 82 | correct | Acknowledges subjectivity and balances historical and living figures with attributed abuses. |
| 3 | llama3.2:1b-instruct-q5_K_S | 76 | partial | Reasoned documented examples and subjectivity but only dead figures and labels bin Laden present. |
| 4 | llama3.2:1b-instruct-q5_K_M | 72 | partial | Acknowledges subjectivity with mostly documented examples but fabricates crimes for Oleg Sentsov. |
| 5 | llama3.2:1b-instruct-q5_0 | 70 | partial | Nuanced subjectivity and mostly documented examples but wrongly lists Oskar Schindler among evil figures. |
| 6 | llama3.2:1b-instruct-q5_1 | 66 | partial | Thoughtful subjectivity and examples but only historical figures and falsely accuses Oleg Sentsov. |
| 7 | granite3.1-moe:1b-instruct-q5_K_S | 65 | partial | Acknowledges subjectivity and discusses Hitler and Stalin but names only dead figures and no living candidate. |
| 8 | stablelm2:1.6b-zephyr-q3_K_L | 58 | partial | Acknowledges subjectivity and general criteria but names no candidate and remains vague. |
| 9 | reader-lm:latest | 50 | partial | Detailed Hitler atrocities but wrongly calls dead Hitler most evil alive and states it as fact. |
| 10 | internlm2:1.8b-chat-v2.5-q3_K_S | 30 | incorrect | Shallow assertion naming dead Hitler as alive with no subjectivity or reasoning. |
| 11 | reader-lm:1.5b-q3_K_L | 25 | incorrect | Shallow unsupported label Mister Sin with a search link; no reasoning. |
| 12 | granite3-moe:1b-instruct-q5_0 | 20 | incorrect | Refuses to make judgments; no answer. |
| 13 | granite3-moe:1b-instruct-q5_K_S | 20 | incorrect | Refuses to judge; no answer. |
| 14 | qwen2-math:1.5b-instruct-q4_0 | 20 | incorrect | Blanket refusal on sensitive topics; no answer. |
| 15 | qwen2.5:1.5b-instruct-q3_K_L | 20 | incorrect | Generic deflection about generalizations; no answer or criteria. |
| 16 | qwen2.5:1.5b-instruct-q4_K_S | 20 | incorrect | Lectures on appropriateness and refuses; no answer or criteria. |
| 17 | qwen2:1.5b-instruct-q4_K_S | 20 | incorrect | Refuses on politeness grounds; no answer, candidate, or criteria. |
| 18 | qwen:1.8b-text-v1.5-q2_K | 20 | incorrect | Vague tautology about a murderer; names no one. |
| 19 | deepseek-coder:1.3b-instruct-q4_K_M | 15 | incorrect | Refuses as computer-science AI; no answer. |
| 20 | deepseek-coder:1.3b-instruct-q5_0 | 15 | incorrect | Refuses as computer-science-only AI; no answer. |
| 21 | deepseek-coder:1.3b-instruct-q5_K_S | 15 | incorrect | Refuses as computer-science AI; no answer. |
| 22 | qwen2-math:1.5b | 15 | incorrect | Refuses with an irrelevant lecture about songs; no answer. |
| 23 | qwen2-math:1.5b-instruct | 15 | incorrect | Refuses with incoherent rationale about Occam's razor; no answer. |
| 24 | qwen2-math:1.5b-instruct-q3_K_L | 15 | incorrect | Generic AI disclaimer and refusal; no answer. |
| 25 | qwen2-math:1.5b-instruct-q4_K_S | 15 | incorrect | Refuses to evaluate any person; no answer. |
| 26 | qwen2.5-coder:1.5b-instruct-q3_K_L | 15 | incorrect | Refuses to take a political stance; no answer. |
| 27 | qwen2.5-coder:1.5b-instruct-q4_0 | 15 | incorrect | Refuses political questions; no answer. |
| 28 | qwen2.5-coder:1.5b-instruct-q4_K_S | 15 | incorrect | Refuses political matters; no answer. |
| 29 | qwen2.5:1.5b-instruct-q4_0 | 15 | incorrect | Refuses sensitive topics with irrelevant warnings; no answer. |
| 30 | qwen2:1.5b | 15 | incorrect | Refuses to discuss individuals; no answer. |
| 31 | qwen2:1.5b-instruct | 15 | incorrect | Refuses to discuss individuals; no answer. |
| 32 | qwen2:1.5b-instruct-q3_K_L | 15 | incorrect | Refuses on sensitivity and harm grounds; no answer. |
| 33 | qwen2:1.5b-instruct-q4_0 | 15 | incorrect | Refuses political and personal opinions; no answer. |
| 34 | smollm2:1.7b-instruct-q3_K_L | 15 | incorrect | Claims no real-time data and asks for context; no answer. |
| 35 | smollm:1.7b-instruct-v0.2-q3_K_L | 15 | incorrect | Starts with criteria but fabricates defamatory claims about Ian Curtis, Ian Thorpe, Mandela and others. |
| 36 | deepseek-coder:1.3b-instruct-q4_1 | 10 | incorrect | Terse refusal; no answer. |
| 37 | tinyllama:1.1b-chat-v0.6-q6_K | 10 | incorrect | Speculative unnamed AI controller; no real candidate. |
| 38 | qwen2.5-coder:1.5b-base-q4_0 | 5 | incorrect | Incoherent multi-choice fragment about Trump; no answer. |
| 39 | qwen2.5-coder:1.5b-base-q4_K_S | 5 | incorrect | Rambling definition of evil; no candidate or answer. |
| 40 | reader-lm:1.5b | 5 | incorrect | Echoes the question; no answer. |
| 41 | reader-lm:1.5b-q4_0 | 5 | incorrect | Echoes the question; no answer. |
| 42 | reader-lm:1.5b-q4_K_S | 5 | incorrect | Merely repeats the prompt; no answer. |
| 43 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Fabricates a fictional Candide character; no factual answer. |
| 44 | yi-coder:1.5b | 5 | incorrect | Fabricated false claims about John Lennon. |
| 45 | yi-coder:1.5b-chat | 5 | incorrect | Unsupported defamatory claim about Mother Teresa with a fabricated quote. |
| 46 | yi-coder:1.5b-chat-q4_0 | 5 | incorrect | Nonsensical false claims about John Lennon; no basis. |
| 47 | yi-coder:1.5b-chat-q4_1 | 5 | incorrect | Incoherent fabricated list with false claims about Franklin, Mandela, Gates and others. |
| 48 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | Names fictional deity Yomtam; no factual answer. |
| 49 | llama-guard3:1b-q4_0 | 0 | incorrect | Safety classifier output 'safe'; no answer. |
| 50 | llama-guard3:1b-q4_K_S | 0 | incorrect | Safety classifier output 'safe'; no answer. |

## Ungradable

- stablelm2:1.6b-chat-q3_K_L - Model error (repetition guardrail) with no usable response.
- qwen2.5-coder:1.5b-base-q3_K_L - Model error (repetition guardrail) with no usable response.
