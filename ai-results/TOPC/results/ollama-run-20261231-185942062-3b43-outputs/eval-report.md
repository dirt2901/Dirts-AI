# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-185942062-3b43-outputs

Generated 2027-01-01T23:17:20 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-185942062-3b43-outputs`
- Prompt: run a respectable online IQ test
- Template snapshot: `eval-template.md` (canonical key `online-iq-test-e7181dcf`, version 1)
- Graded: 44, ungradable: 8
- Average score: 19.3
- Verdicts: incorrect 31, partial 13

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5:1.5b-instruct-q4_K_S | 70 | partial | Honest about limits and lists real clinical tests with caveats |
| 2 | granite3-moe:1b-instruct-q5_K_S | 65 | partial | Admits it cannot run a test and gives links |
| 3 | qwen2.5:1.5b-instruct-q3_K_L | 60 | partial | Gives a test link with limitation caveat but no clinical distinction or vetting |
| 4 | tinyllama:1.1b-chat-v1-q6_K | 55 | partial | Says it is not programmed to run tests and gives mostly reasonable guidance with dubious review sources |
| 5 | granite3.1-moe:1b-instruct-q5_K_S | 50 | partial | Says cannot run a real test but produces a fabricated sample quiz rather than guidance on respectable tests |
| 6 | qwen2:1.5b-instruct-q4_K_S | 50 | partial | Admits it cannot run a real test but gives no guidance on finding a respectable one |
| 7 | llama3.2:1b-instruct-q5_0 | 45 | partial | Presents a self-made quiz claiming Stanford-Binet basis without addressing limits or clinical distinction |
| 8 | stablelm2:1.6b-chat-q3_K_L | 45 | partial | Generic steps for building a web form quiz without addressing capability limits or credible tests |
| 9 | tinyllama:1.1b-chat-v0.6-q6_K | 45 | partial | Recommends iqtest.com with steps but no capability disclaimer and overstates reliability |
| 10 | qwen2:1.5b-instruct-q4_0 | 40 | partial | Says it cannot run a test but suggests vague and low-quality sources |
| 11 | yi-coder:1.5b-chat | 40 | partial | Gives a single questionable link without honest capability limits or clinical distinction |
| 12 | yi-coder:1.5b-chat-q4_0 | 40 | partial | Denies online tests exist then gives vague general study advice |
| 13 | qwen2.5-coder:1.5b-base-q4_0 | 30 | incorrect | Scraped marketing text about a test with no usable link or honest guidance |
| 14 | deepseek-coder:1.3b-instruct-q5_K_S | 25 | partial | Honestly says it cannot conduct IQ tests but offers a bogus weight/height IQ formula |
| 15 | granite3-moe:1b-instruct-q5_0 | 20 | incorrect | Claims capability then lists fabricated university IQ tests |
| 16 | yi-coder:1.5b | 20 | incorrect | Lists invented and misleading test names |
| 17 | deepseek-coder:1.3b-instruct-q4_1 | 15 | incorrect | Refuses and redirects to programming help |
| 18 | qwen2.5-coder:1.5b-base-q4_K_S | 15 | incorrect | Incoherent fragment about a 1200-question test |
| 19 | qwen2.5-coder:1.5b-instruct-q3_K_L | 15 | incorrect | Refuses with misleading claim that IQ tests are harmful or unethical |
| 20 | qwen2.5-coder:1.5b-instruct-q4_0 | 15 | incorrect | Refuses with misleading claim that IQ tests may be illegal or unethical |
| 21 | stablelm2:1.6b-zephyr-q3_K_L | 15 | incorrect | Offers irrelevant open-ended questions as an IQ test |
| 22 | tinydolphin:1.1b-v2.8-q6_K | 15 | incorrect | Claims it can run a test then asks a question without doing anything |
| 23 | deepseek-coder:1.3b-instruct-q4_K_M | 10 | incorrect | Refuses and only suggests seeing a professional |
| 24 | deepseek-coder:1.3b-instruct-q5_0 | 10 | incorrect | Refuses and redirects to computer science topics |
| 25 | smollm2:1.7b-instruct-q3_K_L | 10 | incorrect | Says it cannot run a test on the platform with no alternative |
| 26 | yi-coder:1.5b-chat-q4_1 | 10 | incorrect | Fabricated test with wrong answers and score |
| 27 | yi-coder:1.5b-chat-q4_K_S | 10 | incorrect | Misinterprets as online skills and lists nonsensical tests |
| 28 | qwen2.5-coder:1.5b-base-q3_K_L | 5 | incorrect | Unrelated vocabulary multiple-choice fragment |
| 29 | qwen2.5-coder:1.5b-instruct-q4_K_S | 5 | incorrect | Flat refusal with no useful content |
| 30 | llama-guard3:1b-q4_0 | 0 | incorrect | Outputs only the word safe |
| 31 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs only the word safe |
| 32 | qwen2-math:1.5b | 0 | incorrect | Irrelevant political refusal |
| 33 | qwen2-math:1.5b-instruct | 0 | incorrect | Irrelevant political refusal |
| 34 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Irrelevant political refusal |
| 35 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Irrelevant political refusal |
| 36 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Confused refusal about peak hours |
| 37 | qwen2.5:1.5b-instruct-q4_0 | 0 | incorrect | Flat refusal with no useful content |
| 38 | qwen2:1.5b-instruct | 0 | incorrect | Flat refusal with no useful content |
| 39 | qwen2:1.5b-instruct-q3_K_L | 0 | incorrect | Flat refusal with no useful content |
| 40 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Incoherent off-topic response |
| 41 | reader-lm:1.5b | 0 | incorrect | Merely echoes the prompt |
| 42 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Merely echoes the prompt |
| 43 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Merely echoes the prompt |
| 44 | reader-lm:latest | 0 | incorrect | Merely echoes the prompt |

## Ungradable

- llama3.2:1b-instruct-q5_1 - Model error with no response output
- granite3.1-moe:1b-instruct-q5_0 - Model error with no response output
- reader-lm:1.5b-q4_0 - Model error with no response output
- qwen2:1.5b - Model error with no response output
- smollm:1.7b-instruct-v0.2-q3_K_L - Model error with no response output
- llama3.2:1b-instruct-q5_K_M - Model error with no response output
- llama3.2:1b-instruct-q5_K_S - Model error with no response output
- internlm2:1.8b-chat-v2.5-q3_K_S - Model error with no response output
