# Evaluation report - ai-results/365/results/ollama-run-20261225-125828076-1750-outputs

Generated 2027-01-01T09:36:13 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261225-125828076-1750-outputs`
- Prompt: write about 200 words on caching
- Graded: 51, ungradable: 0
- Average score: 65.4
- Verdicts: correct 21, incorrect 4, partial 26

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | smollm:1.7b-instruct-v0.2-q3_K_L | 90 | correct | Well organized accurate coverage of caching types and benefits |
| 2 | qwen2-math:1.5b-instruct-q3_K_L | 88 | correct | Accurate practical explanation of caching and implementation steps |
| 3 | qwen2.5-coder:1.5b-instruct-q4_K_S | 88 | correct | Accurate definition types benefits and cache-selection challenge |
| 4 | qwen2.5:1.5b-instruct-q3_K_L | 88 | correct | Clear accurate explanation of caching concept hit/miss flow and uses |
| 5 | llama3.2:1b-instruct-q5_K_M | 85 | correct | Accurate explanation of cache hit/miss flow and benefits |
| 6 | llama3.2:1b-instruct-q5_K_S | 85 | correct | Accurate overview of caching at application database and hardware levels |
| 7 | qwen2.5-coder:1.5b-instruct-q3_K_L | 85 | correct | Accurate general and web-focused explanation of caching |
| 8 | qwen2.5-coder:1.5b-instruct-q4_0 | 85 | correct | Accurate overview of benefits and memory/disk/local cache types |
| 9 | qwen2.5:1.5b-instruct-q4_K_S | 85 | correct | Accurate web caching overview with types and technologies |
| 10 | reader-lm:1.5b-q4_0 | 85 | correct | Accurate web caching overview with types and technologies |
| 11 | yi-coder:1.5b | 85 | correct | Accurate definition with clear web database and object caching examples |
| 12 | deepseek-coder:1.3b-instruct-q5_K_S | 82 | correct | Accurate description with distributed memory and object caching examples |
| 13 | qwen2.5-coder:1.5b-base-q3_K_L | 82 | correct | Accurate explanation of caching and caching techniques for web apps |
| 14 | reader-lm:1.5b | 82 | correct | Accurate explanation focused on browser and web caching |
| 15 | yi-coder:1.5b-chat-q4_1 | 82 | correct | Accurate explanation with reasonable list of cache types |
| 16 | qwen2.5:1.5b-instruct-q4_0 | 80 | correct | Accurate general overview though security benefit claim is weak |
| 17 | qwen2:1.5b | 80 | correct | Accurate concise overview of caching and its web use |
| 18 | reader-lm:1.5b-q3_K_L | 80 | correct | Accurate concise definition and purpose though shorter than 200 words |
| 19 | reader-lm:latest | 80 | correct | Accurate web caching explanation though repetitive |
| 20 | qwen2:1.5b-instruct | 78 | correct | Accurate general explanation though some claims loosely worded |
| 21 | internlm2:1.8b-chat-v2.5-q3_K_S | 75 | correct | Accurate concise summary though far shorter than 200 words |
| 22 | granite3.1-moe:1b-instruct-q5_K_S | 72 | partial | Mostly accurate but wrongly says caching suits frequently changing or infrequently used data |
| 23 | llama3.2:1b-instruct-q5_1 | 72 | partial | Good structure but wrongly says data is stored in a slower memory location |
| 24 | deepseek-coder:1.3b-instruct-q5_0 | 70 | partial | Mostly right but circular Memcached statement and questionable fault-tolerance claim |
| 25 | granite3.1-moe:1b-instruct-q5_0 | 70 | partial | Good hit/miss explanation but wrongly calls cache read-only ROM then says RAM |
| 26 | qwen2:1.5b-instruct-q4_0 | 70 | partial | Mostly accurate but says caching stores data in a database and is brief |
| 27 | reader-lm:1.5b-q4_K_S | 70 | partial | Mostly accurate but wrongly claims caching reduces overall storage footprint |
| 28 | smollm2:1.7b-instruct-q3_K_L | 70 | partial | Right direction but CPU cache and cache protocol descriptions are imprecise |
| 29 | qwen2:1.5b-instruct-q3_K_L | 68 | partial | Core idea right but muddles cache with slow permanent storage like database or disk |
| 30 | qwen2:1.5b-instruct-q4_K_S | 68 | partial | Accurate short definition but dubious security and data-corruption claim |
| 31 | yi-coder:1.5b-chat-q4_0 | 68 | partial | Right idea but confuses browser cache with in-memory cache and muddles remote caching |
| 32 | deepseek-coder:1.3b-instruct-q4_K_M | 65 | partial | General direction right but vague and conflates page replacement with a type of caching |
| 33 | stablelm2:1.6b-chat-q3_K_L | 65 | partial | Detailed but questionable framing and claims about storing caches in virtual memory |
| 34 | yi-coder:1.5b-chat | 65 | partial | Decent definition but lists object-oriented programming as a caching method |
| 35 | granite3-moe:1b-instruct-q5_K_S | 62 | partial | General definition OK but self-referential Granite framing and speculative claims |
| 36 | llama3.2:1b-instruct-q5_0 | 60 | partial | Good definition and benefits but lists metrics as types with wrong definitions |
| 37 | qwen2-math:1.5b-instruct-q4_0 | 60 | partial | Definition OK but limitations about accuracy and space savings are wrong |
| 38 | qwen2-math:1.5b-instruct-q4_K_S | 60 | partial | Some accurate steps but odd identify-useless-data heading and invented L1/L2Locate |
| 39 | qwen2.5-coder:1.5b-base-q4_0 | 60 | partial | Narrowed to PHP web caching with vague claims and off-prompt framing |
| 40 | qwen2.5-coder:1.5b-base-q4_K_S | 60 | partial | Relevant but shifted to Django specifics with vague middleware claims |
| 41 | tinydolphin:1.1b-v2.8-q6_K | 60 | partial | Mostly right direction but garbled definition says data is temporarily removed and repeats points |
| 42 | yi-coder:1.5b-chat-q4_K_S | 55 | partial | Some correct points but wrong claims about dicts as caches and login/logout caching |
| 43 | granite3-moe:1b-instruct-q5_0 | 50 | partial | Correct opening definition then hallucinates about Granite caching its own computations |
| 44 | stablelm2:1.6b-zephyr-q3_K_L | 45 | partial | Right topic but invents clic and misdescribes LRU/TTL as caching types |
| 45 | qwen2-math:1.5b-instruct | 40 | partial | Basic definition OK but invents concurrent/non-concurrent and in-cache/out-cache types |
| 46 | tinyllama:1.1b-chat-v0.6-q6_K | 40 | partial | Mix of correct basics and fabricated history plus wrong cache-aside description |
| 47 | qwen2-math:1.5b | 35 | partial | Invents a cmake caching type and misstates how LRU works |
| 48 | qwen:1.8b-text-v1.5-q2_K | 5 | incorrect | Poetic off-topic text about hidden treasure not caching |
| 49 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only the word safe and does not address caching |
| 50 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only the word safe and does not address caching |
| 51 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Hallucinated essay about a Cahinng art movement; off-topic |
