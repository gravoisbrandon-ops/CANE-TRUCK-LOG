-- Start next day (build 2026-12-22.1): keep only the wagons still loaded from yesterday, clear the rest of the Board.
-- Safe to run again. Adds two functions; changes nothing that is there. Undo is the Board's own Undo.

-- what could still be loaded: the line, wagons in trucks not sent, set-aside wagons, and recorder wagons of the last 2 days on no truck
create or replace function public._next_cands(p_farm text) returns jsonb
language sql stable security definer set search_path to 'public' as $function$
  with lp as (select 'farms/' || p_farm || '/days/' || to_char((now() at time zone 'America/Chicago')::date - g, 'YYYY-MM-DD') || '/loads' p from generate_series(0, 2) g),
  onl as (select distinct w from docs d, jsonb_array_elements(case when jsonb_typeof(d.data->'dumps') = 'array' then d.data->'dumps' else '[]'::jsonb end) y,
            lateral (values (y->>'wid'), (y->>'wid2')) v(w) where d.parent in (select p from lp) and jsonb_typeof(y) = 'object' and coalesce(w, '') <> ''),
  a as (
    select y->>'key' k, y->>'hv' hv, 'line' src, y->>'kind' kind, y->'item' item, coalesce((y->'item'->>'k')::bigint, (y->'item'->>'at')::bigint, 0) ord
      from jsonb_array_elements(_wait_list(p_farm)) y
    union all
    select coalesce(y->>'wid', 'b:' || d.id || ':' || o), y->>'h', 'truck', 'q', y || jsonb_build_object('at', coalesce((y->>'cut')::bigint, (d.data->>'at')::bigint, 0)),
           coalesce((y->>'cut')::bigint, (d.data->>'at')::bigint, 0)
      from docs d, jsonb_array_elements(case when jsonb_typeof(d.data->'d') = 'array' then d.data->'d' else '[]'::jsonb end) with ordinality z(y, o)
     where d.parent = 'farms/' || p_farm || '/active' and d.id like 'w\_%' and jsonb_typeof(y) = 'object' and coalesce(y->>'h', '') <> ''
    union all
    select 'l:' || (y->>'hk'), coalesce(y->>'h', d.data->>'harvester'), 'held', 'q', y - 'held' - 'heldAt' - 'heldBy' - 'hk', coalesce((y->>'at')::bigint, 0)
      from docs d, jsonb_array_elements(case when jsonb_typeof(d.data->'late') = 'array' then d.data->'late' else '[]'::jsonb end) y
     where d.parent = 'farms/' || p_farm || '/active' and d.id like 'h\_%' and coalesce(y->>'wid', '') = '' and coalesce(y->>'hk', '') <> ''
    union all
    select e.wid, e.harvester, 'off', 'e', jsonb_build_object('wid', e.wid, 't', e.data->'t', 'sp', e.data->'sp', 'at', coalesce((e.data->>'at')::bigint, (extract(epoch from e.got) * 1000)::bigint))
             || case when jsonb_typeof(e.data->'pt') = 'array' then jsonb_build_object('pt', e.data->'pt') else '{}'::jsonb end,
           coalesce((e.data->>'at')::bigint, (extract(epoch from e.got) * 1000)::bigint)
      from edge_wagons e where e.farm_id = p_farm and e.got > now() - interval '2 days'
  ), u as (select distinct on (k) * from a where not exists (select 1 from onl where w = a.k)
            order by k, case src when 'line' then 0 when 'truck' then 1 when 'held' then 2 else 3 end)
  select coalesce(jsonb_agg(jsonb_build_object('key', k, 'hv', hv, 'src', src, 'kind', kind, 'item', item, 'ord', ord) order by ord, k), '[]'::jsonb) from u
$function$;
revoke all on function public._next_cands(text) from public, anon, authenticated;

create or replace function public.wag_next_info(p_farm text) returns jsonb
language plpgsql security definer set search_path to 'public' as $function$
declare w record;
begin
  select * into w from _who();
  if w.o_role not in ('admin', 'manager') or not (w.o_role = 'admin' or w.o_farm = p_farm) or not _farm_in(w.o_org, p_farm) then raise exception 'denied' using errcode = '42501'; end if;
  return jsonb_build_object(
    'w', (select coalesce(jsonb_agg(jsonb_build_object('key', y->>'key', 'h', y->>'hv', 'src', y->>'src', 't', y->'item'->'t', 'at', y->'ord',
                    'field', coalesce(y->'item'->>'field', (select string_agg(distinct s->>'field', ' + ') from jsonb_array_elements(case when jsonb_typeof(y->'item'->'sp') = 'array' then y->'item'->'sp' else '[]'::jsonb end) s)),
                    'wid', y->'item'->>'wid') order by o), '[]'::jsonb) from jsonb_array_elements(_next_cands(p_farm)) with ordinality z(y, o)),
    'on', (select coalesce(jsonb_agg(jsonb_build_object('wid', v, 'no', d.data->>'no', 'at', d.data->'loadedAt')), '[]'::jsonb)
             from docs d, jsonb_array_elements(case when jsonb_typeof(d.data->'dumps') = 'array' then d.data->'dumps' else '[]'::jsonb end) y, lateral (values (y->>'wid'), (y->>'wid2')) q(v)
            where d.parent in (select 'farms/' || p_farm || '/days/' || to_char((now() at time zone 'America/Chicago')::date - g, 'YYYY-MM-DD') || '/loads' from generate_series(0, 2) g)
              and jsonb_typeof(y) = 'object' and coalesce(v, '') <> ''));
end $function$;

-- p_keep: keys from wag_next_info. p_add: wagons typed in that the recorder never sent: [{"h":"K"}]
create or replace function public.wag_next_day(p_farm text, p_keep jsonb, p_add jsonb default '[]'::jsonb) returns jsonb
language plpgsql security definer set search_path to 'public' as $function$
declare w record; c jsonb; lst jsonb := '[]'::jsonb; x jsonb; it jsonb; nowms bigint := (extract(epoch from now()) * 1000)::bigint; n int := 0; miss int := 0; kept text[]; lastw jsonb; tot int; ord bigint;
  lp text[] := array(select 'farms/' || p_farm || '/days/' || to_char((now() at time zone 'America/Chicago')::date - g, 'YYYY-MM-DD') || '/loads' from generate_series(0, 2) g);
begin
  select * into w from _who();
  if w.o_role not in ('admin', 'manager') or not (w.o_role = 'admin' or w.o_farm = p_farm) or not _farm_in(w.o_org, p_farm) then raise exception 'denied' using errcode = '42501'; end if;
  p_keep := case when jsonb_typeof(p_keep) = 'array' then p_keep else '[]'::jsonb end;
  p_add := case when jsonb_typeof(p_add) = 'array' then p_add else '[]'::jsonb end;
  perform 1 from docs where path = 'farms/' || p_farm for update;
  c := _next_cands(p_farm);
  select count(*) into tot from jsonb_array_elements(c) y where y->>'src' <> 'off';
  for x in select y from jsonb_array_elements(c) with ordinality z(y, o) where p_keep ? (y->>'key') order by o loop
    it := x->'item' || jsonb_build_object('at', greatest(coalesce((x->'item'->>'at')::bigint, 0), nowms - 30 * 3600000));   -- the line drops wagons after 48 h: one kept over a day off stays
    lst := lst || jsonb_build_array(jsonb_build_object('key', x->>'key', 'hv', x->>'hv', 'kind', x->>'kind', 'item', it)); n := n + 1;
  end loop;
  miss := jsonb_array_length(p_keep) - n;
  if miss > 0 then raise exception 'The wagons changed since this opened. Close it and open it again.'; end if;
  ord := coalesce((select max(greatest(coalesce((y->'item'->>'at')::bigint, 0), coalesce((y->'item'->>'k')::bigint, 0))) from jsonb_array_elements(lst) y), nowms - 1000);
  for x in select y from jsonb_array_elements(p_add) y loop
    if coalesce(x->>'h', '') = '' or not exists (select 1 from docs where path = 'farms/' || p_farm || '/active/' || _hkey(x->>'h')) then raise exception 'no harvester'; end if;
    select e.data->'sp'->0 into lastw from edge_wagons e where e.farm_id = p_farm and e.harvester = x->>'h' and jsonb_typeof(e.data->'sp') = 'array' order by e.got desc limit 1;
    ord := ord + 1; n := n + 1;
    it := jsonb_strip_nulls(jsonb_build_object('h', x->>'h', 'track', lastw->>'track', 'field', lastw->>'field', 'variety', lastw->>'variety', 'stubble', lastw->'stubble', 's', lastw->>'s',
            'at', ord, 'hd', to_char((now() at time zone 'America/Chicago')::date - 1, 'YYYY-MM-DD')));   -- yesterday's: today's recorder wagons never fill it
    lst := lst || jsonb_build_array(jsonb_build_object('key', 'q:next:' || ord, 'hv', x->>'h', 'kind', 'q', 'item', it));
  end loop;
  perform _wag_snap(p_farm, 'Start next day');
  delete from docs where parent = 'farms/' || p_farm || '/active' and (id like 'w\_%' or id in ('loading', 'carry'));
  update docs set data = data - 'queue' - 'ew' - 'late', updated_at = now() where parent = 'farms/' || p_farm || '/active' and id like 'h\_%';
  for x in select distinct jsonb_build_object('h', y->>'hv') from jsonb_array_elements(lst) y loop
    if not exists (select 1 from docs where path = 'farms/' || p_farm || '/active/' || _hkey(x->>'h')) then
      perform _doc_put('farms/' || p_farm || '/active/' || _hkey(x->>'h'), jsonb_build_object('harvester', x->>'h', 'closed', true));
    end if;
  end loop;
  perform _wait_save(p_farm, lst);
  kept := array(select y->'item'->>'wid' from jsonb_array_elements(lst) y where coalesce(y->'item'->>'wid', '') <> '');
  update edge_wagons set skipped = false where farm_id = p_farm and skipped and wid = any(kept);
  update edge_wagons e set skipped = true
   where e.farm_id = p_farm and not e.skipped and e.got > now() - interval '3 days' and not (e.wid = any(kept))
     and not exists (select 1 from docs d where d.parent = any(lp) and position('"' || e.wid || '"' in d.data::text) > 0);
  return jsonb_build_object('kept', n, 'cleared', greatest(0, tot - (select count(*) from jsonb_array_elements(c) y where y->>'src' <> 'off' and p_keep ? (y->>'key'))), 'line', _wait_list(p_farm));
end $function$;
revoke all on function public.wag_next_info(text), public.wag_next_day(text, jsonb, jsonb) from public, anon;
grant execute on function public.wag_next_info(text), public.wag_next_day(text, jsonb, jsonb) to authenticated;

-- Undo: a left-out wagon that Start next day brought back is left out again
do $do$
declare d text; m text := '  delete from wag_undo where farm_id = p_farm;' || chr(13) || chr(10) || '  return ''Undone: ''';
begin
  d := pg_get_functiondef('public.wag_undo_last(text)'::regprocedure);
  if position('Start next day' in d) > 0 then return; end if;
  if (length(d) - length(replace(d, m, ''))) / length(m) <> 1 then raise exception 'marker not found once'; end if;
  d := replace(d, m, '  -- Start next day can bring back a wagon that was left out: Undo leaves it out again, unless it has gone on a truck
  if u.what = ''Start next day'' then
    update edge_wagons e set skipped = true where e.farm_id = p_farm and not e.skipped and not (e.wid = any(a))
       and exists (select 1 from jsonb_array_elements_text(coalesce(u.snap->''skipped'', ''[]''::jsonb)) s where s = e.wid);
  end if;
' || m);
  execute d;
end $do$;
