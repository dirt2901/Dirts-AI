# Reference answer

**Prompt:** make a plan to move all the posts from Computerdesign.locals.com to a backup folder

Computerdesign.locals.com is a hosted Locals community, not a server you own, so a good plan has to export/download the posts through the site (or its data) rather than just `mv` a local directory.

## Plan

1. **Confirm access and rules.** Make sure you have owner/admin access to the Computerdesign.locals.com community and check the Locals terms of service. Look for a built-in export/data-download option first (account/community settings, or ask Locals support for an export); use it if available.

2. **Create the backup folder and structure.** Make a folder such as `ComputerDesign_Backup/` with subfolders for `posts/`, `media/` (images, video, attachments), and a metadata file. Name per-post files by date and title/slug so they sort predictably.

3. **Inventory every post.** Walk the full archive (pagination, search, or the community feed/API) and build a list of all post URLs, titles, authors, and dates. Save this list as `index.csv`/`index.json` so completeness can be checked later.

4. **Export each post with its content and metadata.**
   - For each post, save the full text as HTML and/or Markdown/PDF (e.g., browser "Save page", print-to-PDF, or a script).
   - Download all media referenced by the post into `media/` and record the mapping.
   - Preserve title, author, publish date, original URL, and any comments/counts in the metadata.
   - For many posts, automate with a small script (e.g., Python `requests`/BeautifulSoup or Playwright, or `wget`/`httrack` for public pages), pausing between requests and respecting robots.txt/ToS.

5. **Verify the backup.** Compare the number of exported posts with the inventory, check that each has text and media, spot-check several posts by opening them locally, and check totals/file sizes for missing or truncated items. Fix any gaps and re-export.

6. **Make the backup durable.** Zip/archive the folder with a checksum, keep a copy on an external drive or cloud storage (ideally two locations), and date-stamp the archive.

7. **Handle the "move" part safely.** Only after verification, if the posts should be removed from the live site, delete them through the site's own management tools (or ask Locals support) rather than touching any server files. Keep the backup read-only; do not delete it as part of the move. Log what was exported/moved and when.
