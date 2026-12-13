-- 천하 땅따먹기 계정 저장용 테이블. Supabase 대시보드 > SQL Editor 에 붙여넣고 Run.
create table if not exists public.saves (
  user_id uuid not null references auth.users(id) on delete cascade,
  slot smallint not null check (slot between 0 and 2),
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, slot)
);
alter table public.saves enable row level security;
grant select, insert, update, delete on public.saves to authenticated;
drop policy if exists "own saves" on public.saves;
create policy "own saves" on public.saves
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
