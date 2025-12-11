-- Supabase Storage Policies for 'pdn_attachments' bucket

-- 1. Create the bucket if it doesn't exist (you might need to do this in the dashboard)
insert into storage.buckets (id, name, public)
values ('pdn_attachments', 'pdn_attachments', false);

-- 2. Enable RLS on objects (usually enabled by default for storage.objects)
alter table storage.objects enable row level security;

-- POLICY 1: VIEW/DOWNLOAD FILES
-- Allow authenticated users to view files (Adjust if you want team-specific isolation)
create policy "Authenticated users can view attachments"
on storage.objects for select
to authenticated
using ( bucket_id = 'pdn_attachments' );

-- POLICY 2: UPLOAD FILES
-- Allow anyone with 'authenticated' role to upload (or restrict to managers/admins)
create policy "Authenticated users can upload attachments"
on storage.objects for insert
to authenticated
with check (
  bucket_id = 'pdn_attachments' AND
  (storage.foldername(name))[1] != 'private' -- Example restriction
);

-- POLICY 3: DELETE FILES
-- Restrict deletion to Admin and Managers only
create policy "Admins and Managers can delete attachments"
on storage.objects for delete
to authenticated
using (
  bucket_id = 'pdn_attachments' AND
  (
    (auth.jwt() -> 'user_metadata' ->> 'role') = 'admin' OR
    (auth.jwt() -> 'user_metadata' ->> 'role') = 'manager'
  )
);

-- POLICY 4: UPDATE FILES (Overwrite)
-- Same restrictions as Delete
create policy "Admins and Managers can update attachments"
on storage.objects for update
to authenticated
using (
  bucket_id = 'pdn_attachments' AND
  (
    (auth.jwt() -> 'user_metadata' ->> 'role') = 'admin' OR
    (auth.jwt() -> 'user_metadata' ->> 'role') = 'manager'
  )
);
