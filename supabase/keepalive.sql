-- Kāhyo beta: run once in Supabase → SQL Editor → New query → Run.
-- A tiny function the Worker's cron calls every 6 hours so the free project is never
-- idle long enough to pause. It reads nothing and returns only the database time.
create or replace function public.keepalive()
returns timestamptz
language sql
stable
set search_path = ''
as $$ select now() $$;

revoke all on function public.keepalive() from public;
grant execute on function public.keepalive() to anon, authenticated;
