-- LOOP application tables and RLS. Run this in Supabase SQL Editor.
-- It is safe to run again if a previous setup was interrupted.
create extension if not exists "pgcrypto";

do $$ begin create type public.listing_kind as enum ('lost', 'found'); exception when duplicate_object then null; end $$;
do $$ begin create type public.listing_status as enum ('active', 'returned', 'archived'); exception when duplicate_object then null; end $$;
do $$ begin create type public.claim_status as enum ('pending', 'accepted', 'declined', 'closed'); exception when duplicate_object then null; end $$;

create table if not exists public.listings (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  title text not null check (char_length(title) between 2 and 80),
  category text not null check (char_length(category) between 2 and 60),
  kind public.listing_kind not null,
  location text not null check (char_length(location) between 2 and 100),
  occurred_on date not null,
  description text not null check (char_length(description) between 12 and 1000),
  photo_path text,
  status public.listing_status not null default 'active',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.claims (
  id uuid primary key default gen_random_uuid(),
  listing_id uuid not null references public.listings(id) on delete cascade,
  claimant_id uuid not null references auth.users(id) on delete cascade,
  message text not null check (char_length(message) between 12 and 1000),
  status public.claim_status not null default 'pending',
  created_at timestamptz not null default now(),
  unique(listing_id, claimant_id)
);

alter table public.listings enable row level security;
alter table public.claims enable row level security;

drop policy if exists "Everyone reads active listings" on public.listings;
drop policy if exists "Users create their own listings" on public.listings;
drop policy if exists "Owners manage their listings" on public.listings;
drop policy if exists "Users read claims they participate in" on public.claims;
drop policy if exists "Users make their own claims" on public.claims;
drop policy if exists "Listing owners update claims" on public.claims;

create policy "Everyone reads active listings" on public.listings
for select using (status = 'active' or owner_id = auth.uid());
create policy "Users create their own listings" on public.listings
for insert with check (owner_id = auth.uid());
create policy "Owners manage their listings" on public.listings
for update using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy "Users read claims they participate in" on public.claims
for select using (claimant_id = auth.uid() or exists (select 1 from public.listings l where l.id = listing_id and l.owner_id = auth.uid()));
create policy "Users make their own claims" on public.claims
for insert with check (claimant_id = auth.uid() and exists (select 1 from public.listings l where l.id = listing_id and l.owner_id <> auth.uid() and l.status = 'active'));
create policy "Listing owners update claims" on public.claims
for update using (exists (select 1 from public.listings l where l.id = listing_id and l.owner_id = auth.uid()));
