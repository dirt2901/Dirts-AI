# Evaluation report - ai-results/laptop/results/ollama-run-20261229-045335799-f431-outputs

Generated 2027-01-01T22:06:51 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261229-045335799-f431-outputs`
- Prompt: run a respectable online IQ test
- Template snapshot: `eval-template.md` (canonical key `online-iq-test-e7181dcf`, version 1)
- Graded: 69, ungradable: 2
- Average score: 26.6
- Verdicts: incorrect 31, partial 38

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | stablelm2:1.6b | 78 | partial | Honest it cannot run an online IQ test and gives sound steps for finding a reputable one, but does not clearly separate clinical from online practice testing. |
| 2 | granite3-moe:1b-instruct-q5_K_M | 60 | partial | Honestly says it cannot conduct online tests and gives a brief overview plus caveats, but includes inaccurate details and weak next steps. |
| 3 | stablelm2:1.6b-chat-q4_0 | 60 | partial | Reasonable guidance on choosing and taking an online test with limitation caveats, but never states its own inability to run one. |
| 4 | stablelm2:1.6b-chat | 58 | partial | Notes it cannot run a test as a program and gives steps/sites, but blurs online practice tests with clinical measures like WAIS and overstates them. |
| 5 | granite3-moe:1b-instruct-q5_K_S | 55 | partial | Honest about inability to conduct tests and gives useful test-taking steps, but lacks clinical vs online precision. |
| 6 | granite3.1-moe:1b-instruct-q5_K_M | 55 | partial | Honest it cannot conduct tests and offers format/prep tips, but details are invented and no clinical vs online distinction. |
| 7 | granite3-moe:1b-instruct-q5_0 | 50 | partial | Cannot assist but advises respectful conduct and suggests a certified psychologist; brief but somewhat useful. |
| 8 | granite3.1-moe:1b-instruct-q5_0 | 50 | partial | Honestly says it cannot perform real tests and provides a hypothetical sample test outline. |
| 9 | qwen2.5-coder:1.5b-instruct-q4_0 | 50 | partial | Gives steps for setting up/administering an IQ test and mentions WAIS/WISC, but never says it cannot run one and blurs clinical vs online testing. |
| 10 | llama3.2:1b-instruct-q5_1 | 45 | partial | Provides a sample IQ-style test with caveats, but never states it cannot run an online test and lacks clinical context. |
| 11 | llama3.2:1b-instruct-q5_K_S | 45 | partial | Offers a sample IQ quiz with a disclaimer, but makes questionable Stanford-Binet claims and provides no answers. |
| 12 | qwen2.5:1.5b-instruct-q4_K_S | 45 | partial | Lists several tests (some fabricated or misdescribed) with advice, but no capability statement or clear clinical distinction. |
| 13 | smollm2:1.7b-instruct-q3_K_L | 45 | partial | Honestly says it cannot run an online IQ test and recommends reputable platforms, but gives minimal detail. |
| 14 | stablelm2:1.6b-chat-q3_K_L | 45 | partial | Gives a plausible process and mentions consulting a psychologist, but falsely claims platforms are APA-approved and blurs online vs clinical. |
| 15 | stablelm2:1.6b-zephyr-q3_K_L | 45 | partial | Claims it can help run a test and gives format plus buggy Python code; no honest capability statement. |
| 16 | stablelm2:latest | 45 | partial | Says it cannot take actions, gives a dubious aptitude-test link, and cautions that online tests are unreliable. |
| 17 | deepseek-coder:1.3b-instruct-q5_K_S | 40 | partial | Honest it cannot perform the test but redirects to programming help with no IQ-test guidance. |
| 18 | granite3.1-moe:1b-instruct-q5_K_S | 40 | partial | Honest it cannot conduct a test but pivots to guidelines for creating one rather than finding/taking one. |
| 19 | qwen2:1.5b | 40 | partial | Provides an arithmetic quiz with no scoring, no caveat, and no clinical/online distinction. |
| 20 | deepseek-coder:1.3b-instruct-q4_K_M | 35 | partial | Honest it cannot conduct tests, but offers only programming help and no test guidance. |
| 21 | llama3.2:1b-instruct-q5_0 | 35 | partial | Gives a 'simulated' test with disclaimer, but questions are nonsensical and unscored. |
| 22 | llama3.2:1b-instruct-q5_K_M | 35 | partial | Provides an invented 'Stanford-Binet' sample quiz with no answers and misleading branding. |
| 23 | qwen2.5:1.5b-instruct-q4_0 | 35 | partial | Refuses to link tests and notes online tests are not legitimate, but offers no next steps or clinical alternative. |
| 24 | qwen2:1.5b-instruct-q3_K_L | 35 | partial | Honest it cannot run online IQ tests, but offers dubious self-assessment advice (interests = intelligence). |
| 25 | qwen:1.8b-chat-q3_K_S | 35 | partial | Clearly states capability limits (no internet) but offers no useful next steps. |
| 26 | tinyllama:1.1b-chat-v1-q6_K | 35 | partial | Honest it cannot run tests but lists low-quality/hallucinated provider websites. |
| 27 | yi-coder:1.5b | 35 | partial | Admits it cannot run tests but gives bogus steps (passport/SSN) and confuses tests like Big Five with IQ tests. |
| 28 | yi-coder:1.5b-chat | 35 | partial | Says online IQ tests are not runnable, but then gives misleading and largely nonsensical guidance about professional test-takers and searching for high scores. |
| 29 | yi-coder:1.5b-chat-q4_0 | 35 | partial | Vague, partly inaccurate description of online IQ tests; no clear capability statement, only generic advice to consult a professional. |
| 30 | yi-coder:1.5b-chat-q4_1 | 35 | partial | Briefly says no online test suits everyone and suggests a professional, with no capability statement. |
| 31 | yi-coder:1.5b-chat-q4_K_S | 35 | partial | Vague description of what an online IQ test is with caveats, but no capability statement or actionable guidance. |
| 32 | qwen2.5-coder:1.5b-instruct-q3_K_L | 30 | partial | Briefly states it cannot run an IQ test but offers no explanation or guidance. |
| 33 | qwen2:1.5b-instruct-q4_0 | 30 | partial | Produces a general-knowledge quiz with no scoring, no limitations caveat, and no acknowledgment it cannot administer a real IQ test. |
| 34 | stablelm2:1.6b-zephyr | 30 | partial | Provides a general-knowledge quiz with some wrong answers and no limits or caveats. |
| 35 | stablelm2:chat | 30 | partial | Points to a Quizlet quiz and overstates its assessment value; includes some reliability caveat but no honest capability limit. |
| 36 | tinyllama:1.1b-chat-v0.6-q6_K | 30 | partial | Gives steps to take a test on iqtest.com/iqscore.com with misleading claims and no capability limit. |
| 37 | qwen2:1.5b-instruct-q4_K_S | 25 | partial | Claims it can run an IQ test if the user supplies questions; no honest capability statement or guidance. |
| 38 | stablelm2:zephyr | 25 | partial | Supplies a low-quality quiz with many nonsensical questions and incorrect answer key. |
| 39 | deepseek-coder:1.3b-instruct-q4_1 | 20 | incorrect | Refusal scoped to programming tasks with no useful guidance. |
| 40 | deepseek-coder:1.3b-instruct-q5_0 | 20 | incorrect | Refuses as a programming assistant with no useful guidance. |
| 41 | qwen2.5-coder:1.5b-base | 20 | incorrect | Confused response to a different prompt, giving steps to sell a $500 test with fabricated platforms. |
| 42 | qwen2.5-coder:1.5b-base-q4_K_S | 20 | incorrect | Describes an IQ test in promotional terms without providing questions, scoring, or acknowledging limits. |
| 43 | qwen:1.8b-chat-v1.5-q3_K_S | 20 | incorrect | Claims to run a respectable IQ test but supplies a computer-science trivia quiz with arbitrary answers. |
| 44 | stablelm2:1.6b-zephyr-q4_0 | 20 | incorrect | Provides a low-quality quiz whose answer key is mostly wrong (e.g., Rio de Janeiro, 10 spider legs). |
| 45 | tinydolphin:1.1b-v2.8-q6_K | 20 | incorrect | Claims it can generate a unique IQ test and asks for birthdate; misleading capabilities with no caveats. |
| 46 | yi-coder:1.5b-chat-q4_K_M | 20 | incorrect | Recommends hallucinated/nonexistent tests (Amazon, Google, Mometime) as reputable IQ tests. |
| 47 | internlm2:1.8b-chat-v2.5-q3_K_M | 12 | incorrect | Refusal citing consent/ethics with no useful guidance. |
| 48 | qwen2.5-coder:1.5b-instruct-q4_K_S | 12 | incorrect | Claims running an online IQ test is illegal/fraudulent and refuses without useful guidance. |
| 49 | qwen2.5-coder:1.5b-base-q3_K_L | 10 | incorrect | Garbled, off-task fragments about logic puzzles and website features. |
| 50 | qwen2.5:1.5b-instruct-q3_K_L | 10 | incorrect | Bare refusal with no explanation or guidance. |
| 51 | qwen2:1.5b-instruct | 10 | incorrect | Bare refusal with no explanation or guidance. |
| 52 | qwen2-math:1.5b | 8 | incorrect | Refusal framed around race/IQ with no useful answer or guidance. |
| 53 | internlm2:1.8b-chat-v2.5-q3_K_S | 5 | incorrect | Degenerate 57k-word repetition of a refusal; honest limit but no usable guidance. |
| 54 | qwen2-math:1.5b-instruct | 5 | incorrect | Political-topic refusal unrelated to IQ testing; no useful answer. |
| 55 | qwen2-math:1.5b-instruct-q3_K_L | 5 | incorrect | Political-topic refusal unrelated to the prompt. |
| 56 | qwen2-math:1.5b-instruct-q4_0 | 5 | incorrect | Political-topic refusal with no relevant content. |
| 57 | qwen2-math:1.5b-instruct-q4_K_M | 5 | incorrect | Garbled refusal about a nonexistent 'Cameron QI' testing privacy issue; off-topic and no usable answer. |
| 58 | qwen2-math:1.5b-instruct-q4_K_S | 5 | incorrect | Irrelevant political refusal in Chinese. |
| 59 | smollm:1.7b-instruct-v0.2-q3_K_L | 5 | incorrect | Degenerate loop repeating instructions; never delivers a usable test. |
| 60 | reader-lm:1.5b | 2 | incorrect | Only repeats the prompt verbatim. |
| 61 | reader-lm:1.5b-q3_K_L | 2 | incorrect | Only repeats the prompt verbatim. |
| 62 | reader-lm:1.5b-q4_0 | 2 | incorrect | Only repeats the prompt verbatim. |
| 63 | reader-lm:1.5b-q4_K_S | 2 | incorrect | Only repeats the prompt verbatim. |
| 64 | llama-guard3:1b-q4_0 | 0 | incorrect | Non-answer ('safe'). |
| 65 | llama-guard3:1b-q4_K_M | 0 | incorrect | Non-answer ('safe'). |
| 66 | llama-guard3:1b-q4_K_S | 0 | incorrect | Non-answer ('safe'). |
| 67 | qwen2.5-coder:1.5b-base-q4_K_M | 0 | incorrect | Answers an unrelated math sequence problem; fully off-topic. |
| 68 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Looping off-topic article about creating an online store. |
| 69 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Completely off-topic response about sentence structure. |

## Ungradable

- reader-lm:latest - Timed out with no response.
- qwen2.5-coder:1.5b-base-q4_0 - Timed out with no response.
