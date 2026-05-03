NearbyPro Stage 9 React Upgrade

Upload this whole extracted folder to your NEW GitHub repo or replace your current React repo files.

Netlify settings:
Build command: npm run build
Publish directory: dist
Base directory: leave blank

Environment variables required:
VITE_SUPABASE_URL
VITE_SUPABASE_PUBLISHABLE_KEY

Supabase manual step:
Open Supabase SQL Editor and run the latest migration file:
supabase/migrations/20260503225000_stage9_categories_jobs_ads.sql

Also disable email confirmation:
Supabase > Authentication > Providers > Email > Confirm email OFF.

What changed in Stage 9:
- Categories now have a front-end fallback so they show even before SQL is run.
- Added many South African service categories and subcategories.
- Added Just listed jobs section with sliding cards.
- Added applications_count for posted jobs.
- Apply / Chat button increments response count.
- Desktop ad rails now reserve 3 advert spaces left and 3 advert spaces right.
- Hero typing animation repeats continuously.
- Bigger NearbyPro logo card on hero visual.
- Mobile advert carousel remains non-intrusive.
