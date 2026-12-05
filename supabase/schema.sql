-- LOOP database schema. Run this once in Supabase Dashboard → SQL Editor → New query.
create extension if not exists "pgcrypto";

create type public.listing_kind as enum ('lost', 'found');
create type public.listing_status as enum ('active', 'returned', 'archived');
create type public.claim_status as enum ('pending', 'accepted', 'declined', 'closed');

create table public.listings (
  id uuid primary key default gen_random_uuid(), owner_id uuid not null references auth.users(id) on delete cascade,
  title text not null check (char_length(title) between 2 and 80), category text not null check (char_length(category) between 2 and 60),
  kind public.listing_kind not null, location text not null check (char_length(location) between 2 and 100), occurred_on date not null,
  description text not null check (char_length(description) between 12 and 1000), photo_path text,
  status public.listing_status not null default 'active', created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table public.claims (
  id uuid primary key default gen_random_uuid(), listing_id uuid not null references public.listings(id) on delete cascade,
  claimant_id uuid not null references auth.users(id) on delete cascade, message text not null check (char_length(message) between 12 and 1000),
  status public.claim_status not null default 'pending', created_at timestamptz not null default now(), unique(listing_id, claimant_id)
);
alter table public.listings enable row level security; alter table public.claims enable row level security;
create policy "Everyone reads active listings" on public.listings for select using (status = 'active' or owner_id = auth.uid());
create policy "Users create their own listings" on public.listings for insert with check (owner_id = auth.uid());
create policy "Owners manage their listings" on public.listings for update using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy "Users read claims they participate in" on public.claims for select using (claimant_id = auth.uid() or exists (select 1 from public.listings l where l.id = listing_id and l.owner_id = auth.uid()));
create policy "Users make their own claims" on public.claims for insert with check (claimant_id = auth.uid() and exists (select 1 from public.listings l where l.id = listing_id and l.owner_id <> auth.uid() and l.status = 'active'));
create policy "Listing owners update claims" on public.claims for update using (exists (select 1 from public.listings l where l.id = listing_id and l.owner_id = auth.uid()));

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types) values ('listing-photos', 'listing-photos', true, 5242880, array['image/jpeg','image/png','image/webp']) on conflict (id) do nothing;
create policy "Public reads listing images" on storage.objects for select using (bucket_id = 'listing-photos');
create policy "Users upload only to own directory" on storage.objects for insert to authenticated with check (bucket_id = 'listing-photos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "Users delete their own images" on storage.objects for delete to authenticated using (bucket_id = 'listing-photos' and owner_id = auth.uid()::text);
