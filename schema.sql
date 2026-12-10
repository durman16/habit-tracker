-- Run this in the Supabase SQL Editor.
create table public.habits (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null check (char_length(name) <= 60),
  period text not null check (period in ('day','week','month')),
  kind text not null check (kind in ('check','count')),
  goal int not null check (goal between 1 and 999),
  start_date date not null,
  created_at timestamptz not null default now()
);

create table public.logs (
  habit_id uuid not null references public.habits(id) on delete cascade,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  day date not null,
  value int not null check (value > 0 and value < 100000),
  primary key (habit_id, day)
);

-- Table privileges for signed-in users (RLS below still limits rows to their owner).
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.habits to authenticated;
grant select, insert, update, delete on public.logs to authenticated;

alter table public.habits enable row level security;
alter table public.logs enable row level security;

create policy "users manage own habits" on public.habits
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

create policy "users manage own logs" on public.logs
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

-- Optional link per goal (added later). Run this if you created the tables before this column existed.
alter table public.habits add column if not exists link text check (link is null or (char_length(link) <= 500 and link ~ '^https://'));
