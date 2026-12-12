-- TaxSnap AI per-user cloud data storage
-- Run once in Supabase SQL Editor for project ivtgidrzyxnkoqueelqy.
create table if not exists public.user_data (
  user_id uuid not null references auth.users(id) on delete cascade,
  data_type text not null check (data_type in ('receipts','incomes','trips','vault','preferences')),
  data jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, data_type)
);

alter table public.user_data enable row level security;

revoke all on table public.user_data from anon;
grant select, insert, update, delete on table public.user_data to authenticated;

drop policy if exists "Users can read their own TaxSnap data" on public.user_data;
create policy "Users can read their own TaxSnap data"
  on public.user_data for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can insert their own TaxSnap data" on public.user_data;
create policy "Users can insert their own TaxSnap data"
  on public.user_data for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own TaxSnap data" on public.user_data;
create policy "Users can update their own TaxSnap data"
  on public.user_data for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete their own TaxSnap data" on public.user_data;
create policy "Users can delete their own TaxSnap data"
  on public.user_data for delete
  to authenticated
  using (auth.uid() = user_id);

create index if not exists user_data_user_id_idx on public.user_data(user_id);
