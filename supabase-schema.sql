-- ══════════════════════════════════════════════
--  FinTrack — Schéma Supabase
--  Coller dans : Supabase > SQL Editor > New query
-- ══════════════════════════════════════════════

-- Active Row Level Security sur toutes les tables
-- (chaque utilisateur ne voit que SES données)

-- ── ACCOUNTS ──────────────────────────────────
create table if not exists accounts (
  id text primary key,
  user_id uuid references auth.users(id) on delete cascade not null,
  name text not null,
  balance numeric(12,2) default 0,
  color text default '#185FA5',
  created_at timestamptz default now()
);
alter table accounts enable row level security;
create policy "Users see own accounts" on accounts
  for all using (auth.uid() = user_id);

-- ── CATEGORIES ────────────────────────────────
create table if not exists categories (
  id text primary key,
  user_id uuid references auth.users(id) on delete cascade not null,
  name text not null,
  color text default '#888',
  type text default 'expense' check (type in ('expense','income','transfer')),
  created_at timestamptz default now()
);
alter table categories enable row level security;
create policy "Users see own categories" on categories
  for all using (auth.uid() = user_id);

-- ── TRANSACTIONS ──────────────────────────────
create table if not exists transactions (
  id text primary key,
  user_id uuid references auth.users(id) on delete cascade not null,
  account_id text references accounts(id) on delete cascade,
  cat_id text references categories(id) on delete set null,
  label text not null,
  amount numeric(12,2) not null,
  date date not null,
  note text default '',
  status text default 'pending' check (status in ('pending','cleared')),
  remb_label text,
  remb_amount numeric(12,2),
  remb_received boolean default false,
  created_at timestamptz default now()
);
alter table transactions enable row level security;
create policy "Users see own transactions" on transactions
  for all using (auth.uid() = user_id);

-- ── FIXED COSTS ───────────────────────────────
create table if not exists fixed_costs (
  id text primary key,
  user_id uuid references auth.users(id) on delete cascade not null,
  name text not null,
  amount numeric(12,2) not null,
  day_of_month integer default 1 check (day_of_month between 1 and 31),
  cat_id text references categories(id) on delete set null,
  active boolean default true,
  created_at timestamptz default now()
);
alter table fixed_costs enable row level security;
create policy "Users see own fixed_costs" on fixed_costs
  for all using (auth.uid() = user_id);

-- ── PROJECTS ──────────────────────────────────
create table if not exists projects (
  id text primary key,
  user_id uuid references auth.users(id) on delete cascade not null,
  account_id text references accounts(id) on delete set null,
  name text not null,
  target numeric(12,2) default 0,
  current_amount numeric(12,2) default 0,
  color text default '#534AB7',
  note text default '',
  created_at timestamptz default now()
);
alter table projects enable row level security;
create policy "Users see own projects" on projects
  for all using (auth.uid() = user_id);

-- ── USER PREFERENCES ──────────────────────────
create table if not exists user_prefs (
  user_id uuid primary key references auth.users(id) on delete cascade,
  active_account text,
  uid_counter integer default 200,
  updated_at timestamptz default now()
);
alter table user_prefs enable row level security;
create policy "Users see own prefs" on user_prefs
  for all using (auth.uid() = user_id);
