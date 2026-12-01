-- Jalankan seluruh SQL ini di Supabase > SQL Editor.
create table if not exists public.customers (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  phone text default '',
  note text default '',
  created_at timestamptz not null default now()
);
create table if not exists public.debts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  customer_id uuid not null references public.customers(id) on delete cascade,
  amount numeric(14,2) not null check (amount > 0),
  debt_date date not null default current_date,
  description text default '',
  created_at timestamptz not null default now()
);
create table if not exists public.payments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  debt_id uuid not null references public.debts(id) on delete cascade,
  amount numeric(14,2) not null check (amount > 0),
  payment_date date not null default current_date,
  note text default '',
  created_at timestamptz not null default now()
);
alter table public.customers enable row level security;
alter table public.debts enable row level security;
alter table public.payments enable row level security;
create policy "pemilik kelola pelanggan" on public.customers for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "pemilik kelola hutang" on public.debts for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "pemilik kelola pembayaran" on public.payments for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create index if not exists debts_user_id_idx on public.debts(user_id);
create index if not exists payments_debt_id_idx on public.payments(debt_id);
