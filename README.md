# MR.HAZ Lending & Collection

Next.js app for MR.HAZ lending operations (borrowers, accounts, loans, collections).

## Local setup

```bash
pnpm install   # or npm install
cp .env.example .env.local
```

Fill `.env.local` with your **existing** Supabase project values:

```env
NEXT_PUBLIC_SUPABASE_URL=https://YOUR_PROJECT_REF.supabase.co
NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY=sb_publishable_YOUR_KEY
```

```bash
pnpm dev
```

Optional local host: `http://mrhaz.local.test:3000` (add `127.0.0.1 mrhaz.local.test` to your hosts file).

## Database (important)

This app is configured to use the **same existing Supabase database**.

- **Do not** run migrations again on deploy (`supabase db push`, `supabase migration up`, etc.).
- **Do not** re-run seed scripts (`scripts/seed_jenny_from_xlsx.py` or seed SQL migrations).
- Schema and seed data are already applied on the live project. The files under `supabase/migrations/` are history only.

Only point the app at the project with the env vars above.

## Deploy (e.g. Vercel)

1. Import the GitHub repo and select the branch to deploy.
2. Set the same two `NEXT_PUBLIC_SUPABASE_*` env vars as local (same database).
3. Build command: default (`next build`). No DB migrate/seed step.
4. In Supabase → Authentication, add your production URL to Site URL / Redirect URLs.

## Auth

Users need a Supabase Auth account and a matching `profiles` row with an appropriate role (`super_admin` / `admin` for the admin shell).
