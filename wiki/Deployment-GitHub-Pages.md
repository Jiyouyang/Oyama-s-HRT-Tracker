# GitHub Pages with a Cloudflare API

This branch uses v1.6.0, a Pages project at /Oyama-s-HRT-Tracker/ and a separate
Worker. It requires D1. It does not use R2, custom avatars or a static asset
binding on the API Worker. The normal upstream config targets a different account.
Use `--config wrangler.pages.toml` for this deployment, including migrations.

1. Check the Workers plan and CPU limits before deploying. Password operations
   use bcrypt and can exceed the Free CPU limit. Check public registration and
   the account's spending limits before making the service public.
2. Create a new D1 database named `hrt-tracker-prod`. Replace the placeholder
   in a local copy of wrangler.pages.toml with its ID. Set PUBLIC_APP_ORIGIN to
   the full Pages project URL without a trailing slash. For a different project
   also change the base path in scripts/build-pages.sh and the social image URL.
3. Apply migrations with
   `npx wrangler d1 migrations apply hrt-tracker-prod --remote --config wrangler.pages.toml`.
   Run `npx wrangler deploy --config wrangler.pages.toml`. Configure JWT_SECRET
   as a Worker secret per the Cloudflare guide. Never place it in a VITE variable,
   a static asset or version control. Verify API availability before publishing.
4. Set VITE_API_ORIGIN to the public HTTPS Worker origin and run
   `bash scripts/build-pages.sh`. Publish only dist-pages on the Pages branch.
   Verify the app, /share/ route, cross-origin authentication and encrypted sync
   with test data before importing personal records.

All projects on the same Pages origin share browser storage. GitHub advises
against sensitive transactions like password entry on Pages. Prefer an isolated
app origin for sensitive data. The app cannot use a raw hrt:// TLS listener on
Workers. Admin access needs separate secrets. Do not upload backup files to GitHub.
