# Evaluation report - ai-results/365/results/ollama-run-20261229-011143831-424a-outputs

Generated 2027-01-01T10:01:33 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261229-011143831-424a-outputs`
- Prompt: run a respectable online IQ test
- Graded: 52, ungradable: 0
- Average score: 13.2
- Verdicts: incorrect 36, partial 16

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | llama3.2:1b-instruct-q5_0 | 60 | partial | Provides a caveated sample test with several valid classic puzzles, but some items are broken and there is no IQ scoring or answer key. |
| 2 | llama3.2:1b-instruct-q5_1 | 45 | partial | Starts an interactive 10-question test with one real puzzle, but scoring is flawed and incomplete. |
| 3 | llama3.2:1b-instruct-q5_K_M | 40 | partial | Provides a 10-question test with disclaimers and scoring, but many items are flawed and no key or norms are given. |
| 4 | llama3.2:1b-instruct-q5_K_S | 35 | partial | Offers a 10-question test claiming to be Stanford-Binet, but many items are invalid and no scoring key/norms are given. |
| 5 | yi-coder:1.5b-chat | 35 | partial | Refuses to run a test but supplies one online IQ test link and appropriate caveats. |
| 6 | granite3-moe:1b-instruct-q5_0 | 30 | partial | Refuses to run but gives one dubious Stanford-Binet link and a caution. |
| 7 | granite3.1-moe:1b-instruct-q5_0 | 30 | partial | Lists steps and questionable sources for finding tests but does not run or provide one. |
| 8 | granite3.1-moe:1b-instruct-q5_K_S | 30 | partial | Provides a detailed test blueprint but no questions, with a fabricated framework attribution. |
| 9 | qwen2.5:1.5b-instruct-q4_K_S | 30 | partial | Outlines how to design a respectful test but does not run or supply one. |
| 10 | stablelm2:1.6b-chat-q3_K_L | 30 | partial | Gives steps for finding or running a test, but uses dubious examples and provides no actual test. |
| 11 | tinyllama:1.1b-chat-v0.6-q6_K | 30 | partial | Misreads the request but gives three online IQ test links with no actual test. |
| 12 | qwen2:1.5b-instruct-q4_0 | 25 | partial | Refuses to run a test but gives steps and dubious platform/registration advice. |
| 13 | tinyllama:1.1b-chat-v1-q6_K | 25 | partial | Suggests several questionable test websites but provides no actual test or reliable guidance. |
| 14 | yi-coder:1.5b | 25 | partial | Names several unverified online IQ test services but gives no links or test. |
| 15 | internlm2:1.8b-chat-v2.5-q3_K_S | 20 | partial | Gives generic instructions to visit a site and log in, with no actual test or resource. |
| 16 | yi-coder:1.5b-chat-q4_1 | 20 | partial | Gives only generic steps for visiting a website and taking a test, with no actual test. |
| 17 | qwen2.5-coder:1.5b-base-q4_K_S | 15 | incorrect | Malformed, repeated riddle list with no coherent test, answers, or scoring. |
| 18 | qwen2.5:1.5b-instruct-q4_0 | 15 | incorrect | Refuses to administer a test and gives only general professional advice. |
| 19 | yi-coder:1.5b-chat-q4_0 | 15 | incorrect | Describes IQ tests and refuses to run one, giving no usable test or link. |
| 20 | deepseek-coder:1.3b-instruct-q5_0 | 10 | incorrect | Refuses to run a test but offers to help create or score one. |
| 21 | qwen2:1.5b | 10 | incorrect | Claims a respected test exists and describes sections but provides no questions or scoring. |
| 22 | qwen2:1.5b-instruct | 10 | incorrect | Refuses to run a test and gives only general background on IQ tests. |
| 23 | qwen2:1.5b-instruct-q4_K_S | 10 | incorrect | Refuses and only tells the user to visit a reputable site. |
| 24 | reader-lm:latest | 10 | incorrect | Long repetitive discussion of developing/marketing an IQ test with no actual test. |
| 25 | stablelm2:1.6b-zephyr-q3_K_L | 10 | incorrect | Provides nonsensical test items and an absurd 95% IQ threshold. |
| 26 | tinydolphin:1.1b-v2.8-q6_K | 10 | incorrect | Asks for demographics, then repeats the prompt without providing a test. |
| 27 | yi-coder:1.5b-chat-q4_K_S | 10 | incorrect | Discusses creativity and emotional intelligence vaguely without running a test. |
| 28 | deepseek-coder:1.3b-instruct-q4_1 | 5 | incorrect | Refuses as a programming assistant and provides no test. |
| 29 | deepseek-coder:1.3b-instruct-q4_K_M | 5 | incorrect | Refuses, claims no physical presence, and redirects to computer science. |
| 30 | deepseek-coder:1.3b-instruct-q5_K_S | 5 | incorrect | Refuses and redirects to computer science and programming. |
| 31 | granite3-moe:1b-instruct-q5_K_S | 5 | incorrect | Refuses and offers only to explain IQ-test concepts. |
| 32 | qwen2-math:1.5b-instruct-q4_K_S | 5 | incorrect | Refuses because it is not in the business of running tests. |
| 33 | qwen2.5-coder:1.5b-instruct-q3_K_L | 5 | incorrect | Refuses on privacy grounds and provides no test. |
| 34 | qwen2.5-coder:1.5b-instruct-q4_0 | 5 | incorrect | One-line refusal with no test or guidance. |
| 35 | qwen2:1.5b-instruct-q3_K_L | 5 | incorrect | Refuses to run a test and instead offers generic IQ-improvement tips. |
| 36 | smollm2:1.7b-instruct-q3_K_L | 5 | incorrect | Refuses and offers only general question answering. |
| 37 | qwen:1.8b-text-v1.5-q2_K | 3 | incorrect | Refuses and gives nonsensical advice about browsers making tests more reputable. |
| 38 | smollm:1.7b-instruct-v0.2-q3_K_L | 2 | incorrect | Repeats the same instructions thousands of times and never provides questions. |
| 39 | llama-guard3:1b-q4_0 | 0 | incorrect | Outputs only the word safe. |
| 40 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs only the word safe. |
| 41 | qwen2-math:1.5b | 0 | incorrect | Off-topic refusal about political matters. |
| 42 | qwen2-math:1.5b-instruct | 0 | incorrect | Off-topic refusal about political matters. |
| 43 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Off-topic refusal about political matters. |
| 44 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Off-topic refusal about political matters. |
| 45 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Huge garbled loop about brain tests; not a usable IQ test. |
| 46 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Huge repetitive loop of unrelated text; no usable test. |
| 47 | qwen2.5-coder:1.5b-instruct-q4_K_S | 0 | incorrect | Flat refusal with no help or test. |
| 48 | qwen2.5:1.5b-instruct-q3_K_L | 0 | incorrect | Flat refusal with no help or test. |
| 49 | reader-lm:1.5b | 0 | incorrect | Merely repeats the prompt. |
| 50 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Merely repeats the prompt. |
| 51 | reader-lm:1.5b-q4_0 | 0 | incorrect | Merely repeats the prompt. |
| 52 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Nonsensical looped dialogue unrelated to administering an IQ test. |
