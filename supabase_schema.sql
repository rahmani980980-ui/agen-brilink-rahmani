-- Skema Database Supabase: Agen BRILink Rahmani
-- Jalankan di Supabase Dashboard -> SQL Editor -> Run

create table if not exists accounts (
  id text primary key,
  user_id uuid default auth.uid(),
  name text not null,
  type text not null check (type in ('bank','cash','savings','third_party')),
  brand text default 'BRI',
  initial_balance bigint default 0,
  created_at timestamptz default now()
);

create table if not exists tx_types (
  id text primary key,
  user_id uuid default auth.uid(),
  name text not null,
  default_source_id text references accounts(id) on delete set null,
  default_target_id text references accounts(id) on delete set null,
  default_third_party_id text references accounts(id) on delete set null,
  default_comm bigint default 0,
  is_tarik_tunai boolean default false
);

create table if not exists customers (
  id text primary key,
  user_id uuid default auth.uid(),
  name text not null,
  created_at timestamptz default now()
);

create table if not exists transactions (
  id text primary key,
  user_id uuid default auth.uid(),
  date date not null,
  time text not null,
  type_id text,
  type_name text not null,
  customer text not null,
  source_id text references accounts(id) on delete set null,
  target_id text references accounts(id) on delete set null,
  out_amount bigint default 0,
  in_amount bigint default 0,
  third_party_id text references accounts(id) on delete set null,
  third_party_amount bigint default 0,
  third_party_cover_diff boolean default false,
  commission bigint default 0,
  note text default 'Nasabah',
  flagged boolean default false,
  created_at bigint not null
);

create table if not exists commission_adjustments (
  id text primary key,
  user_id uuid default auth.uid(),
  date date not null,
  amount bigint not null,
  note text
);

create table if not exists savings_rules (
  id text primary key,
  user_id uuid default auth.uid(),
  name text not null,
  source_id text references accounts(id) on delete cascade,
  target_id text references accounts(id) on delete cascade,
  amount bigint not null,
  active boolean default true,
  last_run_date date
);

-- Aktifkan Row Level Security (RLS)
alter table accounts enable row level security;
alter table tx_types enable row level security;
alter table customers enable row level security;
alter table transactions enable row level security;
alter table commission_adjustments enable row level security;
alter table savings_rules enable row level security;

create policy "owner_all_accounts" on accounts for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "owner_all_tx_types" on tx_types for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "owner_all_customers" on customers for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "owner_all_transactions" on transactions for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "owner_all_commission_adjustments" on commission_adjustments for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "owner_all_savings_rules" on savings_rules for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
