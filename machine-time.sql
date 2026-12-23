-- 2026-12-23: each machine's time of the day (cutting, turning, stopped), sent by the recorders from firmware v0.5.3.3
-- (CM5 Field System v1.9.22) with their wagons. Build 2026-12-23.4 shows it on Live and in the reports. Safe to run again.
-- 1. One row a machine a day. Read and written only through the functions below.
create table if not exists public.mach_time (
  farm_id text not null, harvester text not null, day text not null,
  cut_s integer not null default 0, turn_s integer not null default 0, stop_s integer not null default 0,
  at timestamptz not null default now(),
  primary key (farm_id, harvester, day));
alter table public.mach_time enable row level security;
revoke all on public.mach_time from anon, authenticated;

-- 2. From a recorder's report: "tm":{"d":"2026-12-23","c":17100,"t":180,"s":5220}. The day's totals so far: set, never
--    added, and never going down (reports can come in out of order).
create or replace function public._mach_time_put(p_farm text, p_harv text, tm jsonb) returns void
language plpgsql security definer set search_path to 'public' as $f$
begin
  if jsonb_typeof(tm) is distinct from 'object' or coalesce(tm->>'d', '') !~ '^20[0-9]{2}-[0-9]{2}-[0-9]{2}$'
     or coalesce(tm->>'c', '') !~ '^[0-9]{1,6}$' or coalesce(tm->>'t', '') !~ '^[0-9]{1,6}$' or coalesce(tm->>'s', '') !~ '^[0-9]{1,6}$' then return; end if;
  insert into mach_time (farm_id, harvester, day, cut_s, turn_s, stop_s)
    values (p_farm, p_harv, tm->>'d', least((tm->>'c')::int, 86400), least((tm->>'t')::int, 86400), least((tm->>'s')::int, 86400))
    on conflict (farm_id, harvester, day) do update set
      cut_s = greatest(mach_time.cut_s, excluded.cut_s), turn_s = greatest(mach_time.turn_s, excluded.turn_s),
      stop_s = greatest(mach_time.stop_s, excluded.stop_s), at = now();
exception when others then null;   -- never hold a recorder's report up
end $f$;
revoke all on function public._mach_time_put(text, text, jsonb) from public, anon, authenticated;

-- 3. For the site: every day of a farm's machines (the same people as edge_day: the farm's own, the home group only).
create or replace function public.mach_time(p_farm text) returns jsonb
language plpgsql security definer set search_path to 'public' as $f$
declare w record;
begin
  select * into w from _who();
  if w.o_role = 'mill' or not (w.o_role = 'admin' or w.o_farm = p_farm) or not _farm_in(w.o_org, p_farm) or not _is_home_org(w.o_org) then
    raise exception 'denied' using errcode = '42501';
  end if;
  return coalesce((select jsonb_agg(jsonb_build_object('h', harvester, 'd', day, 'c', cut_s, 't', turn_s, 's', stop_s) order by day, harvester)
    from mach_time where farm_id = p_farm), '[]'::jsonb);
end $f$;
revoke all on function public.mach_time(text) from public, anon;
grant execute on function public.mach_time(text) to authenticated, service_role;

-- 4. edge_report takes the time in: one line after the recorder's field totals. The function as it is now is kept in
--    fix_backup first; nothing else in it changes.
do $$ declare d text; n text;
begin
  select pg_get_functiondef(p.oid) into d from pg_proc p join pg_namespace s on s.oid = p.pronamespace where s.nspname = 'public' and p.proname = 'edge_report';
  if d is null then raise exception 'edge_report not found'; end if;
  if position('_mach_time_put' in d) > 0 then return; end if;   -- already on
  n := regexp_replace(d, '(_edge_sid\(k\.key_hash, e->>''rec'', x->>''l''\);\s*end loop;)',
    E'\\1\n      -- 2026-12-23: the machine''s time today (recorder v0.5.3.3): seconds cutting, turning, stopped\n      if e ? ''tm'' then perform _mach_time_put(k.farm_id, k.harvester, e->''tm''); end if;');
  if n = d or (length(n) - length(replace(n, '_mach_time_put', ''))) / length('_mach_time_put') <> 1 then raise exception 'edge_report: the place for the time was not found'; end if;
  insert into fix_backup (at, note, tbl, key, data) values (now(), 'machine-time.sql: edge_report before the machine time was added', 'pg_proc', 'public.edge_report', jsonb_build_object('def', d));
  execute n;
end $$;
