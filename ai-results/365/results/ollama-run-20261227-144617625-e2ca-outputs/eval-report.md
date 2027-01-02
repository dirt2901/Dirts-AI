# Evaluation report - ai-results/365/results/ollama-run-20261227-144617625-e2ca-outputs

Generated 2027-01-01T09:52:05 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261227-144617625-e2ca-outputs`
- Prompt: make a plan to move all the posts from Computerdesign.locals.com to a backup folder
- Graded: 52, ungradable: 0
- Average score: 39.9
- Verdicts: correct 8, incorrect 9, partial 35

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-instruct-q3_K_L | 82 | correct | Thorough plan: backup; download entire site with wget/curl; move to backup; verify |
| 2 | qwen2.5-coder:1.5b-instruct-q4_0 | 82 | correct | Solid plan: inventory posts; create backup dir; scrape/download content; verify; document |
| 3 | qwen2.5:1.5b-instruct-q3_K_L | 80 | correct | Good FTP-based plan: create folder; copy all post files; verify transfer |
| 4 | qwen2.5:1.5b-instruct-q4_0 | 80 | correct | Strong plan: backup; inventory; copy with scp/rsync; verify; monitor |
| 5 | qwen2:1.5b-instruct | 78 | correct | Clear rsync backup plan with verification and removal of originals |
| 6 | qwen2:1.5b-instruct-q4_K_S | 75 | correct | Concise complete outline: find; copy to backup; remove originals; verify and test |
| 7 | granite3-moe:1b-instruct-q5_K_S | 74 | correct | Clear identify/backup/copy/verify plan; assumes server folder access but actionable |
| 8 | qwen2:1.5b | 72 | correct | Covers creating folder; finding and copying posts; offsite storage; testing |
| 9 | llama3.2:1b-instruct-q5_K_M | 65 | partial | Detailed download-and-archive plan but relies on an unverified Download all posts button |
| 10 | granite3.1-moe:1b-instruct-q5_0 | 60 | partial | Generic backup/copy/verify plan with some confusion about moving the site |
| 11 | qwen2.5:1.5b-instruct-q4_K_S | 60 | partial | scp-based copy plan works but starts by rm -r-ing the existing folder |
| 12 | smollm2:1.7b-instruct-q3_K_L | 60 | partial | WordPress export/backup sequence is plausible but assumes the wrong platform |
| 13 | yi-coder:1.5b-chat-q4_0 | 60 | partial | Reasonable scrape-and-save script outline but buggy URL handling and no verification |
| 14 | llama3.2:1b-instruct-q5_0 | 58 | partial | Coherent local-folder backup plan but assumes posts are already local and deletes the source |
| 15 | qwen2.5-coder:1.5b-base-q4_K_S | 55 | partial | Year/month folder Python plan is on-topic but script is buggy and assumes a local dir |
| 16 | deepseek-coder:1.3b-instruct-q5_0 | 50 | partial | WordPress CSV export/import detour; assumes wrong platform and does not move all posts |
| 17 | llama3.2:1b-instruct-q5_K_S | 50 | partial | Generic cloud-backup advice; identifies files poorly and never moves posts specifically |
| 18 | deepseek-coder:1.3b-instruct-q4_1 | 45 | partial | Very generic browser copy/paste and drag-drop steps; not a reliable way to get all posts |
| 19 | deepseek-coder:1.3b-instruct-q4_K_M | 45 | partial | Names wget/curl/httrack but gives no actual commands or verification steps |
| 20 | qwen2-math:1.5b-instruct-q4_0 | 45 | partial | Right outline but code uses shlex and invalid os.copy2/os.walk over a URL; not workable |
| 21 | qwen2-math:1.5b-instruct-q4_K_S | 45 | partial | Local mv of assumed .post files to a backups folder; extension invented; incomplete |
| 22 | yi-coder:1.5b-chat | 45 | partial | Generic source/destination checklist; vague and shifts posts to another website |
| 23 | llama3.2:1b-instruct-q5_1 | 40 | partial | Fabricated Posts-tab Backup button flow; structured but not real for Locals |
| 24 | qwen2-math:1.5b | 40 | partial | Starts by terminating domain access and assumes a local C:\posts folder; rest is generic |
| 25 | qwen2.5-coder:1.5b-instruct-q4_K_S | 40 | partial | Competent DB backup but convoluted restore/import steps and deletes backup files at end |
| 26 | qwen2:1.5b-instruct-q3_K_L | 40 | partial | rsync to a backup folder then deletes the backup; local-server assumption |
| 27 | reader-lm:1.5b-q3_K_L | 40 | partial | Database dump plan with restore/import detours and deleting the backup; off-target for posts |
| 28 | deepseek-coder:1.3b-instruct-q5_K_S | 35 | partial | Fabricated Move-to-Backup button UI; plausible flow but not real |
| 29 | internlm2:1.8b-chat-v2.5-q3_K_S | 35 | partial | Placeholder Python that reads post1..3 and never fetches site posts |
| 30 | stablelm2:1.6b-chat-q3_K_L | 35 | partial | Abstract project-management steps; no concrete way to move or copy posts |
| 31 | qwen2-math:1.5b-instruct | 30 | partial | Broken Python snippet (invalid os.copy/getenv) with only a vague outline |
| 32 | qwen2-math:1.5b-instruct-q3_K_L | 30 | partial | Fake shft tool and broken code; only a high-level file-move outline |
| 33 | qwen2.5-coder:1.5b-base-q3_K_L | 30 | partial | Fabricated Move-button click path followed by massive repetitive numeric garbage |
| 34 | qwen2.5-coder:1.5b-base-q4_0 | 30 | partial | Garbled manual copying of HTML snippets for 3 months; not a full export plan |
| 35 | tinyllama:1.1b-chat-v0.6-q6_K | 30 | partial | Confused UI steps include deleting and transferring posts; only vaguely a backup plan |
| 36 | tinyllama:1.1b-chat-v1-q6_K | 30 | partial | mkdir and move steps then nonsense about .txt and restoring via URL |
| 37 | yi-coder:1.5b | 30 | partial | Vague import/restore steps; does not explain exporting the posts into a backup folder |
| 38 | yi-coder:1.5b-chat-q4_1 | 30 | partial | Hallucinated Manage Posts/Directory UI procedure; would not work on Locals |
| 39 | granite3-moe:1b-instruct-q5_0 | 25 | partial | Includes backing up and moving but ends by deleting the backup folder; self-defeating |
| 40 | granite3.1-moe:1b-instruct-q5_K_S | 25 | partial | Full site migration to new hosting with DNS changes; wrong scope for a backup folder |
| 41 | qwen2:1.5b-instruct-q4_0 | 25 | partial | Copy steps present but includes rm -r of source and deletes the backup at the end |
| 42 | smollm:1.7b-instruct-v0.2-q3_K_L | 25 | partial | Fabricated Move-to-backup UI plus broken repeating meta-data steps; low usability |
| 43 | stablelm2:1.6b-zephyr-q3_K_L | 25 | partial | DNS/domain migration and daily script; does not move posts to a backup folder |
| 44 | reader-lm:1.5b-q4_K_S | 15 | incorrect | Degenerate repeated WordPress/MySQL backup blocks; no coherent plan |
| 45 | tinydolphin:1.1b-v2.8-q6_K | 15 | incorrect | Moves a single posts.json and transfers posts back to server then deletes the backup |
| 46 | yi-coder:1.5b-chat-q4_K_S | 10 | incorrect | Flask demo has only placeholder logic and never moves any posts |
| 47 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is only the word safe; no answer |
| 48 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is only the word safe; no answer |
| 49 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Asks for an email to send a new account; unrelated to the task |
| 50 | reader-lm:1.5b | 0 | incorrect | Just echoes the prompt |
| 51 | reader-lm:1.5b-q4_0 | 0 | incorrect | Just echoes the prompt |
| 52 | reader-lm:latest | 0 | incorrect | Just echoes the prompt |
