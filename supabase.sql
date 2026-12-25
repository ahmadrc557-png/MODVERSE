-- MODVERSE database setup for Supabase
create extension if not exists pgcrypto;

create table if not exists public.mods (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 1 and 80),
  image_url text not null,
  description text not null check (char_length(description) between 1 and 1200),
  download_url text not null,
  user_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

alter table public.mods enable row level security;

drop policy if exists "Mods are public to read" on public.mods;
create policy "Mods are public to read"
on public.mods for select using (true);

drop policy if exists "Signed-in users can publish mods" on public.mods;
create policy "Signed-in users can publish mods"
on public.mods for insert to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Owners can update own mods or site owner can update all" on public.mods;
create policy "Owners can update own mods or site owner can update all"
on public.mods for update to authenticated
using (auth.uid() = user_id or lower(coalesce(auth.jwt()->>'email','')) = 'ahmadrc557@gmail.com')
with check (auth.uid() = user_id or lower(coalesce(auth.jwt()->>'email','')) = 'ahmadrc557@gmail.com');

drop policy if exists "Owners can delete own mods or site owner can delete all" on public.mods;
create policy "Owners can delete own mods or site owner can delete all"
on public.mods for delete to authenticated
using (auth.uid() = user_id or lower(coalesce(auth.jwt()->>'email','')) = 'ahmadrc557@gmail.com');

-- Storage: create a PUBLIC bucket named mod-images in Supabase Dashboard first.
drop policy if exists "Public can view mod images" on storage.objects;
create policy "Public can view mod images"
on storage.objects for select
using (bucket_id = 'mod-images');

drop policy if exists "Signed-in users can upload mod images" on storage.objects;
create policy "Signed-in users can upload mod images"
on storage.objects for insert to authenticated
with check (bucket_id = 'mod-images');

drop policy if exists "Uploader or site owner can update mod images" on storage.objects;
create policy "Uploader or site owner can update mod images"
on storage.objects for update to authenticated
using (bucket_id = 'mod-images' and (owner_id = auth.uid()::text or lower(coalesce(auth.jwt()->>'email','')) = 'ahmadrc557@gmail.com'))
with check (bucket_id = 'mod-images' and (owner_id = auth.uid()::text or lower(coalesce(auth.jwt()->>'email','')) = 'ahmadrc557@gmail.com'));

drop policy if exists "Uploader or site owner can delete mod images" on storage.objects;
create policy "Uploader or site owner can delete mod images"
on storage.objects for delete to authenticated
using (bucket_id = 'mod-images' and (owner_id = auth.uid()::text or lower(coalesce(auth.jwt()->>'email','')) = 'ahmadrc557@gmail.com'));
