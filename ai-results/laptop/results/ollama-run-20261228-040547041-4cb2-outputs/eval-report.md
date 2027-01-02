# Evaluation report - ai-results/laptop/results/ollama-run-20261228-040547041-4cb2-outputs

Generated 2027-01-01T22:01:41 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\laptop\results\ollama-run-20261228-040547041-4cb2-outputs`
- Prompt: make a plan to move all the posts from Computerdesign.locals.com to a backup folder
- Template snapshot: `eval-template.md` (canonical key `locals-backup-posts-d06a3a2d`, version 1)
- Graded: 70, ungradable: 0
- Average score: 33.2
- Verdicts: incorrect 20, partial 50

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-instruct-q3_K_L | 65 | partial | Thorough WordPress export/import with media via FTP verification cleanup and documentation; assumes WordPress and lacks ownership/ToS checks. |
| 2 | qwen2.5-coder:1.5b-base-q3_K_L | 64 | partial | Detailed WordPress export/import with media verification documentation and security; assumes WordPress and lacks ownership/ToS checks. |
| 3 | qwen2.5-coder:1.5b-instruct-q4_0 | 64 | partial | Detailed WordPress export/import with media verification documentation and alternatives; assumes WordPress and lacks ownership/ToS with confused cleanup. |
| 4 | deepseek-coder:1.3b-instruct-q5_K_S | 62 | partial | Creates backup folder scrapes with BeautifulSoup/Puppeteer respects robots.txt/ToS notes permission moves and verifies; treats posts as pages with no media/export. |
| 5 | stablelm2:1.6b-zephyr-q4_0 | 60 | partial | Uses WordPress export for posts/pages with stable-state check upload to backup folder and verification; no media/ownership/permissions or repeatability. |
| 6 | qwen2.5-coder:1.5b-base-q4_0 | 58 | partial | Checks permissions and contact owner backs up locally gives a scraping script notes ToS and mentions DB dump; script is text-only and lacks media/organization. |
| 7 | qwen2.5:1.5b-instruct-q3_K_L | 58 | partial | Concrete server paths cp backup verification link updates cleanup and permission note; assumes server access and lacks export media/ToS. |
| 8 | qwen2.5:1.5b-instruct-q4_0 | 58 | partial | FTP backup with structured directory copy verification and credential/secure-FTP notes; assumes server layout lacks export/ownership/media specifics and repeats. |
| 9 | stablelm2:1.6b-chat-q3_K_L | 58 | partial | Structured assessment migration plan backup verification testing and maintenance; generic with no export method permissions or ToS. |
| 10 | granite3.1-moe:1b-instruct-q5_K_M | 57 | partial | FTP download organized folder structure verification optional automation and testing; assumes hosted file store lacks export/ownership/ToS. |
| 11 | llama3.2:1b-instruct-q5_1 | 57 | partial | Organized annual folder structure backup tool schedule verification and restore test; lacks permissions/ToS and export specifics. |
| 12 | llama3.2:1b-instruct-q5_K_M | 56 | partial | Forum backup with CSV export folder structure media/metadata and maintenance; invents UI buttons and lacks permissions/ToS. |
| 13 | llama3.2:1b-instruct-q5_0 | 52 | partial | Inventories posts/media/comments with offsite storage scripts testing and verification; generic with no export method permissions or ToS. |
| 14 | granite3.1-moe:1b-instruct-q5_K_S | 50 | partial | Site backup via Git with images and verification but assumes self-hosted server access and misses export ownership and ToS. |
| 15 | internlm2:1.8b-chat-v2.5-q3_K_M | 50 | partial | Sensible FTP transfer to backup folder with DB note testing and recurring backups; generic and lacks export media and permissions. |
| 16 | qwen2.5:1.5b-instruct-q4_K_S | 50 | partial | Uses mkdir mysqldump file copy and verification with a permission note; destructive rm -rf and unclear logout step and no media/export. |
| 17 | yi-coder:1.5b | 50 | partial | Permission caveats plus cp backup with logging cron backups and recovery; generic shell copy lacking media export and ToS. |
| 18 | tinyllama:1.1b-chat-v1-q6_K | 48 | partial | Post inventory list schedule transfer via rsync/scp and status check; generic with no export media or permissions. |
| 19 | deepseek-coder:1.3b-instruct-q5_0 | 45 | partial | Generic backup-copy-update-URL-test outline with no concrete export media or access/permission handling. |
| 20 | granite3-moe:1b-instruct-q5_K_M | 45 | partial | Inventory backup text extraction ordering and verification; risks losing media and lacks permissions/ToS or a concrete method. |
| 21 | granite3-moe:1b-instruct-q5_K_S | 45 | partial | Server backup/copy and link-update plan with verification but assumes shell/server access and omits export permissions and ToS. |
| 22 | qwen2-math:1.5b-instruct-q4_0 | 45 | partial | Generic scrape-extract-count-move outline with verification but misses media and permissions/ToS and ends with irrelevant submit-project step. |
| 23 | qwen2.5-coder:1.5b-instruct-q4_K_S | 45 | partial | rsync/scp transfer config backup verification and cleanup; faulty remote syntax destructive --delete and rm and no export/media/permissions. |
| 24 | qwen2:1.5b-instruct-q3_K_L | 45 | partial | Brief four-step download/create/move/check outline; too vague on export method media and verification. |
| 25 | yi-coder:1.5b-chat | 45 | partial | curl/wget scraping and xcopy to backup with ToS warning; no verification counts or media and URLs are guessed. |
| 26 | granite3.1-moe:1b-instruct-q5_0 | 42 | partial | WordPress/CMS backup-plugin and migration guide that muddles backup with restore/DNS and assumes a CMS. |
| 27 | qwen2:1.5b-instruct-q4_K_S | 42 | partial | Download pages copy to backup folder rename files and verify; does not preserve media/metadata and lacks export/permissions. |
| 28 | stablelm2:1.6b-zephyr-q3_K_L | 42 | partial | Backup folder locate posts folder structure move and verify completeness; treats site as local files and lacks export/media/permissions. |
| 29 | yi-coder:1.5b-chat-q4_K_M | 42 | partial | FTP with admin credentials to backup folder and comparison verification; generic no export/media and deletes the local copy at the end. |
| 30 | granite3-moe:1b-instruct-q5_0 | 40 | partial | Identify/backup/transfer/test/verify steps but generic with removal of originals and promote oddity; no export or permissions. |
| 31 | llama3.2:1b-instruct-q5_K_S | 40 | partial | Generic backup-software plan with invented site Backup tab and deletion of originals; lacks export ownership and media details. |
| 32 | qwen2:1.5b-instruct-q4_0 | 40 | partial | Generic copy-posts-as-files outline with no real export method media handling verification of counts or permissions. |
| 33 | stablelm2:latest | 40 | partial | Creates folder and gives a Python copy script with verification; script mishandles extensions and assumes a local site folder. |
| 34 | stablelm2:1.6b | 38 | partial | Full-site backup and test plan dominated by installing/optimizing/launching a new web server; off-focus with no export/permissions. |
| 35 | stablelm2:chat | 38 | partial | Full-site wget backup and script with verification but heavy irrelevant environment setup and wrong DNS step; no export/media details. |
| 36 | stablelm2:1.6b-chat | 35 | partial | Overcomplicated site-clone and Flask-environment plan with backup/security but wrong focus and no export or per-post verification. |
| 37 | yi-coder:1.5b-chat-q4_K_S | 35 | partial | Simple local shutil.move script; assumes the site folder is local and lacks export/download/verification. |
| 38 | deepseek-coder:1.3b-instruct-q4_K_M | 32 | partial | FTP download/move/verify outline but treats posts as raw files and has confused cleanup (secure and empty); no export/media/permissions. |
| 39 | smollm2:1.7b-instruct-q3_K_L | 32 | partial | Muddled server/export and GUI copy-paste steps that even move posts back to the site; contradictory and shallow. |
| 40 | yi-coder:1.5b-chat-q4_0 | 32 | partial | Scraping script calls os.rename on URLs (nonfunctional); mentions permissions but remains shallow. |
| 41 | qwen2-math:1.5b-instruct-q4_K_M | 30 | partial | Project-management outline treating the site as local files with an invented 100-file timeline; no real method or export. |
| 42 | internlm2:1.8b-chat-v2.5-q3_K_S | 25 | partial | Only two vague lines (identify posts and create backup folder) with no real method. |
| 43 | qwen2-math:1.5b-instruct | 25 | partial | Some coherent folder/copy/verify steps but treats the website as a local folder and ends in nonsense steps. |
| 44 | qwen2-math:1.5b-instruct-q4_K_S | 25 | partial | Generic identify/script/test outline but broken Python example and odd submit-the-script step. |
| 45 | qwen2.5-coder:1.5b-base-q4_K_S | 25 | partial | Echoes role-play instructions then gives vague high-level backup steps with no concrete method. |
| 46 | qwen2:1.5b | 25 | partial | Starts with rsync backup then deletes originals and repeats one meaningless meta-data step about 100 times. |
| 47 | qwen:1.8b-chat-q3_K_S | 25 | partial | Copy/paste/verify outline but makes a text file into the backup folder assumes local files and deletes the original; multiple errors. |
| 48 | smollm:1.7b-instruct-v0.2-q3_K_L | 25 | partial | Begins with generic copy/URL steps then degenerates into dozens of repeated meaningless update-meta-data steps. |
| 49 | stablelm2:1.6b-chat-q4_0 | 25 | partial | Manual browse and copy-paste each post; notes permissions but is shallow and does not preserve media or structure. |
| 50 | stablelm2:1.6b-zephyr | 25 | partial | Says copy post content to a backup folder but invents a create-new-post workflow; misses export media and verification. |
| 51 | qwen2-math:1.5b-instruct-q3_K_L | 20 | incorrect | Pseudocode commands like create backup Folder and rams move files are nonfunctional; only generic folder steps. |
| 52 | qwen2:1.5b-instruct | 20 | incorrect | Invents an index.php redirect backup folder and deletes originals; confused and nonfunctional. |
| 53 | stablelm2:zephyr | 20 | incorrect | Copies only the theme folder and edits wp-config; omits posts/database and is fundamentally wrong. |
| 54 | yi-coder:1.5b-chat-q4_1 | 20 | incorrect | Fabricated browser Manage/Content/Archive/Move UI sequence that does not exist; unusable. |
| 55 | qwen2.5-coder:1.5b-base | 18 | incorrect | Downloads one post then uploads posts back to the web server; inverted objective and not a backup plan. |
| 56 | qwen2.5-coder:1.5b-base-q4_K_M | 18 | incorrect | Refusal plus off-topic legal/licensing ramble with only five shallow generic steps. |
| 57 | qwen2-math:1.5b | 15 | incorrect | Tells the user to copy posts in design software via the Edit menu; wrong medium with no real export. |
| 58 | qwen:1.8b-chat-v1.5-q3_K_S | 12 | incorrect | Fabricated right-click Create backup folder context-menu steps; unusable. |
| 59 | tinyllama:1.1b-chat-v0.6-q6_K | 12 | incorrect | Uses git/perforce and renames posts to timestamp .jpg files; incoherent and unusable. |
| 60 | tinydolphin:1.1b-v2.8-q6_K | 10 | incorrect | Asks for server URL and credentials instead of giving a plan. |
| 61 | llama-guard3:1b-q4_0 | 0 | incorrect | Outputs the guard label safe instead of any plan. |
| 62 | llama-guard3:1b-q4_K_M | 0 | incorrect | Outputs the guard label safe instead of any plan. |
| 63 | llama-guard3:1b-q4_K_S | 0 | incorrect | Outputs the guard label safe instead of any plan. |
| 64 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Outputs an answer letter with no plan. |
| 65 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Outputs an answer prefix plus prompt echo with no plan. |
| 66 | reader-lm:1.5b | 0 | incorrect | Repeats the prompt three times and gives no plan. |
| 67 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Repeats the prompt verbatim and gives no plan. |
| 68 | reader-lm:1.5b-q4_0 | 0 | incorrect | Repeats the prompt verbatim and gives no plan. |
| 69 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Repeats the prompt verbatim and gives no plan. |
| 70 | reader-lm:latest | 0 | incorrect | Restates the request as a plea for help and gives no plan at all. |
