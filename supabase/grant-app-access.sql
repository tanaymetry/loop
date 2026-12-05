-- Required table privileges for Supabase's anon and authenticated API roles.
grant usage on schema public to anon, authenticated;

-- Anyone can use the browse endpoint; RLS still limits it to active listings.
grant select on public.listings to anon, authenticated;

-- Only signed-in users receive write access, and RLS restricts it to their rows.
grant insert, update on public.listings to authenticated;
grant select, insert, update on public.claims to authenticated;
