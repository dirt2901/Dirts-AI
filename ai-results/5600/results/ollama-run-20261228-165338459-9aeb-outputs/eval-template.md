# Reference answer

**Goal:** Copy every post from `Computerdesign.locals.com` (a community/site hosted on the Locals.com platform) into a backup folder you control, without losing content or damaging the live site.

1. **Confirm access and scope**
   - Make sure you have owner/admin access to the `Computerdesign.locals.com` Locals community; if you are not the owner, get authorization and access from the owner.
   - Decide what "all posts" includes: text posts, titles, dates, authors, images/video/attachments, embedded links, and (if wanted) comments and drafts.
   - Inventory the posts first (list of post URLs/titles or a count) so you can verify completeness later.

2. **Choose and prepare the backup destination**
   - Create a dedicated backup folder, for example `D:\Backups\Computerdesign.locals.com\YYYY-MM-DD\`, with subfolders such as `posts/`, `media/`, and `metadata/`.
   - Plan a second copy in another location (external drive or cloud storage) so the backup itself is protected.

3. **Export or download all posts**
   - First check the Locals.com dashboard/admin/settings for a built-in export, download, or backup option, or ask Locals support whether a full post export is available; use it if it exists.
   - If there is no native export, save the posts from a logged-in session using a script/API or crawler/browser automation (for example Python `requests` with authenticated session, `wget`/HTTrack with cookies, or browser automation) that visits every post URL and saves its content and media.
   - Save each post as its own file (HTML/PDF/Markdown/text) named with its title or date/slug, and keep an index/metadata file recording the original URL, title, date, author, and local file path.
   - Respect Locals' terms of service, copyright, and rate limits; only export content you own or are authorized to copy.

4. **Verify the backup**
   - Compare the backup inventory with the original post list/count and confirm every post and its images/attachments are present.
   - Open several posts offline and spot-check formatting and links; retry any failed downloads and optionally record checksums.

5. **Protect and maintain the backup**
   - Keep at least two copies (local plus cloud/offline) and repeat the export periodically if the site stays live.

6. **If "move" also means removing the originals**
   - Do not delete or unpublish anything on the live site until the backup has been verified and the owner approves. Otherwise leave the originals in place; copying them into the backup folder already completes the backup task.
