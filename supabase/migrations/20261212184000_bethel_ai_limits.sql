create table if not exists public.bethel_ai_daily_usage (
  user_id uuid not null references auth.users(id) on delete cascade,
  usage_date date not null,
  request_count integer not null default 0 check (request_count >= 0),
  primary key (user_id, usage_date)
);

alter table public.bethel_ai_daily_usage enable row level security;

revoke all on public.bethel_ai_daily_usage from public, anon, authenticated;
grant select, insert, update
  on public.bethel_ai_daily_usage to service_role;

create or replace function public.consume_bethel_ai_request(
  p_user_id uuid,
  p_usage_date date,
  p_daily_limit integer
)
returns boolean
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  next_count integer;
begin
  if p_daily_limit < 1 then
    raise exception 'Daily limit must be positive';
  end if;

  insert into public.bethel_ai_daily_usage (user_id, usage_date, request_count)
  values (p_user_id, p_usage_date, 1)
  on conflict (user_id, usage_date)
  do update
    set request_count = public.bethel_ai_daily_usage.request_count + 1
    where public.bethel_ai_daily_usage.request_count < p_daily_limit
  returning request_count into next_count;

  return next_count is not null;
end;
$$;

revoke all on function public.consume_bethel_ai_request(uuid, date, integer)
  from public, anon, authenticated;
grant execute on function public.consume_bethel_ai_request(uuid, date, integer)
  to service_role;
