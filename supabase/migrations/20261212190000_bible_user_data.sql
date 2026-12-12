create table if not exists public.bible_user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb
    check (jsonb_typeof(payload) = 'object'),
  updated_at timestamptz not null default now()
);

alter table public.bible_user_data enable row level security;

drop policy if exists "Users can read their Bible data"
  on public.bible_user_data;

create policy "Users can read their Bible data"
  on public.bible_user_data
  for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can insert their Bible data"
  on public.bible_user_data;

create policy "Users can insert their Bible data"
  on public.bible_user_data
  for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their Bible data"
  on public.bible_user_data;

create policy "Users can update their Bible data"
  on public.bible_user_data
  for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant select, insert, update on public.bible_user_data to authenticated;
