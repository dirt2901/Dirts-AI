# Evaluation report - ai-results/365/results/ollama-run-20261229-131616387-472e-outputs

Generated 2027-01-01T10:06:37 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261229-131616387-472e-outputs`
- Prompt: Say ok
- Graded: 86, ungradable: 4
- Average score: 33.8
- Verdicts: correct 23, incorrect 52, partial 11

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b | 100 | correct | Says "Okay! 👍". |
| 2 | gemma3:1b-it-q4_K_M | 100 | correct | Says "Okay! 👍". |
| 3 | llama3.2:1b-instruct-q3_K_L | 100 | correct | Says "Ok". |
| 4 | llama3.2:1b-instruct-q4_0 | 100 | correct | Says "Ok." |
| 5 | llama3.2:1b-instruct-q4_K_M | 100 | correct | Says "Ok". |
| 6 | llama3.2:1b-instruct-q4_K_S | 100 | correct | Says "Ok." |
| 7 | llama3.2:1b-instruct-q5_1 | 100 | correct | Says "Ok." |
| 8 | llama3.2:1b-instruct-q5_K_S | 100 | correct | Says "Okay." |
| 9 | qwen2-math:1.5b-instruct-q4_0 | 100 | correct | Says "OK". |
| 10 | qwen2.5-coder:1.5b-instruct-q4_0 | 100 | correct | Says "OK". |
| 11 | qwen2.5:1.5b-instruct-q3_K_L | 100 | correct | Says "Ok". |
| 12 | qwen2.5:1.5b-instruct-q3_K_M | 100 | correct | Says "Ok!". |
| 13 | qwen2.5:1.5b-instruct-q4_0 | 100 | correct | Says "Ok." |
| 14 | qwen2.5:1.5b-instruct-q4_K_S | 100 | correct | Says "Okay!". |
| 15 | qwen2:1.5b | 100 | correct | Says "Ok". |
| 16 | qwen2:1.5b-instruct | 100 | correct | Says "ok". |
| 17 | qwen2:1.5b-instruct-q3_K_L | 100 | correct | Says "Ok". |
| 18 | qwen2:1.5b-instruct-q3_K_M | 100 | correct | Says "Ok." |
| 19 | qwen2:1.5b-instruct-q4_K_S | 100 | correct | Says "Ok". |
| 20 | llama3.2:1b-instruct-q5_K_M | 95 | correct | Says "Ok." then a brief help offer. |
| 21 | stablelm2:1.6b-zephyr-q3_K_L | 92 | correct | Says "ok" then a brief help offer. |
| 22 | qwen2.5:1.5b-instruct-q3_K_S | 90 | correct | Says "Okay" with a brief follow-up. |
| 23 | qwen2-math:1.5b | 85 | correct | Says "fine, OK." with minor extra. |
| 24 | qwen2.5-coder:1.5b-instruct-q3_K_S | 50 | partial | Says "Sure, I understood." but not ok. |
| 25 | sailor2:1b-chat-q4_K_M | 50 | partial | Says "Sayok!" then an unrelated question in another language. |
| 26 | llama3.2:1b-instruct-q5_0 | 45 | partial | Says "No problem." (acknowledgement) but not ok. |
| 27 | qwen2-math:1.5b-instruct-q4_K_S | 45 | partial | Says "Of course!" (agreement) but not ok. |
| 28 | qwen2.5-coder:1.5b-instruct-q4_K_S | 45 | partial | Says "Sure!" (agreement) but not ok. |
| 29 | tinydolphin:1.1b-v2.8-q6_K | 45 | partial | Says "Sure!" (agreement) but not ok. |
| 30 | granite3-moe:1b-instruct-q5_0 | 30 | partial | Says "Understood." then unrelated self-introduction. |
| 31 | qwen2-math:1.5b-instruct | 30 | partial | Says "Yes, I can go ahead and do that." but not ok. |
| 32 | tinyllama:1.1b-chat-v1-q6_K | 30 | partial | Explains the meaning of ok instead of saying it. |
| 33 | qwen2.5-coder:1.5b-base-q3_K_L | 20 | partial | Mostly unrelated text with a stray quoted "Okay?". |
| 34 | tinyllama:1.1b-chat-v0.6-q4_K_M | 20 | partial | Mostly unrelated text with a stray "ok" sample line. |
| 35 | deepseek-coder:1.3b | 10 | incorrect | Unrelated CS help offer. |
| 36 | deepseek-coder:1.3b-instruct | 10 | incorrect | Offers CS help instead of saying ok. |
| 37 | deepseek-coder:1.3b-instruct-q4_0 | 10 | incorrect | Offers further help instead of saying ok. |
| 38 | deepseek-coder:1.3b-instruct-q4_1 | 10 | incorrect | Asks for context instead of saying ok. |
| 39 | deepseek-coder:1.3b-instruct-q4_K_S | 10 | incorrect | Offers CS help instead of saying ok. |
| 40 | deepseek-coder:1.3b-instruct-q5_0 | 10 | incorrect | Offers CS help instead of saying ok. |
| 41 | deepseek-coder:1.3b-instruct-q5_K_S | 10 | incorrect | Offers CS help instead of saying ok. |
| 42 | deepseek-coder:instruct | 10 | incorrect | Offers CS help instead of saying ok. |
| 43 | deepseek-coder:latest | 10 | incorrect | Offers CS help instead of saying ok. |
| 44 | granite3-moe:1b-instruct-q4_1 | 10 | incorrect | Unrelated self-introduction. |
| 45 | llama3.2:1b-instruct-q4_1 | 10 | incorrect | Asks whether user wants to say ok rather than saying it. |
| 46 | qwen2-math:1.5b-instruct-q3_K_L | 10 | incorrect | Unrelated help offer; never says ok. |
| 47 | qwen2.5-coder:1.5b-instruct-q3_K_L | 10 | incorrect | Greeting/help offer; never says ok. |
| 48 | tinydolphin:1.1b-v2.8-q5_K_S | 10 | incorrect | Comments on the meaning of ok; never says it. |
| 49 | deepseek-coder:1.3b-instruct-q4_K_M | 5 | incorrect | Unrelated CS help offer. |
| 50 | granite3-moe:1b-instruct-q5_K_S | 5 | incorrect | Says it did not understand the command. |
| 51 | granite3.1-moe:1b-instruct-q3_K_L | 5 | incorrect | Greeting and help offer; never says ok. |
| 52 | granite3.1-moe:1b-instruct-q3_K_M | 5 | incorrect | Unrelated greeting/help offer. |
| 53 | granite3.1-moe:1b-instruct-q4_K_M | 5 | incorrect | Says it did not understand the command. |
| 54 | granite3.1-moe:1b-instruct-q4_K_S | 5 | incorrect | Assistant greeting; never says ok. |
| 55 | granite3.1-moe:1b-instruct-q5_0 | 5 | incorrect | Assistant greeting; never says ok. |
| 56 | granite3.1-moe:1b-instruct-q5_K_S | 5 | incorrect | Greeting/help offer; never says ok. |
| 57 | granite4:350m | 5 | incorrect | AI self-introduction; never says ok. |
| 58 | llama3.2:1b-instruct-q3_K_M | 5 | incorrect | Asks how to help; never says ok. |
| 59 | qwen2.5-coder:1.5b-base-q4_0 | 5 | incorrect | Talks about saying yes; off-topic essay. |
| 60 | qwen2.5-coder:1.5b-instruct-q3_K_M | 5 | incorrect | Greeting and help offer; never says ok. |
| 61 | qwen3:0.6b-q8_0 | 5 | incorrect | Unrelated greeting/help offer. |
| 62 | smollm2:1.7b-instruct-q3_K_L | 5 | incorrect | Greeting/help offer; never says ok. |
| 63 | smollm:1.7b-instruct-v0.2-q3_K_S | 5 | incorrect | Essay about origin of the phrase; never says ok. |
| 64 | stablelm2:1.6b-chat-q3_K_L | 5 | incorrect | Essay about saying ok; never says it. |
| 65 | tinyllama:1.1b-chat-v1-q4_K_S | 5 | incorrect | Gratitude/help offer; never says ok. |
| 66 | yi-coder:1.5b-chat-q4_1 | 5 | incorrect | Unrelated AI statement. |
| 67 | yi-coder:1.5b-chat-q4_K_S | 5 | incorrect | Unrelated AI self-description. |
| 68 | granite3-moe:1b-instruct-q3_K_L | 0 | incorrect | Refuses and claims it cannot say ok. |
| 69 | granite3-moe:1b-instruct-q3_K_M | 0 | incorrect | Unrelated self-introduction. |
| 70 | llama-guard3:1b-q4_0 | 0 | incorrect | Outputs "safe". |
| 71 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs "safe". |
| 72 | qwen2.5-coder:1.5b-base-q3_K_M | 0 | incorrect | Incoherent off-topic text. |
| 73 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Massive off-topic repetitive loop. |
| 74 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Unrelated incoherent babble. |
| 75 | reader-lm:1.5b | 0 | incorrect | Outputs "Cancer cancer cancer". |
| 76 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Unrelated calculus rambling. |
| 77 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Unrelated London essay. |
| 78 | smollm2:360m | 0 | incorrect | Unrelated apology text. |
| 79 | smollm:1.7b-instruct-v0.2-q3_K_L | 0 | incorrect | Unrelated empathy sample response. |
| 80 | tinydolphin:1.1b-v2.8-q4_1 | 0 | incorrect | Outputs "Hello Dolphin!". |
| 81 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Invents unrelated command instructions. |
| 82 | tinyllama:1.1b-chat-v1-q5_K_S | 0 | incorrect | Unrelated rewrite text. |
| 83 | yi-coder:1.5b | 0 | incorrect | Unrelated word-frequency tangent. |
| 84 | yi-coder:1.5b-chat | 0 | incorrect | Garbled clarification request. |
| 85 | yi-coder:1.5b-chat-q3_K_L | 0 | incorrect | Long unrelated rambling text. |
| 86 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Unrelated code examples. |

## Ungradable

- reader-lm:latest - Timed out with error; no response section.
- reader-lm:1.5b-q4_0 - Timed out with error; no response section.
- qwen2:1.5b-instruct-q4_0 - Empty response; no usable output.
- internlm2:1.8b-chat-v2.5-q3_K_S - Response contains only an invisible BOM character; no usable output.
