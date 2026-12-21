# COLONY APPS

A lightweight Android / Android TV app directory powered by Cloudflare Pages Functions and D1.

## Cloudflare Pages configuration

- D1 binding: **DB** → database **colony-apps-db**
- Pages Functions are deployed from the `functions/` directory.
- Add these Production environment variables under Pages → Settings → Variables and Secrets:
  - `ADMIN_PASSWORD`: a strong, unique admin password.
  - `SESSION_SECRET`: at least 32 random characters, kept private.

## Database

Run `migrations/0001_create_apps.sql` against the `colony-apps-db` D1 database in the Cloudflare dashboard.

## Admin

Open `/admin.html`. Admin API access requires both secrets and the D1 binding. Uploaded PNG/JPEG/WebP images are stored in D1 as data URLs (maximum 700 KB). Publish only apps and download links you are authorized to distribute; otherwise link to the publisher's official download source.

## Deployment

Commits to `main` deploy through the connected Cloudflare Pages Git integration.
