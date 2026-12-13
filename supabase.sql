-- Plano de estudos: rode isto uma vez no Supabase (SQL Editor → New query → Run).
-- Pode ser no mesmo projeto do app de finanças: é uma tabela separada e o login é o mesmo.
create table if not exists public.estudos (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  id text not null,
  tipo text not null check (tipo in ('config', 'conteudo', 'sessao', 'registro')),
  dados jsonb not null,
  atualizado_em timestamptz not null default now(),
  primary key (user_id, id)
);

alter table public.estudos enable row level security;

-- Só usuários logados acessam a tabela pela API (anônimos, não).
revoke all on public.estudos from anon;
grant select, insert, update, delete on public.estudos to authenticated;

-- Cada pessoa só vê e mexe nos próprios registros.
drop policy if exists "ler os meus" on public.estudos;
drop policy if exists "criar os meus" on public.estudos;
drop policy if exists "alterar os meus" on public.estudos;
drop policy if exists "apagar os meus" on public.estudos;
create policy "ler os meus" on public.estudos for select to authenticated using (auth.uid() = user_id);
create policy "criar os meus" on public.estudos for insert to authenticated with check (auth.uid() = user_id);
create policy "alterar os meus" on public.estudos for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "apagar os meus" on public.estudos for delete to authenticated using (auth.uid() = user_id);
-- Se a tabela já existia sem 'registro', rode também:
-- alter table public.estudos drop constraint estudos_tipo_check;
-- alter table public.estudos add constraint estudos_tipo_check check (tipo in ('config', 'conteudo', 'sessao', 'registro'));
