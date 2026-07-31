-- Optional setup for uploaded PDF/image letters.
-- Run this only if you want officers to upload and preview original letters in the browser.
-- It creates a private Supabase Storage bucket and allows logged-in users to use it.

insert into storage.buckets (id, name, public)
values ('letter-attachments', 'letter-attachments', false)
on conflict (id) do nothing;

create policy "Authenticated users can view letter attachments"
on storage.objects
for select
to authenticated
using (bucket_id = 'letter-attachments');

create policy "Authenticated users can upload letter attachments"
on storage.objects
for insert
to authenticated
with check (bucket_id = 'letter-attachments');

create policy "Authenticated users can update letter attachments"
on storage.objects
for update
to authenticated
using (bucket_id = 'letter-attachments')
with check (bucket_id = 'letter-attachments');

create policy "Authenticated users can delete letter attachments"
on storage.objects
for delete
to authenticated
using (bucket_id = 'letter-attachments');
