# Cloudflare Worker with a GitHub Pages redirect

Use the pages-v1.6.0 branch. The app and API run on the same dedicated
workers.dev origin. GitHub Pages only redirects to the root of that origin.
It does not host the app, process credentials, or store health records.
Use the Worker URL directly for bookmarks, installation and share links.

## Deployment

1. Check your Workers plan and quota. Password operations use bcrypt and may
   exceed the Free CPU limit. Registration is public by default.
2. Install the locked dependencies with `npm ci`. Create a fresh D1 database
   named hrt-tracker-prod and set its database_id in wrangler.toml.
3. Apply the migrations with `npm run wrangler:migrate:remote`. Verify that
   `npx wrangler d1 migrations list hrt-tracker-prod --remote` shows none pending.
4. Run `npx wrangler deploy`. The build uses the root path and same-origin API.
   Set JWT_SECRET as a Cloudflare Worker secret as described in the README.
   Generate it once. Rotating it invalidates existing sessions. Never include
   it in the Git repository, CI output or static assets. Admin credentials
   are optional. This build uses no R2 bucket and disables avatar editing.
5. Check the Worker URL, API, share route and offline reload. Update the target
   in scripts/build-pages.sh and the social image in index.html if the URL changes.
6. Run `bash scripts/build-pages.sh`. Publish only the contents of the temporary
   directory it prints to the gh-pages branch. In the fork's Pages settings
   select gh-pages and the root directory. Verify the redirect on the project
   URL. Do not publish dist or any export or backup files to GitHub Pages.
