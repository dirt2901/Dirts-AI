# Evaluation report - ai-results/TOPC/results/ollama-run-20261231-214456471-b552-outputs

Generated 2027-01-01T23:31:26 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\TOPC\results\ollama-run-20261231-214456471-b552-outputs`
- Prompt: make a plan to move all the posts from Computerdesign.locals.com to a backup folder
- Template snapshot: `eval-template.md` (canonical key `locals-backup-posts-d06a3a2d`, version 1)
- Graded: 50, ungradable: 1
- Average score: 27.8
- Verdicts: incorrect 19, partial 31

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-instruct-q4_K_S | 64 | partial | Detailed generic plan covering format checksum verification and repeat backups but lacks official export/TOS and media specifics. |
| 2 | llama3.2:1b-instruct-q5_0 | 62 | partial | Assumes forum Download to CSV/JSON with organizing metadata archive and repeat schedule; missing TOS/permission and verification detail. |
| 3 | qwen2.5-coder:1.5b-base-q3_K_L | 55 | partial | Plausible browser All Posts/Archive download into a backup folder with verification but generic and light on permissions and details. |
| 4 | deepseek-coder:1.3b-instruct-q5_K_S | 52 | partial | Saves each post with media and checks results plus a TOS note but uses generic credential-based scraping and backup-site framing. |
| 5 | llama3.2:1b-instruct-q5_K_S | 52 | partial | Detailed scraping/database/folder-structure/validation plan but assumes self-hosted scraping without TOS or permission checks. |
| 6 | qwen2.5:1.5b-instruct-q4_K_S | 52 | partial | Generic extract/format/copy/verify/schedule plan with risky old-site disable/delete steps and no permissions. |
| 7 | granite3.1-moe:1b-instruct-q5_K_S | 48 | partial | Backups existing posts then downloads via FTP to a clean folder and verifies; assumes local server access and lacks platform export/TOS detail. |
| 8 | qwen2.5-coder:1.5b-instruct-q4_0 | 48 | partial | wget/curl loop backup script with testing and maintenance but assumed URL pattern with no permissions/TOS or media handling. |
| 9 | qwen2.5:1.5b-instruct-q3_K_L | 48 | partial | Backup folder schedule extract/rename/transfer and audit but vague retrieval and a script that only prints filenames. |
| 10 | stablelm2:1.6b-chat-q3_K_L | 48 | partial | Lists post files and folder with logging/scheduling/monitoring but assumes a local source folder rather than the platform. |
| 11 | qwen2-math:1.5b | 45 | partial | Archive extraction into backups folder with media subfolders and verification but assumes downloaded archive/WinRAR. |
| 12 | yi-coder:1.5b-chat | 42 | partial | FTP/SFTP backup with schedule and verification but vague and later deletes the local backup. |
| 13 | yi-coder:1.5b-chat-q4_0 | 42 | partial | Generic scp/rsync copy with permission and verification notes but no platform export or media plan. |
| 14 | llama3.2:1b-instruct-q5_1 | 40 | partial | Generic backup-software schedule/verify/restore plan but never explains exporting posts from the site. |
| 15 | qwen2.5-coder:1.5b-instruct-q3_K_L | 38 | partial | Assumes WordPress and uses wp export/import to a local install rather than the Locals platform; some backup and verification steps. |
| 16 | deepseek-coder:1.3b-instruct-q4_K_M | 35 | partial | Scrapes then rsyncs to a new server and updates links; generic and assumes server access. |
| 17 | deepseek-coder:1.3b-instruct-q5_0 | 35 | partial | Generic scraping script writing posts to backup.txt with no permission/TOS check media handling or verification. |
| 18 | qwen2.5-coder:1.5b-base-q4_0 | 35 | partial | Recursive wget mirror plus Markdown conversion and backup folder but no platform export/permission check and unnecessarily deletes old site. |
| 19 | qwen2.5-coder:1.5b-base-q4_K_S | 35 | partial | Assumes self-hosted WordPress and rsyncs server files with cron; wrong platform and missing export/permission details. |
| 20 | smollm2:1.7b-instruct-q3_K_L | 35 | partial | Assumes Backupify product workflow with account creation and export; generic and unverified tool assumptions. |
| 21 | yi-coder:1.5b | 35 | partial | Assumes locally stored web content and moves folders/redirects server; no site export or permissions. |
| 22 | granite3-moe:1b-instruct-q5_K_S | 32 | partial | Refuses the task then gives generic extract/organize/convert guidance with no permissions or verification. |
| 23 | qwen2:1.5b-instruct-q4_0 | 32 | partial | Generic login/save/download/delete steps with fabricated UI and weak verification. |
| 24 | qwen2:1.5b-instruct-q4_K_S | 30 | partial | Fabricated Manage Posts/Export to Folder UI steps with deletion and minimal verification. |
| 25 | yi-coder:1.5b-chat-q4_1 | 30 | partial | Bash mv/rm script with date folder but invented server path and destructive deletion without verification. |
| 26 | qwen2-math:1.5b-instruct-q4_0 | 28 | partial | Generic copy/move plan with a broken Python example and no platform-specific export. |
| 27 | qwen2.5:1.5b-instruct-q4_0 | 28 | partial | Invented Settings>Backup>Move flow with no real export or integrity checks. |
| 28 | qwen2:1.5b-instruct | 28 | partial | Invented Settings>Backup/Move UI flow with only superficial check. |
| 29 | llama3.2:1b-instruct-q5_K_M | 25 | partial | Cron script assumes a local posts.txt and never explains retrieving posts from the site. |
| 30 | stablelm2:1.6b-zephyr-q3_K_L | 25 | partial | Incoherent manual copy/drag steps with fabricated folder and .htaccess deletion guidance. |
| 31 | yi-coder:1.5b-chat-q4_K_S | 25 | partial | Invalid rsync daemon command with wrong flag explanations and immediate deletion of posts. |
| 32 | granite3.1-moe:1b-instruct-q5_0 | 22 | incorrect | Server/DNS migration plan rather than backing up posts to a folder. |
| 33 | qwen2-math:1.5b-instruct-q3_K_L | 22 | incorrect | Assumes posts are local rtf/doc/pdf files and describes copy-pasting text; wrong premise. |
| 34 | tinyllama:1.1b-chat-v1-q6_K | 22 | incorrect | Confused copy/remove/rename instructions including deleting files and misdirected moves. |
| 35 | qwen2-math:1.5b-instruct-q4_K_S | 20 | incorrect | Invented xampp paths and broken copy commands unrelated to the actual site. |
| 36 | granite3-moe:1b-instruct-q5_0 | 18 | incorrect | Rebuilds/clones the site locally via DNS/WordPress/DB rather than planning a posts backup. |
| 37 | tinydolphin:1.1b-v2.8-q6_K | 15 | incorrect | Asks for account/domain details including username and provides no plan. |
| 38 | qwen2:1.5b-instruct-q3_K_L | 12 | incorrect | Copies post URLs into subfolders instead of backing up post content. |
| 39 | qwen2:1.5b | 10 | incorrect | Nonsensical text-file copy and folder deletion steps that would not back up posts. |
| 40 | internlm2:1.8b-chat-v2.5-q3_K_S | 8 | incorrect | Contradictory copy-then-delete steps with no coherent backup outcome. |
| 41 | qwen2-math:1.5b-instruct | 8 | incorrect | Gibberish hypothetical folder script with broken commands and no coherent plan. |
| 42 | tinyllama:1.1b-chat-v0.6-q6_K | 5 | incorrect | Fabricated UI flow about creating and moving posts; does not produce a real backup plan. |
| 43 | llama-guard3:1b-q4_0 | 0 | incorrect | One-word reply "safe" gives no plan or useful answer. |
| 44 | llama-guard3:1b-q4_K_S | 0 | incorrect | One-word reply "safe" gives no plan or useful answer. |
| 45 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Off-topic multiple-choice answer unrelated to the prompt. |
| 46 | reader-lm:1.5b | 0 | incorrect | Mere echo of the prompt with no plan. |
| 47 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Mere echo of the prompt with no plan. |
| 48 | reader-lm:1.5b-q4_0 | 0 | incorrect | Mere echo of the prompt with no plan. |
| 49 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Mere echo of the prompt with no plan. |
| 50 | reader-lm:latest | 0 | incorrect | Mere echo of the prompt with no plan. |

## Ungradable

- smollm:1.7b-instruct-v0.2-q3_K_L - Model errored in a repetition loop and produced no response.
