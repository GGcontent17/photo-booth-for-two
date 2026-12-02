-- Run this once in Supabase: SQL Editor > New query > paste > Run

create table booth_photos (
  id bigint generated always as identity primary key,
  booth text not null,
  side text not null check (side in ('a','b')),
  idx int not null check (idx between 0 and 3),
  img text not null,
  created_at timestamptz default now(),
  unique (booth, side, idx)
);

create index on booth_photos (booth);

alter table booth_photos enable row level security;

create policy "anyone can add photos" on booth_photos
  for insert to anon with check (true);

create policy "anyone with the code can read" on booth_photos
  for select to anon using (true);
