-- Safe to run more than once. Creates LOOP's image bucket and its access rules.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'listing-photos',
  'listing-photos',
  true,
  5242880,
  array['image/jpeg', 'image/png', 'image/webp']
)
on conflict (id) do update
set public = excluded.public,
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Public reads listing images" on storage.objects;
drop policy if exists "Users upload only to own directory" on storage.objects;
drop policy if exists "Users delete their own images" on storage.objects;

create policy "Public reads listing images"
on storage.objects for select
using (bucket_id = 'listing-photos');

create policy "Users upload only to own directory"
on storage.objects for insert to authenticated
with check (
  bucket_id = 'listing-photos'
  and (storage.foldername(name))[1] = auth.uid()::text
);

create policy "Users delete their own images"
on storage.objects for delete to authenticated
using (
  bucket_id = 'listing-photos'
  and owner_id = auth.uid()::text
);
