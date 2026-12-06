-- Operational finance ledger: salaries and other expenses.
-- Commissions are derived from loan releases (₱50 each) in app queries.

create table if not exists public.finance_expenses (
  id uuid primary key default gen_random_uuid(),
  expense_date date not null,
  category text not null check (category in ('salary', 'operational')),
  description text not null,
  amount numeric(14, 2) not null check (amount > 0),
  collector_id uuid references public.collectors (id) on delete set null,
  created_by uuid references public.profiles (id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists finance_expenses_date_idx
  on public.finance_expenses (expense_date desc);

create index if not exists finance_expenses_category_idx
  on public.finance_expenses (category);

alter table public.finance_expenses enable row level security;

drop policy if exists "Admins manage finance expenses" on public.finance_expenses;
create policy "Admins manage finance expenses"
on public.finance_expenses for all to authenticated
using (public.is_staff_admin())
with check (public.is_staff_admin());

drop policy if exists "Authenticated can read finance expenses" on public.finance_expenses;
create policy "Authenticated can read finance expenses"
on public.finance_expenses for select to authenticated
using (true);
