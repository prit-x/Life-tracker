-- Run this once in your Supabase SQL Editor (https://supabase.com/dashboard)
-- Creates a single private JSON state table synced per authenticated user.

create table if not exists public.tracker_states (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.tracker_states enable row level security;

-- Each user can only read/write their own tracker data
create policy "Users can view own tracker state"
  on public.tracker_states for select
  using (auth.uid() = user_id);

create policy "Users can insert own tracker state"
  on public.tracker_states for insert
  with check (auth.uid() = user_id);

create policy "Users can update own tracker state"
  on public.tracker_states for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
