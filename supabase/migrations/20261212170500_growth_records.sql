create table public.growth_records (
  user_id uuid primary key references auth.users (id) on delete cascade,
  payload jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.growth_records enable row level security;

grant select, insert, update, delete
  on public.growth_records
  to authenticated;

create policy "Users can read their own growth record"
  on public.growth_records
  for select
  to authenticated
  using ((select auth.uid()) = user_id);

create policy "Users can create their own growth record"
  on public.growth_records
  for insert
  to authenticated
  with check ((select auth.uid()) = user_id);

create policy "Users can update their own growth record"
  on public.growth_records
  for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

create policy "Users can delete their own growth record"
  on public.growth_records
  for delete
  to authenticated
  using ((select auth.uid()) = user_id);
