-- Exécuter dans le SQL Editor de votre projet Supabase.
create table if not exists public.chess_academy (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.chess_academy enable row level security;
revoke all on public.chess_academy from anon;
grant select, insert, update on public.chess_academy to authenticated;
create policy "read own" on public.chess_academy for select to authenticated using (auth.uid() = user_id);
create policy "insert own" on public.chess_academy for insert to authenticated with check (auth.uid() = user_id);
create policy "update own" on public.chess_academy for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
