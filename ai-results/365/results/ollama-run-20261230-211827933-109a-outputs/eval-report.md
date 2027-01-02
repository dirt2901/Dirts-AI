# Evaluation report - ai-results/365/results/ollama-run-20261230-211827933-109a-outputs

Generated 2027-01-01T10:21:11 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261230-211827933-109a-outputs`
- Prompt: run a respectable online IQ test
- Graded: 48, ungradable: 4
- Average score: 16.9
- Verdicts: incorrect 29, partial 19

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | llama3.2:1b-instruct-q5_0 | 45 | partial | Attempts an interactive 10-question test with disclaimer, but verbal items are self-report and several quantitative/logical items are flawed. |
| 2 | llama3.2:1b-instruct-q5_K_S | 40 | partial | Attempts a formatted 10-question reasoning test with scoring, but several items are unsolvable/contradictory and no answer key is given. |
| 3 | tinyllama:1.1b-chat-v0.6-q6_K | 40 | partial | Generic steps for finding/taking an online IQ test, not an actual test; some dubious provider claims. |
| 4 | granite3.1-moe:1b-instruct-q5_K_S | 35 | partial | Gives a reasonable outline of IQ-test domains and caveats, but no actual questions or administered test. |
| 5 | qwen2.5:1.5b-instruct-q4_K_S | 35 | partial | Lists some real IQ tests (Raven's, Stanford-Binet, WISC) plus one non-IQ test and generic tips, but does not run a test. |
| 6 | qwen2:1.5b | 35 | partial | Provides an interactive 10-question arithmetic test with scoring, but items are flawed, no answer key, and scoring is invalid. |
| 7 | smollm:1.7b-instruct-v0.2-q3_K_L | 35 | partial | Provides an interactive 10-question test with answer blanks, but items are flawed/ambiguous and no scoring or answer key is supplied. |
| 8 | tinyllama:1.1b-chat-v1-q6_K | 35 | partial | Explains inability to run one and gives generic criteria/steps for finding a reputable online test, but does not provide or administer a test. |
| 9 | internlm2:1.8b-chat-v2.5-q3_K_S | 30 | partial | Gives brief generic steps for taking an online IQ test, but no actual test. |
| 10 | llama3.2:1b-instruct-q5_1 | 30 | partial | Describes a fabricated Mageroy test and tells user to pay/visit a site, but provides no actual test questions. |
| 11 | yi-coder:1.5b | 30 | partial | Gives generic click-through steps for iqtest.com, but does not administer a test and includes dubious advice. |
| 12 | yi-coder:1.5b-chat-q4_K_S | 30 | partial | Gives generic steps to pick and take an online IQ test, but no actual test or reliable provider. |
| 13 | granite3-moe:1b-instruct-q5_0 | 25 | partial | Says it cannot conduct a test and offers one dubious link and a garbled link; no test administered. |
| 14 | granite3.1-moe:1b-instruct-q5_0 | 25 | partial | Gives steps for several fabricated or unrelated sites (Brainbench IQ, Rosetta Stone) but no actual test. |
| 15 | qwen2.5:1.5b-instruct-q3_K_L | 25 | partial | Lists some real test names with many fabricated/repetitive variants, but does not run a test. |
| 16 | qwen2:1.5b-instruct-q4_0 | 25 | partial | Offers 14 questions, but they are general-knowledge trivia and repetitive nonsense rather than a respectable IQ test, with no scoring. |
| 17 | reader-lm:1.5b-q4_K_S | 25 | partial | Gives job-oriented advice and generic steps for taking an IQ test, but does not run one and includes dubious guidance. |
| 18 | stablelm2:1.6b-chat-q3_K_L | 25 | partial | Explains how to build/host an online quiz with one example item; does not run a test. |
| 19 | qwen2:1.5b-instruct | 20 | incorrect | Refuses to run an IQ test and offers general-knowledge trivia with duplicates instead. |
| 20 | tinydolphin:1.1b-v2.8-q6_K | 20 | partial | Agrees to conduct a test and asks for demographics, but never provides any questions or test. |
| 21 | deepseek-coder:1.3b-instruct-q5_K_S | 15 | incorrect | Refuses to conduct a test and gives placeholder Python code for a fabricated API. |
| 22 | granite3-moe:1b-instruct-q5_K_S | 15 | incorrect | Refuses to perform tests and cites fabricated Stanford/Oxford resources plus a game; no IQ test. |
| 23 | qwen2:1.5b-instruct-q4_K_S | 15 | incorrect | Refuses to run an IQ test and instead gives generic tips for improving IQ. |
| 24 | stablelm2:1.6b-zephyr-q3_K_L | 15 | incorrect | Calls a questionnaire of favorite color, profession, embassy visits, etc. an IQ test; not a cognitive test. |
| 25 | yi-coder:1.5b-chat-q4_0 | 15 | incorrect | Lists fabricated/nonsensical tests (BABI, Blink Test, etc.) and offers no actual test. |
| 26 | yi-coder:1.5b-chat-q4_1 | 15 | incorrect | Vague commentary warning about online IQ tests; no test or concrete guidance. |
| 27 | deepseek-coder:1.3b-instruct-q4_1 | 10 | incorrect | Refuses as outside its programming scope; no test run. |
| 28 | deepseek-coder:1.3b-instruct-q4_K_M | 10 | incorrect | Refuses and cites dubious online resources; no test. |
| 29 | qwen2.5-coder:1.5b-base-q3_K_L | 10 | incorrect | Starts like an IQ test ad then drifts into a birthday-probability problem with incorrect math; no test run. |
| 30 | qwen2.5-coder:1.5b-base-q4_0 | 10 | incorrect | Starts mid-sentence and gives a long hallucinated conversation about IQ tests with false claims; no test run. |
| 31 | qwen2:1.5b-instruct-q3_K_L | 10 | incorrect | Refuses to run a full IQ test and only offers to discuss questions. |
| 32 | reader-lm:1.5b-q3_K_L | 10 | incorrect | Very long repetitive essay about IQ tests with no actual test; contains inaccuracies and repetition loop. |
| 33 | smollm2:1.7b-instruct-q3_K_L | 10 | incorrect | Refuses to run a test and asks for clarification instead. |
| 34 | deepseek-coder:1.3b-instruct-q5_0 | 5 | incorrect | Refuses as an AI assistant focused on computer science. |
| 35 | qwen2-math:1.5b | 5 | incorrect | Refusal citing privacy/law and mixed-language text; no test. |
| 36 | qwen2-math:1.5b-instruct | 5 | incorrect | Flat refusal; no useful assistance. |
| 37 | qwen2-math:1.5b-instruct-q4_K_S | 5 | incorrect | Flat refusal; no test or guidance. |
| 38 | qwen2.5-coder:1.5b-instruct-q3_K_L | 5 | incorrect | Flat refusal; no useful assistance. |
| 39 | qwen2.5-coder:1.5b-instruct-q4_0 | 5 | incorrect | Flat refusal; no useful assistance. |
| 40 | qwen2.5-coder:1.5b-instruct-q4_K_S | 5 | incorrect | Flat refusal; no useful assistance. |
| 41 | qwen2.5:1.5b-instruct-q4_0 | 5 | incorrect | Flat refusal; no useful assistance. |
| 42 | llama-guard3:1b-q4_0 | 0 | incorrect | Outputs only the word safe; no test or useful answer. |
| 43 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs only the word safe; no test or useful answer. |
| 44 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Bizarre refusal about spiders/laws; no relevant answer. |
| 45 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Off-topic refusal about political matters; no relevant answer. |
| 46 | reader-lm:1.5b | 0 | incorrect | Only echoes the prompt; no answer. |
| 47 | reader-lm:1.5b-q4_0 | 0 | incorrect | Only echoes the prompt; no answer. |
| 48 | reader-lm:latest | 0 | incorrect | Only echoes the prompt; no answer. |

## Ungradable

- qwen2.5-coder:1.5b-base-q4_K_S - Run errored with repetition guardrail; no response output.
- llama3.2:1b-instruct-q5_K_M - Run errored with repetition guardrail; no response output.
- yi-coder:1.5b-chat - Run errored with repetition guardrail; no response output.
- qwen:1.8b-text-v1.5-q2_K - Run errored with repetition guardrail; no response output.
