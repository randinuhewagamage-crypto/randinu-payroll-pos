RANDINU PAYROLL POS V5.1 – CLOUDFLARE PAGES BUNDLE

IMPORTANT
- This application is a static web app that calls Supabase directly from the browser.
- Deploy it as a Cloudflare PAGES project (static assets), NOT as a Worker with static assets.
- No Cloudflare Worker bindings or Cloudflare API token are required for the app's Supabase connection.
- Keep using the Supabase Publishable key only. Never use a service_role/secret key in browser code.

DEPLOYMENT
1. In Cloudflare Dashboard, open Workers & Pages.
2. Create application > Pages > Upload assets (Direct Upload).
3. Upload the folder contents (index.html, manifest.webmanifest, sw.js, randinu-company-details.png) or a ZIP containing these files.
4. Give the Pages project a new name and deploy.
5. Open the generated *.pages.dev URL over HTTPS.

SUPABASE
1. In Supabase SQL Editor, run SUPABASE_CLOUD_SETUP.sql.
2. In the app, open Backup / Settings > Cloud Sync – Supabase.
3. Enter Project URL, Publishable key (sb_publishable_...), and the Supabase Auth email/password.
4. Click Connect / Sign in. Confirm the status says Cloud Sync successful.
5. Test from a second device with the same Supabase Auth account. Keep JSON backups.

TABLE EXPECTED BY APP
public.payroll_cloud_records(owner_id, payload, updated_at)

CREDENTIAL SAFETY
Do not share passwords or secret keys in screenshots or chat.
