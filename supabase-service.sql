-- Service notes for thrusters (office / technical department)
-- Run once in Supabase: SQL Editor -> New query -> paste -> Run. Safe to run again.

-- People listed here can write service notes. Everyone who signs in can read them.
create table if not exists office (email text primary key);
alter table office enable row level security;

drop policy if exists "office can read own row" on office;
create policy "office can read own row" on office
  for select to authenticated using (lower(email) = lower(auth.jwt() ->> 'email'));

drop policy if exists "office can write service" on docs;
create policy "office can write service" on docs
  for all to authenticated
  using (collection like 'svc%'
    and exists (select 1 from office where lower(email) = lower(auth.jwt() ->> 'email')))
  with check (collection like 'svc%'
    and exists (select 1 from office where lower(email) = lower(auth.jwt() ->> 'email')));

grant select on public.office to authenticated;

-- Add office / technical staff (repeat per person; they also need a login under Authentication -> Users):
-- insert into office (email) values ('name@company.com');

-- OPTIONAL: stop boat crews from also writing service notes. Only use this if you
-- still have the simple "crew can write" policy from supabase-setup.sql.
-- drop policy if exists "crew can write" on docs;
-- create policy "crew can write" on docs
--   for all to authenticated
--   using (collection not like 'svc%'
--     and exists (select 1 from crew where lower(email) = lower(auth.jwt() ->> 'email')))
--   with check (collection not like 'svc%'
--     and exists (select 1 from crew where lower(email) = lower(auth.jwt() ->> 'email')));
