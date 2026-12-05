-- Run this in Supabase: SQL Editor > New query > paste > Run
-- Safe to run more than once.

create table if not exists public.user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz default now()
);

alter table public.user_data enable row level security;

drop policy if exists "users manage their own data" on public.user_data;
create policy "users manage their own data"
  on public.user_data for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant select, insert, update, delete on public.user_data to authenticated;

notify pgrst, 'reload schema';
