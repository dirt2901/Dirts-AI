# Reference answer

## Plan: back up all posts from Computerdesign.locals.com

Because `Computerdesign.locals.com` is a hosted community rather than a folder on your own computer, first confirm what access you have (community owner/admin vs. ordinary member or public visitor) and clarify where the backup folder should live. Treat this as a copy/archive until the backup is verified; do not delete anything from the live site first.

1. **Inventory the posts**
   - List every post: URL, title, author, date, tags/categories, and any attached images/videos/files.
   - Note the total post count and any comments or links you need to preserve.

2. **Create the backup folder**
   - Make a dated folder such as `backup/computerdesign.locals.com/YYYY-MM-DD/`, with subfolders for `posts/`, `media/`, `metadata/`, and any exports.
   - Ensure it has enough free space and is separate from the live site.

3. **Export/download the content**
   - Preferred: use the platform's own export/backup function from the community admin settings, if available, and save the export into the backup folder.
   - If no export exists, download each post while logged in using a crawler such as `wget`/`httrack` or a scripted browser tool (Playwright/BeautifulSoup), or save pages manually with the browser. Include images, attachments, and metadata, not just page text.
   - If you control the server/CMS, also copy the site files and database (e.g., `rsync`/`scp`/FTP plus a database dump).

4. **Organize and store**
   - Save each post in a stable readable format (HTML/Markdown/PDF plus the export data), with a CSV/JSON index mapping URL/title/date/author to the saved file.
   - Keep the export files and media inside the same backup folder structure.

5. **Verify the backup**
   - Compare the saved post count and sample posts against the live site; check that images/files open and metadata is present.
   - Check checksums/file sizes where practical, and make a second copy in another location (external drive or cloud storage).
   - Optionally test a restore/import before relying on the backup.

6. **Clean up and optionally automate**
   - Once verified, decide whether the posts should remain published or be removed/unpublished; if removing, set up redirects or export records as needed.
   - For ongoing safety, schedule periodic incremental backups.

If you are only a visitor without export/admin access, plan on public-page archiving/manual export and note that comments, private posts, or platform-only data may not be retrievable without the owner's help.
