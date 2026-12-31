-- 2026-12-31.1: Tools > Maintenance for managers and crew, on the farm they are on. Administrators: every farm in their group.
-- Two new functions; nothing that was there is changed. The site owner's group only. Safe to run again.
create or replace function public._maint_ok(p_farm text) returns text
language plpgsql security definer set search_path to 'public' as $$
declare w record;
begin
  select * into w from _who();
  if not _is_home_org(w.o_org) or w.o_role not in ('admin', 'manager', 'crew') or p_farm is null or not coalesce(_farm_in(w.o_org, p_farm), false)
     or (w.o_role <> 'admin' and p_farm is distinct from w.o_farm) then
    raise exception 'denied' using errcode = '42501';
  end if;
  return w.o_org || '.maint-' || p_farm;
end $$;

-- the farm's list; only the time stamp when nothing changed since p_at
create or replace function public.maint_get(p_farm text, p_at text default null) returns jsonb
language plpgsql security definer set search_path to 'public' as $$
declare k text := _maint_ok(p_farm); d record;
begin
  select data, updated_at::text as at into d from docs where path = 'tools/' || k;
  if not found then return jsonb_build_object('at', '', 'data', '{}'::jsonb); end if;
  if d.at = p_at then return jsonb_build_object('at', d.at); end if;
  return jsonb_build_object('at', d.at, 'data', d.data);
end $$;

-- adds or replaces only the marks sent, so two people can work at once
create or replace function public.maint_save(p_farm text, p_patch jsonb) returns void
language plpgsql security definer set search_path to 'public' as $$
declare k text := _maint_ok(p_farm);
begin
  if p_patch is null or jsonb_typeof(p_patch) <> 'object' or length(p_patch::text) > 300000
     or exists (select 1 from jsonb_each(p_patch) e where e.key !~ '^[mcpn]:' or length(e.key) > 120 or jsonb_typeof(e.value) <> 'object') then
    raise exception 'bad maintenance data';
  end if;
  insert into docs (path, parent, id, data) values ('tools/' || k, 'tools', k, p_patch)
    on conflict (path) do update set data = docs.data || excluded.data, updated_at = now();
end $$;

revoke all on function public._maint_ok(text) from public, anon, authenticated;
revoke all on function public.maint_get(text, text) from public, anon;
revoke all on function public.maint_save(text, jsonb) from public, anon;
grant execute on function public.maint_get(text, text) to authenticated;
grant execute on function public.maint_save(text, jsonb) to authenticated;
