# MODVERSE — setup guide

This is a starter website for a Minecraft Bedrock add-ons community. It uses **Supabase** for email/password authentication, database storage, and public mod images. GitHub Pages can host the static website.

## 1) Create the Supabase project

1. Open https://supabase.com/ and create a project (check the service's current age and account requirements; ask a parent/guardian to help if required).
2. In **Project Settings → API**, copy:
   - Project URL
   - anon/public key
3. Open `index.html` and replace:
   - `PASTE_YOUR_SUPABASE_PROJECT_URL_HERE`
   - `PASTE_YOUR_SUPABASE_ANON_KEY_HERE`
4. Never put a `service_role` key in this website. Only use the anon/public key.

## 2) Create the database and permissions

1. In Supabase, open **SQL Editor → New query**.
2. Paste all contents of `supabase.sql` and run it.
3. In **Storage**, create a public bucket named `mod-images`.
4. For email confirmation, configure the allowed redirect URL for your eventual website address in Supabase Auth settings.

The SQL policies make published mods publicly readable. Signed-in users can publish and edit/delete their own mods. The owner email `ahmadrc557@gmail.com` can edit/delete any mod. Storage uploads are limited to signed-in users.

## 3) Test locally

Open `index.html` in a browser after adding your Supabase URL and anon key. For reliable auth redirects, test using a local web server or the hosted URL rather than opening the file directly.

## 4) Publish with GitHub Pages

1. Create a new GitHub repository named `modverse`.
2. Upload `index.html`, `supabase.sql`, and this `SETUP.md`.
3. In the repository, open **Settings → Pages**.
4. Choose **Deploy from a branch**, select `main` and `/ (root)`, then Save.
5. Add the resulting GitHub Pages URL to Supabase Auth's allowed redirect URLs.

## Owner account

The owner email configured in this starter is `ahmadrc557@gmail.com`. Create that account through the website's sign-up form. The database policies use the authenticated email claim to grant owner-level mod management. Protect that email account with a strong unique password and two-factor authentication where available.

## Important notes

- This starter allows immediate publishing, as requested. Add a report button and community rules before opening it widely.
- Anyone can paste a download URL, so users should only share files they own or have permission to distribute. The site does not scan uploaded links or files.
- A public website cannot safely hide admin privileges in front-end code alone. The SQL policies are the actual permission enforcement.
- The project is a working starter, not yet a fully moderated marketplace. Keep backups and test with a separate ordinary user account.
