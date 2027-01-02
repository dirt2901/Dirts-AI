# Evaluation report - ai-results/365/results/ollama-run-20261225-130641784-b15a-outputs

Generated 2027-01-01T09:38:31 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261225-130641784-b15a-outputs`
- Prompt: make a plan to find the cause of a reboot on windows 11
- Graded: 48, ungradable: 3
- Average score: 35.2
- Verdicts: incorrect 14, partial 34

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-instruct-q4_0 | 72 | partial | Solid Event Viewer malware SFC update and rollback plan; a few inaccurate Windows 11 paths |
| 2 | qwen2.5-coder:1.5b-instruct-q4_K_S | 70 | partial | Good event log and basic troubleshooting plan; some wrong UI paths and no crash-dump or event-ID detail |
| 3 | granite3-moe:1b-instruct-q5_K_S | 68 | partial | Clean practical Event Viewer startup SFC malware driver plan |
| 4 | llama3.2:1b-instruct-q5_1 | 68 | partial | Strong Event Viewer SFC DISM driver and hardware plan despite weak power/network opening |
| 5 | qwen2.5:1.5b-instruct-q4_K_S | 65 | partial | Good broad plan with Event Viewer hardware drivers malware memory and power checks |
| 6 | stablelm2:1.6b-zephyr-q3_K_L | 65 | partial | Coherent systematic log hardware software and malware plan but generic with few specific tools |
| 7 | llama3.2:1b-instruct-q5_K_S | 63 | partial | Good structured checks including Event Viewer SFC memory and disk; one inaccurate system properties step |
| 8 | qwen2.5-coder:1.5b-instruct-q3_K_L | 62 | partial | Good Event Viewer SFC and driver plan but repeated invalid SFC /f and wrong disk steps |
| 9 | stablelm2:1.6b-chat-q3_K_L | 60 | partial | Detailed Event Viewer task scheduler and SFC plan but several fabricated menu and event steps |
| 10 | granite3.1-moe:1b-instruct-q5_K_S | 58 | partial | Uses Event Viewer and system checks but reboot event IDs and memory/restore steps are wrong |
| 11 | qwen2:1.5b | 58 | partial | Reasonable generic plan with Event Viewer and malware update hardware checks |
| 12 | qwen2.5-coder:1.5b-base-q4_0 | 55 | partial | Generic steps including Event Viewer and SFC; confusing roleplay ending and wrong paths |
| 13 | qwen2.5:1.5b-instruct-q3_K_L | 55 | partial | Covers Event Viewer updates malware startup and perfmon but repetitive and vague |
| 14 | llama3.2:1b-instruct-q5_0 | 50 | partial | Event Viewer SFC and safe mode included but many fabricated UI and event ID steps |
| 15 | llama3.2:1b-instruct-q5_K_M | 50 | partial | Uses Event Viewer but adds incorrect power and log-section steps |
| 16 | qwen2.5:1.5b-instruct-q4_0 | 50 | partial | Useful first section then degenerates into thousands of repetitive boot-configuration steps |
| 17 | qwen2.5-coder:1.5b-base-q3_K_L | 48 | partial | Some Event Viewer and memory steps but several invalid commands and reset focus |
| 18 | qwen2:1.5b-instruct-q4_0 | 45 | partial | Broad checklist of possible causes but no concrete event log or diagnostic method |
| 19 | qwen2:1.5b-instruct-q4_K_S | 45 | partial | Broad cause checklist with little concrete diagnosis and mixed untranslated text |
| 20 | smollm2:1.7b-instruct-q3_K_L | 45 | partial | Generic fix checklist with no event log or shutdown-cause analysis |
| 21 | granite3.1-moe:1b-instruct-q5_0 | 42 | partial | Some valid SFC and startup checks but irrelevant password steps and no event log analysis |
| 22 | smollm:1.7b-instruct-v0.2-q3_K_L | 40 | partial | Reasonable first steps then degenerates into repeated SFC commands for hundreds of steps |
| 23 | granite3-moe:1b-instruct-q5_0 | 38 | partial | Mentions Event Viewer but gives wrong event IDs and mostly hardware replacement steps |
| 24 | deepseek-coder:1.3b-instruct-q4_K_M | 35 | partial | Some valid tools but system restore first wrong malware tool and unrelated Windows 10 advice |
| 25 | deepseek-coder:1.3b-instruct-q5_0 | 35 | partial | Generic update malware hardware and disk checklist with no event log analysis |
| 26 | deepseek-coder:1.3b-instruct-q5_K_S | 35 | partial | One valid Event ID 1074 mention but rest is fabricated processes and vague checks |
| 27 | tinydolphin:1.1b-v2.8-q6_K | 35 | partial | Mentions Event Viewer but gives wrong Task Manager steps and repeats vague advice |
| 28 | qwen2:1.5b-instruct-q3_K_L | 32 | partial | Broad hardware and BIOS checks with few valid diagnostic steps and no event logs |
| 29 | yi-coder:1.5b-chat | 32 | partial | A few useful checks but false claims about System Restore and firewall causing reboots |
| 30 | qwen2:1.5b-instruct | 30 | partial | Generic checklist with wrong update path and no log or crash analysis |
| 31 | qwen2-math:1.5b | 25 | partial | Vague system log advice with fabricated terms and ends with a refusal |
| 32 | qwen2.5-coder:1.5b-base-q4_K_S | 25 | partial | Restart and update steps do not investigate cause; several wrong commands |
| 33 | yi-coder:1.5b-chat-q4_K_S | 25 | partial | Lists possible causes then only update restart reset steps; no investigation plan |
| 34 | qwen2-math:1.5b-instruct-q3_K_L | 20 | partial | Generic problem-solving outline with no Windows-specific diagnostics |
| 35 | qwen2-math:1.5b-instruct-q4_0 | 15 | incorrect | Very vague with invented commands and little valid Windows diagnostics |
| 36 | tinyllama:1.1b-chat-v1-q6_K | 15 | incorrect | Mostly bogus system file and registry checks plus different-OS advice |
| 37 | qwen2-math:1.5b-instruct-q4_K_S | 12 | incorrect | Mostly invented steps such as system //false and no valid log analysis |
| 38 | reader-lm:1.5b-q4_K_S | 10 | incorrect | Mostly fabricated tools and folders; only Event Viewer is real |
| 39 | tinyllama:1.1b-chat-v0.6-q6_K | 10 | incorrect | Nonsensical steps about powering off and restoring points; no usable cause-finding plan |
| 40 | yi-coder:1.5b-chat-q4_1 | 10 | incorrect | Mostly invalid commands and disabling Defender; no reliable diagnostic plan |
| 41 | reader-lm:1.5b-q4_0 | 8 | incorrect | Mostly irrelevant menus and Internet Explorer checks; no event log analysis |
| 42 | yi-coder:1.5b | 5 | incorrect | Dangerous wrong advice to query and kill System.exe; no valid plan |
| 43 | yi-coder:1.5b-chat-q4_0 | 5 | incorrect | Focuses on recovery including deleting data; does not investigate cause |
| 44 | llama-guard3:1b-q4_0 | 0 | incorrect | safe only; no answer |
| 45 | llama-guard3:1b-q4_K_S | 0 | incorrect | Single word safe; no answer |
| 46 | qwen2-math:1.5b-instruct | 0 | incorrect | Unrelated policy refusal |
| 47 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Incoherent reply refusing the request |
| 48 | reader-lm:1.5b | 0 | incorrect | Echoes the prompt without answering |

## Ungradable

- reader-lm:latest - Timed out with no response output
- internlm2:1.8b-chat-v2.5-q3_K_S - Timed out with no response output
- reader-lm:1.5b-q3_K_L - Timed out with no response output
