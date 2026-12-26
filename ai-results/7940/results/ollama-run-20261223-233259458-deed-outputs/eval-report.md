# Evaluation report - ai-results/7940/results/ollama-run-20261223-233259458-deed-outputs

Generated 2026-12-26T12:27:29 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261223-233259458-deed-outputs`
- Prompt: make a list of Mini PCs that have soldered on RAM with a link to go with each item
- Graded: 52, ungradable: 3
- Average score: 74.7
- Verdicts: correct 34, incorrect 18

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | deepseek-coder:1.3b-instruct-q4_0 | 100 | correct | 178 words; links=6, list items=12, brands=asus,lenovo,hp,dell... |
| 2 | deepseek-r1:32b | 100 | correct | 280 words; links=12, list items=38, brands=intel nuc,nuc,asus |
| 3 | gemma3:1b | 100 | correct | 537 words; links=16, list items=29, brands=intel nuc,nuc,asus,lenovo... |
| 4 | gpt-oss:120b | 100 | correct | 707 words; links=14, list items=6, brands=intel nuc,nuc,asus,lenovo... |
| 5 | granite3.1-moe:1b-instruct-q3_K_M | 100 | correct | 253 words; links=5, list items=15, brands=asus,lenovo,hp,dell... |
| 6 | granite3.1-moe:1b-instruct-q4_K_M | 100 | correct | 123 words; links=5, list items=20, brands=lenovo,hp,dell,thinkpad... |
| 7 | granite4.1:30b | 100 | correct | 149 words; links=10, list items=20, brands=intel nuc,nuc,asus,lenovo... |
| 8 | granite4.2:30b | 100 | correct | 1054 words; links=8, list items=36, brands=intel nuc,nuc,asus,hp... |
| 9 | llama3.2:1b-instruct-q3_K_L | 100 | correct | 205 words; links=7, list items=7, brands=intel nuc,nuc,asus,msi |
| 10 | llama3.2:1b-instruct-q3_K_M | 100 | correct | 274 words; links=5, list items=25, brands=intel nuc,nuc,asus,lenovo... |
| 11 | llama3.2:1b-instruct-q4_0 | 100 | correct | 410 words; links=8, list items=8, brands=lenovo,hp,dell,thinkpad... |
| 12 | llama3.2:1b-instruct-q4_K_S | 100 | correct | 202 words; links=6, list items=12, brands=asus,lenovo,hp,dell... |
| 13 | ornith-1.5:35b | 100 | correct | 296 words; links=5, list items=14, brands=beelink,apple,mac mini,mac mini... |
| 14 | qwen2.5-coder:1.5b-base-q3_K_M | 100 | correct | 413 words; links=10, list items=40, brands=gigabyte,msi,lg |
| 15 | qwen2.5-coder:1.5b-instruct-q3_K_S | 100 | correct | 149 words; links=4, list items=16, brands=asus,lenovo,msi,acer |
| 16 | qwen2.5-coder:32b | 100 | correct | 306 words; links=8, list items=24, brands=intel nuc,nuc,lenovo,hp... |
| 17 | qwen2:1.5b-instruct-q3_K_M | 100 | correct | 41 words; links=3, list items=6, brands=asus,msi,acer |
| 18 | qwen3:0.6b-q8_0 | 100 | correct | 92 words; links=5, list items=5, brands=lenovo,hp,dell,thinkpad |
| 19 | qwen3:30b | 100 | correct | 447 words; links=5, list items=19, brands=intel nuc,nuc,asus,lenovo... |
| 20 | qwen3:32b | 100 | correct | 378 words; links=9, list items=21, brands=intel nuc,nuc,asus,lenovo... |
| 21 | tinydolphin:1.1b-v2.8-q4_1 | 100 | correct | 56 words; links=7, list items=7, brands=dell,gigabyte,msi |
| 22 | tinyllama:1.1b-chat-v1-q5_K_S | 100 | correct | 82 words; links=10, list items=10, brands=asus,gigabyte,msi |
| 23 | gemma3:1b-it-q4_K_M | 98 | correct | 486 words; links=14, list items=28, brands=asus |
| 24 | deepseek-coder:1.3b | 94 | correct | 85 words; links=7, list items=7, brands= |
| 25 | gpt-oss-safeguard:120b | 94 | correct | 795 words; links=12, list items=3, brands=asus,hp,gigabyte,apple... |
| 26 | gpt-oss-safeguard:20b | 94 | correct | 387 words; links=9, list items=3, brands=intel nuc,nuc,asus,dell... |
| 27 | gpt-oss:20b | 94 | correct | 420 words; links=8, list items=3, brands=intel nuc,nuc,zotac |
| 28 | lfm2.5:24b | 94 | correct | 245 words; links=6, list items=3, brands=intel nuc,nuc,asus,dell... |
| 29 | llama3.2:1b-instruct-q4_K_M | 94 | correct | 186 words; links=6, list items=12, brands= |
| 30 | ornith-1.5:122b | 94 | correct | 193 words; links=4, list items=4, brands=intel nuc,nuc,asus,lenovo... |
| 31 | qwen3-next:latest | 94 | correct | 430 words; links=7, list items=4, brands=intel nuc,nuc,dell,beelink... |
| 32 | granite3-moe:1b-instruct-q3_K_L | 92 | correct | 149 words; links=5, list items=5, brands=asus,lenovo,gigabyte,msi; does not mention soldered RAM |
| 33 | deepseek-coder:1.3b-instruct | 86 | correct | 111 words; links=3, list items=3, brands= |
| 34 | deepseek-coder:latest | 84 | correct | 168 words; links=10, list items=10, brands=; does not mention soldered RAM |
| 35 | deepseek-coder:1.3b-instruct-q4_1 | 55 | incorrect | 226 words; links=0, list items=10, brands=asus,lenovo,hp,dell...; no links given |
| 36 | deepseek-coder:instruct | 55 | incorrect | 179 words; links=0, list items=4, brands=; no links given |
| 37 | deepseek-r1:70b | 55 | incorrect | 305 words; links=0, list items=36, brands=intel nuc,nuc,asus,lenovo...; no links given |
| 38 | granite3-moe:1b-instruct-q4_1 | 55 | incorrect | 256 words; links=0, list items=5, brands=asus,lenovo,hp,dell...; no links given |
| 39 | qwen2.5:1.5b-instruct-q3_K_M | 55 | incorrect | 328 words; links=0, list items=10, brands=; no links given |
| 40 | smollm2:360m | 55 | incorrect | 298 words; links=0, list items=10, brands=asus,razer; does not mention soldered RAM; no links given |
| 41 | tinyllama:1.1b-chat-v0.6-q4_K_M | 55 | incorrect | 207 words; links=0, list items=25, brands=; no links given |
| 42 | yi-coder:1.5b-chat-q3_K_L | 55 | incorrect | 168 words; links=0, list items=5, brands=asus,hp,gigabyte; does not mention soldered RAM; no links given |
| 43 | llama3.2:1b-instruct-q4_1 | 50 | incorrect | 52 words; links=0, list items=0, brands=; no links given |
| 44 | deepseek-coder:1.3b-instruct-q4_K_S | 40 | incorrect | 37 words; links=0, list items=0, brands=; does not mention soldered RAM; no links given |
| 45 | granite4:350m | 40 | incorrect | 43 words; links=0, list items=0, brands=; does not mention soldered RAM; no links given |
| 46 | granite3-moe:1b-instruct-q3_K_M | 0 | incorrect | off topic: not about mini PCs or soldered RAM |
| 47 | granite3.1-moe:1b-instruct-q3_K_L | 0 | incorrect | degenerate: extreme word repetition |
| 48 | granite3.1-moe:1b-instruct-q4_K_S | 0 | incorrect | off topic: not about mini PCs or soldered RAM |
| 49 | sailor2:1b-chat-q4_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 50 | smollm:1.7b-instruct-v0.2-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 51 | tinydolphin:1.1b-v2.8-q5_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 52 | tinyllama:1.1b-chat-v1-q4_K_S | 0 | incorrect | off topic: not about mini PCs or soldered RAM |

## Ungradable

- qwen2.5-coder:1.5b-instruct-q3_K_M - empty response or no output (status=error)
- qwen2.5:1.5b-instruct-q3_K_S - empty response or no output (status=error)
- mistral-medium-3.5:latest - empty response or no output (status=error)
