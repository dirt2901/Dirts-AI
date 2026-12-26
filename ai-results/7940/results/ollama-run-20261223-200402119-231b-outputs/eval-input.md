# Evaluation input - ai-results/7940/results/ollama-run-20261223-200402119-231b-outputs

Prepared 2026-12-26T12:24:53 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261223-200402119-231b-outputs`
- Prompt file: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261223-200402119-231b-outputs\prompt.txt`
- Models listed: 5 (4 with output, 1 without)
- Scores go to `eval-grades.csv` and the report to `eval-report.md`.

## Prompt (verbatim)

```text
make a plan to move all the posts from Computerdesign.locals.com to a backup folder
```

## How to grade this run

Read the prompt, write the reference answer you would want (save it to
`eval-template.md`), then score every model below 0-100 for correctness against it:

| verdict | when |
|---|---|
| correct | answers the prompt fully and accurately |
| partial | right direction, but incomplete, vague or with a real error |
| incorrect | wrong, off-topic, refuses, or fails the task |
| ungradable | no usable output, or the model errored |

Write `eval-grades.csv` with the columns: model, score, verdict, reason.
Then run: `evaluate-results.py --run <this folder> --check --report`

Notes for the grader:

- A short answer can be right: a 23-byte `--- response --- 42` scores full marks.
- Judge the answer, not the length, the speed or the model size.
- An empty thinking section is not a failure; the response is what counts.

## Model outputs (5)

---

### Model 01
`status=ok, words=1853`

```text
## Project Overview  
**Goal:** Safely copy **all** posts (including text, media, metadata, comments, and any attached files) from the community site **Computerdesign.locals.com** to a secure backup folder that can be stored locally, on‑prem, or in the cloud.  
**Scope:**  
* All user‑generated content (posts, threads, replies, private messages if needed)  
* Embedded images, videos, and file attachments  
* Database records that describe the posts (authors, timestamps, tags, etc.)  
* Any static assets that are part of the post rendering (e.g., CSS/JS used only for that content)  

The plan assumes you have administrative access to the site’s server, database, and file system. If any of those pieces are missing, the plan can be adapted to use the platform’s API or a web‑scraping approach (see **Alternative Path**).

---

## 1️⃣ Preparation Phase  

| Step | Action | Owner | Deliverable | Deadline |
|------|--------|-------|-------------|----------|
| 1.1 | **Confirm platform** (e.g., Discourse, Vanilla Forums, custom PHP, Node.js) and locate the codebase & DB schema. | SysAdmin / Dev Lead | Platform identification doc | Day 1 |
| 1.2 | **Gather credentials** – SSH, SFTP, DB admin 
[... truncated; full text in the file]
```

---

### Model 02
`status=ok, words=503`

```text
Here's a practical plan. The right method depends on whether you own/administer the Computerdesign page or you're a subscriber, so I've covered both — I'll flag where they diverge.

## Step 0: Decide what you're backing up
Posts on Locals come in a few types — text, images, videos, polls, links. Video and large image sets are the ones that take real space and effort, so check the volume first (rough post count and whether there's a lot of video) before choosing a method.

## Step 1: Set up the backup folder structure
Create a folder like:
```
Backup_Computerdesign/
  ├── 01_Posts/        (text + metadata, e.g. JSON or Markdown)
  ├── 02_Images/
  ├── 03_Videos/
  └── 04_Metadata/     (post date, title, URL, description)
```
A separate metadata file per post (title, date, URL, caption) makes the archive searchable and re-uploadable later.

## Step 2: Choose the method

**If you own/administer the page (recommended, cleanest):**
1. Log in and check **Account/Creator Settings → Data export** (Locals offers a data export for page owners). Request the export.
2. When the archive is ready, download it and unpack it into your backup folder.
3. This typically captures posts, media, and met
[... truncated; full text in the file]
```

---

### Model 03
`status=ok, words=1655`

```text
Below is a **step‑by‑step migration plan** for pulling **all posts** from **Computerdesign.locals.com** and storing them safely in a **backup folder**.  
The plan assumes you have administrative access to the site (or at least read‑only API / database access) and want a reproducible, validated backup that can later be restored or imported elsewhere.

---

## 1. Scope & Requirements  

| Item | Detail |
|------|--------|
| **Content to backup** | All forum posts, threads, user avatars, attached files, and any metadata (author, timestamps, tags, edit history). |
| **Target backup format** | • Primary: **JSON** per thread (human‑readable, easy to import). <br>• Secondary: **HTML/Markdown** export for quick viewing. |
| **Backup location** | • Local server directory (e.g., `/mnt/backup/computerdesign_posts/`). <br>• Optional off‑site copy on a cloud bucket (AWS S3, Google Cloud Storage, or Azure Blob). |
| **Security** | Encrypt backups at rest (e.g., GPG or server‑side encryption on cloud storage). Keep a copy of the encryption key in a separate vault. |
| **Verification** | SHA‑256 checksums for each file; a concise report of post counts before/after export. |
| **Rollback / Restorat
[... truncated; full text in the file]
```

---

### Model 04
`status=error, notes=timed out after 10800s total; still streaming (784 tokens received)`

(no response section in the file)

---

### Model 05
`status=ok, words=385`

```text
Sure, here's a general plan to move all posts from Computerdesign.locals.com to a backup folder. Please note that this is a broad approach and might need to be adjusted based on the specific structure and format of your website.

1. **Identify Posts**: First, you need to identify all the posts on the old website. This can be done by searching the website for a keyword or a specific post format.

2. **Back up Posts**: Once you have identified the posts, you can back up them by creating a backup copy of the posts. This will protect your original posts from being lost in case of any issues with the website.

3. **Move Posts**: Next, you'll need to move the backed up posts to a new website. You can use platforms like WordPress or other CMS, or you can manually move the posts to a new server.

4. **Update Sites**: Update all the sites to ensure they are using the new website. This can be done by logging into each site and updating them to the new location.

5. **Review and Test**: After all the posts have been moved, you should review and test the new website to make sure everything is working as expected.

Here's a more detailed plan for each step:

- **Identify Posts**: Use search eng
[... truncated; full text in the file]
```

## Models with no output at all (1)
- Model 04 - status=error, notes=timed out after 10800s total; still streaming (784 tokens received)

Score these `ungradable` unless the status explains a recoverable answer.
