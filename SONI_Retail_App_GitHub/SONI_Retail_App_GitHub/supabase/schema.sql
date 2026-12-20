-- Soni Retail starter database schema.
-- Run this in Supabase SQL Editor after creating a project.
create extension if not exists pgcrypto;

create table if not exists public.businesses (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  invoice_header text,
  phone text,
  address text,
  created_at timestamptz not null default now()
);

create table if not exists public.business_members (
  business_id uuid references public.businesses(id) on delete cascade,
  user_id uuid references auth.users(id) on delete cascade,
  role text not null default 'member',
  primary key (business_id,user_id)
);

create table if not exists public.items (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references public.businesses(id) on delete cascade,
  name text not null,
  category text,
  unit text default 'piece',
  created_at timestamptz default now()
);

create table if not exists public.stock_entries (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references public.businesses(id) on delete cascade,
  item_id uuid references public.items(id),
  item_name text not null,
  stock_type text not null check (stock_type in ('shop','personal','personal_for_sale','approval_in','approval_out','view_only')),
  quantity numeric(14,3) default 0,
  weight_gram numeric(14,3) default 0,
  party_name text,
  note text,
  created_at timestamptz default now()
);

create table if not exists public.sales (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references public.businesses(id) on delete cascade,
  invoice_no text not null,
  customer_name text,
  total numeric(14,2) not null default 0,
  payment_status text,
  created_at timestamptz default now(),
  unique (business_id, invoice_no)
);

create table if not exists public.purchases (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references public.businesses(id) on delete cascade,
  bill_no text,
  supplier_name text,
  total numeric(14,2) not null default 0,
  stock_type text,
  created_at timestamptz default now()
);

create table if not exists public.ledger_entries (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references public.businesses(id) on delete cascade,
  party_name text not null,
  entry_type text not null check (entry_type in ('receivable','payable','payment_received','payment_made')),
  amount numeric(14,2) not null,
  note text,
  created_at timestamptz default now()
);

alter table public.businesses enable row level security;
alter table public.business_members enable row level security;
alter table public.items enable row level security;
alter table public.stock_entries enable row level security;
alter table public.sales enable row level security;
alter table public.purchases enable row level security;
alter table public.ledger_entries enable row level security;

-- Membership-based read/write policies for shared 2-3 phone access.
create policy "members read businesses" on public.businesses for select
using (exists (select 1 from public.business_members m where m.business_id=id and m.user_id=auth.uid()));
create policy "members read own memberships" on public.business_members for select using (user_id=auth.uid());
create policy "members manage items" on public.items for all
using (exists (select 1 from public.business_members m where m.business_id=items.business_id and m.user_id=auth.uid()))
with check (exists (select 1 from public.business_members m where m.business_id=items.business_id and m.user_id=auth.uid()));
create policy "members manage stock" on public.stock_entries for all
using (exists (select 1 from public.business_members m where m.business_id=stock_entries.business_id and m.user_id=auth.uid()))
with check (exists (select 1 from public.business_members m where m.business_id=stock_entries.business_id and m.user_id=auth.uid()));
create policy "members manage sales" on public.sales for all
using (exists (select 1 from public.business_members m where m.business_id=sales.business_id and m.user_id=auth.uid()))
with check (exists (select 1 from public.business_members m where m.business_id=sales.business_id and m.user_id=auth.uid()));
create policy "members manage purchases" on public.purchases for all
using (exists (select 1 from public.business_members m where m.business_id=purchases.business_id and m.user_id=auth.uid()))
with check (exists (select 1 from public.business_members m where m.business_id=purchases.business_id and m.user_id=auth.uid()));
create policy "members manage ledger" on public.ledger_entries for all
using (exists (select 1 from public.business_members m where m.business_id=ledger_entries.business_id and m.user_id=auth.uid()))
with check (exists (select 1 from public.business_members m where m.business_id=ledger_entries.business_id and m.user_id=auth.uid()));
