-- 2026-12-30.11: lets a farm's MANAGER read and save that farm's own maintenance list (tools/maint-<farm>).
-- Administrators need nothing: they already can. Crew are not changed. Only adds one name to two lists; safe to run twice.
do $$
declare d text;
begin
  select pg_get_functiondef('public._can_write(text,text,text)'::regprocedure) into d;
  if d not like '%''maint-'' || p_farm%' then
    if d not like '%''yield-'' || p_farm%' then raise exception '_can_write is not as expected; nothing changed'; end if;
    execute replace(d, '''yield-'' || p_farm', '''yield-'' || p_farm, ''maint-'' || p_farm');
  end if;
  select pg_get_functiondef('public.db_list(text,integer)'::regprocedure) into d;
  if d not like '%''.maint-'' || w.o_farm%' then
    if d not like '%w.o_org || ''.yield-'' || w.o_farm%' then raise exception 'db_list is not as expected; nothing changed'; end if;
    execute replace(d, 'w.o_org || ''.yield-'' || w.o_farm', 'w.o_org || ''.yield-'' || w.o_farm, w.o_org || ''.maint-'' || w.o_farm');
  end if;
end $$;
