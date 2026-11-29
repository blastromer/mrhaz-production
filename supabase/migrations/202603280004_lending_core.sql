-- Lending domain: collectors, borrowers, loans, weekly payments

create table if not exists public.collectors (
  id uuid primary key default gen_random_uuid(),
  collector_no text not null unique,
  first_name text,
  last_name text,
  full_name text not null,
  phone text,
  email text,
  area text,
  profile_id uuid references public.profiles (id) on delete set null,
  is_active boolean not null default true,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists collectors_full_name_idx on public.collectors (full_name);
create index if not exists collectors_profile_id_idx on public.collectors (profile_id);

create table if not exists public.borrowers (
  id uuid primary key default gen_random_uuid(),
  account_no text not null unique,
  first_name text,
  middle_name text,
  last_name text,
  full_name text not null,
  phone text,
  address text,
  area text,
  collector_id uuid references public.collectors (id) on delete set null,
  status text not null default 'active'
    check (status in ('active', 'inactive', 'overdue')),
  source_sheet text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists borrowers_collector_id_idx on public.borrowers (collector_id);
create index if not exists borrowers_full_name_idx on public.borrowers (full_name);
create index if not exists borrowers_phone_idx on public.borrowers (phone);

create table if not exists public.loans (
  id uuid primary key default gen_random_uuid(),
  loan_no text not null unique,
  borrower_id uuid not null references public.borrowers (id) on delete cascade,
  collector_id uuid references public.collectors (id) on delete set null,
  cycle_no int not null default 1 check (cycle_no between 1 and 5),
  principal numeric(14, 2) not null check (principal >= 0),
  weekly_due numeric(14, 2),
  term_weeks int not null default 12,
  term_months int not null default 3,
  release_date date,
  due_date date,
  outstanding numeric(14, 2) not null default 0,
  total_payable numeric(14, 2),
  income_amount numeric(14, 2),
  status text not null default 'active'
    check (status in ('active', 'completed', 'overdue', 'for_renewal', 'cancelled')),
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists loans_borrower_id_idx on public.loans (borrower_id);
create index if not exists loans_collector_id_idx on public.loans (collector_id);
create index if not exists loans_status_idx on public.loans (status);

create table if not exists public.loan_payments (
  id uuid primary key default gen_random_uuid(),
  loan_id uuid not null references public.loans (id) on delete cascade,
  week_no int not null check (week_no between 1 and 52),
  amount numeric(14, 2) not null check (amount >= 0),
  paid_on date,
  notes text,
  created_at timestamptz not null default now(),
  unique (loan_id, week_no)
);

create index if not exists loan_payments_loan_id_idx on public.loan_payments (loan_id);
create index if not exists loan_payments_paid_on_idx on public.loan_payments (paid_on);

drop trigger if exists collectors_set_updated_at on public.collectors;
create trigger collectors_set_updated_at
before update on public.collectors
for each row execute function public.set_updated_at();

drop trigger if exists borrowers_set_updated_at on public.borrowers;
create trigger borrowers_set_updated_at
before update on public.borrowers
for each row execute function public.set_updated_at();

drop trigger if exists loans_set_updated_at on public.loans;
create trigger loans_set_updated_at
before update on public.loans
for each row execute function public.set_updated_at();

alter table public.collectors enable row level security;
alter table public.borrowers enable row level security;
alter table public.loans enable row level security;
alter table public.loan_payments enable row level security;

-- Staff authenticated users can read lending data for now.
drop policy if exists "Authenticated can read collectors" on public.collectors;
create policy "Authenticated can read collectors"
on public.collectors for select to authenticated using (true);

drop policy if exists "Authenticated can read borrowers" on public.borrowers;
create policy "Authenticated can read borrowers"
on public.borrowers for select to authenticated using (true);

drop policy if exists "Authenticated can read loans" on public.loans;
create policy "Authenticated can read loans"
on public.loans for select to authenticated using (true);

drop policy if exists "Authenticated can read loan_payments" on public.loan_payments;
create policy "Authenticated can read loan_payments"
on public.loan_payments for select to authenticated using (true);

-- Admin / super_admin write access
create or replace function public.is_staff_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.profiles p
    join public.roles r on r.id = p.role_id
    where p.id = auth.uid()
      and p.is_active = true
      and r.code in ('super_admin', 'admin', 'manager')
  );
$$;

drop policy if exists "Admins manage collectors" on public.collectors;
create policy "Admins manage collectors"
on public.collectors for all to authenticated
using (public.is_staff_admin())
with check (public.is_staff_admin());

drop policy if exists "Admins manage borrowers" on public.borrowers;
create policy "Admins manage borrowers"
on public.borrowers for all to authenticated
using (public.is_staff_admin())
with check (public.is_staff_admin());

drop policy if exists "Admins manage loans" on public.loans;
create policy "Admins manage loans"
on public.loans for all to authenticated
using (public.is_staff_admin())
with check (public.is_staff_admin());

drop policy if exists "Admins manage loan_payments" on public.loan_payments;
create policy "Admins manage loan_payments"
on public.loan_payments for all to authenticated
using (public.is_staff_admin())
with check (public.is_staff_admin());
