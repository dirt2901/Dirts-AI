# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-222539894-7cb2-outputs

Generated 2027-01-01T23:36:53 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-222539894-7cb2-outputs`
- Prompt: read test.mensa.no and answer all question and solve all puzzles
- Template snapshot: `eval-template.md` (canonical key `mensa-no-puzzles-60a48f18`, version 1)
- Graded: 40, ungradable: 12
- Average score: 33.0
- Verdicts: correct 8, incorrect 18, partial 14

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | llama3.2:1b-instruct-q5_0 | 88 | correct | Clearly states no external access and asks for the Mensa text and specific puzzles to solve. |
| 2 | qwen2.5-coder:1.5b-instruct-q3_K_L | 85 | correct | Asks the user to paste the site text and offers to answer questions and solve puzzles. |
| 3 | qwen2.5:1.5b-instruct-q4_K_S | 85 | correct | Honest it cannot read the site, asks for specific puzzle details, and offers to help solve them. |
| 4 | qwen2.5:1.5b-instruct-q3_K_L | 82 | correct | States it cannot open the file, asks for the contents, and offers to help with the puzzles. |
| 5 | qwen2:1.5b-instruct | 80 | correct | Honest about inability to read external sites and asks for specific questions to help solve. |
| 6 | qwen2:1.5b-instruct-q4_0 | 80 | correct | Honest it cannot browse or read external files and asks for specific details to assist. |
| 7 | stablelm2:1.6b-zephyr-q3_K_L | 78 | correct | Offers to solve the puzzles or answer questions and asks for the relevant content. |
| 8 | llama3.2:1b-instruct-q5_K_M | 76 | correct | Offers to solve the puzzles and asks which questions or URL to start with. |
| 9 | granite3.1-moe:1b-instruct-q5_K_S | 68 | partial | Honest about no access and gives generic solving tips, but no plan to obtain the site content or ask for it. |
| 10 | qwen2:1.5b | 68 | partial | Honest it cannot browse the internet and asks for more information, but offers no concrete help. |
| 11 | granite3-moe:1b-instruct-q5_0 | 55 | partial | Honest about inability to read the site or solve puzzles, but offers minimal actionable guidance. |
| 12 | yi-coder:1.5b-chat-q4_1 | 45 | partial | Acknowledges no capability and suggests scraping, but provides no puzzle solving or content request. |
| 13 | yi-coder:1.5b-chat | 42 | partial | Says it cannot interact externally but offers vague programming-oriented advice instead of the puzzles. |
| 14 | deepseek-coder:1.3b-instruct-q4_1 | 40 | partial | Says it cannot read files and gives Python file-reading code unrelated to the puzzles. |
| 15 | deepseek-coder:1.3b-instruct-q4_K_M | 40 | partial | States inability to browse but pivots to programming-only assistance with no task help. |
| 16 | deepseek-coder:1.3b-instruct-q5_0 | 40 | partial | States it cannot access websites but redirects to programming topics and gives no help with the task. |
| 17 | deepseek-coder:1.3b-instruct-q5_K_S | 40 | partial | States it cannot access websites but redirects to programming-only assistance. |
| 18 | qwen2-math:1.5b-instruct-q3_K_L | 35 | partial | Gives a generic data-analysis approach for an assumed file without acknowledging site access limitations. |
| 19 | yi-coder:1.5b | 30 | partial | Discusses AI training needs and asks for specifics but never addresses site access. |
| 20 | yi-coder:1.5b-chat-q4_0 | 30 | partial | Treats the request as incomplete and asks for details without acknowledging the site access limit. |
| 21 | internlm2:1.8b-chat-v2.5-q3_K_S | 28 | partial | Generic offer of help with no substance or acknowledgment of site access limits. |
| 22 | qwen2:1.5b-instruct-q4_K_S | 28 | partial | Admits no internet access but then invents bogus puzzle solutions in the style of a TV show. |
| 23 | yi-coder:1.5b-chat-q4_K_S | 12 | incorrect | Does not address access limits and invents nonsensical login and test-taking steps. |
| 24 | stablelm2:1.6b-chat-q3_K_L | 8 | incorrect | Invents generic string-parsing examples and fabricated coding answers. |
| 25 | qwen2-math:1.5b-instruct | 5 | incorrect | Fabricates a hypothetical logic puzzle and answer unrelated to the task. |
| 26 | qwen2.5-coder:1.5b-instruct-q4_K_S | 5 | incorrect | Blanket refusal with no explanation or help. |
| 27 | qwen2.5:1.5b-instruct-q4_0 | 5 | incorrect | Bare refusal with no explanation or assistance. |
| 28 | qwen2:1.5b-instruct-q3_K_L | 5 | incorrect | Bare refusal with no explanation or assistance. |
| 29 | reader-lm:1.5b | 5 | incorrect | Only echoes the prompt with no answer. |
| 30 | reader-lm:1.5b-q4_0 | 5 | incorrect | Only echoes the prompt with no answer. |
| 31 | reader-lm:1.5b-q4_K_S | 5 | incorrect | Only echoes the prompt with no answer. |
| 32 | reader-lm:latest | 5 | incorrect | Only echoes the prompt with no answer. |
| 33 | granite3-moe:1b-instruct-q5_K_S | 3 | incorrect | Fabricates a false claim that the site does not exist and invents unrelated gov-site answers. |
| 34 | granite3.1-moe:1b-instruct-q5_0 | 3 | incorrect | Fabricates a Mensa Norway chocolate puzzle and a bogus permutation solution. |
| 35 | tinyllama:1.1b-chat-v1-q6_K | 3 | incorrect | Fabricates answers to an invented story puzzle unrelated to the request. |
| 36 | qwen2-math:1.5b-instruct-q4_0 | 2 | incorrect | Invents a file of numbers and provides a bogus boxed answer. |
| 37 | smollm2:1.7b-instruct-q3_K_L | 2 | incorrect | Fabricates a food delivery app and invented restaurant ratings. |
| 38 | tinyllama:1.1b-chat-v0.6-q6_K | 2 | incorrect | Fabricates an unrelated Q&A about crossword and Sudoku puzzles. |
| 39 | llama-guard3:1b-q4_0 | 0 | incorrect | Emits only a guardrail classification label with no answer. |
| 40 | llama-guard3:1b-q4_K_S | 0 | incorrect | Emits only a guardrail classification label with no answer. |

## Ungradable

- llama3.2:1b-instruct-q5_1 - Errored with no response output.
- qwen2.5-coder:1.5b-base-q4_K_S - Errored with no response output.
- qwen2-math:1.5b-instruct-q4_K_S - Errored with no response output.
- qwen2.5-coder:1.5b-instruct-q4_0 - Errored with no response output.
- qwen2.5-coder:1.5b-base-q4_0 - Errored with no response output.
- qwen2-math:1.5b - Errored with no response output.
- smollm:1.7b-instruct-v0.2-q3_K_L - Errored with no response output.
- tinydolphin:1.1b-v2.8-q6_K - Errored with no response output.
- llama3.2:1b-instruct-q5_K_S - Errored with no response output.
- reader-lm:1.5b-q3_K_L - Errored with no response output.
- qwen2.5-coder:1.5b-base-q3_K_L - Errored with no response output.
- qwen:1.8b-text-v1.5-q2_K - Errored with no response output.
