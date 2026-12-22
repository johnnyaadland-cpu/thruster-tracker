-- Run once in Supabase: SQL Editor -> New query -> paste -> Run

create table if not exists docs (
  collection text not null,
  id text not null,
  data jsonb not null default '{}',
  updated_at timestamptz not null default now(),
  primary key (collection, id)
);

-- Emails listed here may add and change data. Everyone else who signs in can only read.
create table if not exists crew (email text primary key);

alter table docs enable row level security;
alter table crew enable row level security;

create policy "signed-in users can read" on docs
  for select to authenticated using (true);

create policy "crew can read own row" on crew
  for select to authenticated using (lower(email) = lower(auth.jwt() ->> 'email'));

create policy "crew can write" on docs
  for all to authenticated
  using (exists (select 1 from crew where lower(email) = lower(auth.jwt() ->> 'email')))
  with check (exists (select 1 from crew where lower(email) = lower(auth.jwt() ->> 'email')));

-- Live updates in the app
alter table docs replica identity full;
alter publication supabase_realtime add table docs;

-- Add crew members (repeat per person):
-- insert into crew (email) values ('name@company.com');
