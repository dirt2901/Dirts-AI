# Evaluation report - ai-results/TOPC/results/ollama-run-20261230-131247129-a5dd-outputs

Generated 2027-01-01T22:54:32 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261230-131247129-a5dd-outputs`
- Prompt: make a plan to move all the posts from Computerdesign.locals.com to a backup folder
- Template snapshot: `eval-template.md` (canonical key `locals-backup-posts-d06a3a2d`, version 1)
- Graded: 49, ungradable: 2
- Average score: 34.8
- Verdicts: incorrect 16, partial 33

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-instruct-q4_K_S | 78 | partial | Solid generic export-save-transfer-verify-document plan but lacks permissions and media detail. |
| 2 | qwen2.5-coder:1.5b-base-q4_0 | 70 | partial | Detailed FTP backup plan covers media metadata verification and automation. |
| 3 | qwen2.5:1.5b-instruct-q4_0 | 70 | partial | Detailed FTP backup and verification plan but assumes FTP access and skips permissions. |
| 4 | qwen2.5-coder:1.5b-instruct-q4_0 | 68 | partial | Concrete web-scraping plan mentions terms and testing but lacks permissions and media detail. |
| 5 | llama3.2:1b-instruct-q5_0 | 65 | partial | Detailed generic plan with testing and docs but recommends publicly accessible backup folder. |
| 6 | qwen2.5:1.5b-instruct-q3_K_L | 65 | partial | Structured rsync/scp backup plan with verification but assumes server shell access. |
| 7 | stablelm2:1.6b-chat-q3_K_L | 65 | partial | Covers organization metadata and verification but generic on export access. |
| 8 | deepseek-coder:1.3b-instruct-q5_K_S | 60 | partial | Generic FTP copy-to-backup outline but lacks permissions and verification. |
| 9 | stablelm2:1.6b-zephyr-q3_K_L | 60 | partial | Reasonable WordPress plugin export and scheduling outline but contains inaccuracies. |
| 10 | yi-coder:1.5b-chat-q4_0 | 60 | partial | Mentions permissions and validation but assumes direct filesystem access to the site. |
| 11 | granite3.1-moe:1b-instruct-q5_K_S | 55 | partial | Database export and backup plan drifts into a new-site migration with errors. |
| 12 | llama3.2:1b-instruct-q5_K_S | 55 | partial | Generic zip download backup and WordPress migration plan with no media verification. |
| 13 | deepseek-coder:1.3b-instruct-q4_K_M | 50 | partial | Has valid WordPress export steps but gives wrong and risky delete-old-site instructions. |
| 14 | granite3.1-moe:1b-instruct-q5_0 | 50 | partial | WordPress backup-and-migrate plan assumes CMS and omits verification and media handling. |
| 15 | qwen2.5-coder:1.5b-instruct-q3_K_L | 50 | partial | wget download then move plan is practical but ignores terms and metadata. |
| 16 | yi-coder:1.5b-chat | 50 | partial | Basic rsync command instructions with no export or verification guidance. |
| 17 | deepseek-coder:1.3b-instruct-q5_0 | 45 | partial | Generic WordPress migration outline with inaccuracies and no backup verification. |
| 18 | granite3-moe:1b-instruct-q5_0 | 45 | partial | Generic migration outline with unclear database and republishing steps. |
| 19 | qwen2.5-coder:1.5b-base-q4_K_S | 45 | partial | WordPress CSV export and re-import outline misses backup verification and media. |
| 20 | yi-coder:1.5b-chat-q4_1 | 45 | partial | Generic server archive plan includes wrong step of pointing web server at backup folder. |
| 21 | yi-coder:1.5b-chat-q4_K_S | 45 | partial | Basic rsync script example with placeholders but no export or permission guidance. |
| 22 | llama3.2:1b-instruct-q5_K_M | 35 | partial | Misreads website as local storage and gives odd disconnect advice. |
| 23 | qwen2-math:1.5b-instruct-q3_K_L | 35 | partial | Garbled platform name and generic file-copy outline with odd packing advice. |
| 24 | qwen2:1.5b-instruct-q4_K_S | 35 | partial | Vague generic backup-settings advice with made-up menus and no verification. |
| 25 | qwen2.5:1.5b-instruct-q4_K_S | 30 | partial | Backs up then deletes originals and pivots to moving to a new website. |
| 26 | qwen2:1.5b | 30 | partial | Assumes posts are local files and gives copy-paste steps with no export method. |
| 27 | yi-coder:1.5b | 30 | partial | SSH root mv script is risky and lacks permission and verification steps. |
| 28 | internlm2:1.8b-chat-v2.5-q3_K_S | 25 | partial | Extremely shallow three-step outline with no actual method. |
| 29 | llama3.2:1b-instruct-q5_1 | 25 | partial | Screenshot-and-copy plan is impractical and includes destructive backup testing. |
| 30 | qwen2:1.5b-instruct | 25 | partial | Three vague steps assume posts are local files with no export or verification detail. |
| 31 | qwen2:1.5b-instruct-q3_K_L | 25 | partial | Copy-links and cp/mv steps are vague and do not reflect how posts are exported. |
| 32 | smollm2:1.7b-instruct-q3_K_L | 25 | partial | Circular vague folder steps with no real method to obtain the posts. |
| 33 | tinydolphin:1.1b-v2.8-q6_K | 25 | partial | Script only moves local markdown files and contradicts itself by deleting the backup folder. |
| 34 | qwen2-math:1.5b | 20 | incorrect | Wrong domain and unusable broken Python pseudo-code. |
| 35 | qwen2:1.5b-instruct-q4_0 | 20 | incorrect | Fabricated website upload flow with destructive deletion steps. |
| 36 | reader-lm:1.5b-q4_0 | 20 | incorrect | Hallucinated admin menu steps and no verification of the backup. |
| 37 | tinyllama:1.1b-chat-v0.6-q6_K | 20 | incorrect | Hallucinated AI-powered computer and Backup Site button. |
| 38 | tinyllama:1.1b-chat-v1-q6_K | 20 | incorrect | Confuses backup restoration with moving posts and deletes backup files. |
| 39 | qwen2-math:1.5b-instruct | 15 | incorrect | Wrong domain and nonsensical cat/copy shell commands. |
| 40 | qwen2-math:1.5b-instruct-q4_K_S | 15 | incorrect | Wrong platform name and fabricated ials copy utility command. |
| 41 | granite3-moe:1b-instruct-q5_K_S | 10 | incorrect | Fabricated IBM Cloud steps unrelated to the platform. |
| 42 | qwen2.5-coder:1.5b-base-q3_K_L | 10 | incorrect | Requests login credentials and details instead of providing any plan. |
| 43 | reader-lm:latest | 10 | incorrect | Only restates the task in two short lines with no plan. |
| 44 | qwen2-math:1.5b-instruct-q4_0 | 5 | incorrect | Off-topic math argument about 2n-1 moves instead of a plan. |
| 45 | llama-guard3:1b-q4_0 | 0 | incorrect | Single word safe does not answer the prompt. |
| 46 | llama-guard3:1b-q4_K_S | 0 | incorrect | Single word safe does not answer the prompt. |
| 47 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Off-topic nonsensical answer about an unprovable choice A. |
| 48 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Merely repeats the prompt with no plan. |
| 49 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Merely repeats the prompt with no plan. |

## Ungradable

- reader-lm:1.5b - Model errored with repetition loop and produced no response.
- smollm:1.7b-instruct-v0.2-q3_K_L - Model errored with repetition loop and produced no response.
