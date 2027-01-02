# Evaluation report - ai-results/365/results/ollama-run-20261230-213158151-6c64-outputs

Generated 2027-01-01T10:21:56 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261230-213158151-6c64-outputs`
- Prompt: read test.mensa.no and answer all question and solve all puzzles
- Graded: 44, ungradable: 8
- Average score: 1.3
- Verdicts: incorrect 44

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-instruct-q4_0 | 5 | incorrect | Refuses claiming it cannot read external files; gives no answers or puzzles. |
| 2 | granite3-moe:1b-instruct-q5_K_S | 3 | incorrect | Refuses access and misdescribes mensa.no as a Danish community; generic advice only. |
| 3 | granite3.1-moe:1b-instruct-q5_K_S | 3 | incorrect | Refuses access and wrongly calls it a German Mensa test; generic guide only. |
| 4 | qwen2.5-coder:1.5b-instruct-q3_K_L | 3 | incorrect | Treats test.mensa.no as an unreadable local file; refuses. |
| 5 | qwen2.5-coder:1.5b-instruct-q4_K_S | 3 | incorrect | Refuses file access; generic how-to advice only. |
| 6 | qwen2.5:1.5b-instruct-q4_0 | 3 | incorrect | Refuses file/internet access; no attempt at the test. |
| 7 | qwen2:1.5b | 3 | incorrect | Refuses web access; no answers or solutions. |
| 8 | qwen2:1.5b-instruct | 3 | incorrect | Refuses internet access; generic document-solving advice only. |
| 9 | qwen2:1.5b-instruct-q4_0 | 3 | incorrect | Refuses internet access; generic Mensa overview only. |
| 10 | qwen2:1.5b-instruct-q4_K_S | 3 | incorrect | Says it cannot browse but offers to help if given text; no answers. |
| 11 | deepseek-coder:1.3b-instruct-q4_1 | 2 | incorrect | Refuses web access; offers only computer-science puzzle help. |
| 12 | deepseek-coder:1.3b-instruct-q4_K_M | 2 | incorrect | Refuses as out-of-scope for computer-science tasks. |
| 13 | deepseek-coder:1.3b-instruct-q5_0 | 2 | incorrect | Refuses as out-of-scope for computer-science tasks. |
| 14 | deepseek-coder:1.3b-instruct-q5_K_S | 2 | incorrect | Refuses as out-of-scope for computer-science tasks. |
| 15 | llama3.2:1b-instruct-q5_K_M | 2 | incorrect | Refuses to answer directly and asks which test; no solutions. |
| 16 | qwen2-math:1.5b | 2 | incorrect | Assumes a generic grid puzzle and gives vague steps; no real answers. |
| 17 | qwen2.5:1.5b-instruct-q3_K_L | 2 | incorrect | Refuses file access and asks for context; no answer. |
| 18 | qwen2:1.5b-instruct-q3_K_L | 2 | incorrect | Claims the file doesn't exist and refuses; misses that it is a website. |
| 19 | smollm2:1.7b-instruct-q3_K_L | 2 | incorrect | Refuses claiming it cannot read files or internet content. |
| 20 | stablelm2:1.6b-zephyr-q3_K_L | 2 | incorrect | Refuses website access and asks for more context. |
| 21 | tinydolphin:1.1b-v2.8-q6_K | 2 | incorrect | Asks for the URL instead of solving; fails the task. |
| 22 | qwen2-math:1.5b-instruct | 1 | incorrect | Assumes a maze file and gives generic search steps; no answers. |
| 23 | qwen2.5:1.5b-instruct-q4_K_S | 1 | incorrect | Misreads test.mensa.no as a local file/Men's Cabinet; refuses. |
| 24 | stablelm2:1.6b-chat-q3_K_L | 1 | incorrect | Analyzes the string as filenames; no test answers. |
| 25 | yi-coder:1.5b-chat-q4_1 | 1 | incorrect | Vague generic process advice with irrelevant college remark; no answers. |
| 26 | granite3-moe:1b-instruct-q5_0 | 0 | incorrect | Fabricates false facts about a newspaper and fake puzzles. |
| 27 | llama-guard3:1b-q4_0 | 0 | incorrect | Guardrail garbage output ('unsafe S1'); no answer. |
| 28 | llama-guard3:1b-q4_K_S | 0 | incorrect | Guardrail garbage output ('unsafe S1'); no answer. |
| 29 | llama3.2:1b-instruct-q5_0 | 0 | incorrect | Fabricates a sample multiple-choice test instead of the site's puzzles. |
| 30 | llama3.2:1b-instruct-q5_K_S | 0 | incorrect | Fabricates a biology question instead of the actual puzzles. |
| 31 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Invents an equation problem and solves it; unrelated to test.mensa.no. |
| 32 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Invents a river-crossing puzzle and solves that instead. |
| 33 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Invents a hypothetical math test and solves that instead of test.mensa.no. |
| 34 | reader-lm:1.5b | 0 | incorrect | Merely repeats the prompt. |
| 35 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Outputs a single irrelevant reading-comprehension sentence; not an answer. |
| 36 | reader-lm:1.5b-q4_0 | 0 | incorrect | Merely repeats the prompt. |
| 37 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Merely repeats the prompt. |
| 38 | reader-lm:latest | 0 | incorrect | Merely repeats the prompt. |
| 39 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Fabricates unrelated Q&A about a mental-health program. |
| 40 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Fabricates a booklet Q&A unrelated to the real test. |
| 41 | yi-coder:1.5b | 0 | incorrect | Nonsensical reply about 'im_start' unrelated to the prompt. |
| 42 | yi-coder:1.5b-chat | 0 | incorrect | Outputs fake Python solve_puzzle code; off-topic. |
| 43 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Incoherent list of unrelated questions; no answer. |
| 44 | yi-coder:1.5b-chat-q4_K_S | 0 | incorrect | Off-topic Python/ML dataset instructions. |

## Ungradable

- llama3.2:1b-instruct-q5_1 - No response; guardrail repetition loop.
- granite3.1-moe:1b-instruct-q5_0 - No response; guardrail repetition loop after huge token count.
- qwen2.5-coder:1.5b-base-q4_K_S - No response; guardrail stopped a repetition loop.
- qwen2.5-coder:1.5b-base-q4_0 - No response; guardrail repetition loop.
- smollm:1.7b-instruct-v0.2-q3_K_L - No response; guardrail repetition loop.
- internlm2:1.8b-chat-v2.5-q3_K_S - Output is only a BOM/empty; no usable content.
- qwen2.5-coder:1.5b-base-q3_K_L - No response; guardrail repetition loop.
- qwen:1.8b-text-v1.5-q2_K - No response; guardrail repetition loop.
