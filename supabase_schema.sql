-- Skema Khusus Agen BRILink Rahmani (AMAN — tidak mengubah tabel Lovable / proyek lain)
-- Jalankan SQL ini di Supabase Dashboard -> SQL Editor -> New Query -> Run

create table if not exists brilink_accounts (
  id text primary key,
  user_id uuid default auth.uid() not null,
  name text not null,
  type text not null check (type in ('bank','cash','savings','third_party')),
  brand text default 'BRI',
  initial_balance bigint default 0,
  created_at timestamptz default now()
);

create table if not exists brilink_tx_types (
  id text primary key,
  user_id uuid default auth.uid() not null,
  name text not null,
  default_source_id text,
  default_target_id text,
  default_third_party_id text,
  default_comm bigint default 0,
  is_tarik_tunai boolean default false
);

create table if not exists brilink_customers (
  id text primary key,
  user_id uuid default auth.uid() not null,
  name text not null
);

create table if not exists brilink_transactions (
  id text primary key,
  user_id uuid default auth.uid() not null,
  date date not null,
  time text not null,
  type_id text,
  type_name text not null,
  customer text not null,
  source_id text references brilink_accounts(id) on delete set null,
  target_id text references brilink_accounts(id) on delete set null,
  out_amount bigint default 0,
  in_amount bigint default 0,
  third_party_id text references brilink_accounts(id) on delete set null,
  third_party_amount bigint default 0,
  third_party_cover_diff boolean default false,
  commission bigint default 0,
  note text default '',
  flagged boolean default false,
  created_at bigint not null
);

create table if not exists brilink_commission_adjustments (
  id text primary key,
  user_id uuid default auth.uid() not null,
  date date not null,
  amount bigint not null,
  note text default ''
);

create table if not exists brilink_savings_rules (
  id text primary key,
  user_id uuid default auth.uid() not null,
  name text not null,
  source_id text references brilink_accounts(id) on delete cascade,
  target_id text references brilink_accounts(id) on delete cascade,
  amount bigint not null,
  active boolean default true,
  last_run_date date
);

-- Index performa untuk ribuan transaksi
create index if not exists idx_brilink_tx_user_date on brilink_transactions(user_id, date desc);
create index if not exists idx_brilink_acc_user on brilink_accounts(user_id);

-- Aktifkan Row Level Security (data hanya bisa diakses oleh pemilik akun)
alter table brilink_accounts enable row level security;
alter table brilink_tx_types enable row level security;
alter table brilink_customers enable row level security;
alter table brilink_transactions enable row level security;
alter table brilink_commission_adjustments enable row level security;
alter table brilink_savings_rules enable row level security;

do $$ begin
  create policy brilink_accounts_own on brilink_accounts for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
exception when duplicate_object then null; end $$;
do $$ begin
  create policy brilink_tx_types_own on brilink_tx_types for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
exception when duplicate_object then null; end $$;
do $$ begin
  create policy brilink_customers_own on brilink_customers for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
exception when duplicate_object then null; end $$;
do $$ begin
  create policy brilink_transactions_own on brilink_transactions for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
exception when duplicate_object then null; end $$;
do $$ begin
  create policy brilink_commission_adjustments_own on brilink_commission_adjustments for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
exception when duplicate_object then null; end $$;
do $$ begin
  create policy brilink_savings_rules_own on brilink_savings_rules for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
exception when duplicate_object then null; end $$;
