-- Proyecto Supabase: RedPujili-OT (gtocfnxlpbpecjycirio)
create table public.ot_estados (
  item smallint primary key check (item between 1 and 33),
  ot text not null,
  nombre text not null,
  estado text not null default 'pendiente' check (estado in ('pendiente','visitado','capacitado','cerrado','observado')),
  nota text not null default '' check (char_length(nota) <= 500),
  actualizado timestamptz,
  actualizado_por text check (char_length(actualizado_por) <= 60)
);

create table public.ot_historial (
  id bigint generated always as identity primary key,
  item smallint not null references public.ot_estados(item),
  estado text not null,
  nota text not null,
  actualizado_por text,
  fecha timestamptz not null default now()
);
create index ot_historial_item_idx on public.ot_historial(item, fecha desc);

create or replace function public.ot_estados_touch() returns trigger
language plpgsql security definer set search_path = '' as $$
begin
  new.actualizado := now();
  insert into public.ot_historial(item, estado, nota, actualizado_por)
  values (new.item, new.estado, new.nota, new.actualizado_por);
  return new;
end $$;
revoke execute on function public.ot_estados_touch() from public, anon, authenticated;

create trigger ot_estados_touch before update on public.ot_estados
for each row execute function public.ot_estados_touch();

alter table public.ot_estados enable row level security;
alter table public.ot_historial enable row level security;
revoke all on public.ot_estados from anon, authenticated;
revoke all on public.ot_historial from anon, authenticated;
grant select on public.ot_estados to anon, authenticated;
grant update (estado, nota, actualizado_por) on public.ot_estados to anon, authenticated;
grant select on public.ot_historial to anon, authenticated;
create policy "leer estados" on public.ot_estados for select to anon, authenticated using (true);
create policy "actualizar estados" on public.ot_estados for update to anon, authenticated using (true) with check (true);
create policy "leer historial" on public.ot_historial for select to anon, authenticated using (true);
alter publication supabase_realtime add table public.ot_estados;
