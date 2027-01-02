# Reference answer

Goal: export every post from the Locals.com community `Computerdesign.locals.com` into a local backup folder, without changing or deleting the original posts.

1. **Prepare the destination folder**
   - Create a folder such as `backup/computerdesign.locals.com/` with `posts/`, `media/`, and `manifest/` subfolders.
   - Check that there is enough free disk space and record the date of the backup.

2. **Inventory the posts**
   - Log in to the Locals account that has access to the community.
   - Browse the community's post list/archive from newest to oldest, following pagination or its sitemap, and record each post's URL, title, author, and date in a manifest.
   - Continue until every page has been covered.
   - Check whether Locals offers a native account/community export for posts; use it if available because it is the cleanest way to get post content and metadata.

3. **Download the content**
   - If there is no built-in export, crawl each inventoried post with an authenticated script or tool such as `wget`, HTTrack, or Playwright, saving the post HTML and/or extracted text or JSON into `posts/`.
   - Throttle requests, respect the site's access controls, and only back up content the account is allowed to access.
   - Download images, attachments, and other media referenced by the posts into `media/`, keeping a URL-to-file mapping so links can be preserved or rewritten.
   - Save post metadata (URL, title, author, date) with each post or in `manifest/`.

4. **Verify the backup**
   - Reconcile downloaded posts against the manifest and investigate missing, failed, or rate-limited pages, retrying where appropriate.
   - Spot-check several posts and their media, and check file counts and sizes.
   - Review logs for HTTP errors and confirm that every manifest entry has a corresponding saved post.

5. **Protect the backup**
   - Compress the backup folder into a zip or tar archive.
   - Copy the archive to a second location such as an external drive or cloud storage, optionally with checksums.
   - Keep the original posts online until the backup has been verified.
