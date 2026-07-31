# LetterTrack Supabase Department Edition v5.0

This package connects the simple LetterTrack frontend to Supabase Auth and the `letters` database table you created.

## Files

- `login.html` — officer login page.
- `index.html` — online dashboard with due-letter alerts.
- `tracker-letters.html` — online correspondence register.
- `js/supabase-client.js` — Supabase URL and publishable key.
- `SUPABASE-STORAGE-OPTIONAL.sql` — optional SQL for PDF/image uploads.

## How to test

1. Extract this folder.
2. Open `login.html` in a browser.
3. Sign in with the user you created in Supabase Authentication.
4. Open `tracker-letters.html` and create a letter.
5. Return to `index.html` to see dashboard alerts.

For the best local test, run a local server in the folder:

```powershell
py -m http.server 8000
```

Then visit:

```text
http://localhost:8000/login.html
```

## GitHub Pages

Upload these files to the repository root:

- `login.html`
- `index.html`
- `tracker-letters.html`
- `js/supabase-client.js`

The public frontend will contain your Supabase URL and publishable key. This is normal. Do not place service-role keys, database passwords, or connection strings in frontend files.

## Optional upload setup

If officers should upload PDFs/images for browser preview:

1. Open Supabase SQL Editor.
2. Paste and run `SUPABASE-STORAGE-OPTIONAL.sql`.
3. Return to `tracker-letters.html` and test an upload below 4MB.

If you skip this optional SQL, the app will still save letters online. Uploads will simply fail gracefully and the record will still be saved.

## Important security note

The SQL already created for the `letters` table allows all authenticated users to view and manage department letters. This is the simplest shared-department model. Later, it can be tightened so officers only edit their own records while supervisors edit all records.


## v5.1 PWA / Install-as-App Notes

This version includes `manifest.json`, `service-worker.js`, and app icons.

For phone installation, host the folder through HTTPS, such as GitHub Pages. Open `login.html` in Chrome/Edge on Android and use **Install app** or **Add to Home screen**. On iPhone/iPad, open the site in Safari, tap **Share**, then **Add to Home Screen**.

Directly double-clicking the HTML files from a computer can be used for quick testing, but service workers and install-as-app behaviour require HTTPS or localhost. Login and Supabase data also require internet access.

The app shell can open from the installed icon, but Supabase login, online records, and uploads need a network connection.
