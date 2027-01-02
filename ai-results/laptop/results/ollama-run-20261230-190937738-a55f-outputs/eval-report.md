# Evaluation report - ai-results/laptop/results/ollama-run-20261230-190937738-a55f-outputs

Generated 2027-01-01T22:21:26 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261230-190937738-a55f-outputs`
- Prompt: make a plan to move all the posts from Computerdesign.locals.com to a backup folder
- Template snapshot: `eval-template.md` (canonical key `locals-backup-posts-d06a3a2d`, version 1)
- Graded: 66, ungradable: 4
- Average score: 29.0
- Verdicts: incorrect 19, partial 47

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-instruct-q3_K_L | 62 | partial | mkdir, recursive wget, verification, cron and documentation; practical but generic, no ownership/terms or official export. |
| 2 | llama3.2:1b-instruct-q5_K_S | 60 | partial | Strong inventory incl media/comments, script, schedule, ZIP and test, but flawed sample API code and assumes credentials/API. |
| 3 | llama3.2:1b-instruct-q5_K_M | 58 | partial | Good metadata/media template, schedule and restore test, but third-party export and local-folder confusion. |
| 4 | qwen2.5:1.5b-instruct-q4_K_S | 58 | partial | Login/FTP download with folder structure, timestamp naming, verification and docs; generic server-file assumption, no official export/terms. |
| 5 | qwen2.5-coder:1.5b-instruct-q4_0 | 56 | partial | Scraping script plus backup tools, schedule, validation and restore; generic and ignores permissions/ToS. |
| 6 | qwen2.5:1.5b-instruct-q3_K_L | 56 | partial | Mirrored structure, unique naming, logging, subset validation and script; assumes local source directory and omits official export/media/terms. |
| 7 | granite3.1-moe:1b-instruct-q5_K_M | 52 | partial | DB backup/export/transfer/verification outline; assumes backend/phpMyAdmin and has odd import step. |
| 8 | llama3.2:1b-instruct-q5_0 | 52 | partial | Documented scheduled FTP backup with subset test and monitoring, but risky README credentials and FTP assumption. |
| 9 | yi-coder:1.5b-chat-q4_K_S | 50 | partial | Scrape/SFTP/scp outline with verification and ToS caution, but assumes shell access and no official export. |
| 10 | qwen2.5-coder:1.5b-base-q4_K_M | 46 | partial | SSH/cp/verify/cron script is coherent but assumes shell access; no official export, media inventory or terms. |
| 11 | stablelm2:1.6b-zephyr-q4_0 | 44 | partial | Simple FTP clone/copy with media mention and verification; generic and assumes access. |
| 12 | yi-coder:1.5b-chat-q4_1 | 44 | partial | FTP/SFTP plus scraping script with ethics note, but assumes server access and omits official export, inventory and verification. |
| 13 | granite3-moe:1b-instruct-q5_0 | 42 | partial | Reasonable inventory/organize/verify skeleton, but generic and includes odd cleanup and deletion. |
| 14 | llama3.2:1b-instruct-q5_1 | 42 | partial | Generic identify/backup/upload/verify plan; assumes access and omits export, ownership and media details. |
| 15 | qwen2.5:1.5b-instruct-q4_0 | 42 | partial | rsync/tar backup with folder, verification and docs, but confused live-site config edits and migration focus. |
| 16 | qwen2:1.5b-instruct-q3_K_L | 42 | partial | Refuses citing ToS then gives generic FTP backup/organize/test plan; usable but shallow. |
| 17 | stablelm2:1.6b-zephyr-q3_K_L | 42 | partial | Inventory fields, schedule, script and test, but chooses subset, contradicts 'all', and tooling is vague. |
| 18 | stablelm2:zephyr | 42 | partial | Clone/extract/copy/verify outline, but assumes server/repo access and uses unsuitable tools. |
| 19 | qwen2:1.5b-instruct | 40 | partial | Generic old/new site migration with FTP extraction and verification; assumes access and drifts off task. |
| 20 | internlm2:1.8b-chat-v2.5-q3_K_M | 38 | partial | Generic FTP/upload outline with verification/schedule, but vague and uses nonexistent tools. |
| 21 | stablelm2:1.6b | 38 | partial | Scraping script plus file move; typo domain and assumes scraping/access without permissions or verification. |
| 22 | stablelm2:1.6b-chat-q4_0 | 38 | partial | Generic FTP copy steps and media note, but confused replacement step and no verification. |
| 23 | qwen2.5-coder:1.5b-base-q4_K_S | 36 | partial | Server login/create folder/select/move/test/update links; generic assumes server access and omits export/media. |
| 24 | qwen2:1.5b | 36 | partial | Locate/copy website files with verification/test, but assumes filesystem access and omits export/permissions. |
| 25 | granite3.1-moe:1b-instruct-q5_0 | 34 | partial | Browser save-as download with some organization, but cleans/removes posts and drifts to new site. |
| 26 | qwen:1.8b-chat-q3_K_S | 34 | partial | Create/download/move/verify outline, but generic and ends with odd URL/browser updates. |
| 27 | stablelm2:1.6b-chat | 34 | partial | Generic HTML-file backup with editing/deploy confusion; little useful export or verification. |
| 28 | tinyllama:1.1b-chat-v1-q6_K | 32 | partial | No-access disclaimer then vague audit/downloader plan for subset of posts; not concrete. |
| 29 | yi-coder:1.5b-chat | 32 | partial | Database dump/copy outline assumes self-hosted MySQL/SQLite; weak on post export and verification. |
| 30 | granite3-moe:1b-instruct-q5_K_M | 30 | partial | Refusal-lite plus vague backup/move/verify steps and odd AI-assisted identification; not concrete. |
| 31 | yi-coder:1.5b-chat-q4_0 | 30 | partial | Assumes server access, confused duplicate download/move/delete steps, no verification. |
| 32 | deepseek-coder:1.3b-instruct-q4_K_M | 28 | partial | Generic hosting migration steps; assumes server access and no clear backup-folder archive. |
| 33 | smollm:1.7b-instruct-v0.2-q3_K_L | 28 | partial | Fabricated Posts/Backup buttons and repeated steps; shallow but directionally about backup. |
| 34 | stablelm2:chat | 28 | partial | wget backup then confused local WordPress import/move posts; poor fit for task. |
| 35 | qwen2.5-coder:1.5b-base | 26 | partial | Assumes local Program Files folder and gives copy scripts; wrong source and no web export. |
| 36 | qwen2.5-coder:1.5b-base-q3_K_L | 26 | partial | Local os.rename script treats website as folder; ignores media, structure and export/access. |
| 37 | stablelm2:1.6b-zephyr | 26 | partial | Fabricated admin backup button and generic move/verify steps; shallow and assumes UI. |
| 38 | stablelm2:latest | 26 | partial | Generic browser copy/paste and fabricated 2FA/versioning steps; shallow and error-prone. |
| 39 | yi-coder:1.5b | 26 | partial | Tars/scps whole site to a new server; assumes root server access and misses post-level backup. |
| 40 | deepseek-coder:1.3b-instruct-q5_0 | 25 | partial | WordPress importer/backup overview with manual CSV export, but destructive removal and confused steps. |
| 41 | granite3.1-moe:1b-instruct-q5_K_S | 25 | partial | Starts with backup folder but then deletes live site files and moves to temp/new location; destructive and confused. |
| 42 | qwen2-math:1.5b-instruct | 25 | partial | Misreads site as Computer Design International and gives broken local mv loop; wrong premise. |
| 43 | qwen2.5-coder:1.5b-base-q4_0 | 25 | partial | Turns task into WordPress server setup/import with time estimates; wrong premise and no backup-folder plan. |
| 44 | qwen2:1.5b-instruct-q4_0 | 25 | partial | Very terse generic steps ending with removing backup files; shallow and flawed. |
| 45 | reader-lm:1.5b-q4_K_S | 25 | partial | Assumes local blog folder and invents folder-properties dialog, then deletes original; wrong approach. |
| 46 | tinyllama:1.1b-chat-v0.6-q6_K | 25 | partial | Create/copy/backup outline but fake tools and contradictory restore/delete backup steps. |
| 47 | yi-coder:1.5b-chat-q4_K_M | 25 | partial | FTP download/move on same server plus nonsensical search-replace; no verification or permissions. |
| 48 | qwen2-math:1.5b-instruct-q4_K_M | 22 | incorrect | Repetitive generic list/plan/move-one-by-one steps with no website export method. |
| 49 | qwen2-math:1.5b-instruct-q4_K_S | 18 | incorrect | Garbled broken mv/cat commands on assumed local posts folder; not usable. |
| 50 | granite3-moe:1b-instruct-q5_K_S | 15 | incorrect | Confused plan that copies then removes originals from the backup folder; fails task. |
| 51 | smollm2:1.7b-instruct-q3_K_L | 15 | incorrect | Saves only homepage HTML source into a text file; not all posts or a valid backup. |
| 52 | tinydolphin:1.1b-v2.8-q6_K | 12 | incorrect | Contradictory Git push to site and deleting backup; not a valid backup plan. |
| 53 | deepseek-coder:1.3b-instruct-q5_K_S | 10 | incorrect | WordPress Media Library copy-to-trash/paste steps are fabricated and destructive. |
| 54 | qwen2-math:1.5b | 10 | incorrect | Fabricated post-list columns and nonsense commands like 'mv orig close'; fails task. |
| 55 | qwen2-math:1.5b-instruct-q3_K_L | 10 | incorrect | Invents bitixer transfer service; no credible plan. |
| 56 | qwen2:1.5b-instruct-q4_K_S | 10 | incorrect | Copies post URL then invents 'cp' copy-paste move and deletes originals; fails task. |
| 57 | qwen:1.8b-chat-v1.5-q3_K_S | 10 | incorrect | Backs up to original location then removes posts; does not move posts to backup folder. |
| 58 | qwen2-math:1.5b-instruct-q4_0 | 8 | incorrect | Fabricated Windows folder properties/ree dialog steps; nonsensical. |
| 59 | qwen:1.8b-text-v1.5-q2_K | 8 | incorrect | Incoherent circular text with no usable plan. |
| 60 | stablelm2:1.6b-chat-q3_K_L | 8 | incorrect | Nonsense about domain registration and browser extension settings; off-topic. |
| 61 | llama-guard3:1b-q4_0 | 0 | incorrect | Only says 'safe'; not a plan. |
| 62 | llama-guard3:1b-q4_K_M | 0 | incorrect | Only says 'safe'; not a plan. |
| 63 | llama-guard3:1b-q4_K_S | 0 | incorrect | Only says 'safe'; not a plan. |
| 64 | reader-lm:1.5b | 0 | incorrect | Repeats the prompt verbatim; no plan. |
| 65 | reader-lm:1.5b-q4_0 | 0 | incorrect | Repeats the prompt verbatim; no plan. |
| 66 | reader-lm:latest | 0 | incorrect | Repeats the prompt verbatim; no plan. |

## Ungradable

- qwen:1.8b-text-v1.5-q3_K_S - No output (repetition-loop error).
- qwen2.5-coder:1.5b-instruct-q4_K_S - No output (repetition-loop error).
- internlm2:1.8b-chat-v2.5-q3_K_S - No output (timed out while streaming).
- reader-lm:1.5b-q3_K_L - No output (repetition-loop error).
