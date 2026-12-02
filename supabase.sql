-- Cole TUDO isto no Supabase: menu "SQL Editor" > "New query" > Run.

create table if not exists public.leads (
  id              text primary key check (id ~ '^[A-Za-z0-9_-]{3,60}$'),
  nome            text not null,
  telefone        text not null,
  etapa           text,
  data_entrada    date,
  dados           jsonb not null,            -- lead completo (inclui o histórico de alterações)
  criado_em       timestamptz not null default now(),
  atualizado_em   timestamptz not null default now(),
  atualizado_por  uuid default auth.uid() references auth.users(id) on delete set null
);

create index if not exists idx_leads_entrada on public.leads (data_entrada);
create index if not exists idx_leads_etapa   on public.leads (etapa);

-- Preenche automaticamente quem alterou e quando
create or replace function public.leads_marca_alteracao()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.atualizado_em  := now();
  new.atualizado_por := auth.uid();
  return new;
end;
$$;

drop trigger if exists trg_leads_marca_alteracao on public.leads;
create trigger trg_leads_marca_alteracao
  before insert or update on public.leads
  for each row execute function public.leads_marca_alteracao();

-- SEGURANÇA: só usuários logados enxergam ou alteram os leads.
alter table public.leads enable row level security;

drop policy if exists leads_select on public.leads;
drop policy if exists leads_insert on public.leads;
drop policy if exists leads_update on public.leads;
drop policy if exists leads_delete on public.leads;

create policy leads_select on public.leads for select to authenticated using (true);
create policy leads_insert on public.leads for insert to authenticated with check (true);
create policy leads_update on public.leads for update to authenticated using (true) with check (true);
create policy leads_delete on public.leads for delete to authenticated using (true);

-- Visitantes sem login não têm nenhum acesso à tabela
revoke all on public.leads from anon;
