-- 2026-12-23: Live shows the acres, tons per acre and fuel of the day (build 2026-12-23.2). Safe to run again.
-- 1. Each field record keeps what it had when the day started: dayAt, dayAc0 (acres), dayT0 (recorder tons).
create or replace function public._harv_day_start() returns trigger language plpgsql set search_path to 'public' as $f$
declare d text := to_char(now() at time zone 'America/Chicago', 'YYYY-MM-DD');
begin
  if old.data->>'dayAt' = d then
    if new.data->>'dayAt' is distinct from d then
      new.data := new.data || jsonb_build_object('dayAt', d, 'dayAc0', coalesce(old.data->'dayAc0', '0'::jsonb), 'dayT0', coalesce(old.data->'dayT0', '0'::jsonb));
    end if;
  elsif coalesce(new.data->>'cutAcres', new.data->>'statAcres', '0') is distinct from coalesce(old.data->>'cutAcres', old.data->>'statAcres', '0')
     or coalesce(new.data->>'monitorTons', '0') is distinct from coalesce(old.data->>'monitorTons', '0') then
    new.data := new.data || jsonb_build_object('dayAt', d, 'dayAc0', coalesce(old.data->'cutAcres', old.data->'statAcres', '0'::jsonb), 'dayT0', coalesce(old.data->'monitorTons', '0'::jsonb));
  end if;
  return new;
exception when others then return new;   -- never hold a recorder's report up
end $f$;
drop trigger if exists docs_harv_day_start on public.docs;
create trigger docs_harv_day_start before update on public.docs for each row when (new.parent like 'farms/%/harvest') execute function _harv_day_start();
-- 2. edge_day also gives each wagon's machine numbers (m), for the fuel used
do $$ declare s text; begin
  select pg_get_functiondef(oid) into s from pg_proc where proname = 'edge_day';
  if position('data->''m''' in s) = 0 then
    if position('''p'', data->''p'')' in s) = 0 then raise exception 'edge_day is not as expected'; end if;
    execute replace(s, '''p'', data->''p'')', '''p'', data->''p'', ''m'', data->''m'')');
  end if; end $$;
