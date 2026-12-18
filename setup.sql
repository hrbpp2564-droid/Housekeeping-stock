create table if not exists public.stock_state (
  id text primary key,
  products jsonb not null default '[]',
  transactions jsonb not null default '[]',
  updated_at timestamptz default now()
);
alter table public.stock_state enable row level security;
create policy "anon read"   on public.stock_state for select to anon using (true);
create policy "anon insert" on public.stock_state for insert to anon with check (true);
create policy "anon update" on public.stock_state for update to anon using (true) with check (true);
