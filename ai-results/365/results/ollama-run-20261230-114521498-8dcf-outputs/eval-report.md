# Evaluation report - ai-results/365/results/ollama-run-20261230-114521498-8dcf-outputs

Generated 2027-01-01T10:15:16 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261230-114521498-8dcf-outputs`
- Prompt: make a plan to move all the posts from Computerdesign.locals.com to a backup folder
- Graded: 50, ungradable: 1
- Average score: 33.8
- Verdicts: correct 1, incorrect 17, partial 32

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-instruct-q3_K_L | 92 | correct | Detailed and actionable: inventory posts then export or crawl into a backup folder with media compression and verification. |
| 2 | qwen2.5-coder:1.5b-instruct-q4_K_S | 78 | partial | Good export-save-verify plan with sample script but relies on a hypothetical Locals API endpoint. |
| 3 | llama3.2:1b-instruct-q5_0 | 70 | partial | Good scrape-to-structured-data-and-backup plan; some tools are misdescribed. |
| 4 | qwen2.5-coder:1.5b-instruct-q4_0 | 70 | partial | Solid crawl-extract-verify concept but uses fabricated wp-cli syntax and covers only text. |
| 5 | yi-coder:1.5b-chat-q4_0 | 68 | partial | Concrete shell crawl-and-extract-to-backup approach but fragile sed parsing and path assumptions. |
| 6 | qwen2.5-coder:1.5b-base-q4_0 | 60 | partial | Reasonable export-save-verify outline; invents credentials-in-footer and export-feature details. |
| 7 | llama3.2:1b-instruct-q5_K_M | 58 | partial | Identifies posts and saves each one but invents UI backup options and adds irrelevant email/DNS-like advice. |
| 8 | deepseek-coder:1.3b-instruct-q5_0 | 55 | partial | Generic identify-backup-upload-verify plan; no Locals-specific export method and updates links unnecessarily. |
| 9 | granite3.1-moe:1b-instruct-q5_0 | 55 | partial | Good download-and-store beginning but assumes an Export button and drifts into DNS/site-promotion advice. |
| 10 | qwen2:1.5b | 55 | partial | Reasonable create-copy-verify plan but vague on how to obtain posts and contains odd test/update steps. |
| 11 | qwen2:1.5b-instruct | 55 | partial | Sound generic identify-copy-verify outline but assumes FTP/database access and deletes originals. |
| 12 | reader-lm:latest | 55 | partial | Concrete manual Save Page As method for individual posts; lacks bulk handling and media preservation. |
| 13 | stablelm2:1.6b-chat-q3_K_L | 50 | partial | Useful archive-folder structure and checklist but no method for retrieving posts from the site. |
| 14 | yi-coder:1.5b-chat-q4_1 | 50 | partial | Concrete FTP-download-then-move plan but assumes FTP access to a hosted Locals community. |
| 15 | deepseek-coder:1.3b-instruct-q5_K_S | 45 | partial | Generic mkdir/mv plan with delete-old-site and link updates; assumes local access to post files. |
| 16 | llama3.2:1b-instruct-q5_1 | 45 | partial | Backup-software plan is generic; no concrete way to export posts from Locals. |
| 17 | qwen2-math:1.5b | 45 | partial | Crawl-and-extract-text concept is on track but code is invalid and media is ignored. |
| 18 | qwen2.5:1.5b-instruct-q4_K_S | 45 | partial | Structured backup/move/verify plan but wrongly assumes a Git repo and deletes/moves the old blog. |
| 19 | smollm2:1.7b-instruct-q3_K_L | 45 | partial | Create/copy/verify outline but no real export method and a circular test step. |
| 20 | llama3.2:1b-instruct-q5_K_S | 40 | partial | Generic backup-software plan with invented post-manager UI and incomplete download method. |
| 21 | qwen2.5:1.5b-instruct-q3_K_L | 40 | partial | Generic database/server migration outline; not specific to saving Locals posts into a backup folder. |
| 22 | qwen2:1.5b-instruct-q4_K_S | 40 | partial | Basic copy-and-check steps; assumes WordPress and wrongly removes the backup afterward. |
| 23 | yi-coder:1.5b-chat-q4_K_S | 40 | partial | Generic backup/move/check outline; assumes FTP/cPanel and its command moves the backup folder rather than posts. |
| 24 | qwen2-math:1.5b-instruct-q4_K_S | 35 | partial | Generic file-moving steps with invented commands; treats the Locals site as a localcom server. |
| 25 | stablelm2:1.6b-zephyr-q3_K_L | 35 | partial | Attempts export via invalid wp-cli commands and then reimports the posts instead of just backing them up. |
| 26 | deepseek-coder:1.3b-instruct-q4_K_M | 30 | partial | Generic login-and-save steps; copies URLs rather than posts and gives no working export method. |
| 27 | granite3.1-moe:1b-instruct-q5_K_S | 30 | partial | Assumes a self-hosted WordPress site; backs up and restores the whole site rather than exporting Locals posts. |
| 28 | internlm2:1.8b-chat-v2.5-q3_K_S | 30 | partial | Minimal generic copy plan with a nonsensical delete step and no method for getting posts. |
| 29 | qwen2-math:1.5b-instruct | 30 | partial | Copy-folder outline with invalid pseudocode; assumes posts already exist locally. |
| 30 | qwen2-math:1.5b-instruct-q3_K_L | 30 | partial | Adequate local-folder steps but invalid shell script and assumes posts are local files. |
| 31 | qwen2:1.5b-instruct-q3_K_L | 30 | partial | Hallucinated UI steps; tries to export posts but never gives a workable bulk backup procedure. |
| 32 | qwen2.5:1.5b-instruct-q4_0 | 25 | partial | Has backup and rsync move steps but deletes the source first and copies only images. |
| 33 | smollm:1.7b-instruct-v0.2-q3_K_L | 25 | partial | Starts with a backup folder and manual copy but degenerates into repetitive nonsensical URL/content steps. |
| 34 | qwen2.5-coder:1.5b-base-q4_K_S | 20 | incorrect | Server plan deletes posts before moving them and later deletes the backup folder. |
| 35 | tinyllama:1.1b-chat-v0.6-q6_K | 20 | incorrect | Confused plan that moves posts back to the main site and deletes the backup folder. |
| 36 | yi-coder:1.5b | 20 | incorrect | Renames a UI folder and uploads a backup file; does not export or copy posts. |
| 37 | yi-coder:1.5b-chat | 20 | incorrect | Refuses direct action and gives invented Copy/Archive/Move UI steps without exporting a backup. |
| 38 | granite3-moe:1b-instruct-q5_K_S | 15 | incorrect | Claims inability then talks about finding FTP backups; does not plan backing up posts. |
| 39 | tinyllama:1.1b-chat-v1-q6_K | 15 | incorrect | Targets wp-content/uploads media directories with contradictory delete steps; not a post backup plan. |
| 40 | qwen2-math:1.5b-instruct-q4_0 | 10 | incorrect | Invents Windows program paths and moves those folders; wrong source and procedure. |
| 41 | granite3-moe:1b-instruct-q5_0 | 5 | incorrect | Off-topic IBM Cloud/Granite plan involving unrelated local server directories. |
| 42 | qwen:1.8b-text-v1.5-q2_K | 5 | incorrect | Rambling non-answer; does not provide a plan. |
| 43 | tinydolphin:1.1b-v2.8-q6_K | 5 | incorrect | Asks for the already-provided URL instead of making a plan. |
| 44 | llama-guard3:1b-q4_0 | 0 | incorrect | Outputs only the word safe; not an answer. |
| 45 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs only the word safe; not an answer. |
| 46 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Irrelevant logout/S3/delete steps; does not back up posts. |
| 47 | reader-lm:1.5b | 0 | incorrect | Echoes the prompt; provides no plan. |
| 48 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Echoes the prompt; provides no plan. |
| 49 | reader-lm:1.5b-q4_0 | 0 | incorrect | Echoes the prompt; provides no plan. |
| 50 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Echoes the prompt; provides no plan. |

## Ungradable

- qwen2.5-coder:1.5b-base-q3_K_L - Model errored with repetition-loop guardrail and produced no response.
