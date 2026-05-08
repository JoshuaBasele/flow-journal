-- Table trades
create table if not exists public.trades (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references auth.users(id) on delete cascade not null,
  created_at timestamptz default now(),
  datetime timestamptz not null,
  instrument text default 'ES',
  direction text check (direction in ('long','short')),
  entry numeric,
  pnl numeric default 0,
  result text check (result in ('win','loss','be')),
  signal text check (signal in ('cassure','rejet')),
  respect text check (respect in ('yes','partial','no')),
  vix numeric,
  bloc_age text,
  notes text
);

-- Row Level Security
alter table public.trades enable row level security;

create policy "Users see own trades"
  on public.trades for select
  using (auth.uid() = user_id);

create policy "Users insert own trades"
  on public.trades for insert
  with check (auth.uid() = user_id);

create policy "Users delete own trades"
  on public.trades for delete
  using (auth.uid() = user_id);

create policy "Users update own trades"
  on public.trades for update
  using (auth.uid() = user_id);
