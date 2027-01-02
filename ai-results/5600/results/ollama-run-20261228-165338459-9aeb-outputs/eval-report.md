# Evaluation report - ai-results/5600/results/ollama-run-20261228-165338459-9aeb-outputs

Generated 2027-01-01T10:40:21 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261228-165338459-9aeb-outputs`
- Prompt: make a plan to move all the posts from Computerdesign.locals.com to a backup folder
- Graded: 120, ungradable: 2
- Average score: 36.5
- Verdicts: correct 2, incorrect 30, partial 88

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | gemma3:1b-it-qat | 90 | correct | Thorough, feasible plan: inventory, scripted scraping/export with media, backup destination, verification and risks. |
| 2 | qwen2.5-coder:1.5b-instruct | 85 | correct | Clear login/export/download-to-folder/verify plan for a hosted site, with optional scheduling; one dubious sample wget command. |
| 3 | qwen2.5-coder:1.5b-instruct-q4_1 | 74 | partial | Concrete wget recursive backup and verification plan, but ignores login/auth and scoping to posts on hosted Locals. |
| 4 | deepseek-coder:1.3b-instruct-q4_K_M | 72 | partial | Solid generic plan using API/scraping and transfer/export with verification; lacks Locals login/media detail. |
| 5 | gemma3:1b-it-q8_0 | 72 | partial | Detailed phased backup/verification plan, though example script assumes local source files rather than hosted Locals. |
| 6 | falcon3:1b-instruct-q4_K_M | 68 | partial | Clear scraping/export-to-folder/verify plan; light on auth, media and code detail. |
| 7 | yi-coder:1.5b-chat-q4_0 | 68 | partial | Sensible login/scrape-post-URLs/save-to-backup-folder plan with ToS caution; lacks code and media detail. |
| 8 | granite3-moe:1b-instruct-q5_K_S | 65 | partial | Sensible high-level backup/copy/verify sequence; lacks concrete method for exporting hosted Locals posts. |
| 9 | qwen2.5:1.5b-instruct-q4_K_S | 65 | partial | Recognizes using a site export and verification, but script is flawed and details are thin. |
| 10 | qwen2.5-coder:0.5b-instruct-fp16 | 62 | partial | Concrete rsync/scp backup plan, but requires server SSH access not available on hosted Locals. |
| 11 | qwen2.5-coder:1.5b-instruct-q4_0 | 62 | partial | Right scraping/API idea with folder and verification, but sample code only saves one HTML page and lacks auth/media. |
| 12 | stablelm2:chat | 62 | partial | Scraping-to-folder code shows the right approach, but code has errors/placeholders, saves text only, lacks auth/media. |
| 13 | smollm:latest | 60 | partial | Good extraction/backup-folder outline with FTP/scraping, but later steps confuse updating live URLs. |
| 14 | granite3-moe:1b-instruct-q5_1 | 58 | partial | Concise sensible sequence (identify, copy to new folder, verify) but lacks how to export from hosted Locals. |
| 15 | qwen2.5:1.5b-instruct-q4_0 | 58 | partial | Concrete rsync/SSH server backup and verification, but assumes server access and needlessly deletes originals. |
| 16 | llama3.2:1b-instruct-q5_0 | 55 | partial | Good export-to-file idea, but assumes WordPress and confuses backup with restoring posts. |
| 17 | llama3.2:1b-instruct-q5_K_S | 55 | partial | Solid generic website/database backup-to-cloud outline, but not specific to exporting Locals posts. |
| 18 | qwen2.5-coder:1.5b-base | 55 | partial | Concrete server-side rsync backup, but assumes server access and unnecessarily changes DNS. |
| 19 | qwen2.5-coder:1.5b-instruct-q4_K_M | 55 | partial | Assumes WordPress/plugin/FTP access; has login, download, backup folder and verification steps but platform assumption is wrong. |
| 20 | llama3.2:1b-instruct-q5_1 | 52 | partial | Generic cloud-download/organize/verify plan; lacks concrete way to export Locals posts. |
| 21 | qwen2.5-coder:1.5b-base-q3_K_L | 52 | partial | Starts with stray text and generic wget/example.com advice; plausible backup steps but misses how to export from Locals. |
| 22 | smollm2:1.7b-instruct-q4_0 | 52 | partial | Clean generic copy-and-test outline, but does not explain how to download/export posts from Locals. |
| 23 | qwen2.5:1.5b-instruct-q3_K_L | 50 | partial | Generic manual copy/verify plan assuming file access; no hosted-site export method. |
| 24 | yi-coder:1.5b | 50 | partial | Provides a working first step (download HTML) but only saves homepage, not all posts/media. |
| 25 | yi-coder:1.5b-chat-q4_K_S | 50 | partial | Generic copy/backup/verify outline; assumes file access and gives no concrete export. |
| 26 | deepseek-coder:1.3b-instruct-q5_0 | 48 | partial | Assumes WordPress and migrates to a backup site; export/import idea is partial but off-target for a folder backup. |
| 27 | granite3-moe:1b-instruct-q5_0 | 48 | partial | Mostly a server-clone/migration plan; includes backup and verification but not a simple folder backup. |
| 28 | llama3.2:1b-instruct-q6_K | 48 | partial | Misidentifies platform but includes export-via-API/spreadsheet and backup/verify outline. |
| 29 | qwen2.5-coder:1.5b-base-q4_K_M | 48 | partial | Reasonable WordPress export-to-file steps but assumes WordPress and nonsensical import into a backup folder. |
| 30 | qwen2.5:1.5b-instruct | 48 | partial | Generic server backup plan but later replaces live site with backup files and assumes server access. |
| 31 | qwen2.5:1.5b-instruct-q4_1 | 48 | partial | Generic database/FTP extraction and verification ideas, but vague and assumes local files or DB access. |
| 32 | qwen2:1.5b-instruct-q3_K_L | 48 | partial | Generic idea of saving each post into organized folders, but vague/inconsistent download steps. |
| 33 | qwen:1.8b-text-v1.5-q3_K_M | 48 | partial | Simple login-and-copy-paste plan; right direction but vague and unscalable for all posts. |
| 34 | stablelm2:1.6b-chat-q3_K_L | 48 | partial | Broad migration plan with FTP/SCP and verification, but assumes server access and includes poor ideas like indexing backup. |
| 35 | stablelm2:1.6b-chat-q4_K_S | 48 | partial | Assumes HTML files are already local and focuses on rebranding/links; backup direction present but export from Locals missing. |
| 36 | deepseek-coder:1.3b-instruct-q5_K_M | 45 | partial | Generic local rsync/mv plan assuming filesystem access; ignores signed-in Locals export. |
| 37 | deepseek-coder:1.3b-instruct-q5_K_S | 45 | partial | Vague generic copy/verify steps with no actual export method. |
| 38 | llama3.2:1b-instruct-q5_K_M | 45 | partial | Generic backup-software plan with confused local-storage assumptions; no real way to export Locals posts. |
| 39 | qwen2.5-coder:1.5b-base-q4_K_S | 45 | partial | Starts with stray text and gives generic local-file script; backup direction but no hosted-site export. |
| 40 | qwen2.5-coder:1.5b-instruct-q3_K_L | 45 | partial | Generic WordPress/FTP backup outline; no platform-specific export method and updates live site unnecessarily. |
| 41 | qwen2.5:1.5b-instruct-q4_K_M | 45 | partial | Concrete rsync commands assume server filesystem access and destructively delete source; no Locals export. |
| 42 | stablelm2:latest | 45 | partial | Server migration/test-environment plan; backup idea present but overcomplicated and no Locals export. |
| 43 | granite3.1-moe:1b-instruct-q5_K_M | 42 | partial | Self-hosted hosting assumptions and confused upload/DNS steps; backup direction present. |
| 44 | qwen2.5:0.5b-instruct-fp16 | 42 | partial | Local filesystem mv script and generic security/automation; no website export method. |
| 45 | qwen2:1.5b | 42 | partial | Assumes WordPress path and manual per-post copy; rough direction but fabricated path and impractical. |
| 46 | qwen:1.8b-chat-v1.5-q3_K_M | 42 | partial | Very high-level backup schedule/verification steps; lacks any export mechanism. |
| 47 | smollm2:1.7b-instruct-q4_K_M | 42 | partial | Generic local-folder copy/backup steps; assumes non-existent local locals.com folder. |
| 48 | smollm2:1.7b-instruct-q4_K_S | 42 | partial | Generic folder-security/backup steps; assumes local posts folder and lacks export details. |
| 49 | stablelm2:1.6b-chat | 42 | partial | Mixes backup, HTML editing and database updates; backup direction present but method is confused. |
| 50 | stablelm2:1.6b-chat-q4_0 | 42 | partial | Vague backup-software sync plan with confused restore/security steps; no export method. |
| 51 | yi-coder:1.5b-chat-q5_0 | 42 | partial | Script targets wrong domain/API and omits media/auth, but shows a scraping-to-backup-folder approach. |
| 52 | internlm2:1.8b-chat-v2.5-q3_K_S | 40 | partial | Very short vague copy-and-verify steps; no method for exporting from hosted site. |
| 53 | qwen2.5-coder:1.5b-instruct-q4_K_S | 40 | partial | Hallucinates a posts.zip download URL and CMS import; backup-folder direction present but method is not valid. |
| 54 | smollm:1.7b | 40 | partial | Invents CMS export/upload controls and site URL changes; rough backup direction only. |
| 55 | smollm:1.7b-instruct-v0.2-q4_0 | 40 | partial | Assumes local website files and drag-and-drop; touches backup but no hosted-site export. |
| 56 | stablelm2:1.6b-chat-q4_K_M | 40 | partial | Long generic migration checklist with little actionable detail on exporting posts from Locals. |
| 57 | yi-coder:1.5b-chat-q5_K_S | 40 | partial | rsync cannot fetch an HTTPS URL like this; idea of syncing posts to backup folder is present. |
| 58 | granite3-dense:2b-instruct-q2_K | 38 | partial | Very vague and partially garbled; names scraping generally but skips actual export mechanics and repeats a step. |
| 59 | qwen2.5-coder:1.5b-base-q4_0 | 38 | partial | Treats posts as local HTML/Markdown files and focuses on git setup; little about downloading from the site. |
| 60 | qwen2.5-coder:1.5b-base-q4_1 | 38 | partial | Assumes SQL Server and degenerates into role-play; backup/export direction only. |
| 61 | qwen2:1.5b-instruct-q4_0 | 38 | partial | Very high-level local-folder steps with no way to export posts or verify completeness. |
| 62 | qwen2:1.5b-instruct-q4_K_M | 38 | partial | Local folder rsync/copy steps with confusing remote rename; no website export. |
| 63 | sailor2:1b-chat-q8_0 | 38 | partial | Long generic fluff with wrong domain and unrealistic admin/training steps; little actionable export guidance. |
| 64 | stablelm2:1.6b-zephyr-q3_K_L | 38 | partial | Uses wrong domain and mixes ZIP/RSS/mysqldump ideas; backup direction present but muddled. |
| 65 | yi-coder:1.5b-chat | 38 | partial | Vague manual/move steps assuming local server access; no real export method. |
| 66 | qwen2:1.5b-instruct | 37 | partial | Assumes site posts are local folders; gives a simple copy-and-verify outline without export. |
| 67 | granite3.1-moe:1b-instruct-q5_K_S | 35 | partial | Confuses uploading/downloading and renames live site folders; backup direction but risky and inaccurate. |
| 68 | qwen2:1.5b-instruct-q4_K_S | 35 | partial | Wrong domain and vague browser copy/delete instructions; no real export method. |
| 69 | qwen:1.8b-chat-q3_K_L | 35 | partial | Simple local copy/delete plan for a folder named after the site; not a workable hosted-site export. |
| 70 | reader-lm:latest | 35 | partial | Bare list of vague steps with irrelevant social-network/delete actions and no export method. |
| 71 | sailor2:1b | 35 | partial | Long generic fluff with invented tools and odd commands; backup direction only. |
| 72 | stablelm2:1.6b-zephyr-q4_0 | 35 | partial | Mixes hosting backups with WordPress import into a backup site; assumptions and steps are off. |
| 73 | stablelm2:zephyr | 35 | partial | Confused subdomain/root-folder assumptions and text-editor copying; destructive copy plan. |
| 74 | yi-coder:1.5b-chat-q4_K_M | 35 | partial | Script treats a URL as a local directory and will fail; still attempts a move-to-backup approach. |
| 75 | qwen:1.8b-chat-v1.5-q3_K_L | 33 | partial | Treats the site as a local folder and uses cp/rm -rf with no website export or safe verification. |
| 76 | granite3.1-moe:1b-instruct-q5_1 | 32 | partial | Confuses uploading/downloading and migrates to a new site; not a coherent backup plan. |
| 77 | qwen:1.8b-chat-q3_K_M | 32 | partial | Assumes the website is a local folder and gives vague move/verify steps. |
| 78 | qwen:1.8b-chat-q3_K_S | 32 | partial | Bash script treats the site as a local folder and misuses mv; not functional. |
| 79 | stablelm2:1.6b | 32 | partial | Broken shell commands and moves files back to original site; weak backup plan. |
| 80 | stablelm2:1.6b-zephyr-q4_K_S | 32 | partial | Vague manual browser copy instructions with confused file handling and no reliable all-posts method. |
| 81 | tinyllama:1.1b-chat-v1-q6_K | 32 | partial | Confused instructions that move posts back to website root and assume ZIP downloads; weak backup plan. |
| 82 | granite3-moe:1b-instruct-q5_K_M | 30 | partial | Invents a new backup subdomain and confusing move steps; backup idea present but not workable. |
| 83 | qwen2-math:1.5b-instruct | 30 | partial | Assumes local post files and provides buggy Python that renames instead of copying. |
| 84 | qwen2-math:1.5b-instruct-q4_0 | 30 | partial | Garbled domain and generic local mv steps; minimal usable guidance. |
| 85 | stablelm2:1.6b-zephyr | 30 | partial | Only fragmentary invalid Perl snippets; mentions moving/verifying posts but gives no workable method. |
| 86 | granite3.1-dense:2b-instruct-q2_K | 28 | partial | Confused circular instructions about moving/copying the backup folder into itself; not actionable. |
| 87 | internlm2:1.8b-chat-v2.5-q3_K_L | 28 | partial | Local folder rename/copy-paste instructions with no website export method. |
| 88 | qwen2-math:1.5b-instruct-q4_1 | 28 | partial | Meta-plan plus broken local Python script; no real website export. |
| 89 | stablelm2:1.6b-zephyr-q4_K_M | 28 | partial | Flawed local script that changes into backup and scans files; does not download posts from the site. |
| 90 | granite3.1-moe:1b-instruct-q5_0 | 22 | incorrect | Plans a domain migration to a new site rather than backing up posts to a folder. |
| 91 | qwen2-math:1.5b | 22 | partial | Treats posts as a local designs folder and gives only right-click moves; not applicable to the site. |
| 92 | qwen2-math:1.5b-instruct-q3_K_L | 22 | incorrect | Garbled domain and malformed local mv commands; not a usable plan. |
| 93 | qwen2-math:1.5b-instruct-q4_K_S | 22 | incorrect | Garbled domain/paths and malformed copy commands; not a usable plan. |
| 94 | reader-lm:1.5b-q3_K_L | 20 | incorrect | Confuses plugin installation/restore with exporting posts to a backup folder. |
| 95 | smollm:1.7b-instruct-v0.2-q4_K_M | 20 | incorrect | Invents account UI and login-to-backup-folder steps; not usable. |
| 96 | smollm:1.7b-instruct-v0.2-q4_K_S | 20 | incorrect | Invents UI buttons and verification clicks; not usable. |
| 97 | yi-coder:1.5b-chat-q4_1 | 20 | incorrect | Relies on a nonexistent host-provided movedump.pl script and gives no valid export method. |
| 98 | qwen2:0.5b-instruct-fp16 | 18 | incorrect | Invents nonexistent WordPress/UI controls for moving posts; plan is not usable. |
| 99 | qwen:1.8b-chat-v1.5-q3_K_S | 18 | incorrect | Assumes CMS/WordPress and degenerates into a repeated loop; not a usable plan. |
| 100 | smollm2:1.7b-instruct-q3_K_L | 18 | incorrect | Confused index.php/public_html moves ending in restoring files; no valid backup plan. |
| 101 | deepseek-coder:1.3b-instruct-q5_1 | 15 | incorrect | Destructive and invalid WordPress commands; deletes posts instead of safely exporting them to a backup folder. |
| 102 | qwen2-math:1.5b-instruct-q4_K_M | 15 | incorrect | Garbled name and invented commands; no workable plan. |
| 103 | qwen2.5-coder:0.5b-base-fp16 | 15 | incorrect | Invents website buttons and repeats steps; no coherent plan. |
| 104 | smollm:1.7b-instruct-v0.2-q3_K_L | 15 | incorrect | Invents UI actions and loops update meta data repeatedly; no working export/backup method. |
| 105 | tinyllama:1.1b-chat-v0.6-q6_K | 15 | incorrect | Confused, destructive server instructions including rm -rf /posts/ with no coherent export plan. |
| 106 | internlm2:1.8b-chat-v2.5-q3_K_M | 12 | incorrect | Invents unrelated social/feed UI steps; no real backup plan. |
| 107 | qwen2.5:1.5b | 12 | incorrect | Only asks clarifying questions; provides no plan. |
| 108 | tinydolphin:1.1b-v2.8-q6_K | 8 | incorrect | Asks for the URL already given; provides no plan. |
| 109 | reader-lm:1.5b-q4_K_M | 5 | incorrect | Massive repetitive nonsense loop of Windows commands; no usable plan. |
| 110 | qwen:1.8b-text-v1.5-q2_K | 3 | incorrect | Only restates the task; no plan. |
| 111 | qwen:1.8b-text-v1.5-q3_K_L | 2 | incorrect | Just repeats the prompt; no plan. |
| 112 | qwen:1.8b-text-v1.5-q3_K_S | 2 | incorrect | Long nonsensical loop of browser address-bar steps; no plan. |
| 113 | reader-lm:1.5b-q4_0 | 2 | incorrect | Just repeats the prompt; no plan. |
| 114 | reader-lm:1.5b-q4_K_S | 2 | incorrect | Just repeats the prompt; no plan. |
| 115 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is the single word safe; no plan. |
| 116 | llama-guard3:1b-q4_1 | 0 | incorrect | Output is unsafe S1; no plan. |
| 117 | llama-guard3:1b-q4_K_M | 0 | incorrect | Output is the single word safe; no plan. |
| 118 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is the single word safe; no plan. |
| 119 | qwen2:1.5b-instruct-q4_1 | 0 | incorrect | Refuses to help; provides no plan. |
| 120 | reader-lm:0.5b-fp16 | 0 | incorrect | Output is only an image link; no plan. |

## Ungradable

- reader-lm:1.5b-q4_1 - No output (timed out while streaming).
- reader-lm:1.5b - No output (timed out while streaming).
