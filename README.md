# LOOP

LOOP is a small, private-by-default lost-and-found board. People can post lost or found items, attach a photo, send a claim request, and close the loop when an item is returned.

Live site: https://tanaymetry.github.io/loop/

## What it does

- Browse active lost and found listings without signing in.
- Search by title, details, or location; filter by category and listing type.
- Sign in with email and password to publish a listing or make a claim.
- Keep claim messages private: only the claimant and listing owner can read them.
- Let listing owners accept or decline claims. Accepting a claim marks the item as returned.
- Upload JPEG, PNG, or WebP photos up to 5 MB.

## Built with

- React, TypeScript, Vite, and Tailwind CSS
- Supabase Auth, Postgres, Storage, and Row Level Security
- GitHub Actions and GitHub Pages

## Run it locally

```bash
npm install
```

Create `.env` from `.env.example` and add your Supabase values:

```env
VITE_SUPABASE_URL=https://your-project.supabase.co
VITE_SUPABASE_ANON_KEY=your-publishable-or-anon-key
```

Then start the app:

```bash
npm run dev
```

Build the production version with:

```bash
npm run build
```

## Set up Supabase

In Supabase SQL Editor, run these scripts in order:

1. `supabase/setup-database.sql` — tables, enum types, and RLS policies.
2. `supabase/setup-storage.sql` — `listing-photos` bucket and image policies.
3. `supabase/grant-app-access.sql` — API role grants required by the app.

In **Authentication → Sign In / Providers**, enable Email. For the current direct sign-up flow, turn **Confirm email** off.

In **Authentication → URL Configuration**, add your local URL and deployed site URL as redirect URLs. For this repository those are:

```text
http://localhost:5173
https://tanaymetry.github.io/loop/
```

Never use the Supabase `service_role` key in this project. The browser only needs the publishable/anon key; access is protected by the database policies.

## Deploy to GitHub Pages

The workflow at `.github/workflows/deploy.yml` runs on every push to `main`.

Add these repository secrets in **Settings → Secrets and variables → Actions**:

```text
VITE_SUPABASE_URL
VITE_SUPABASE_ANON_KEY
```

Then set **Settings → Pages → Source** to **GitHub Actions**. Push to `main` and GitHub publishes `dist` automatically.

## Project layout

```text
src/App.tsx             Routes and application behaviour
src/lib/supabase.ts     Supabase client
src/theme.css           Inter-based visual theme
supabase/               Database, storage, and permissions SQL
.github/workflows/      GitHub Pages deployment
```
