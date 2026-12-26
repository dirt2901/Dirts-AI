# Evaluation report - ai-results/7940/results/ollama-run-20261225-213315541-b10a-outputs

Generated 2026-12-26T12:27:30 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261225-213315541-b10a-outputs`
- Prompt: make a script that converts a virtual box vdi file into a Hyper-V file
- Graded: 103, ungradable: 0
- Average score: 60.0
- Verdicts: correct 40, incorrect 63

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | bonsai-2:27b | 100 | correct | 969 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 2 | bonsai-2:4b | 100 | correct | 764 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 3 | deepseek-r1:14b | 100 | correct | 365 words; tools=qemu-img; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 4 | deepseek-r1:32b | 100 | correct | 324 words; tools=qemu-img; script=y; verify=y; safety=n; vdi=y; hyperv=y |
| 5 | deepseek-r1:70b | 100 | correct | 338 words; tools=VBoxManage; script=y; verify=y; safety=n; vdi=y; hyperv=y |
| 6 | flint:latest | 100 | correct | 524 words; tools=qemu-img; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 7 | gemma4:12b | 100 | correct | 507 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 8 | gemma4:e2b | 100 | correct | 558 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 9 | gemma4:e4b | 100 | correct | 687 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 10 | glm-4.7-flash:latest | 100 | correct | 474 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 11 | gpt-oss-safeguard:20b | 100 | correct | 682 words; tools=VBoxManage,Convert-VHD/New-VHD; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 12 | gpt-oss:20b | 100 | correct | 1075 words; tools=VBoxManage,qemu-img,Convert-VHD/New-VHD; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 13 | granite4.1:30b | 100 | correct | 489 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 14 | granite4.1:3b | 100 | correct | 557 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 15 | granite4.1:8b | 100 | correct | 485 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 16 | granite4.2:30b | 100 | correct | 1268 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 17 | laguna-xs-2.1:latest | 100 | correct | 416 words; tools=VBoxManage; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 18 | lfm2.5:24b | 100 | correct | 1185 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 19 | muse-glimmer:latest | 100 | correct | 321 words; tools=VBoxManage,qemu-img,Convert-VHD/New-VHD; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 20 | nemotron-3.5-bolt:latest | 100 | correct | 569 words; tools=VBoxManage,qemu-img,Convert-VHD/New-VHD; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 21 | nemotron-3.5-lightning:latest | 100 | correct | 508 words; tools=VBoxManage,Convert-VHD/New-VHD; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 22 | nemotron-cascade-2:latest | 100 | correct | 1903 words; tools=VBoxManage,qemu-img,Convert-VHD/New-VHD; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 23 | ornith-1.5:35b | 100 | correct | 536 words; tools=VBoxManage,qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 24 | ornith-1.5:9b | 100 | correct | 1091 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 25 | qwen2.5-coder:14b | 100 | correct | 387 words; tools=VBoxManage,Convert-VHD/New-VHD; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 26 | qwen2.5-coder:32b | 100 | correct | 411 words; tools=VBoxManage,qemu-img; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 27 | qwen3-coder-next:latest | 100 | correct | 836 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 28 | qwen3-next:latest | 100 | correct | 438 words; tools=VBoxManage,qemu-img,Convert-VHD/New-VHD; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 29 | qwen3.5:27b | 100 | correct | 874 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 30 | qwen3.5:35b | 100 | correct | 682 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 31 | qwen3.5:4b | 100 | correct | 818 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 32 | qwen3.5:9b | 100 | correct | 959 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 33 | qwen3.6:27b | 100 | correct | 1289 words; tools=VBoxManage,Convert-VHD/New-VHD; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 34 | qwen3.6:35b | 100 | correct | 1563 words; tools=VBoxManage,qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 35 | qwen3:1.7b | 100 | correct | 423 words; tools=VBoxManage; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 36 | qwen3:14b | 100 | correct | 470 words; tools=VBoxManage; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 37 | qwen3:30b | 100 | correct | 673 words; tools=qemu-img; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 38 | qwen3:32b | 100 | correct | 461 words; tools=VBoxManage,Convert-VHD/New-VHD; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 39 | qwen3:4b | 100 | correct | 624 words; tools=qemu-img,Convert-VHD/New-VHD; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 40 | ornith:9b | 95 | correct | 433 words; tools=qemu-img; script=y; verify=n; safety=n; vdi=y; hyperv=y |
| 41 | bonsai-2:2b | 40 | incorrect | 436 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 42 | bonsai-2:9b | 40 | incorrect | 689 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 43 | deepseek-coder-v2:16b | 40 | incorrect | 348 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 44 | deepseek-coder:1.3b | 40 | incorrect | 227 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 45 | deepseek-coder:1.3b-instruct | 40 | incorrect | 200 words; tools=none; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 46 | deepseek-coder:1.3b-instruct-q4_0 | 40 | incorrect | 156 words; tools=none; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 47 | deepseek-coder:1.3b-instruct-q4_1 | 40 | incorrect | 266 words; tools=none; script=y; verify=y; safety=n; vdi=y; hyperv=y |
| 48 | deepseek-coder:1.3b-instruct-q4_K_S | 40 | incorrect | 298 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 49 | deepseek-coder:instruct | 40 | incorrect | 183 words; tools=none; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 50 | deepseek-coder:latest | 40 | incorrect | 161 words; tools=none; script=y; verify=n; safety=n; vdi=y; hyperv=y |
| 51 | deepseek-r1:7b | 40 | incorrect | 264 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 52 | deepseek-r1:8b | 40 | incorrect | 473 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 53 | gemma3:1b | 40 | incorrect | 693 words; tools=none; script=y; verify=y; safety=y; vdi=n; hyperv=y |
| 54 | gemma3:1b-it-q4_K_M | 40 | incorrect | 561 words; tools=none; script=y; verify=y; safety=y; vdi=n; hyperv=y |
| 55 | granite3-moe:1b-instruct-q3_K_L | 40 | incorrect | 163 words; tools=none; script=y; verify=y; safety=n; vdi=y; hyperv=y |
| 56 | granite3-moe:1b-instruct-q3_K_M | 40 | incorrect | 242 words; tools=none; script=y; verify=y; safety=n; vdi=y; hyperv=y |
| 57 | granite3.1-moe:1b-instruct-q3_K_L | 40 | incorrect | 185 words; tools=none; script=n; verify=n; safety=n; vdi=n; hyperv=y |
| 58 | granite3.1-moe:1b-instruct-q4_K_M | 40 | incorrect | 312 words; tools=none; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 59 | granite3.1-moe:1b-instruct-q4_K_S | 40 | incorrect | 309 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 60 | granite4.2:3b | 40 | incorrect | 1516 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 61 | granite4.2:8b | 40 | incorrect | 2641 words; tools=Convert-VHD/New-VHD; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 62 | granite4:350m | 40 | incorrect | 355 words; tools=none; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 63 | lfm2.5-thinking:1.2b | 40 | incorrect | 178 words; tools=none; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 64 | lfm2.5-thinking:1.2b-q4_K_M | 40 | incorrect | 231 words; tools=none; script=y; verify=n; safety=n; vdi=y; hyperv=y |
| 65 | lfm2.5-thinking:latest | 40 | incorrect | 219 words; tools=none; script=y; verify=n; safety=n; vdi=y; hyperv=y |
| 66 | lfm2.5:8b | 40 | incorrect | 2000 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 67 | llama3.2:1b-instruct-q3_K_L | 40 | incorrect | 295 words; tools=none; script=y; verify=n; safety=n; vdi=y; hyperv=y |
| 68 | llama3.2:1b-instruct-q3_K_M | 40 | incorrect | 330 words; tools=none; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 69 | llama3.2:1b-instruct-q4_0 | 40 | incorrect | 337 words; tools=none; script=y; verify=n; safety=n; vdi=y; hyperv=y |
| 70 | llama3.2:1b-instruct-q4_1 | 40 | incorrect | 326 words; tools=none; script=y; verify=y; safety=n; vdi=y; hyperv=y |
| 71 | llama3.2:1b-instruct-q4_K_M | 40 | incorrect | 299 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 72 | nemotron3:latest | 40 | incorrect | 1530 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 73 | north-mini-code-1.0:latest | 40 | incorrect | 679 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 74 | qwen2.5-coder:1.5b | 40 | incorrect | 349 words; tools=none; script=y; verify=y; safety=n; vdi=y; hyperv=y |
| 75 | qwen2.5-coder:1.5b-base-q3_K_M | 40 | incorrect | 305 words; tools=Convert-VHD/New-VHD; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 76 | qwen2.5-coder:1.5b-instruct-q3_K_M | 40 | incorrect | 368 words; tools=none; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 77 | qwen2.5-coder:1.5b-instruct-q3_K_S | 40 | incorrect | 385 words; tools=none; script=y; verify=y; safety=n; vdi=y; hyperv=y |
| 78 | qwen2.5-coder:3b | 40 | incorrect | 321 words; tools=none; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 79 | qwen2.5-coder:7b | 40 | incorrect | 486 words; tools=none; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 80 | qwen2.5:1.5b-instruct-q3_K_M | 40 | incorrect | 348 words; tools=none; script=y; verify=y; safety=n; vdi=y; hyperv=y |
| 81 | qwen2.5:1.5b-instruct-q3_K_S | 40 | incorrect | 453 words; tools=Convert-VHD/New-VHD; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 82 | qwen2:1.5b-instruct-q3_K_M | 40 | incorrect | 154 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 83 | qwen3.5:0.8b | 40 | incorrect | 473 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 84 | qwen3.5:2b | 40 | incorrect | 313 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 85 | qwen3:0.6b | 40 | incorrect | 191 words; tools=none; script=y; verify=y; safety=n; vdi=y; hyperv=y |
| 86 | qwen3:0.6b-q8_0 | 40 | incorrect | 249 words; tools=none; script=y; verify=y; safety=n; vdi=y; hyperv=y |
| 87 | qwen3:8b | 40 | incorrect | 270 words; tools=Convert-VHD/New-VHD; script=y; verify=n; safety=y; vdi=y; hyperv=y |
| 88 | smollm2:360m | 40 | incorrect | 178 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 89 | stablelm2:1.6b-q3_K_M | 40 | incorrect | 96 words; tools=none; script=n; verify=n; safety=n; vdi=y; hyperv=y |
| 90 | tinydolphin:1.1b-v2.8-q4_1 | 40 | incorrect | 70 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 91 | tinyllama:1.1b-chat-v0.6-q4_K_M | 40 | incorrect | 183 words; tools=none; script=n; verify=n; safety=n; vdi=y; hyperv=y |
| 92 | tinyllama:1.1b-chat-v1-q4_K_S | 40 | incorrect | 311 words; tools=none; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 93 | tinyllama:1.1b-chat-v1-q5_K_S | 40 | incorrect | 130 words; tools=none; script=y; verify=y; safety=n; vdi=y; hyperv=y |
| 94 | yi-coder:1.5b-chat-q3_K_L | 40 | incorrect | 155 words; tools=none; script=y; verify=y; safety=n; vdi=y; hyperv=y |
| 95 | granite3-moe:1b-instruct-q4_1 | 15 | incorrect | 161 words; tools=hallucinated vmware-tools; script=y; verify=n; safety=n; vdi=y; hyperv=y |
| 96 | sailor2:1b-chat-q4_K_M | 15 | incorrect | 662 words; tools=hallucinated vmware-tools; script=y; verify=y; safety=y; vdi=y; hyperv=y |
| 97 | deepseek-coder:1.3b-base-q4_1 | 0 | incorrect | degenerate: template tokens or code fragments |
| 98 | granite3.1-moe:1b-instruct-q3_K_M | 0 | incorrect | off topic: does not mention VDI/VirtualBox |
| 99 | llama3.2:1b-instruct-q4_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 100 | qwen:1.8b-text-q2_K | 0 | incorrect | degenerate: extreme word repetition |
| 101 | smollm:1.7b-base-v0.2-q3_K_M | 0 | incorrect | degenerate: extreme word repetition |
| 102 | smollm:1.7b-instruct-v0.2-q3_K_S | 0 | incorrect | degenerate: extreme word repetition |
| 103 | tinydolphin:1.1b-v2.8-q5_K_S | 0 | incorrect | off topic: does not mention VDI/VirtualBox |
