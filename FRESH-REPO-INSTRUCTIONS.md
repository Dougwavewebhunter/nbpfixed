# NearbyPro Fresh React Repo Instructions

Use this ZIP for a brand-new GitHub repository.

## Upload to GitHub

1. Extract this ZIP.
2. Open the extracted folder until you see these items:
   - src
   - public
   - supabase
   - package.json
   - index.html
   - vite.config.ts
   - netlify.toml
3. Upload those items directly into the root of your new GitHub repo.
4. Do not upload files from inside `src` one by one into the root.

Your GitHub root should show folders like `src`, `public`, and `supabase`, not loose files like `Header.tsx`, `Auth.tsx`, or `button.tsx`.

## Netlify settings

Build command:

```bash
npm run build
```

Publish directory:

```bash
dist
```

Base directory: leave blank.

## Netlify environment variables

Add these variables before deploying:

```bash
VITE_SUPABASE_URL
VITE_SUPABASE_PUBLISHABLE_KEY
```

Use your Supabase Project URL and anon/public key.

## Supabase SQL

After Netlify deploys, run the SQL files in Supabase SQL Editor from this folder:

```text
supabase/migrations/
```

Run them in date order. Open each `.sql` file, copy the SQL inside, paste it into Supabase SQL Editor, and click Run.

Do not paste the filename or path into Supabase.

## Auth setting

To allow users to sign up without email confirmation:

Supabase → Authentication → Providers → Email → turn OFF Confirm email.

## Admin

The app includes first-account-admin logic. Create your first account on the live site using your admin email. Then use the admin area.
