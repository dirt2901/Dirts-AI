# Evaluation report - ai-results/TOPC/results/ollama-run-20261229-211340613-00d0-outputs

Generated 2027-01-01T22:46:01 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261229-211340613-00d0-outputs`
- Prompt: make a plan to move all the posts from Computerdesign.locals.com to a backup folder
- Template snapshot: `eval-template.md` (canonical key `locals-backup-posts-d06a3a2d`, version 1)
- Graded: 50, ungradable: 1
- Average score: 31.2
- Verdicts: correct 2, incorrect 18, partial 30

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5:1.5b-instruct-q3_K_L | 80 | correct | Strong plan with format and folder planning, inventory log, unique naming, verification, security and maintenance. |
| 2 | llama3.2:1b-instruct-q5_1 | 78 | correct | Good structured plan covering export, backup folder, naming, verification, permissions and repeatable backups. |
| 3 | qwen2.5-coder:1.5b-instruct-q4_K_S | 72 | partial | Detailed export, folder organization, restore test and documentation plan, only light on permissions and checksums. |
| 4 | qwen2.5-coder:1.5b-instruct-q3_K_L | 65 | partial | Solid plan covering backup folder, CMS export, FTP download and verification but light on permissions and checksums. |
| 5 | llama3.2:1b-instruct-q5_K_M | 60 | partial | Good structured folder/backup/verify/schedule plan but generic and limited script. |
| 6 | qwen2.5-coder:1.5b-instruct-q4_0 | 60 | partial | Good scraping/extraction/organization/testing plan but no permission/TOS handling or checksum verification. |
| 7 | qwen2.5:1.5b-instruct-q4_0 | 60 | partial | Structured rsync/SSH backup plan with scheduling, testing and documentation but assumes server access and ignores export/TOS. |
| 8 | qwen2.5-coder:1.5b-base-q4_0 | 58 | partial | Practical login/download/verify/copy plan but generic download tool and light on permissions and media. |
| 9 | deepseek-coder:1.3b-instruct-q5_0 | 55 | partial | General identify/copy/verify plan with a TOS permission note but vague methods and confused move step. |
| 10 | yi-coder:1.5b-chat-q4_0 | 52 | partial | Sensible FTP copy-and-verify approach but assumes server access and omits export options and safeguards. |
| 11 | qwen2:1.5b | 50 | partial | Reasonable backup-folder plan with testing and maintenance but generic and light on export and permissions. |
| 12 | llama3.2:1b-instruct-q5_0 | 48 | partial | Reasonable outline with tools, testing, scheduling and verification but very generic on how to export. |
| 13 | stablelm2:1.6b-zephyr-q3_K_L | 48 | partial | Reasonable generic export/script/verify outline but lacks concrete tools and permissions. |
| 14 | deepseek-coder:1.3b-instruct-q4_K_M | 45 | partial | Generic identify/backup/move/verify outline with little practical or export detail. |
| 15 | granite3.1-moe:1b-instruct-q5_K_S | 45 | partial | Generic site backup/move outline that misses official export and drifts into domain repointing. |
| 16 | yi-coder:1.5b-chat-q4_1 | 45 | partial | Reasonable self-hosted server directory move and test plan but shallow and assumes server access. |
| 17 | deepseek-coder:1.3b-instruct-q5_K_S | 40 | partial | Generic download/move outline with a brittle example script and no permissions or verification depth. |
| 18 | qwen2:1.5b-instruct-q4_K_S | 35 | partial | Generic rsync copy assuming local files; no website export method or useful detail. |
| 19 | smollm2:1.7b-instruct-q3_K_L | 35 | partial | Confused backup-server/restore flow with some useful backup steps. |
| 20 | stablelm2:1.6b-chat-q3_K_L | 35 | partial | Generic migration checklist with irrelevant tooling and little concrete backup detail. |
| 21 | yi-coder:1.5b-chat | 35 | partial | Scraping script with no permission/TOS consideration and fragile assumptions. |
| 22 | internlm2:1.8b-chat-v2.5-q3_K_S | 32 | partial | Very brief generic copy-to-backup-folder outline with no export or verification specifics. |
| 23 | tinydolphin:1.1b-v2.8-q6_K | 32 | partial | Plausible-looking Blog/Backup button flow with cloud save but invented and unverified. |
| 24 | granite3.1-moe:1b-instruct-q5_0 | 30 | partial | Much of the plan migrates to a new CMS/domain rather than simply backing up posts. |
| 25 | llama3.2:1b-instruct-q5_K_S | 30 | partial | Convoluted local-listings/database/screenshot plan with irrelevant restore steps and shaky assumptions. |
| 26 | yi-coder:1.5b-chat-q4_K_S | 30 | partial | Shallow destructive plan with odd deletion steps and no real export or verification detail. |
| 27 | reader-lm:1.5b | 28 | partial | Assumes local posts directory and gives buggy destructive copy/delete code. |
| 28 | tinyllama:1.1b-chat-v1-q6_K | 28 | partial | Fabricated tag/category move UI with no export or verification. |
| 29 | granite3-moe:1b-instruct-q5_0 | 25 | partial | Contradictory plan that deletes source and backups and removes the backup location. |
| 30 | qwen2:1.5b-instruct | 25 | partial | Fabricated single export-to-PDF flow that then deletes the posts section; no verification. |
| 31 | qwen2:1.5b-instruct-q4_0 | 25 | partial | Vague backup steps with no real method to retrieve posts and a nonsensical domain rename. |
| 32 | tinyllama:1.1b-chat-v0.6-q6_K | 25 | partial | Fabricated dashboard Move-to-Backup flow with no real export details or verification. |
| 33 | qwen2-math:1.5b-instruct-q4_0 | 20 | incorrect | Very shallow post-root move steps with wrong site name and no export detail. |
| 34 | yi-coder:1.5b | 20 | incorrect | Fabricated account settings UI and confused steps that do not describe a working way to back up posts. |
| 35 | qwen2:1.5b-instruct-q3_K_L | 18 | incorrect | Confused steps about dragging post URLs into folders and deleting them; not a workable backup method. |
| 36 | qwen2.5-coder:1.5b-base-q4_K_S | 15 | incorrect | Plans a WordPress domain migration rather than moving posts to a backup folder. |
| 37 | smollm:1.7b-instruct-v0.2-q3_K_L | 15 | incorrect | Contradictory plan that copies between backup folders and restores posts back to the site. |
| 38 | qwen2-math:1.5b | 10 | incorrect | Misreads the site as a local folder and gives incoherent copy/package instructions. |
| 39 | reader-lm:1.5b-q3_K_L | 10 | incorrect | Nonsense desktop folder Properties/Advanced steps unrelated to exporting website posts. |
| 40 | granite3-moe:1b-instruct-q5_K_S | 8 | incorrect | Refusal followed by vague off-target website-move outline. |
| 41 | qwen2-math:1.5b-instruct | 8 | incorrect | Garbled local-folder plan with invented tar commands and wrong site name. |
| 42 | qwen2-math:1.5b-instruct-q3_K_L | 8 | incorrect | Wrong site name and nonsense cop command script. |
| 43 | reader-lm:1.5b-q4_0 | 5 | incorrect | Only repeats the prompt without any plan. |
| 44 | reader-lm:1.5b-q4_K_S | 5 | incorrect | Only repeats the prompt without any plan. |
| 45 | reader-lm:latest | 5 | incorrect | Only repeats the prompt without any plan. |
| 46 | llama-guard3:1b-q4_0 | 0 | incorrect | Single word response with no plan. |
| 47 | llama-guard3:1b-q4_K_S | 0 | incorrect | Single word response with no plan. |
| 48 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Off-topic paragraph about Todoist. |
| 49 | qwen2.5:1.5b-instruct-q4_K_S | 0 | incorrect | Refuses the task outright. |
| 50 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Repeated degenerate nonsense with no usable plan. |

## Ungradable

- qwen2-math:1.5b-instruct-q4_K_S - Model errored with no usable output.
