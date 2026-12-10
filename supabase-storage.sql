-- =====================================================================
-- DualPost Social · Web  —  temporary media bucket for Instagram publishing
-- Project: https://lvehutpuvdisqppmplkf.supabase.co
--
-- Instagram's API can only publish media from a PUBLIC URL. The web app
-- uploads the file here, gives the public URL to Instagram, waits until
-- Instagram has fetched it (status FINISHED), then deletes the object.
--
-- Run once in Supabase > SQL Editor (safe to run again).
--
-- NOTE ON SIZE: the bucket limit below is 1 GB, but Supabase also has a
-- project-wide "Upload file size limit" (Storage > Settings). On the Free
-- plan that global limit is 50 MB and cannot be raised, so files above
-- 50 MB are rejected until you move to the Pro plan and raise the global
-- limit (Storage > Settings > Upload file size limit = 1 GB).
-- =====================================================================

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'social-temp', 'social-temp', true,
  1073741824,                                   -- 1 GB (capped by the global limit, see note)
  array['image/jpeg','image/png','image/webp','image/gif',
        'video/mp4','video/quicktime','video/webm','video/x-m4v']
)
on conflict (id) do update
  set public = excluded.public,
      file_size_limit = excluded.file_size_limit,
      allowed_mime_types = excluded.allowed_mime_types;

-- Policies: the browser app uses only the publishable (anon) key, so anon
-- may insert / read / delete objects, but ONLY inside this one bucket.
drop policy if exists "social-temp anon insert" on storage.objects;
drop policy if exists "social-temp anon select" on storage.objects;
drop policy if exists "social-temp anon delete" on storage.objects;

create policy "social-temp anon insert" on storage.objects
  for insert to anon, authenticated
  with check (bucket_id = 'social-temp');

create policy "social-temp anon select" on storage.objects
  for select to anon, authenticated
  using (bucket_id = 'social-temp');

create policy "social-temp anon delete" on storage.objects
  for delete to anon, authenticated
  using (bucket_id = 'social-temp');

-- Check:
-- select id, public, file_size_limit from storage.buckets where id = 'social-temp';
-- select policyname, cmd from pg_policies where schemaname = 'storage' and policyname like 'social-temp%';
