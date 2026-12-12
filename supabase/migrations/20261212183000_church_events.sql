create table if not exists public.churches (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name text not null,
  city text not null,
  region text not null default '',
  country text not null default '',
  address text not null default '',
  description text not null default '',
  is_published boolean not null default false,
  created_at timestamptz not null default now()
);

alter table public.churches enable row level security;

drop policy if exists "Anyone can read published churches"
  on public.churches;

create policy "Anyone can read published churches"
  on public.churches
  for select
  to anon, authenticated
  using (is_published = true);

grant select on public.churches to anon, authenticated;

create index if not exists churches_city_name_idx
  on public.churches (city, name)
  where is_published = true;

create table if not exists public.church_events (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references public.churches(id) on delete cascade,
  title text not null,
  description text not null default '',
  starts_at timestamptz not null,
  ends_at timestamptz,
  venue text not null default '',
  is_published boolean not null default false,
  created_at timestamptz not null default now(),
  check (ends_at is null or ends_at >= starts_at)
);

alter table public.church_events enable row level security;

drop policy if exists "Anyone can read published church events"
  on public.church_events;

create policy "Anyone can read published church events"
  on public.church_events
  for select
  to anon, authenticated
  using (
    is_published = true
    and exists (
      select 1
      from public.churches
      where churches.id = church_events.church_id
        and churches.is_published = true
    )
  );

grant select on public.church_events to anon, authenticated;

create index if not exists church_events_upcoming_idx
  on public.church_events (starts_at)
  where is_published = true;
