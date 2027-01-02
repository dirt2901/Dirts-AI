# Evaluation report - ai-results/5600/results/ollama-run-20261230-170639027-da94-outputs

Generated 2027-01-01T11:05:46 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261230-170639027-da94-outputs`
- Prompt: make a plan to move all the posts from Computerdesign.locals.com to a backup folder
- Graded: 121, ungradable: 1
- Average score: 29.7
- Verdicts: correct 2, incorrect 31, partial 88

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b-it-q8_0 | 85 | correct | Thorough phased plan: inventory posts, choose full backup destination, transfer with rsync/scp, and verify safely. |
| 2 | qwen2.5-coder:1.5b-instruct-q3_K_L | 80 | correct | Practical FTP/SFTP download, backup folder creation, copying, verification, and optional scheduling plan. |
| 3 | gemma3:1b-it-qat | 72 | partial | Strong inventory/checksum/FTP/verification plan, but assumes post files are already accessible and lacks export detail. |
| 4 | qwen2.5-coder:1.5b-instruct | 70 | partial | Solid SSH scp/FTP download, organize, and test plan, though final URL/database update is inaccurate and extra. |
| 5 | llama3.2:1b-instruct-q5_K_M | 68 | partial | Export CSV, download, create folder, upload, and verify metadata; good plan but misses media/comments. |
| 6 | qwen2.5-coder:1.5b-instruct-q4_K_M | 68 | partial | Detailed scraping/folder/verification plan, but read-only folder conflicts with writing and selectors/pagination are simplistic. |
| 7 | qwen2.5-coder:1.5b-instruct-q4_0 | 62 | partial | Detailed wget/WordPress export and media handling plan, though commands and site assumptions are imperfect. |
| 8 | qwen2.5-coder:1.5b-instruct-q4_K_S | 62 | partial | Comprehensive steps with export and Python example, but code has issues, assumes WordPress, and cleanup removes the backup. |
| 9 | granite3.1-moe:1b-instruct-q5_K_S | 58 | partial | CMS detection, full site/DB backup, export, folder, and verification; some import/delete-site confusion. |
| 10 | qwen2.5-coder:1.5b-base-q4_K_S | 55 | partial | Concrete wget download plus mkdir/mv/verify, but assumes a path, captures only HTML, and omits media checks. |
| 11 | qwen2.5:1.5b-instruct | 55 | partial | Covers source/destination, website backup, files/database copy, and verification; somewhat generic migration focus. |
| 12 | stablelm2:1.6b-chat-q4_K_M | 55 | partial | Concrete manual/scraping download to organized backup folder; good direction but lacks verification/media detail. |
| 13 | deepseek-coder:1.3b-instruct-q5_K_M | 50 | partial | FTP/SFTP connection, folder creation, download, and verification are reasonable but generic. |
| 14 | qwen2.5:1.5b | 50 | partial | Identify/list posts, back up site, and use FTP/manual copy to local folder; sound but generic. |
| 15 | qwen2:1.5b-instruct | 50 | partial | Backup tool, SCP/FTP copy, and verification are sound generic steps but lack site-specific export detail. |
| 16 | qwen2.5-coder:1.5b-base | 48 | partial | Good WordPress export/database route to a backup folder, but assumes WordPress and lacks media/access caveats. |
| 17 | qwen2.5-coder:1.5b-instruct-q4_1 | 48 | partial | Site backup plus wget/curl/Python extraction and organization, but direction is muddled. |
| 18 | stablelm2:1.6b-chat-q4_K_S | 48 | partial | Full site/database backup is good, but plan is mainly domain/hosting migration rather than backing up posts. |
| 19 | stablelm2:chat | 48 | partial | Create folder and FTP/web-file-manager download is a plausible generic approach but lacks specifics. |
| 20 | granite3-dense:2b-instruct-q2_K | 45 | partial | cURL download, backup folder, and permission/space notes are right direction but vague. |
| 21 | granite3-moe:1b-instruct-q5_K_M | 45 | partial | Identifies posts, backs up, transfers, and verifies, but generic with no concrete method. |
| 22 | llama3.2:1b-instruct-q5_0 | 45 | partial | Covers planning, backup methods, folder, and verification reasonably, but very generic and high-level. |
| 23 | qwen2.5-coder:0.5b-instruct-fp16 | 45 | partial | Source/destination, copy script, cron schedule, and testing are reasonable but generic and cloud-assuming. |
| 24 | qwen2.5-coder:1.5b-base-q4_0 | 45 | partial | Concrete database/file backup and verification, but continues into unrequested migration and assumes self-hosted access. |
| 25 | qwen2.5:1.5b-instruct-q4_1 | 45 | partial | Concrete Python scraping example and backup folder, but only fetches one/latest post and script is incomplete. |
| 26 | qwen2.5:1.5b-instruct-q4_K_M | 45 | partial | Starts with sensible plan and commands, but then degenerates into massive repetition. |
| 27 | granite3.1-dense:2b-instruct-q2_K | 42 | partial | Identify source, create folder, copy preserving structure, organize, and document; generic local assumption. |
| 28 | granite3.1-moe:1b-instruct-q5_0 | 42 | partial | Browser download/manual save into backup folder plus organize/extract; manual and somewhat vague. |
| 29 | stablelm2:1.6b-zephyr | 42 | partial | Server config and sudo mkdir/chmod/copy commands are concrete, but assumes CMS/root and is truncated. |
| 30 | stablelm2:1.6b-zephyr-q3_K_L | 42 | partial | Identify, create folder, export posts, back up config/database, and migrate; reasonable but generic. |
| 31 | smollm:latest | 40 | partial | General full-site backup, tools, folder, and URL updates; lacks post-specific export detail. |
| 32 | llama3.2:1b-instruct-q6_K | 38 | partial | Generic backup service/schedule/strategy explanation; weak on actually accessing or moving posts. |
| 33 | qwen2.5-coder:0.5b-base-fp16 | 38 | partial | Cron/zip/encryption script is somewhat concrete, but find pattern is wrong and assumes server files. |
| 34 | qwen2.5-coder:1.5b-base-q3_K_L | 38 | partial | Database query/PHP retrieval into a backup folder is reasonable but only a snippet and assumes DB access. |
| 35 | qwen2.5:1.5b-instruct-q4_0 | 38 | partial | Server rsync/cp steps are concrete, but mv -r is invalid and restore/extra steps are confused. |
| 36 | qwen2:1.5b-instruct-q4_K_M | 38 | partial | wget download and folder verification are useful, but then wrongly pushes posts back to main server. |
| 37 | smollm:1.7b-instruct-v0.2-q4_0 | 38 | partial | Export HTML/XML posts to folder with backup tools is logical, but relies on invented UI. |
| 38 | stablelm2:1.6b-chat-q4_0 | 38 | partial | Has backup/index and migration steps, but mostly moves whole website/DNS rather than posts to a folder. |
| 39 | yi-coder:1.5b-chat-q4_K_S | 38 | partial | Concrete bash file-move loop, but assumes posts are already local and script has path bug. |
| 40 | deepseek-coder:1.3b-instruct-q4_K_M | 35 | partial | Mentions wget/curl and backup folder, but then rewrites post URLs to the backup and treats it as a new site. |
| 41 | granite3-moe:1b-instruct-q5_0 | 35 | partial | Saves original copies and moves content, but confuses backup with platform migration and lacks concrete backup method. |
| 42 | llama3.2:1b-instruct-q5_1 | 35 | partial | Logical community export/cloud backup outline, but invents UI and lacks verification. |
| 43 | qwen2-math:1.5b-instruct-q3_K_L | 35 | partial | Right idea to script downloading/moving and verify, but extremely vague with an odd final boxed answer. |
| 44 | qwen2-math:1.5b-instruct-q4_K_M | 35 | partial | Right concepts of identify/copy/verify, but garbled wording and almost no concrete method. |
| 45 | smollm:1.7b | 35 | partial | Generic inventory and cloud/file-transfer backup steps; no concrete way to export posts. |
| 46 | smollm:1.7b-instruct-v0.2-q4_K_M | 35 | partial | Export formats and backup folder are logical, but relies on invented plugins and lacks verification detail. |
| 47 | yi-coder:1.5b-chat-q5_0 | 35 | partial | FTP backup, script copy, and verification, but vague and turns backup folder into new live site. |
| 48 | granite3.1-moe:1b-instruct-q5_1 | 32 | partial | Python shutil script idea, but invalid pip commands and vague content access. |
| 49 | llama3.2:1b-instruct-q5_K_S | 32 | partial | Post-manager/folder assumptions and screenshots; create folder and transfer steps are vague. |
| 50 | stablelm2:1.6b-chat-q3_K_L | 32 | partial | Mentions browser extensions and manual saving, but steps are vague and partly irrelevant. |
| 51 | deepseek-coder:1.3b-instruct-q5_0 | 30 | partial | Backup/SSH steps drift into uploading back to the server; confusing and partially wrong direction. |
| 52 | falcon3:1b-instruct-q4_K_M | 30 | partial | Generic site backup/copy-files steps, but invents a Backup option and gives no post export method. |
| 53 | qwen2.5:1.5b-instruct-q3_K_L | 30 | partial | Mentions backing up CMS database and creating folder, but repetitive, inaccurate importer claims, and no real post-download plan. |
| 54 | smollm2:1.7b-instruct-q4_K_M | 30 | partial | Create folder and manually transfer posts with verification; vague and automation is ineffective. |
| 55 | smollm:1.7b-instruct-v0.2-q4_K_S | 30 | partial | Coherent generic steps, but invents an Archive/Backup interface and gives no reliable export method. |
| 56 | stablelm2:1.6b | 30 | partial | Manual copy of posts, comments, and attachments is on topic but vague and lacks bulk/export method. |
| 57 | stablelm2:1.6b-chat | 30 | partial | Basic copy-paste of posts into a backup folder is right direction, but vague, manual, and invents a copy button. |
| 58 | stablelm2:1.6b-zephyr-q4_K_M | 30 | partial | Asks for details first, then gives basic copy/move steps and a flawed PowerShell script. |
| 59 | yi-coder:1.5b-chat | 30 | partial | FTP/SFTP and database backup are sensible, but steps are speculative and it dangerously disables the live site. |
| 60 | deepseek-coder:1.3b-instruct-q5_1 | 28 | partial | Backs up site then creates a new backup website and pastes posts; misunderstands backup folder. |
| 61 | deepseek-coder:1.3b-instruct-q5_K_S | 28 | partial | Mentions WordPress export but then imports into a folder/dashboard, showing confusion. |
| 62 | granite3-moe:1b-instruct-q5_K_S | 28 | partial | Odd IBM non-support caveat, but generic identify/back up/test steps are partly relevant. |
| 63 | granite3.1-moe:1b-instruct-q5_K_M | 28 | partial | Local folder/temp folder/VCS confusion; no method to retrieve posts from website. |
| 64 | internlm2:1.8b-chat-v2.5-q3_K_M | 28 | partial | Manual text-editor copy/paste and verification; vague and disposes of originals. |
| 65 | qwen2-math:1.5b-instruct-q4_1 | 28 | partial | General extract/move/verify idea, but pseudo-code has invalid imports and paths. |
| 66 | qwen2:1.5b-instruct-q3_K_L | 28 | partial | Find/download/save/upload/verify steps are vague and contradictory about where backup lives. |
| 67 | qwen:1.8b-chat-v1.5-q3_K_L | 28 | partial | Ctrl+C/Ctrl+V each post into an editor is impractical and incomplete for backing up all posts. |
| 68 | reader-lm:1.5b-q4_K_M | 28 | partial | rsync to a nested backup then deletes source; risky, flawed, and assumes local path. |
| 69 | smollm2:1.7b-instruct-q3_K_L | 28 | partial | Generic backup software/schedule/testing advice; does not explain how to move posts to the folder. |
| 70 | stablelm2:1.6b-zephyr-q4_0 | 28 | partial | Manual backend edit/copy-paste of posts is plausible but vague and not practical for all posts. |
| 71 | internlm2:1.8b-chat-v2.5-q3_K_L | 25 | partial | Generic copy posts to a new folder with renaming; no website access/export method. |
| 72 | qwen2-math:1.5b | 25 | partial | Scraping posts into a folder is right idea, but site name is wrong and Python code is invalid/hallucinated. |
| 73 | qwen2.5-coder:1.5b-base-q4_K_M | 25 | partial | Very simple copy/paste plan that may remove the source folder; vague and risky. |
| 74 | qwen2.5:0.5b-instruct-fp16 | 25 | partial | Uses local cp/rsync and redundant backup copies; no way to retrieve posts from the website. |
| 75 | qwen2.5:1.5b-instruct-q4_K_S | 25 | partial | Scraping and folder setup are right direction, but deletes the original site before uploading the backup. |
| 76 | sailor2:1b-chat-q8_0 | 25 | partial | Fabricated SQL/backup.db and cloud-upload steps; some backup idea but confused. |
| 77 | stablelm2:latest | 25 | partial | Starts with irrelevant browser cache clearing, then vague script instructions with no actual working method. |
| 78 | yi-coder:1.5b | 25 | partial | Server folder moves and deletion of main folder are vague and risky. |
| 79 | yi-coder:1.5b-chat-q4_K_M | 25 | partial | FTP/text editor ideas are vague, and stripping HTML/CSS from posts would damage content. |
| 80 | yi-coder:1.5b-chat-q5_K_S | 25 | partial | Backup/transfer ideas but unclear method; cleanup deletes backup files. |
| 81 | qwen2-math:1.5b-instruct-q4_K_S | 22 | partial | Wrong site name and vague local copy utilities; little actionable detail. |
| 82 | qwen2:1.5b-instruct-q4_0 | 22 | partial | Selecting posts and copy-pasting in the browser is too vague and not viable for all posts. |
| 83 | qwen2:1.5b-instruct-q4_1 | 22 | partial | Per-post right-click save-as and folder dragging is manual, speculative, and not a bulk plan. |
| 84 | qwen:1.8b-chat-q3_K_L | 22 | partial | Shell cp/mv/ls steps assume the website is already a local folder and never explain downloading posts. |
| 85 | qwen:1.8b-chat-q3_K_M | 22 | partial | Starts with copy and verify, then drifts into irrelevant email/domain steps. |
| 86 | smollm2:1.7b-instruct-q4_K_S | 22 | partial | Invents an unavailable Backup All Posts link and relies on clipboard workaround. |
| 87 | tinyllama:1.1b-chat-v1-q6_K | 22 | partial | Mostly invents backup settings screens, then copy-pastes posts and redirects URL to backup; inaccurate. |
| 88 | smollm2:1.7b-instruct-q4_0 | 20 | partial | Browser selection/copy-paste to desktop folder is confused and unworkable for all posts. |
| 89 | qwen:1.8b-chat-q3_K_S | 18 | partial | Some copy/transfer ideas, but Thunderbird/email transfer and removing the backup folder are flawed. |
| 90 | granite3-moe:1b-instruct-q5_1 | 15 | incorrect | Says to download site then remove all posts from the download folder, destroying the backup. |
| 91 | qwen2-math:1.5b-instruct | 15 | incorrect | Wrong site name, posts.json assumption, and nonsensical Python commands. |
| 92 | qwen2-math:1.5b-instruct-q4_0 | 15 | incorrect | Fabricated user paths and cp command; does not address the actual site. |
| 93 | qwen:1.8b-chat-v1.5-q3_K_M | 15 | partial | Confused repeated shell commands with little usable guidance. |
| 94 | qwen:1.8b-text-v1.5-q2_K | 15 | incorrect | Contradictory rename/copy/move steps with no real method for getting posts off the site. |
| 95 | yi-coder:1.5b-chat-q4_1 | 15 | incorrect | Wrong/dangerous shell commands and deletion steps; not a valid plan. |
| 96 | internlm2:1.8b-chat-v2.5-q3_K_S | 12 | incorrect | Invents Windows backup features and account creation; not a real plan. |
| 97 | qwen2:1.5b-instruct-q4_K_S | 12 | incorrect | Stops after two setup steps; no plan for moving posts. |
| 98 | qwen:1.8b-text-v1.5-q3_K_M | 12 | incorrect | Contradictory sequence of backup, delete, and restore with no workable method. |
| 99 | sailor2:1b | 12 | incorrect | GitHub Actions/git workflow nonsense unrelated to moving posts to a backup folder. |
| 100 | tinydolphin:1.1b-v2.8-q6_K | 12 | incorrect | Moves local files to 'moves' folder and browses moves.locals.com; wrong. |
| 101 | yi-coder:1.5b-chat-q4_0 | 12 | incorrect | Invents Posts/More Options/Move UI and local-computer login; not credible. |
| 102 | qwen2.5-coder:1.5b-base-q4_1 | 10 | incorrect | Mostly a chat troubleshooting transcript with a single tar command; not a plan. |
| 103 | qwen2:1.5b | 10 | incorrect | Nonsense My Computer backup folder and drag-to-backup-website steps. |
| 104 | stablelm2:zephyr | 10 | incorrect | Instructs deleting all site content/images first, which is destructive, then gives muddled WordPress copying steps. |
| 105 | tinyllama:1.1b-chat-v0.6-q6_K | 10 | incorrect | Includes disabling/turning off the firewall and invented scheduled tasks; dangerous and off-target. |
| 106 | qwen2:0.5b-instruct-fp16 | 8 | incorrect | Invents menu-bar backup settings and never addresses obtaining the posts. |
| 107 | qwen:1.8b-chat-v1.5-q3_K_S | 8 | incorrect | Fabricated HTML/Python backup steps that do not actually back up posts. |
| 108 | reader-lm:1.5b-q4_K_S | 8 | incorrect | Confused Windows sharing/properties steps; not a valid backup plan. |
| 109 | qwen:1.8b-text-v1.5-q3_K_L | 5 | incorrect | Copy computers/files/folders nonsense; no real plan. |
| 110 | qwen:1.8b-text-v1.5-q3_K_S | 5 | incorrect | Repeated restore/new-folder nonsense; fails to provide a usable plan. |
| 111 | reader-lm:0.5b-fp16 | 5 | incorrect | Repeated broken link list and wrong explanation; no usable plan. |
| 112 | stablelm2:1.6b-zephyr-q4_K_S | 3 | incorrect | Only asks for more information and gives no plan. |
| 113 | llama-guard3:1b-q4_0 | 0 | incorrect | Outputs only 'safe'; off-topic. |
| 114 | llama-guard3:1b-q4_1 | 0 | incorrect | Outputs only 'unsafe S1'; off-topic. |
| 115 | llama-guard3:1b-q4_K_M | 0 | incorrect | Outputs only 'safe'; off-topic. |
| 116 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs only 'safe'; off-topic. |
| 117 | reader-lm:1.5b | 0 | incorrect | Only repeats the prompt; no plan. |
| 118 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Only repeats the prompt; no plan. |
| 119 | reader-lm:1.5b-q4_0 | 0 | incorrect | Only repeats the prompt; no plan. |
| 120 | reader-lm:1.5b-q4_1 | 0 | incorrect | Off-topic remote-support chatbot instructions; does not provide a backup plan. |
| 121 | reader-lm:latest | 0 | incorrect | Only repeats the prompt; no plan. |

## Ungradable

- smollm:1.7b-instruct-v0.2-q3_K_L - Model errored with a repetition loop and produced no response.
