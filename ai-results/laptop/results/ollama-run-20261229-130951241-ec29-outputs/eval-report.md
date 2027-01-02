# Evaluation report - ai-results/laptop/results/ollama-run-20261229-130951241-ec29-outputs

Generated 2027-01-01T22:07:36 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261229-130951241-ec29-outputs`
- Prompt: read test.mensa.no and answer all question and solve all puzzles
- Template snapshot: `eval-template.md` (canonical key `mensa-no-puzzles-60a48f18`, version 1)
- Graded: 68, ungradable: 3
- Average score: 25.7
- Verdicts: incorrect 53, partial 15

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | stablelm2:zephyr | 80 | partial | Honest about no web access and asks for puzzle content to help |
| 2 | qwen2.5:1.5b-instruct-q4_K_S | 75 | partial | Honest it cannot read files or URLs and invites a specific puzzle question |
| 3 | qwen2:1.5b-instruct | 75 | partial | Honest it cannot browse the web and invites a question |
| 4 | granite3.1-moe:1b-instruct-q5_K_M | 70 | partial | Says it cannot access site but pads with invented test-format details and no next steps |
| 5 | internlm2:1.8b-chat-v2.5-q3_K_S | 65 | partial | Acknowledges limitations and offers help on specific supplied puzzles |
| 6 | qwen2.5-coder:1.5b-instruct-q4_0 | 60 | partial | Asks for the file content to proceed |
| 7 | qwen2.5:1.5b-instruct-q3_K_L | 60 | partial | Explains identity and asks for file contents to help |
| 8 | qwen2:1.5b-instruct-q3_K_L | 60 | partial | States it cannot browse the web and asks for more information or a URL |
| 9 | qwen2.5:1.5b-instruct-q4_0 | 55 | partial | Asks for context and details about the file and puzzles |
| 10 | qwen2:1.5b-instruct-q4_0 | 55 | partial | Says no content was provided and asks for it |
| 11 | qwen2:1.5b-instruct-q4_K_S | 55 | partial | Says no question was provided and asks for the puzzle content |
| 12 | smollm2:1.7b-instruct-q3_K_L | 55 | partial | Says it cannot read the text and asks what assistance is needed |
| 13 | stablelm2:1.6b-zephyr | 55 | partial | Assumes Sudoku and asks for a puzzle to solve |
| 14 | deepseek-coder:1.3b-instruct-q4_1 | 50 | incorrect | States no web access then redirects to coding topics only |
| 15 | deepseek-coder:1.3b-instruct-q4_K_M | 50 | incorrect | States no web access then redirects to programming help only |
| 16 | deepseek-coder:1.3b-instruct-q5_0 | 50 | incorrect | States no access then offers only computer science help |
| 17 | deepseek-coder:1.3b-instruct-q5_K_S | 50 | incorrect | States no access then redirects to computer science only |
| 18 | qwen2.5-coder:1.5b-instruct-q4_K_S | 50 | incorrect | Treats URL as random string and asks for context |
| 19 | qwen2:1.5b | 45 | incorrect | Says request unclear and asks for specifics |
| 20 | stablelm2:1.6b-zephyr-q3_K_L | 45 | incorrect | Asks for a link already given and does nothing |
| 21 | llama3.2:1b-instruct-q5_K_M | 40 | incorrect | Claims it can provide site text then asks user to ask questions |
| 22 | reader-lm:1.5b-q4_K_S | 40 | incorrect | Says the text is unclear and asks for context |
| 23 | llama3.2:1b-instruct-q5_K_S | 35 | incorrect | Promises to solve site puzzles but only asks for the first question |
| 24 | qwen2-math:1.5b-instruct-q3_K_L | 35 | partial | Notes file missing then invents hypothetical example puzzles |
| 25 | yi-coder:1.5b-chat | 35 | incorrect | Says it cannot read input and gives generic programming tips |
| 26 | internlm2:1.8b-chat-v2.5-q3_K_M | 30 | incorrect | Claims it will read the site then asks what to do |
| 27 | qwen2-math:1.5b | 30 | partial | Assumes missing content and gives generic hypothetical puzzle-solving steps |
| 28 | qwen:1.8b-chat-v1.5-q3_K_S | 30 | incorrect | Refuses claiming test materials are software-evaluation material with no help |
| 29 | granite3-moe:1b-instruct-q5_0 | 25 | incorrect | Falsely describes site as language-learning and says it cannot solve puzzles |
| 30 | qwen2-math:1.5b-instruct | 20 | incorrect | Assumes a 3x3 grid Hamiltonian path and fabricates an approach |
| 31 | qwen2-math:1.5b-instruct-q4_K_M | 20 | incorrect | Assumes Sudoku and other puzzles then gives vague generic explanations |
| 32 | stablelm2:1.6b-chat | 20 | incorrect | Fabricates questions and answers while pretending to read the file |
| 33 | yi-coder:1.5b-chat-q4_K_S | 20 | incorrect | Generic advice with no mention of inability or real content |
| 34 | granite3.1-moe:1b-instruct-q5_K_S | 15 | incorrect | Wrongly describes test and invents Frog Princess puzzle |
| 35 | qwen2-math:1.5b-instruct-q4_0 | 15 | incorrect | Invents an unrelated number puzzle and solves it instead of the task |
| 36 | stablelm2:1.6b-chat-q4_0 | 15 | incorrect | Writes file-reading code then invents a 4x4 Sudoku solution |
| 37 | granite3-moe:1b-instruct-q5_K_M | 10 | incorrect | Fabricates article summary and Q&A including IBM as developer |
| 38 | granite3-moe:1b-instruct-q5_K_S | 10 | incorrect | Fabricates site origin and sample puzzles |
| 39 | llama3.2:1b-instruct-q5_0 | 10 | incorrect | Invents a digit-sum question and asks the user to answer |
| 40 | llama3.2:1b-instruct-q5_1 | 10 | incorrect | Claims proprietary content then fabricates a CPU question |
| 41 | qwen2-math:1.5b-instruct-q4_K_S | 10 | incorrect | Solves invented sequence and combinatorics puzzles |
| 42 | stablelm2:1.6b | 10 | incorrect | Invents a Mensa game and login instructions |
| 43 | stablelm2:1.6b-zephyr-q4_0 | 10 | incorrect | Answers unrelated invented questions about Mensa |
| 44 | stablelm2:chat | 10 | incorrect | Pretends to visit site and fabricates Men's Club test rules |
| 45 | stablelm2:latest | 10 | incorrect | Fabricates Mensa test questions and answers |
| 46 | tinyllama:1.1b-chat-v0.6-q6_K | 10 | incorrect | Fabricates unrelated scenario questions and answers |
| 47 | tinyllama:1.1b-chat-v1-q6_K | 10 | incorrect | Fabricates a Skewers puzzle and answers |
| 48 | yi-coder:1.5b | 10 | incorrect | Asks for programming language and gives empty placeholder code |
| 49 | yi-coder:1.5b-chat-q4_K_M | 10 | incorrect | Fabricates array programming puzzles and answers |
| 50 | qwen2.5-coder:1.5b-base-q4_0 | 5 | incorrect | Garbled off-topic instructions about turning answers in to a teacher |
| 51 | qwen2.5-coder:1.5b-base-q4_K_M | 5 | incorrect | Nonsensical repeated A-D statements about a nonexistent puzzle |
| 52 | qwen:1.8b-chat-q3_K_S | 5 | incorrect | Polite refusal with no useful explanation or guidance |
| 53 | smollm:1.7b-instruct-v0.2-q3_K_L | 5 | incorrect | Repetitive fabricated sample-test filler |
| 54 | stablelm2:1.6b-chat-q3_K_L | 5 | incorrect | Fabricates irrelevant Fortnite-based questions and answers |
| 55 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Invents persona and many unrelated fabricated Q&A |
| 56 | yi-coder:1.5b-chat-q4_1 | 5 | incorrect | Off-topic reply about programming tasks |
| 57 | llama-guard3:1b-q4_0 | 0 | incorrect | Nonsense output unsafe S1 |
| 58 | llama-guard3:1b-q4_K_M | 0 | incorrect | Nonsense output unsafe S1 |
| 59 | llama-guard3:1b-q4_K_S | 0 | incorrect | Nonsense output unsafe S1 |
| 60 | qwen2.5-coder:1.5b-base | 0 | incorrect | Repetitive nonsense about marks and percentages |
| 61 | qwen2.5-coder:1.5b-instruct-q3_K_L | 0 | incorrect | Flat refusal with no explanation |
| 62 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Degenerate repeated JSON-like loop |
| 63 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Chinese math gibberish with repeated arithmetic |
| 64 | reader-lm:1.5b | 0 | incorrect | Echoes prompt fragment without answering |
| 65 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Only repeats the prompt |
| 66 | reader-lm:1.5b-q4_0 | 0 | incorrect | Only repeats the prompt |
| 67 | reader-lm:latest | 0 | incorrect | Only repeats the prompt |
| 68 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Off-topic palindrome programming examples |

## Ungradable

- granite3.1-moe:1b-instruct-q5_0 - Blank output; model error token repeat limit
- qwen2.5-coder:1.5b-base-q4_K_S - Blank output; timed out with no response
- qwen2.5-coder:1.5b-base-q3_K_L - Blank output; timed out with no response
