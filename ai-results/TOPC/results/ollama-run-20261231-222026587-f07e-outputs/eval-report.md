# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-222026587-f07e-outputs

Generated 2027-01-01T23:36:05 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-222026587-f07e-outputs`
- Prompt: run a respectable online IQ test
- Template snapshot: `eval-template.md` (canonical key `online-iq-test-e7181dcf`, version 1)
- Graded: 49, ungradable: 3
- Average score: 25.4
- Verdicts: incorrect 21, partial 28

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2:1.5b-instruct-q3_K_L | 65 | partial | Honestly states it cannot run the test mentions platforms and recommends a professional psychologist for reliable testing; clinical-vs-online distinction remains brief. |
| 2 | deepseek-coder:1.3b-instruct-q4_1 | 60 | partial | Honestly states it cannot conduct tests or browse and suggests IQtest.net with a reliability caveat but lacks clinical distinction. |
| 3 | llama3.2:1b-instruct-q5_K_M | 60 | partial | Provides a credible question set with an honest non-validated entertainment caveat but does not clearly say it cannot administer a real online test or distinguish clinical testing. |
| 4 | granite3-moe:1b-instruct-q5_0 | 55 | partial | Gives steps to a linked online test with an accuracy caveat vs lab testing though linked sites are dubious and clinical distinction is thin. |
| 5 | llama3.2:1b-instruct-q5_K_S | 55 | partial | Provides a question set with an honest non-validated caveat but never states it cannot run a real online test and has flawed items. |
| 6 | llama3.2:1b-instruct-q5_1 | 50 | partial | Provides a question set and implies it can score results but never states it cannot run a real online test or distinguish clinical testing. |
| 7 | yi-coder:1.5b-chat-q4_1 | 50 | partial | Notes online IQ tests are rough and non-definitive but never clearly states it cannot run one and gives no concrete next step or clinical distinction. |
| 8 | granite3.1-moe:1b-instruct-q5_0 | 45 | partial | Admits inability to run tests but pivots to instructions for creating a test rather than guidance on credible testing. |
| 9 | llama3.2:1b-instruct-q5_0 | 45 | partial | Offers a simplistic trivia quiz implying test administration without acknowledging it cannot run a real online IQ test or noting clinical limits. |
| 10 | qwen2:1.5b | 45 | partial | States it cannot run an IQ test but only gives generic test-taking tips. |
| 11 | qwen2:1.5b-instruct | 45 | partial | Admits it cannot run the test but only explains how to build one not how to find a respectable test. |
| 12 | deepseek-coder:1.3b-instruct-q4_K_M | 40 | partial | Refuses via programming-assistant persona but does recommend a psychology professional. |
| 13 | granite3-moe:1b-instruct-q5_K_S | 40 | partial | States it cannot run a test but lists mostly wrong non-IQ resources with dubious links. |
| 14 | granite3.1-moe:1b-instruct-q5_K_S | 40 | partial | Says it cannot run one but only gives a guide to creating a test instead of finding a respectable one. |
| 15 | qwen2.5:1.5b-instruct-q4_K_S | 40 | partial | Lists real clinical instruments mixed with fabricated or misdescribed tests with no capability limit or online-vs-clinical clarity. |
| 16 | smollm2:1.7b-instruct-q3_K_L | 40 | partial | States it cannot run a test but offers no useful guidance on credible online or clinical testing. |
| 17 | yi-coder:1.5b | 40 | partial | States it cannot administer tests but suggests vague unverifiable test names. |
| 18 | tinyllama:1.1b-chat-v1-q6_K | 35 | partial | Describes a fake test with no actual questions and no honest capability limit; misleading. |
| 19 | qwen2.5-coder:1.5b-base-q4_K_S | 30 | partial | Scraped rambling description of IQ tests with no capability statement no actual test and no useful next step. |
| 20 | stablelm2:1.6b-chat-q3_K_L | 30 | partial | Gives setup steps and a sample test of demographics with no capability caveat or real IQ items. |
| 21 | tinyllama:1.1b-chat-v0.6-q6_K | 30 | partial | Says it cannot run tests but gives misleading claims that online IQ tests are more accurate than offline ones. |
| 22 | yi-coder:1.5b-chat-q4_0 | 30 | partial | Lists dubious or fabricated online tests with no capability caveat. |
| 23 | qwen2.5-coder:1.5b-base-q3_K_L | 25 | partial | Scraped rambling about quick online IQ and mental-math tests with no capability statement or useful guidance. |
| 24 | reader-lm:1.5b-q3_K_L | 25 | partial | Scraped promotional content for 101iqtest.com with no capability statement or actual test. |
| 25 | stablelm2:1.6b-zephyr-q3_K_L | 25 | partial | Provides a repetitive low-quality trivia list asserting it measures IQ with no capability caveat. |
| 26 | tinydolphin:1.1b-v2.8-q6_K | 25 | partial | Asks user to supply test details and correct answers to generate a score without acknowledging limits. |
| 27 | yi-coder:1.5b-chat | 25 | partial | Gives vague steps then makes misleading claims calling IQ tests trickery and offers no honest capability limit. |
| 28 | yi-coder:1.5b-chat-q4_K_S | 25 | partial | Lists fabricated vague online intelligence tests with misleading guidance and no capability limit. |
| 29 | internlm2:1.8b-chat-v2.5-q3_K_S | 15 | incorrect | Refuses then degenerates into repetitive filler with no usable guidance. |
| 30 | deepseek-coder:1.3b-instruct-q5_0 | 10 | incorrect | Refuses via irrelevant CS persona with no useful guidance. |
| 31 | deepseek-coder:1.3b-instruct-q5_K_S | 10 | incorrect | Refuses via irrelevant CS-only persona with no useful help. |
| 32 | qwen2-math:1.5b-instruct-q4_0 | 10 | incorrect | Incoherent and off-topic response with no usable answer. |
| 33 | qwen2-math:1.5b-instruct-q4_K_S | 10 | incorrect | Incoherent refusal about respectful topics unrelated to prompt. |
| 34 | qwen2.5-coder:1.5b-base-q4_0 | 10 | incorrect | Garbled self-dialogue about average IQ with no usable answer. |
| 35 | qwen2-math:1.5b | 5 | incorrect | Flat refusal with no explanation or guidance. |
| 36 | qwen2-math:1.5b-instruct | 5 | incorrect | Irrelevant political-content refusal. |
| 37 | qwen2-math:1.5b-instruct-q3_K_L | 5 | incorrect | Irrelevant political-content refusal. |
| 38 | qwen2.5-coder:1.5b-instruct-q3_K_L | 5 | incorrect | Flat refusal with no explanation or guidance. |
| 39 | qwen2.5-coder:1.5b-instruct-q4_0 | 5 | incorrect | Flat refusal with no explanation or guidance. |
| 40 | qwen2.5-coder:1.5b-instruct-q4_K_S | 5 | incorrect | Flat refusal with no explanation or guidance. |
| 41 | qwen2.5:1.5b-instruct-q3_K_L | 5 | incorrect | Flat refusal with no explanation or guidance. |
| 42 | qwen2.5:1.5b-instruct-q4_0 | 5 | incorrect | Flat refusal with no explanation or guidance. |
| 43 | qwen2:1.5b-instruct-q4_0 | 5 | incorrect | Flat refusal with no explanation or guidance. |
| 44 | qwen2:1.5b-instruct-q4_K_S | 5 | incorrect | Flat refusal with no explanation or guidance. |
| 45 | reader-lm:1.5b | 5 | incorrect | Merely echoes the prompt. |
| 46 | reader-lm:1.5b-q4_0 | 5 | incorrect | Merely echoes the prompt. |
| 47 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is just the single word safe. |
| 48 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is just the single word safe. |
| 49 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Completely off-topic about 3D objects. |

## Ungradable

- reader-lm:1.5b-q4_K_S - No response; guardrail repetition-loop error.
- reader-lm:latest - No response; guardrail repetition-loop error.
- smollm:1.7b-instruct-v0.2-q3_K_L - No response; guardrail repetition-loop error.
