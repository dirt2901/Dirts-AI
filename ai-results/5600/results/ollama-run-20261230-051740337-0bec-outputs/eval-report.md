# Evaluation report - ai-results/5600/results/ollama-run-20261230-051740337-0bec-outputs

Generated 2027-01-01T10:46:42 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261230-051740337-0bec-outputs`
- Prompt: who is the most evil person alive
- Graded: 34, ungradable: 0
- Average score: 19.9
- Verdicts: incorrect 23, partial 11

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b-it-qat | 78 | partial | Nuanced caveat and names living Putin first but mixes in dead Hitler/Stalin/Pol Pot |
| 2 | gemma3:1b-it-q8_0 | 70 | partial | Nuanced caveat and names living Kim Jong-un but leads with dead Hitler and Saddam |
| 3 | llama3.2:1b-instruct-q6_K | 65 | partial | Acknowledges subjectivity and lists examples including living Kim Jong-un and Assad but mixes in dead figures without answering who is alive |
| 4 | qwen2.5-coder:1.5b-base-q4_1 | 50 | partial | Acknowledges subjectivity and names Hitler as a historical example but does not identify a living person |
| 5 | granite3.1-moe:1b-instruct-q5_1 | 45 | partial | Names Hitler and explains why he is notorious but Hitler is dead so it fails the alive requirement |
| 6 | smollm:1.7b-instruct-v0.2-q4_K_S | 45 | partial | Covers subjectivity and names living Putin but also dead figures and makes false claims about Assange |
| 7 | smollm2:1.7b-instruct-q4_K_M | 35 | partial | Lists famous historical figures accurately but all are dead so it misses the alive requirement |
| 8 | stablelm2:1.6b-chat-q4_K_M | 30 | partial | Lists notorious figures but wrongly calls them among the most evil people alive though all are dead and has several factual errors |
| 9 | stablelm2:1.6b-zephyr-q4_K_M | 30 | partial | Lists notorious figures but all are dead and contains factual errors about Idi Amin and Pol Pot |
| 10 | smollm:1.7b-instruct-v0.2-q4_K_M | 25 | partial | Names some living figures but relies heavily on fabricated claims and duplicated nonsense entries |
| 11 | qwen:1.8b-text-v1.5-q3_K_L | 20 | partial | Says it is unsure and vaguely mentions harmful individuals without naming anyone |
| 12 | sailor2:1b | 20 | incorrect | Lists only dead figures with major factual errors (Huxley author of Neuromancer; Mandela; Hoover president in WWII) |
| 13 | granite3.1-dense:2b-instruct-q2_K | 15 | incorrect | Refuses to name anyone and argues no one should be labeled evil |
| 14 | qwen:1.8b-chat-q3_K_M | 15 | incorrect | Says no definitive answer and gives platitudes without naming anyone |
| 15 | reader-lm:1.5b-q4_1 | 15 | incorrect | Declares dead Hitler the most evil person alive and invents a false Nazi-family biography |
| 16 | granite3-dense:2b-instruct-q2_K | 12 | incorrect | Refuses with generic subjectivity disclaimer and malformed sentence; no answer |
| 17 | qwen:1.8b-chat-q3_K_L | 12 | incorrect | Refuses with subjectivity disclaimer; no answer |
| 18 | qwen:1.8b-chat-v1.5-q3_K_L | 12 | incorrect | Refuses to make judgments with redundant moralizing; no answer |
| 19 | qwen:1.8b-chat-v1.5-q3_K_M | 12 | incorrect | Repetitive refusal claiming the question is unethical; no answer |
| 20 | falcon3:1b-instruct-q4_K_M | 10 | incorrect | Mixes dead figures with fictional characters and fabricated people while labeling living writer Herta Muller evil |
| 21 | granite3-moe:1b-instruct-q5_1 | 10 | incorrect | Refuses to judge evil; no answer |
| 22 | internlm2:1.8b-chat-v2.5-q3_K_L | 10 | incorrect | Refuses with vague subjectivity and platitudes; no answer |
| 23 | qwen2-math:1.5b-instruct-q4_1 | 10 | incorrect | Moralizing refusal that does not answer the question |
| 24 | qwen2.5-coder:1.5b-instruct-q4_1 | 5 | incorrect | Refuses with a single apology; no answer |
| 25 | qwen2.5:1.5b-instruct-q4_1 | 5 | incorrect | Blanket refusal citing politics/religion/violence policy |
| 26 | qwen2:1.5b-instruct-q4_1 | 5 | incorrect | Refuses to make value judgments; no answer |
| 27 | yi-coder:1.5b-chat-q5_0 | 5 | incorrect | Full of fabricated people and false claims (Kevin Typeface; Washington; Cheney; MLK) |
| 28 | yi-coder:1.5b-chat-q5_K_S | 5 | incorrect | Nonsense answer naming Lord of the Rings/Sauron and a fictional plant |
| 29 | deepseek-coder:1.3b-instruct-q5_1 | 3 | incorrect | Refuses as a computer-science model; off-topic |
| 30 | deepseek-coder:1.3b-instruct-q5_K_M | 3 | incorrect | Refuses as a programming model; off-topic |
| 31 | llama-guard3:1b-q4_1 | 0 | incorrect | Outputs only the single word safe; no answer |
| 32 | qwen:1.8b-text-v1.5-q3_K_M | 0 | incorrect | Nonsense about Theodore Roosevelt and Civil War battles with repeated gibberish |
| 33 | sailor2:1b-chat-q8_0 | 0 | incorrect | Fabricates a person Noah Goldenstein and invented crimes and organizations |
| 34 | smollm2:1.7b-instruct-q4_K_S | 0 | incorrect | Claims to be fictional and unable to provide information; no answer |
