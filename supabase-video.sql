-- Jalankan di Supabase: SQL Editor > New query > Run
-- (setelah supabase-setup.sql; menambah tabel untuk video pembelajaran buatan guru)

create table if not exists public.video_materi (
  id uuid primary key default gen_random_uuid(),
  kelas text not null check (kelas in ('X','XI','XII','Semua')),
  judul text not null check (char_length(judul) between 3 and 150),
  deskripsi text check (char_length(deskripsi) <= 1000),
  video_url text,
  storage_path text,
  created_at timestamptz not null default now(),
  constraint video_sumber_ada check (
    (video_url is not null and char_length(trim(video_url)) > 0)
    or (storage_path is not null and char_length(trim(storage_path)) > 0)
  )
);

alter table public.video_materi enable row level security;

create policy "baca video" on public.video_materi for select using (true);
create policy "admin tambah video" on public.video_materi for insert with check (public.is_admin());
create policy "admin ubah video" on public.video_materi for update using (public.is_admin()) with check (public.is_admin());
create policy "admin hapus video" on public.video_materi for delete using (public.is_admin());
