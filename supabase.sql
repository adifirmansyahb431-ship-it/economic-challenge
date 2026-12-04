-- Jalankan di Supabase: SQL Editor > New query > Run
-- (setelah supabase-setup.sql; menambah tabel untuk materi buatan guru)

create table if not exists public.bab (
  id uuid primary key default gen_random_uuid(),
  kelas text not null check (kelas in ('X','XI','XII')),
  judul text not null check (char_length(judul) between 3 and 150),
  deskripsi text check (char_length(deskripsi) <= 200),
  tujuan text,
  ringkasan text not null check (char_length(ringkasan) between 10 and 8000),
  istilah text,
  created_at timestamptz not null default now()
);

alter table public.bab enable row level security;

create policy "baca bab" on public.bab for select using (true);
create policy "admin tambah bab" on public.bab for insert with check (public.is_admin());
create policy "admin hapus bab" on public.bab for delete using (public.is_admin());
