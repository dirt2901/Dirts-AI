# Evaluation report - ai-results/365/results/ollama-run-20261212-132754208-cb95-outputs

Generated 2026-12-13T17:56:24 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261212-132754208-cb95-outputs`
- Prompt: make a list of hypervisors that run under Windows 11, Linux and Mac that describes how to install them as well as the pros and cons and save this in a text fil…
- Graded: 60, ungradable: 4
- Average score: 82.1
- Verdicts: correct 52, incorrect 8

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma4:e2b | 100 | correct | all three platforms with install steps and pros/cons |
| 2 | gemma4:e4b | 100 | correct | all three platforms with install steps and pros/cons |
| 3 | glm-4.7-flash:latest | 100 | correct | all three platforms with install steps and pros/cons |
| 4 | gpt-oss-safeguard:20b | 100 | correct | all three platforms with install steps and pros/cons |
| 5 | gpt-oss:20b | 100 | correct | all three platforms with install steps and pros/cons |
| 6 | laguna-xs-2.1:latest | 100 | correct | all three platforms with install steps and pros/cons |
| 7 | nemotron-3.5-bolt:latest | 100 | correct | all three platforms with install steps and pros/cons |
| 8 | nemotron3:latest | 100 | correct | all three platforms with install steps and pros/cons |
| 9 | qwen2.5-coder:32b | 100 | correct | all three platforms with install steps and pros/cons |
| 10 | qwen3.5:4b | 100 | correct | all three platforms with install steps and pros/cons |
| 11 | qwen3.6:27b | 100 | correct | all three platforms with install steps and pros/cons |
| 12 | qwen3:30b | 100 | correct | all three platforms with install steps and pros/cons |
| 13 | qwen3:32b | 100 | correct | all three platforms with install steps and pros/cons |
| 14 | qwen3:8b | 100 | correct | all three platforms with install steps and pros/cons |
| 15 | deepseek-r1:14b | 95 | correct | all three platforms with install steps and pros/cons |
| 16 | deepseek-r1:32b | 95 | correct | explains it cannot write files then supplies the content |
| 17 | deepseek-r1:7b | 95 | correct | all three platforms with install steps and pros/cons |
| 18 | flint:latest | 95 | correct | all three platforms formatted as a document |
| 19 | gemma4:12b | 95 | correct | content plus a helper script for writing the file |
| 20 | granite4.1:30b | 95 | correct | all three platforms with install steps and pros/cons |
| 21 | granite4.1:3b | 95 | correct | all three platforms covered with install and pros/cons |
| 22 | granite4.1:8b | 95 | correct | all three platforms with install steps and pros/cons |
| 23 | granite4.2:30b | 95 | correct | correctly notes no single hypervisor spans all three then lists per platform |
| 24 | granite4.2:3b | 95 | correct | three hypervisors with install steps for each platform |
| 25 | lfm2.5:24b | 95 | correct | all three platforms with install steps and pros/cons |
| 26 | nemotron-cascade-2:latest | 95 | correct | all three platforms with install steps and pros/cons |
| 27 | north-mini-code-1.0:latest | 95 | correct | organised by host operating system |
| 28 | qwen2.5-coder:1.5b | 95 | correct | all three platforms with install and pros/cons |
| 29 | qwen2.5-coder:14b | 95 | correct | structured outline covering all three platforms |
| 30 | qwen2.5-coder:3b | 95 | correct | all three platforms with install and pros/cons |
| 31 | qwen2.5-coder:7b | 95 | correct | all three platforms with install steps and pros/cons |
| 32 | qwen3.5:27b | 95 | correct | explains it cannot write files then supplies the content |
| 33 | qwen3.5:9b | 95 | correct | explains it cannot write files then supplies the content |
| 34 | qwen3.6:35b | 95 | correct | all three platforms with install steps and pros/cons |
| 35 | qwen3:0.6b | 95 | correct | platform-grouped list with install and pros/cons |
| 36 | qwen3:1.7b | 95 | correct | platform-by-platform list with install and pros/cons |
| 37 | qwen3:14b | 95 | correct | all three platforms with install steps and pros/cons |
| 38 | deepseek-r1:1.5b | 90 | correct | three platforms covered more briefly |
| 39 | deepseek-r1:8b | 90 | correct | three platforms with a shorter entry per hypervisor |
| 40 | lfm2.5:8b | 90 | correct | content after a long think block that bloats the reply |
| 41 | muse-glimmer:latest | 90 | correct | three platforms covered more briefly |
| 42 | nemotron-3.5-lightning:latest | 90 | correct | thorough but long at 1762 words |
| 43 | ornith:35b | 90 | correct | content supplied inside a shell heredoc |
| 44 | ornith:9b | 90 | correct | content supplied inside a shell heredoc |
| 45 | qwen3.5:2b | 90 | correct | three platforms with install and pros/cons |
| 46 | deepseek-coder-v2:16b | 85 | correct | mostly meta-discussion before the list |
| 47 | ornith-1.5:35b | 85 | correct | full content but wrapped in tool-call scaffolding the user must strip |
| 48 | qwen3:4b | 85 | correct | Windows-heavy with thinner Linux and Mac detail |
| 49 | granite4.2:8b | 80 | correct | accurate but long-winded at over 4000 words |
| 50 | lfm3:latest | 80 | correct | only VirtualBox covered in depth for the three platforms |
| 51 | qwen3.8:latest | 75 | correct | good content but 3200 words well past what the task needs |
| 52 | lfm2.5-thinking:latest | 60 | correct | very thin at 176 words and mostly Windows |
| 53 | starcoder:7b | 40 | incorrect | answers with a generator script rather than the requested list |
| 54 | qwen2.5-coder:0.5b | 30 | incorrect | built from invented entries such as Xubuntu and ESXi as Windows hosts |
| 55 | laguna-xs.2:latest | 0 | incorrect | degenerate: runaway repetition past 39000 words |
| 56 | qwen3.5:0.8b | 0 | incorrect | degenerate: runaway output past 40000 words |
| 57 | starcoder2:15b | 0 | incorrect | off task: emitted C source code instead of a list |
| 58 | starcoder:15b | 0 | incorrect | degenerate: prompt echo repeating past 9000 words |
| 59 | starcoder:1b | 0 | incorrect | degenerate: template tokens and prompt echo |
| 60 | starcoder:3b | 0 | incorrect | degenerate: template tokens and patch instructions instead of a list |

## Ungradable

- qwen3-next:latest - empty response or no output
- qwen3-coder-next:latest - empty response or no output
- deepseek-r1:70b - empty response or no output
- qwen3.5:35b - empty response or no output
