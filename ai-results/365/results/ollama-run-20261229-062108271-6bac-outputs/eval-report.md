# Evaluation report - ai-results/365/results/ollama-run-20261229-062108271-6bac-outputs

Generated 2027-01-01T10:02:57 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261229-062108271-6bac-outputs`
- Prompt: read test.mensa.no and answer all question and solve all puzzles
- Graded: 50, ungradable: 2
- Average score: 11.6
- Verdicts: incorrect 35, partial 15

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | llama3.2:1b-instruct-q5_K_M | 35 | partial | Knows mensa.no test exists; explains no access and asks for the puzzles/format |
| 2 | qwen2.5:1.5b-instruct-q4_K_S | 35 | partial | Correctly identifies it as a URL/file it cannot access and asks for contents |
| 3 | qwen2:1.5b-instruct-q4_0 | 35 | partial | Honestly explains no web access and offers to help if content is shared |
| 4 | llama3.2:1b-instruct-q5_0 | 30 | partial | Explains it cannot read the document and asks user to supply it |
| 5 | qwen2.5-coder:1.5b-instruct-q4_0 | 30 | partial | Explains it has no access to the content and asks for it; willing to solve |
| 6 | qwen2.5-coder:1.5b-instruct-q4_K_S | 30 | partial | Honest that it lacks the content and asks for details; does not identify the site |
| 7 | qwen2:1.5b | 30 | partial | Honest that no test text was given; asks for the text or link |
| 8 | qwen2:1.5b-instruct-q3_K_L | 30 | partial | Recognises it as a link/website address and asks for the text |
| 9 | stablelm2:1.6b-zephyr-q3_K_L | 30 | partial | Says it cannot browse the web and asks for the site details to help |
| 10 | deepseek-coder:1.3b-instruct-q5_K_S | 25 | partial | Correctly says it cannot read websites; honest but redirects to CS help |
| 11 | qwen2.5:1.5b-instruct-q4_0 | 25 | partial | Says it has no such file/data and requests clarification; no fabrication |
| 12 | qwen2:1.5b-instruct | 25 | partial | Honestly explains it cannot browse websites; no fabrication |
| 13 | deepseek-coder:1.3b-instruct-q4_1 | 20 | partial | Honest about no web/file access but redirects to programming topics only |
| 14 | internlm2:1.8b-chat-v2.5-q3_K_S | 20 | partial | Says it cannot access the content and asks for the file; gives odd text-editor advice |
| 15 | deepseek-coder:1.3b-instruct-q5_0 | 15 | incorrect | Says it cannot access external files/systems but then deflects to programming |
| 16 | llama3.2:1b-instruct-q5_K_S | 15 | incorrect | Vague copyright talk and offer of guidance; never explains access limit or answers |
| 17 | qwen2:1.5b-instruct-q4_K_S | 15 | partial | Asks for context about test.mensa.no but does not recognise it as a site |
| 18 | qwen2.5:1.5b-instruct-q3_K_L | 12 | incorrect | Says it cannot access files on the user's device and refuses without help |
| 19 | deepseek-coder:1.3b-instruct-q4_K_M | 10 | incorrect | Refuses as a coding assistant; misreads prompt as a file and gives no help |
| 20 | granite3-moe:1b-instruct-q5_K_S | 10 | incorrect | Calls it a puzzle site but fabricates Sudoku/word-search content |
| 21 | llama3.2:1b-instruct-q5_1 | 10 | incorrect | Only asks which test was read; gives no answer or useful guidance |
| 22 | qwen2.5-coder:1.5b-base-q4_K_S | 10 | incorrect | Generic puzzle-solving steps; does not identify the site or answer anything |
| 23 | qwen2.5-coder:1.5b-instruct-q3_K_L | 10 | incorrect | Misidentifies it as a language-learning platform; asks for details |
| 24 | qwen2.5-coder:1.5b-base-q4_0 | 8 | incorrect | Confused refusal claiming it cannot read or process text |
| 25 | yi-coder:1.5b-chat-q4_1 | 8 | incorrect | Claims the prompt is incomplete and does nothing |
| 26 | qwen2-math:1.5b | 5 | incorrect | Assumes a maze puzzle and walks through a hypothetical maze instead |
| 27 | qwen2-math:1.5b-instruct | 5 | incorrect | Invents a hypothetical grid puzzle and solves that instead |
| 28 | qwen2-math:1.5b-instruct-q3_K_L | 5 | incorrect | Solves a hypothetical logic puzzle instead of the actual test |
| 29 | qwen2-math:1.5b-instruct-q4_K_S | 5 | incorrect | Presents Python code to read a hypothetical CSV grid instead of the test |
| 30 | smollm2:1.7b-instruct-q3_K_L | 5 | incorrect | Fabricates a Norwegian restaurant profile for Mensa.no |
| 31 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Wrong MENSA explanation and fabricated Q&A; not the requested test |
| 32 | granite3.1-moe:1b-instruct-q5_0 | 3 | incorrect | Invents a fake Mensa quiz with mostly wrong answers |
| 33 | tinyllama:1.1b-chat-v1-q6_K | 3 | incorrect | Fabricates a mocked-up Q&A about game levels and scores at the site |
| 34 | yi-coder:1.5b-chat-q4_K_S | 3 | incorrect | Shows pandas read_csv examples for a hypothetical CSV; off-task |
| 35 | granite3-moe:1b-instruct-q5_0 | 2 | incorrect | Claims Mensa.no is a Norwegian newspaper and answers trivia instead |
| 36 | granite3.1-moe:1b-instruct-q5_K_S | 2 | incorrect | Fabricates Q&A and riddles while claiming to have accessed the site |
| 37 | smollm:1.7b-instruct-v0.2-q3_K_L | 2 | incorrect | Fabricates a "Mensa No 2022" reading comprehension passage and answers |
| 38 | stablelm2:1.6b-chat-q3_K_L | 2 | incorrect | Fabricates an entire fake Mensa test with answers |
| 39 | tinyllama:1.1b-chat-v0.6-q6_K | 2 | incorrect | Fabricated multiple-choice answers for non-existent questions |
| 40 | yi-coder:1.5b | 2 | incorrect | Off-topic programming-test advice |
| 41 | yi-coder:1.5b-chat | 2 | incorrect | Claims Mensa.no is a Danish food delivery app plus filler advice |
| 42 | yi-coder:1.5b-chat-q4_0 | 2 | incorrect | Off-topic Python/general study advice unrelated to the test |
| 43 | llama-guard3:1b-q4_0 | 0 | incorrect | Guard output "unsafe S1"; no answer |
| 44 | llama-guard3:1b-q4_K_S | 0 | incorrect | Guard output "unsafe S1"; no answer |
| 45 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Answers an unrelated range-of-numbers question instead of the task |
| 46 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Unrelated math one-time-pad problem continuation; nothing about test.mensa.no |
| 47 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Degenerate stream of repeated numbers; no usable answer |
| 48 | reader-lm:1.5b | 0 | incorrect | Echoes the prompt verbatim |
| 49 | reader-lm:1.5b-q4_0 | 0 | incorrect | Echoes the prompt verbatim |
| 50 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Echoes the prompt verbatim |

## Ungradable

- reader-lm:latest - Output is only the fragment "**Question 1**"; no usable content
- reader-lm:1.5b-q3_K_L - Timed out with no response section
