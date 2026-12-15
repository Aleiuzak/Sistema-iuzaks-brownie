-- Rode este arquivo UMA vez no Supabase: SQL Editor > New query > cole tudo > Run.

create table if not exists public.app_state (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.app_state enable row level security;

create policy "ver o proprio" on public.app_state for select using (auth.uid() = user_id);
create policy "criar o proprio" on public.app_state for insert with check (auth.uid() = user_id);
create policy "atualizar o proprio" on public.app_state for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "apagar o proprio" on public.app_state for delete using (auth.uid() = user_id);

-- Historico de seguranca: guarda uma copia anterior dos dados a cada 6 horas (no maximo).
create table if not exists public.app_state_backup (
  id         bigserial primary key,
  user_id    uuid not null references auth.users(id) on delete cascade,
  data       jsonb not null,
  created_at timestamptz not null default now()
);
alter table public.app_state_backup enable row level security;
create policy "ver backups proprios" on public.app_state_backup for select using (auth.uid() = user_id);

create or replace function public.app_state_snapshot() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if not exists (select 1 from public.app_state_backup b where b.user_id = old.user_id and b.created_at > now() - interval '6 hours') then
    insert into public.app_state_backup (user_id, data) values (old.user_id, old.data);
  end if;
  return new;
end $$;

drop trigger if exists app_state_snapshot_tg on public.app_state;
create trigger app_state_snapshot_tg before update on public.app_state
for each row execute function public.app_state_snapshot();
