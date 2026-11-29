-- Seed: collector Jenny Pasikaran + portfolio from Excel 11.28.26
-- Source: MR HAZ LENDING 11.28.26.xlsx
begin;

insert into public.collectors (
  id, collector_no, first_name, last_name, full_name, area, is_active, notes
) values (
  '92f46de4-74bb-5856-a6da-454155adc961',
  'COL-0001',
  'Jenny',
  'Pasikaran',
  'Jenny Pasikaran',
  'Cadiz City',
  true,
  'Seeded from Excel portfolio dated 11.28.26'
)
on conflict (collector_no) do update set
  full_name = excluded.full_name,
  first_name = excluded.first_name,
  last_name = excluded.last_name,
  area = excluded.area,
  notes = excluded.notes,
  is_active = true;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '58aa8791-9c87-5ea4-982b-9c5786e538d5',
  'BR-0001',
  'Snooky',
  'D.',
  'Egcas',
  'Snooky D. Egcas',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Egcas, Snooky D.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '4459074a-1297-5a1d-885a-6a46b9cf8924',
  'LN-0001',
  '58aa8791-9c87-5ea4-982b-9c5786e538d5',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-14',
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Ledger fee/extra row: 350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4459074a-1297-5a1d-885a-6a46b9cf8924',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4459074a-1297-5a1d-885a-6a46b9cf8924',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4459074a-1297-5a1d-885a-6a46b9cf8924',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4459074a-1297-5a1d-885a-6a46b9cf8924',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4459074a-1297-5a1d-885a-6a46b9cf8924',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4459074a-1297-5a1d-885a-6a46b9cf8924',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4459074a-1297-5a1d-885a-6a46b9cf8924',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4459074a-1297-5a1d-885a-6a46b9cf8924',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4459074a-1297-5a1d-885a-6a46b9cf8924',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4459074a-1297-5a1d-885a-6a46b9cf8924',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4459074a-1297-5a1d-885a-6a46b9cf8924',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4459074a-1297-5a1d-885a-6a46b9cf8924',
  12,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'e54563c9-6cc7-5b94-a14f-b56f517d74ed',
  'LN-0002',
  '58aa8791-9c87-5ea4-982b-9c5786e538d5',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Ledger fee/extra row: 200.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e54563c9-6cc7-5b94-a14f-b56f517d74ed',
  1,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e54563c9-6cc7-5b94-a14f-b56f517d74ed',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e54563c9-6cc7-5b94-a14f-b56f517d74ed',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e54563c9-6cc7-5b94-a14f-b56f517d74ed',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e54563c9-6cc7-5b94-a14f-b56f517d74ed',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e54563c9-6cc7-5b94-a14f-b56f517d74ed',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e54563c9-6cc7-5b94-a14f-b56f517d74ed',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e54563c9-6cc7-5b94-a14f-b56f517d74ed',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e54563c9-6cc7-5b94-a14f-b56f517d74ed',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e54563c9-6cc7-5b94-a14f-b56f517d74ed',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e54563c9-6cc7-5b94-a14f-b56f517d74ed',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e54563c9-6cc7-5b94-a14f-b56f517d74ed',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '31f540d7-a769-55ec-adc7-167d4bce498c',
  'LN-0003',
  '58aa8791-9c87-5ea4-982b-9c5786e538d5',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '31f540d7-a769-55ec-adc7-167d4bce498c',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '31f540d7-a769-55ec-adc7-167d4bce498c',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '31f540d7-a769-55ec-adc7-167d4bce498c',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'd700da67-12ca-5b21-8a37-7d1b90ffb1ea',
  'BR-0002',
  'Ched',
  'P.',
  'Delosario',
  'Ched P. Delosario',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Delosario, Ched P.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '7d06f526-cc68-5678-b06f-8b6786abd04d',
  'LN-0004',
  'd700da67-12ca-5b21-8a37-7d1b90ffb1ea',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-14',
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Ledger fee/extra row: 350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7d06f526-cc68-5678-b06f-8b6786abd04d',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7d06f526-cc68-5678-b06f-8b6786abd04d',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7d06f526-cc68-5678-b06f-8b6786abd04d',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7d06f526-cc68-5678-b06f-8b6786abd04d',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7d06f526-cc68-5678-b06f-8b6786abd04d',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7d06f526-cc68-5678-b06f-8b6786abd04d',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7d06f526-cc68-5678-b06f-8b6786abd04d',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7d06f526-cc68-5678-b06f-8b6786abd04d',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7d06f526-cc68-5678-b06f-8b6786abd04d',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7d06f526-cc68-5678-b06f-8b6786abd04d',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7d06f526-cc68-5678-b06f-8b6786abd04d',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7d06f526-cc68-5678-b06f-8b6786abd04d',
  12,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'e82f8d59-8fa6-5f09-9d56-58b6b1f22fd6',
  'LN-0005',
  'd700da67-12ca-5b21-8a37-7d1b90ffb1ea',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Ledger fee/extra row: 200.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82f8d59-8fa6-5f09-9d56-58b6b1f22fd6',
  1,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82f8d59-8fa6-5f09-9d56-58b6b1f22fd6',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82f8d59-8fa6-5f09-9d56-58b6b1f22fd6',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82f8d59-8fa6-5f09-9d56-58b6b1f22fd6',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82f8d59-8fa6-5f09-9d56-58b6b1f22fd6',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82f8d59-8fa6-5f09-9d56-58b6b1f22fd6',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82f8d59-8fa6-5f09-9d56-58b6b1f22fd6',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82f8d59-8fa6-5f09-9d56-58b6b1f22fd6',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82f8d59-8fa6-5f09-9d56-58b6b1f22fd6',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82f8d59-8fa6-5f09-9d56-58b6b1f22fd6',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82f8d59-8fa6-5f09-9d56-58b6b1f22fd6',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82f8d59-8fa6-5f09-9d56-58b6b1f22fd6',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'e8c2a1e2-af73-5294-8bf6-5d733c795ccc',
  'LN-0006',
  'd700da67-12ca-5b21-8a37-7d1b90ffb1ea',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e8c2a1e2-af73-5294-8bf6-5d733c795ccc',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e8c2a1e2-af73-5294-8bf6-5d733c795ccc',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e8c2a1e2-af73-5294-8bf6-5d733c795ccc',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '24376bd2-b567-509e-a061-a13eec60bb78',
  'BR-0003',
  'Jemuel',
  'R.',
  'Pasicaran',
  'Jemuel R. Pasicaran',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Pasicaran, Jemuel R.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '0c76ac24-2c9c-5b5c-841b-4cb83254d0e0',
  'LN-0007',
  '24376bd2-b567-509e-a061-a13eec60bb78',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-14',
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Ledger fee/extra row: 350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c76ac24-2c9c-5b5c-841b-4cb83254d0e0',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c76ac24-2c9c-5b5c-841b-4cb83254d0e0',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c76ac24-2c9c-5b5c-841b-4cb83254d0e0',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c76ac24-2c9c-5b5c-841b-4cb83254d0e0',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c76ac24-2c9c-5b5c-841b-4cb83254d0e0',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c76ac24-2c9c-5b5c-841b-4cb83254d0e0',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c76ac24-2c9c-5b5c-841b-4cb83254d0e0',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c76ac24-2c9c-5b5c-841b-4cb83254d0e0',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c76ac24-2c9c-5b5c-841b-4cb83254d0e0',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c76ac24-2c9c-5b5c-841b-4cb83254d0e0',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c76ac24-2c9c-5b5c-841b-4cb83254d0e0',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c76ac24-2c9c-5b5c-841b-4cb83254d0e0',
  12,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'c1b913fe-bb1d-53b6-aa86-ecd518bfcc3f',
  'LN-0008',
  '24376bd2-b567-509e-a061-a13eec60bb78',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Ledger fee/extra row: 200.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c1b913fe-bb1d-53b6-aa86-ecd518bfcc3f',
  1,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c1b913fe-bb1d-53b6-aa86-ecd518bfcc3f',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c1b913fe-bb1d-53b6-aa86-ecd518bfcc3f',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c1b913fe-bb1d-53b6-aa86-ecd518bfcc3f',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c1b913fe-bb1d-53b6-aa86-ecd518bfcc3f',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c1b913fe-bb1d-53b6-aa86-ecd518bfcc3f',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c1b913fe-bb1d-53b6-aa86-ecd518bfcc3f',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c1b913fe-bb1d-53b6-aa86-ecd518bfcc3f',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c1b913fe-bb1d-53b6-aa86-ecd518bfcc3f',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c1b913fe-bb1d-53b6-aa86-ecd518bfcc3f',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c1b913fe-bb1d-53b6-aa86-ecd518bfcc3f',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c1b913fe-bb1d-53b6-aa86-ecd518bfcc3f',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '98041120-724e-5613-8f66-6595127802d7',
  'LN-0009',
  '24376bd2-b567-509e-a061-a13eec60bb78',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4400.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '98041120-724e-5613-8f66-6595127802d7',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '98041120-724e-5613-8f66-6595127802d7',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '98041120-724e-5613-8f66-6595127802d7',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '98041120-724e-5613-8f66-6595127802d7',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '13860b86-dac5-5a53-b088-ce06e533ebda',
  'BR-0004',
  'Veronica',
  'M.',
  'Apawan',
  'Veronica M. Apawan',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'inactive',
  'Apawan, Veronica M.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'f0cd0655-b646-5259-a962-a4cae53a31cc',
  'LN-0010',
  '13860b86-dac5-5a53-b088-ce06e533ebda',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-07-24',
  '2026-09-25',
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Ledger fee/extra row: 350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f0cd0655-b646-5259-a962-a4cae53a31cc',
  1,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f0cd0655-b646-5259-a962-a4cae53a31cc',
  2,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f0cd0655-b646-5259-a962-a4cae53a31cc',
  3,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f0cd0655-b646-5259-a962-a4cae53a31cc',
  4,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f0cd0655-b646-5259-a962-a4cae53a31cc',
  5,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f0cd0655-b646-5259-a962-a4cae53a31cc',
  6,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f0cd0655-b646-5259-a962-a4cae53a31cc',
  7,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f0cd0655-b646-5259-a962-a4cae53a31cc',
  8,
  550.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f0cd0655-b646-5259-a962-a4cae53a31cc',
  9,
  550.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f0cd0655-b646-5259-a962-a4cae53a31cc',
  10,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f0cd0655-b646-5259-a962-a4cae53a31cc',
  11,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f0cd0655-b646-5259-a962-a4cae53a31cc',
  12,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '66903425-1e60-5b71-841d-d050fe251186',
  'LN-0011',
  '13860b86-dac5-5a53-b088-ce06e533ebda',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  10000.00,
  1100.00,
  12,
  3,
  '2026-10-02',
  '2026-11-27',
  0.00,
  13200.00,
  3200.00,
  'completed',
  'Ledger fee/extra row: 550.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '66903425-1e60-5b71-841d-d050fe251186',
  1,
  1100.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '66903425-1e60-5b71-841d-d050fe251186',
  2,
  1100.00,
  '2026-10-09'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '66903425-1e60-5b71-841d-d050fe251186',
  3,
  1100.00,
  '2026-10-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '66903425-1e60-5b71-841d-d050fe251186',
  4,
  1100.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '66903425-1e60-5b71-841d-d050fe251186',
  5,
  1100.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '66903425-1e60-5b71-841d-d050fe251186',
  6,
  1100.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '66903425-1e60-5b71-841d-d050fe251186',
  7,
  1100.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '66903425-1e60-5b71-841d-d050fe251186',
  8,
  1100.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '66903425-1e60-5b71-841d-d050fe251186',
  9,
  1100.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '66903425-1e60-5b71-841d-d050fe251186',
  10,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '66903425-1e60-5b71-841d-d050fe251186',
  11,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '66903425-1e60-5b71-841d-d050fe251186',
  12,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'de4eba22-041f-5059-9194-31e43601a04b',
  'BR-0005',
  'Gerlie',
  'V.',
  'Delacruz',
  'Gerlie V. Delacruz',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Delacruz, Gerlie V.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'd24c8d94-ee49-548d-bdfe-769c3ac51a85',
  'LN-0012',
  'de4eba22-041f-5059-9194-31e43601a04b',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-14',
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Ledger fee/extra row: 350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd24c8d94-ee49-548d-bdfe-769c3ac51a85',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd24c8d94-ee49-548d-bdfe-769c3ac51a85',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd24c8d94-ee49-548d-bdfe-769c3ac51a85',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd24c8d94-ee49-548d-bdfe-769c3ac51a85',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd24c8d94-ee49-548d-bdfe-769c3ac51a85',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd24c8d94-ee49-548d-bdfe-769c3ac51a85',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd24c8d94-ee49-548d-bdfe-769c3ac51a85',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd24c8d94-ee49-548d-bdfe-769c3ac51a85',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd24c8d94-ee49-548d-bdfe-769c3ac51a85',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd24c8d94-ee49-548d-bdfe-769c3ac51a85',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd24c8d94-ee49-548d-bdfe-769c3ac51a85',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd24c8d94-ee49-548d-bdfe-769c3ac51a85',
  12,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'c00c4b94-8357-5f01-ae2d-6ca07deba378',
  'LN-0013',
  'de4eba22-041f-5059-9194-31e43601a04b',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Ledger fee/extra row: 200.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c00c4b94-8357-5f01-ae2d-6ca07deba378',
  1,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c00c4b94-8357-5f01-ae2d-6ca07deba378',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c00c4b94-8357-5f01-ae2d-6ca07deba378',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c00c4b94-8357-5f01-ae2d-6ca07deba378',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c00c4b94-8357-5f01-ae2d-6ca07deba378',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c00c4b94-8357-5f01-ae2d-6ca07deba378',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c00c4b94-8357-5f01-ae2d-6ca07deba378',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c00c4b94-8357-5f01-ae2d-6ca07deba378',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c00c4b94-8357-5f01-ae2d-6ca07deba378',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c00c4b94-8357-5f01-ae2d-6ca07deba378',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c00c4b94-8357-5f01-ae2d-6ca07deba378',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c00c4b94-8357-5f01-ae2d-6ca07deba378',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'a9c59b4b-a468-5728-8bf7-26a361931df9',
  'LN-0014',
  'de4eba22-041f-5059-9194-31e43601a04b',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4400.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a9c59b4b-a468-5728-8bf7-26a361931df9',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a9c59b4b-a468-5728-8bf7-26a361931df9',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a9c59b4b-a468-5728-8bf7-26a361931df9',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a9c59b4b-a468-5728-8bf7-26a361931df9',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '612161ae-a9ec-5028-acdf-404142aab5c8',
  'BR-0006',
  'Ma',
  'Razel A.',
  'Ga-ang',
  'Ma Razel A. Ga-ang',
  '0916 977 5857',
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Ga-ang, Ma Razel A.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'd9338503-0149-598e-8039-ee48d5cf030f',
  'LN-0015',
  '612161ae-a9ec-5028-acdf-404142aab5c8',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-07-24',
  '2026-10-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd9338503-0149-598e-8039-ee48d5cf030f',
  2,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd9338503-0149-598e-8039-ee48d5cf030f',
  3,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd9338503-0149-598e-8039-ee48d5cf030f',
  4,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd9338503-0149-598e-8039-ee48d5cf030f',
  5,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd9338503-0149-598e-8039-ee48d5cf030f',
  6,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd9338503-0149-598e-8039-ee48d5cf030f',
  7,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd9338503-0149-598e-8039-ee48d5cf030f',
  8,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd9338503-0149-598e-8039-ee48d5cf030f',
  9,
  550.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd9338503-0149-598e-8039-ee48d5cf030f',
  10,
  550.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd9338503-0149-598e-8039-ee48d5cf030f',
  11,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd9338503-0149-598e-8039-ee48d5cf030f',
  12,
  550.00,
  '2026-10-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'e1f9cbf6-d0ae-56d4-a086-7a07c7926471',
  'LN-0016',
  '612161ae-a9ec-5028-acdf-404142aab5c8',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  10000.00,
  1100.00,
  12,
  3,
  '2026-10-16',
  '2026-11-27',
  1100.00,
  13200.00,
  3200.00,
  'active',
  'Ledger fee/extra row: 10000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e1f9cbf6-d0ae-56d4-a086-7a07c7926471',
  2,
  1100.00,
  '2026-10-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e1f9cbf6-d0ae-56d4-a086-7a07c7926471',
  3,
  1100.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e1f9cbf6-d0ae-56d4-a086-7a07c7926471',
  4,
  1100.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e1f9cbf6-d0ae-56d4-a086-7a07c7926471',
  5,
  1100.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e1f9cbf6-d0ae-56d4-a086-7a07c7926471',
  6,
  1100.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e1f9cbf6-d0ae-56d4-a086-7a07c7926471',
  7,
  1100.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e1f9cbf6-d0ae-56d4-a086-7a07c7926471',
  8,
  1100.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e1f9cbf6-d0ae-56d4-a086-7a07c7926471',
  9,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e1f9cbf6-d0ae-56d4-a086-7a07c7926471',
  10,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e1f9cbf6-d0ae-56d4-a086-7a07c7926471',
  11,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e1f9cbf6-d0ae-56d4-a086-7a07c7926471',
  12,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '5c1cfbc2-8005-51d2-bf91-7ed1bc1a8f1f',
  'BR-0007',
  'Noren',
  'A.',
  'Lim',
  'Noren A. Lim',
  '0926 995 9046',
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Lim, Noren A.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'b889f334-1c5e-5cbc-9170-6071e528c3b2',
  'LN-0017',
  '5c1cfbc2-8005-51d2-bf91-7ed1bc1a8f1f',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-07-24',
  '2026-10-02',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b889f334-1c5e-5cbc-9170-6071e528c3b2',
  2,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b889f334-1c5e-5cbc-9170-6071e528c3b2',
  3,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b889f334-1c5e-5cbc-9170-6071e528c3b2',
  4,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b889f334-1c5e-5cbc-9170-6071e528c3b2',
  5,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b889f334-1c5e-5cbc-9170-6071e528c3b2',
  6,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b889f334-1c5e-5cbc-9170-6071e528c3b2',
  7,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b889f334-1c5e-5cbc-9170-6071e528c3b2',
  8,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b889f334-1c5e-5cbc-9170-6071e528c3b2',
  9,
  550.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b889f334-1c5e-5cbc-9170-6071e528c3b2',
  10,
  550.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b889f334-1c5e-5cbc-9170-6071e528c3b2',
  11,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b889f334-1c5e-5cbc-9170-6071e528c3b2',
  12,
  550.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'edd42306-840b-5d8a-b30a-c5264cb94c07',
  'LN-0018',
  '5c1cfbc2-8005-51d2-bf91-7ed1bc1a8f1f',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  10000.00,
  1100.00,
  12,
  3,
  '2026-11-06',
  '2026-11-27',
  1100.00,
  13200.00,
  3200.00,
  'active',
  'Ledger fee/extra row: 10000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'edd42306-840b-5d8a-b30a-c5264cb94c07',
  2,
  1100.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'edd42306-840b-5d8a-b30a-c5264cb94c07',
  3,
  1100.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'edd42306-840b-5d8a-b30a-c5264cb94c07',
  4,
  1100.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'edd42306-840b-5d8a-b30a-c5264cb94c07',
  5,
  1100.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'edd42306-840b-5d8a-b30a-c5264cb94c07',
  6,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'edd42306-840b-5d8a-b30a-c5264cb94c07',
  7,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'edd42306-840b-5d8a-b30a-c5264cb94c07',
  8,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'edd42306-840b-5d8a-b30a-c5264cb94c07',
  9,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'edd42306-840b-5d8a-b30a-c5264cb94c07',
  10,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'edd42306-840b-5d8a-b30a-c5264cb94c07',
  11,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'edd42306-840b-5d8a-b30a-c5264cb94c07',
  12,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '9550ea30-6d56-585b-8593-8d2ebfd3e3db',
  'BR-0008',
  'Mayville',
  'G.',
  'Casidad',
  'Mayville G. Casidad',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Casidad, Mayville G.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'a79926ff-79c1-5f34-8b6c-5f161347bb29',
  'LN-0019',
  '9550ea30-6d56-585b-8593-8d2ebfd3e3db',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-07-31',
  '2026-10-09',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a79926ff-79c1-5f34-8b6c-5f161347bb29',
  2,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a79926ff-79c1-5f34-8b6c-5f161347bb29',
  3,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a79926ff-79c1-5f34-8b6c-5f161347bb29',
  4,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a79926ff-79c1-5f34-8b6c-5f161347bb29',
  5,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a79926ff-79c1-5f34-8b6c-5f161347bb29',
  6,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a79926ff-79c1-5f34-8b6c-5f161347bb29',
  7,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a79926ff-79c1-5f34-8b6c-5f161347bb29',
  8,
  550.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a79926ff-79c1-5f34-8b6c-5f161347bb29',
  9,
  550.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a79926ff-79c1-5f34-8b6c-5f161347bb29',
  10,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a79926ff-79c1-5f34-8b6c-5f161347bb29',
  11,
  550.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a79926ff-79c1-5f34-8b6c-5f161347bb29',
  12,
  550.00,
  '2026-10-09'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'b4d4db34-59df-56f0-9585-faf31606e114',
  'LN-0020',
  '9550ea30-6d56-585b-8593-8d2ebfd3e3db',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-10-16',
  '2026-11-27',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b4d4db34-59df-56f0-9585-faf31606e114',
  2,
  550.00,
  '2026-10-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b4d4db34-59df-56f0-9585-faf31606e114',
  3,
  550.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b4d4db34-59df-56f0-9585-faf31606e114',
  4,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b4d4db34-59df-56f0-9585-faf31606e114',
  5,
  550.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b4d4db34-59df-56f0-9585-faf31606e114',
  6,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b4d4db34-59df-56f0-9585-faf31606e114',
  7,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b4d4db34-59df-56f0-9585-faf31606e114',
  8,
  550.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b4d4db34-59df-56f0-9585-faf31606e114',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b4d4db34-59df-56f0-9585-faf31606e114',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b4d4db34-59df-56f0-9585-faf31606e114',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b4d4db34-59df-56f0-9585-faf31606e114',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '773c2098-0725-524a-a87f-1ef7782e59ee',
  'LN-0021',
  '9550ea30-6d56-585b-8593-8d2ebfd3e3db',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '773c2098-0725-524a-a87f-1ef7782e59ee',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '773c2098-0725-524a-a87f-1ef7782e59ee',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '773c2098-0725-524a-a87f-1ef7782e59ee',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'ffb3d964-d4fa-5f7e-9c33-09c29b3aa470',
  'BR-0009',
  'Edna',
  null,
  'Dela Cruz',
  'Edna Dela Cruz',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Dela Cruz, Edna',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '1580ee63-a108-5038-98d4-8e9a6b2a3646',
  'LN-0022',
  'ffb3d964-d4fa-5f7e-9c33-09c29b3aa470',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-07',
  '2026-10-16',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1580ee63-a108-5038-98d4-8e9a6b2a3646',
  2,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1580ee63-a108-5038-98d4-8e9a6b2a3646',
  3,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1580ee63-a108-5038-98d4-8e9a6b2a3646',
  4,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1580ee63-a108-5038-98d4-8e9a6b2a3646',
  5,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1580ee63-a108-5038-98d4-8e9a6b2a3646',
  6,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1580ee63-a108-5038-98d4-8e9a6b2a3646',
  7,
  550.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1580ee63-a108-5038-98d4-8e9a6b2a3646',
  8,
  550.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1580ee63-a108-5038-98d4-8e9a6b2a3646',
  9,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1580ee63-a108-5038-98d4-8e9a6b2a3646',
  10,
  550.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1580ee63-a108-5038-98d4-8e9a6b2a3646',
  11,
  550.00,
  '2026-10-09'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1580ee63-a108-5038-98d4-8e9a6b2a3646',
  12,
  550.00,
  '2026-10-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '0f86c3a4-16f7-5fc1-81bf-6d366efd0470',
  'LN-0023',
  'ffb3d964-d4fa-5f7e-9c33-09c29b3aa470',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  10000.00,
  1100.00,
  12,
  3,
  '2026-10-30',
  '2026-11-27',
  1100.00,
  13200.00,
  3200.00,
  'active',
  'Ledger fee/extra row: 10000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0f86c3a4-16f7-5fc1-81bf-6d366efd0470',
  2,
  1100.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0f86c3a4-16f7-5fc1-81bf-6d366efd0470',
  3,
  1100.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0f86c3a4-16f7-5fc1-81bf-6d366efd0470',
  4,
  1100.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0f86c3a4-16f7-5fc1-81bf-6d366efd0470',
  5,
  1100.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0f86c3a4-16f7-5fc1-81bf-6d366efd0470',
  6,
  1100.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0f86c3a4-16f7-5fc1-81bf-6d366efd0470',
  7,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0f86c3a4-16f7-5fc1-81bf-6d366efd0470',
  8,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0f86c3a4-16f7-5fc1-81bf-6d366efd0470',
  9,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0f86c3a4-16f7-5fc1-81bf-6d366efd0470',
  10,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0f86c3a4-16f7-5fc1-81bf-6d366efd0470',
  11,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0f86c3a4-16f7-5fc1-81bf-6d366efd0470',
  12,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '84b19f71-1adf-5bd0-898b-17ed5aa85f7b',
  'BR-0010',
  'Jeaneeza',
  'Marie',
  'Recalde',
  'Jeaneeza Marie Recalde',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Recalde, Jeaneeza Marie',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'c0487f2d-2b13-55f2-8a66-b5692ae74e3c',
  'LN-0024',
  '84b19f71-1adf-5bd0-898b-17ed5aa85f7b',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-10-16',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c0487f2d-2b13-55f2-8a66-b5692ae74e3c',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c0487f2d-2b13-55f2-8a66-b5692ae74e3c',
  3,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c0487f2d-2b13-55f2-8a66-b5692ae74e3c',
  4,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c0487f2d-2b13-55f2-8a66-b5692ae74e3c',
  5,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c0487f2d-2b13-55f2-8a66-b5692ae74e3c',
  6,
  550.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c0487f2d-2b13-55f2-8a66-b5692ae74e3c',
  7,
  550.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c0487f2d-2b13-55f2-8a66-b5692ae74e3c',
  8,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c0487f2d-2b13-55f2-8a66-b5692ae74e3c',
  9,
  550.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c0487f2d-2b13-55f2-8a66-b5692ae74e3c',
  10,
  550.00,
  '2026-10-09'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c0487f2d-2b13-55f2-8a66-b5692ae74e3c',
  11,
  550.00,
  '2026-10-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c0487f2d-2b13-55f2-8a66-b5692ae74e3c',
  12,
  550.00,
  '2026-09-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '72aa370c-62f6-58cc-80d8-482ac3ca012e',
  'LN-0025',
  '84b19f71-1adf-5bd0-898b-17ed5aa85f7b',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  10000.00,
  1100.00,
  12,
  3,
  '2026-10-23',
  '2026-11-27',
  1100.00,
  13200.00,
  3200.00,
  'active',
  'Ledger fee/extra row: 10000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '72aa370c-62f6-58cc-80d8-482ac3ca012e',
  2,
  1100.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '72aa370c-62f6-58cc-80d8-482ac3ca012e',
  3,
  1100.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '72aa370c-62f6-58cc-80d8-482ac3ca012e',
  4,
  1100.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '72aa370c-62f6-58cc-80d8-482ac3ca012e',
  5,
  1100.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '72aa370c-62f6-58cc-80d8-482ac3ca012e',
  6,
  1100.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '72aa370c-62f6-58cc-80d8-482ac3ca012e',
  7,
  1100.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '72aa370c-62f6-58cc-80d8-482ac3ca012e',
  8,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '72aa370c-62f6-58cc-80d8-482ac3ca012e',
  9,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '72aa370c-62f6-58cc-80d8-482ac3ca012e',
  10,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '72aa370c-62f6-58cc-80d8-482ac3ca012e',
  11,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '72aa370c-62f6-58cc-80d8-482ac3ca012e',
  12,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '04291de6-60ff-5b3f-9da7-d73f18b64fbf',
  'LN-0026',
  '84b19f71-1adf-5bd0-898b-17ed5aa85f7b',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '04291de6-60ff-5b3f-9da7-d73f18b64fbf',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '04291de6-60ff-5b3f-9da7-d73f18b64fbf',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '04291de6-60ff-5b3f-9da7-d73f18b64fbf',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '90a16df3-48c4-52dc-85c0-151a2ff6bcf4',
  'BR-0011',
  'Analiza',
  null,
  'Benting',
  'Analiza Benting',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Benting, Analiza',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '03128304-7e0e-56ee-9bbc-2bbdb626f183',
  'LN-0027',
  '90a16df3-48c4-52dc-85c0-151a2ff6bcf4',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-21',
  '2026-10-30',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '03128304-7e0e-56ee-9bbc-2bbdb626f183',
  2,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '03128304-7e0e-56ee-9bbc-2bbdb626f183',
  3,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '03128304-7e0e-56ee-9bbc-2bbdb626f183',
  4,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '03128304-7e0e-56ee-9bbc-2bbdb626f183',
  5,
  550.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '03128304-7e0e-56ee-9bbc-2bbdb626f183',
  6,
  550.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '03128304-7e0e-56ee-9bbc-2bbdb626f183',
  7,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '03128304-7e0e-56ee-9bbc-2bbdb626f183',
  8,
  550.00,
  '2026-10-03'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '03128304-7e0e-56ee-9bbc-2bbdb626f183',
  9,
  550.00,
  '2026-10-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '03128304-7e0e-56ee-9bbc-2bbdb626f183',
  10,
  550.00,
  '2026-10-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '03128304-7e0e-56ee-9bbc-2bbdb626f183',
  11,
  550.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '03128304-7e0e-56ee-9bbc-2bbdb626f183',
  12,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '15eaa1be-5f92-5bf3-9bb9-a73f89bbe8be',
  'LN-0028',
  '90a16df3-48c4-52dc-85c0-151a2ff6bcf4',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-11-06',
  '2026-11-27',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15eaa1be-5f92-5bf3-9bb9-a73f89bbe8be',
  2,
  550.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15eaa1be-5f92-5bf3-9bb9-a73f89bbe8be',
  3,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15eaa1be-5f92-5bf3-9bb9-a73f89bbe8be',
  4,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15eaa1be-5f92-5bf3-9bb9-a73f89bbe8be',
  5,
  550.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15eaa1be-5f92-5bf3-9bb9-a73f89bbe8be',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15eaa1be-5f92-5bf3-9bb9-a73f89bbe8be',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15eaa1be-5f92-5bf3-9bb9-a73f89bbe8be',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15eaa1be-5f92-5bf3-9bb9-a73f89bbe8be',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15eaa1be-5f92-5bf3-9bb9-a73f89bbe8be',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15eaa1be-5f92-5bf3-9bb9-a73f89bbe8be',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15eaa1be-5f92-5bf3-9bb9-a73f89bbe8be',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'bb381771-e1ca-5c7f-ae46-b58a890dbd8f',
  'BR-0012',
  'Girlie',
  'P',
  'Simon',
  'Girlie P Simon',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Simon, Girlie P,',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'ca495d16-5052-5b49-a6d1-d7a1bce1e931',
  'LN-0029',
  'bb381771-e1ca-5c7f-ae46-b58a890dbd8f',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-10-30',
  '2026-11-27',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ca495d16-5052-5b49-a6d1-d7a1bce1e931',
  2,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ca495d16-5052-5b49-a6d1-d7a1bce1e931',
  3,
  550.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ca495d16-5052-5b49-a6d1-d7a1bce1e931',
  4,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ca495d16-5052-5b49-a6d1-d7a1bce1e931',
  5,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ca495d16-5052-5b49-a6d1-d7a1bce1e931',
  6,
  550.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ca495d16-5052-5b49-a6d1-d7a1bce1e931',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ca495d16-5052-5b49-a6d1-d7a1bce1e931',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ca495d16-5052-5b49-a6d1-d7a1bce1e931',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ca495d16-5052-5b49-a6d1-d7a1bce1e931',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ca495d16-5052-5b49-a6d1-d7a1bce1e931',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ca495d16-5052-5b49-a6d1-d7a1bce1e931',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'd756a9b4-39dd-545d-8720-5ade37ed23e1',
  'BR-0013',
  'Ginalyn',
  'M.',
  'Sisno',
  'Ginalyn M. Sisno',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Sisno, Ginalyn M.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '3b03f7d5-9fba-5c27-8243-7ac30e5ad540',
  'LN-0030',
  'd756a9b4-39dd-545d-8720-5ade37ed23e1',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-10-30',
  '2026-11-27',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3b03f7d5-9fba-5c27-8243-7ac30e5ad540',
  2,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3b03f7d5-9fba-5c27-8243-7ac30e5ad540',
  3,
  550.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3b03f7d5-9fba-5c27-8243-7ac30e5ad540',
  4,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3b03f7d5-9fba-5c27-8243-7ac30e5ad540',
  5,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3b03f7d5-9fba-5c27-8243-7ac30e5ad540',
  6,
  550.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3b03f7d5-9fba-5c27-8243-7ac30e5ad540',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3b03f7d5-9fba-5c27-8243-7ac30e5ad540',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3b03f7d5-9fba-5c27-8243-7ac30e5ad540',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3b03f7d5-9fba-5c27-8243-7ac30e5ad540',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3b03f7d5-9fba-5c27-8243-7ac30e5ad540',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3b03f7d5-9fba-5c27-8243-7ac30e5ad540',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '4efd9c89-bac6-55db-b7b9-b41a5ac46a7d',
  'BR-0014',
  'Margie',
  'O.',
  'Villa',
  'Margie O. Villa',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Villa, Margie O.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '998d9dd9-9afd-543b-a655-a811069ea42d',
  'LN-0031',
  '4efd9c89-bac6-55db-b7b9-b41a5ac46a7d',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-10-30',
  '2026-11-27',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '998d9dd9-9afd-543b-a655-a811069ea42d',
  2,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '998d9dd9-9afd-543b-a655-a811069ea42d',
  3,
  550.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '998d9dd9-9afd-543b-a655-a811069ea42d',
  4,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '998d9dd9-9afd-543b-a655-a811069ea42d',
  5,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '998d9dd9-9afd-543b-a655-a811069ea42d',
  6,
  550.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '998d9dd9-9afd-543b-a655-a811069ea42d',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '998d9dd9-9afd-543b-a655-a811069ea42d',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '998d9dd9-9afd-543b-a655-a811069ea42d',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '998d9dd9-9afd-543b-a655-a811069ea42d',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '998d9dd9-9afd-543b-a655-a811069ea42d',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '998d9dd9-9afd-543b-a655-a811069ea42d',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'e69a9fee-aa86-5e7e-90bd-4e0722c33876',
  'BR-0015',
  'Eduardo',
  'M.',
  'Cornelia',
  'Eduardo M. Cornelia',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Cornelia, Eduardo M.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'cc5e8149-ccd9-5282-9902-b921174d4586',
  'LN-0032',
  'e69a9fee-aa86-5e7e-90bd-4e0722c33876',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc5e8149-ccd9-5282-9902-b921174d4586',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc5e8149-ccd9-5282-9902-b921174d4586',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc5e8149-ccd9-5282-9902-b921174d4586',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc5e8149-ccd9-5282-9902-b921174d4586',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc5e8149-ccd9-5282-9902-b921174d4586',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc5e8149-ccd9-5282-9902-b921174d4586',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc5e8149-ccd9-5282-9902-b921174d4586',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc5e8149-ccd9-5282-9902-b921174d4586',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc5e8149-ccd9-5282-9902-b921174d4586',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc5e8149-ccd9-5282-9902-b921174d4586',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc5e8149-ccd9-5282-9902-b921174d4586',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'd50534a6-d61c-5687-8f49-12edf2d8d530',
  'LN-0033',
  'e69a9fee-aa86-5e7e-90bd-4e0722c33876',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd50534a6-d61c-5687-8f49-12edf2d8d530',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd50534a6-d61c-5687-8f49-12edf2d8d530',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd50534a6-d61c-5687-8f49-12edf2d8d530',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd50534a6-d61c-5687-8f49-12edf2d8d530',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd50534a6-d61c-5687-8f49-12edf2d8d530',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd50534a6-d61c-5687-8f49-12edf2d8d530',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd50534a6-d61c-5687-8f49-12edf2d8d530',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd50534a6-d61c-5687-8f49-12edf2d8d530',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd50534a6-d61c-5687-8f49-12edf2d8d530',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd50534a6-d61c-5687-8f49-12edf2d8d530',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd50534a6-d61c-5687-8f49-12edf2d8d530',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '53adff23-9dec-53f0-9f36-67b48b48c8ea',
  'LN-0034',
  'e69a9fee-aa86-5e7e-90bd-4e0722c33876',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '53adff23-9dec-53f0-9f36-67b48b48c8ea',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '53adff23-9dec-53f0-9f36-67b48b48c8ea',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '53adff23-9dec-53f0-9f36-67b48b48c8ea',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'b812dbfa-1043-5785-9d7f-6465e40cc896',
  'BR-0016',
  'Norma',
  null,
  'Alonte',
  'Norma Alonte',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Alonte, Norma',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '49c6cdd8-0ccd-5d95-81cb-7da97ec89d7b',
  'LN-0035',
  'b812dbfa-1043-5785-9d7f-6465e40cc896',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '49c6cdd8-0ccd-5d95-81cb-7da97ec89d7b',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '49c6cdd8-0ccd-5d95-81cb-7da97ec89d7b',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '49c6cdd8-0ccd-5d95-81cb-7da97ec89d7b',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '49c6cdd8-0ccd-5d95-81cb-7da97ec89d7b',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '49c6cdd8-0ccd-5d95-81cb-7da97ec89d7b',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '49c6cdd8-0ccd-5d95-81cb-7da97ec89d7b',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '49c6cdd8-0ccd-5d95-81cb-7da97ec89d7b',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '49c6cdd8-0ccd-5d95-81cb-7da97ec89d7b',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '49c6cdd8-0ccd-5d95-81cb-7da97ec89d7b',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '49c6cdd8-0ccd-5d95-81cb-7da97ec89d7b',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '49c6cdd8-0ccd-5d95-81cb-7da97ec89d7b',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'a043dd6a-f4b9-5a77-8542-e0c8f5678c6c',
  'LN-0036',
  'b812dbfa-1043-5785-9d7f-6465e40cc896',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a043dd6a-f4b9-5a77-8542-e0c8f5678c6c',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a043dd6a-f4b9-5a77-8542-e0c8f5678c6c',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a043dd6a-f4b9-5a77-8542-e0c8f5678c6c',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a043dd6a-f4b9-5a77-8542-e0c8f5678c6c',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a043dd6a-f4b9-5a77-8542-e0c8f5678c6c',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a043dd6a-f4b9-5a77-8542-e0c8f5678c6c',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a043dd6a-f4b9-5a77-8542-e0c8f5678c6c',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a043dd6a-f4b9-5a77-8542-e0c8f5678c6c',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a043dd6a-f4b9-5a77-8542-e0c8f5678c6c',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a043dd6a-f4b9-5a77-8542-e0c8f5678c6c',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a043dd6a-f4b9-5a77-8542-e0c8f5678c6c',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'e90fb813-43d5-5b60-a065-611ece1096f0',
  'LN-0037',
  'b812dbfa-1043-5785-9d7f-6465e40cc896',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e90fb813-43d5-5b60-a065-611ece1096f0',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e90fb813-43d5-5b60-a065-611ece1096f0',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e90fb813-43d5-5b60-a065-611ece1096f0',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '69f71fe7-4066-5cdf-b9fc-3a5622a5eb59',
  'BR-0017',
  'Juanalyn',
  null,
  'Adera',
  'Juanalyn Adera',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Adera, Juanalyn',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '09c71949-d669-5f9b-804a-343789cd090c',
  'LN-0038',
  '69f71fe7-4066-5cdf-b9fc-3a5622a5eb59',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '09c71949-d669-5f9b-804a-343789cd090c',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '09c71949-d669-5f9b-804a-343789cd090c',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '09c71949-d669-5f9b-804a-343789cd090c',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '09c71949-d669-5f9b-804a-343789cd090c',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '09c71949-d669-5f9b-804a-343789cd090c',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '09c71949-d669-5f9b-804a-343789cd090c',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '09c71949-d669-5f9b-804a-343789cd090c',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '09c71949-d669-5f9b-804a-343789cd090c',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '09c71949-d669-5f9b-804a-343789cd090c',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '09c71949-d669-5f9b-804a-343789cd090c',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '09c71949-d669-5f9b-804a-343789cd090c',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'ef949091-b8f1-5631-82a4-a02597ba0722',
  'LN-0039',
  '69f71fe7-4066-5cdf-b9fc-3a5622a5eb59',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef949091-b8f1-5631-82a4-a02597ba0722',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef949091-b8f1-5631-82a4-a02597ba0722',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef949091-b8f1-5631-82a4-a02597ba0722',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef949091-b8f1-5631-82a4-a02597ba0722',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef949091-b8f1-5631-82a4-a02597ba0722',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef949091-b8f1-5631-82a4-a02597ba0722',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef949091-b8f1-5631-82a4-a02597ba0722',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef949091-b8f1-5631-82a4-a02597ba0722',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef949091-b8f1-5631-82a4-a02597ba0722',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef949091-b8f1-5631-82a4-a02597ba0722',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef949091-b8f1-5631-82a4-a02597ba0722',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'dac05473-b9c2-5a1d-bbdd-a6b0dc03e895',
  'LN-0040',
  '69f71fe7-4066-5cdf-b9fc-3a5622a5eb59',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'dac05473-b9c2-5a1d-bbdd-a6b0dc03e895',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'dac05473-b9c2-5a1d-bbdd-a6b0dc03e895',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'dac05473-b9c2-5a1d-bbdd-a6b0dc03e895',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '9339613d-5d28-5238-8819-f7031fd6a941',
  'BR-0018',
  'Myrna',
  null,
  'Ingalla',
  'Myrna Ingalla',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Ingalla, Myrna',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'c5e9c9e2-29f7-5cc1-a2e6-b9bb7049cc3e',
  'LN-0041',
  '9339613d-5d28-5238-8819-f7031fd6a941',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c5e9c9e2-29f7-5cc1-a2e6-b9bb7049cc3e',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c5e9c9e2-29f7-5cc1-a2e6-b9bb7049cc3e',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c5e9c9e2-29f7-5cc1-a2e6-b9bb7049cc3e',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c5e9c9e2-29f7-5cc1-a2e6-b9bb7049cc3e',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c5e9c9e2-29f7-5cc1-a2e6-b9bb7049cc3e',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c5e9c9e2-29f7-5cc1-a2e6-b9bb7049cc3e',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c5e9c9e2-29f7-5cc1-a2e6-b9bb7049cc3e',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c5e9c9e2-29f7-5cc1-a2e6-b9bb7049cc3e',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c5e9c9e2-29f7-5cc1-a2e6-b9bb7049cc3e',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c5e9c9e2-29f7-5cc1-a2e6-b9bb7049cc3e',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c5e9c9e2-29f7-5cc1-a2e6-b9bb7049cc3e',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '790f1139-98aa-52ed-97f5-17ba3ce8f8d8',
  'LN-0042',
  '9339613d-5d28-5238-8819-f7031fd6a941',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '790f1139-98aa-52ed-97f5-17ba3ce8f8d8',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '790f1139-98aa-52ed-97f5-17ba3ce8f8d8',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '790f1139-98aa-52ed-97f5-17ba3ce8f8d8',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '790f1139-98aa-52ed-97f5-17ba3ce8f8d8',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '790f1139-98aa-52ed-97f5-17ba3ce8f8d8',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '790f1139-98aa-52ed-97f5-17ba3ce8f8d8',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '790f1139-98aa-52ed-97f5-17ba3ce8f8d8',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '790f1139-98aa-52ed-97f5-17ba3ce8f8d8',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '790f1139-98aa-52ed-97f5-17ba3ce8f8d8',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '790f1139-98aa-52ed-97f5-17ba3ce8f8d8',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '790f1139-98aa-52ed-97f5-17ba3ce8f8d8',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'd3e770b9-0b2e-56be-81a3-6dbe2dab9534',
  'LN-0043',
  '9339613d-5d28-5238-8819-f7031fd6a941',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd3e770b9-0b2e-56be-81a3-6dbe2dab9534',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd3e770b9-0b2e-56be-81a3-6dbe2dab9534',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd3e770b9-0b2e-56be-81a3-6dbe2dab9534',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'e735fe6c-6af2-5261-8744-c50653daadc2',
  'BR-0019',
  'Janet',
  null,
  'Chavez',
  'Janet Chavez',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Chavez, Janet',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'e09a7fe5-bc66-5c47-b6ce-fbb443e34de3',
  'LN-0044',
  'e735fe6c-6af2-5261-8744-c50653daadc2',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e09a7fe5-bc66-5c47-b6ce-fbb443e34de3',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e09a7fe5-bc66-5c47-b6ce-fbb443e34de3',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e09a7fe5-bc66-5c47-b6ce-fbb443e34de3',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e09a7fe5-bc66-5c47-b6ce-fbb443e34de3',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e09a7fe5-bc66-5c47-b6ce-fbb443e34de3',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e09a7fe5-bc66-5c47-b6ce-fbb443e34de3',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e09a7fe5-bc66-5c47-b6ce-fbb443e34de3',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e09a7fe5-bc66-5c47-b6ce-fbb443e34de3',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e09a7fe5-bc66-5c47-b6ce-fbb443e34de3',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e09a7fe5-bc66-5c47-b6ce-fbb443e34de3',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e09a7fe5-bc66-5c47-b6ce-fbb443e34de3',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'f123f061-c86e-57e7-9c04-f6aa96aada4b',
  'LN-0045',
  'e735fe6c-6af2-5261-8744-c50653daadc2',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f123f061-c86e-57e7-9c04-f6aa96aada4b',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f123f061-c86e-57e7-9c04-f6aa96aada4b',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f123f061-c86e-57e7-9c04-f6aa96aada4b',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f123f061-c86e-57e7-9c04-f6aa96aada4b',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f123f061-c86e-57e7-9c04-f6aa96aada4b',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f123f061-c86e-57e7-9c04-f6aa96aada4b',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f123f061-c86e-57e7-9c04-f6aa96aada4b',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f123f061-c86e-57e7-9c04-f6aa96aada4b',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f123f061-c86e-57e7-9c04-f6aa96aada4b',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f123f061-c86e-57e7-9c04-f6aa96aada4b',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f123f061-c86e-57e7-9c04-f6aa96aada4b',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'f02d1c3c-b20a-5064-ab5e-934b1a4c57cf',
  'LN-0046',
  'e735fe6c-6af2-5261-8744-c50653daadc2',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f02d1c3c-b20a-5064-ab5e-934b1a4c57cf',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f02d1c3c-b20a-5064-ab5e-934b1a4c57cf',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f02d1c3c-b20a-5064-ab5e-934b1a4c57cf',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '1f2b0f5b-eb07-543a-9d46-548935e785fd',
  'BR-0020',
  'Jenibe',
  'S.',
  'Deimos',
  'Jenibe S. Deimos',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Deimos, Jenibe S.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'b519b976-70c7-5d2c-a25e-daecdc948c52',
  'LN-0047',
  '1f2b0f5b-eb07-543a-9d46-548935e785fd',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b519b976-70c7-5d2c-a25e-daecdc948c52',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b519b976-70c7-5d2c-a25e-daecdc948c52',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b519b976-70c7-5d2c-a25e-daecdc948c52',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b519b976-70c7-5d2c-a25e-daecdc948c52',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b519b976-70c7-5d2c-a25e-daecdc948c52',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b519b976-70c7-5d2c-a25e-daecdc948c52',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b519b976-70c7-5d2c-a25e-daecdc948c52',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b519b976-70c7-5d2c-a25e-daecdc948c52',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b519b976-70c7-5d2c-a25e-daecdc948c52',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b519b976-70c7-5d2c-a25e-daecdc948c52',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b519b976-70c7-5d2c-a25e-daecdc948c52',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '226de514-6a34-5fe5-a20d-5923fa874779',
  'LN-0048',
  '1f2b0f5b-eb07-543a-9d46-548935e785fd',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '226de514-6a34-5fe5-a20d-5923fa874779',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '226de514-6a34-5fe5-a20d-5923fa874779',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '226de514-6a34-5fe5-a20d-5923fa874779',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '226de514-6a34-5fe5-a20d-5923fa874779',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '226de514-6a34-5fe5-a20d-5923fa874779',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '226de514-6a34-5fe5-a20d-5923fa874779',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '226de514-6a34-5fe5-a20d-5923fa874779',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '226de514-6a34-5fe5-a20d-5923fa874779',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '226de514-6a34-5fe5-a20d-5923fa874779',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '226de514-6a34-5fe5-a20d-5923fa874779',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '226de514-6a34-5fe5-a20d-5923fa874779',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'fbdc8e97-29a5-5bbc-a356-8fe30302124d',
  'LN-0049',
  '1f2b0f5b-eb07-543a-9d46-548935e785fd',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fbdc8e97-29a5-5bbc-a356-8fe30302124d',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fbdc8e97-29a5-5bbc-a356-8fe30302124d',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fbdc8e97-29a5-5bbc-a356-8fe30302124d',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '628b0e1a-2b5f-50df-8c86-ea1a305c41d5',
  'BR-0021',
  'Mary',
  'Jane L.',
  'Tumabiene',
  'Mary Jane L. Tumabiene',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Tumabiene, Mary Jane L.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'fc565c5a-1e17-575c-af68-4f2ead6c74fe',
  'LN-0050',
  '628b0e1a-2b5f-50df-8c86-ea1a305c41d5',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fc565c5a-1e17-575c-af68-4f2ead6c74fe',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fc565c5a-1e17-575c-af68-4f2ead6c74fe',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fc565c5a-1e17-575c-af68-4f2ead6c74fe',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fc565c5a-1e17-575c-af68-4f2ead6c74fe',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fc565c5a-1e17-575c-af68-4f2ead6c74fe',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fc565c5a-1e17-575c-af68-4f2ead6c74fe',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fc565c5a-1e17-575c-af68-4f2ead6c74fe',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fc565c5a-1e17-575c-af68-4f2ead6c74fe',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fc565c5a-1e17-575c-af68-4f2ead6c74fe',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fc565c5a-1e17-575c-af68-4f2ead6c74fe',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fc565c5a-1e17-575c-af68-4f2ead6c74fe',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '5231cec9-d1a0-5de6-8f59-ad41a1fcfcd2',
  'LN-0051',
  '628b0e1a-2b5f-50df-8c86-ea1a305c41d5',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5231cec9-d1a0-5de6-8f59-ad41a1fcfcd2',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5231cec9-d1a0-5de6-8f59-ad41a1fcfcd2',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5231cec9-d1a0-5de6-8f59-ad41a1fcfcd2',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5231cec9-d1a0-5de6-8f59-ad41a1fcfcd2',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5231cec9-d1a0-5de6-8f59-ad41a1fcfcd2',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5231cec9-d1a0-5de6-8f59-ad41a1fcfcd2',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5231cec9-d1a0-5de6-8f59-ad41a1fcfcd2',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5231cec9-d1a0-5de6-8f59-ad41a1fcfcd2',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5231cec9-d1a0-5de6-8f59-ad41a1fcfcd2',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5231cec9-d1a0-5de6-8f59-ad41a1fcfcd2',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5231cec9-d1a0-5de6-8f59-ad41a1fcfcd2',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'e0c781ab-4da6-5b14-ab8e-7e61e39225f5',
  'LN-0052',
  '628b0e1a-2b5f-50df-8c86-ea1a305c41d5',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e0c781ab-4da6-5b14-ab8e-7e61e39225f5',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e0c781ab-4da6-5b14-ab8e-7e61e39225f5',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e0c781ab-4da6-5b14-ab8e-7e61e39225f5',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'd01a0cbb-9fc9-5d16-8f34-a69b6af1c761',
  'BR-0022',
  'Lie',
  'Mae Jea R.',
  'Boko',
  'Lie Mae Jea R. Boko',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Boko, Lie Mae Jea R.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '4ce38caa-f60b-5de4-9f90-e76b23a34c28',
  'LN-0053',
  'd01a0cbb-9fc9-5d16-8f34-a69b6af1c761',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4ce38caa-f60b-5de4-9f90-e76b23a34c28',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4ce38caa-f60b-5de4-9f90-e76b23a34c28',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4ce38caa-f60b-5de4-9f90-e76b23a34c28',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4ce38caa-f60b-5de4-9f90-e76b23a34c28',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4ce38caa-f60b-5de4-9f90-e76b23a34c28',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4ce38caa-f60b-5de4-9f90-e76b23a34c28',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4ce38caa-f60b-5de4-9f90-e76b23a34c28',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4ce38caa-f60b-5de4-9f90-e76b23a34c28',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4ce38caa-f60b-5de4-9f90-e76b23a34c28',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4ce38caa-f60b-5de4-9f90-e76b23a34c28',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4ce38caa-f60b-5de4-9f90-e76b23a34c28',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '3611a9b2-19ca-51cc-b859-cf3e433a5540',
  'LN-0054',
  'd01a0cbb-9fc9-5d16-8f34-a69b6af1c761',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3611a9b2-19ca-51cc-b859-cf3e433a5540',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3611a9b2-19ca-51cc-b859-cf3e433a5540',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3611a9b2-19ca-51cc-b859-cf3e433a5540',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3611a9b2-19ca-51cc-b859-cf3e433a5540',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3611a9b2-19ca-51cc-b859-cf3e433a5540',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3611a9b2-19ca-51cc-b859-cf3e433a5540',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3611a9b2-19ca-51cc-b859-cf3e433a5540',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3611a9b2-19ca-51cc-b859-cf3e433a5540',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3611a9b2-19ca-51cc-b859-cf3e433a5540',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3611a9b2-19ca-51cc-b859-cf3e433a5540',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3611a9b2-19ca-51cc-b859-cf3e433a5540',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'e8ab3c79-951f-5e58-accd-9393ca472656',
  'LN-0055',
  'd01a0cbb-9fc9-5d16-8f34-a69b6af1c761',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e8ab3c79-951f-5e58-accd-9393ca472656',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e8ab3c79-951f-5e58-accd-9393ca472656',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e8ab3c79-951f-5e58-accd-9393ca472656',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '2bca9a10-ecdc-563a-9209-41a5b90592b8',
  'BR-0023',
  'Erwilyn',
  'M.',
  'Dela Pena',
  'Erwilyn M. Dela Pena',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Dela Pena, Erwilyn M.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'd4204bc3-7953-5815-bca1-53cd2e45ad40',
  'LN-0056',
  '2bca9a10-ecdc-563a-9209-41a5b90592b8',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd4204bc3-7953-5815-bca1-53cd2e45ad40',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd4204bc3-7953-5815-bca1-53cd2e45ad40',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd4204bc3-7953-5815-bca1-53cd2e45ad40',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd4204bc3-7953-5815-bca1-53cd2e45ad40',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd4204bc3-7953-5815-bca1-53cd2e45ad40',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd4204bc3-7953-5815-bca1-53cd2e45ad40',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd4204bc3-7953-5815-bca1-53cd2e45ad40',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd4204bc3-7953-5815-bca1-53cd2e45ad40',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd4204bc3-7953-5815-bca1-53cd2e45ad40',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd4204bc3-7953-5815-bca1-53cd2e45ad40',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd4204bc3-7953-5815-bca1-53cd2e45ad40',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '7b4ea715-0f39-57da-8ed8-168aa8aea58e',
  'LN-0057',
  '2bca9a10-ecdc-563a-9209-41a5b90592b8',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b4ea715-0f39-57da-8ed8-168aa8aea58e',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b4ea715-0f39-57da-8ed8-168aa8aea58e',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b4ea715-0f39-57da-8ed8-168aa8aea58e',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b4ea715-0f39-57da-8ed8-168aa8aea58e',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b4ea715-0f39-57da-8ed8-168aa8aea58e',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b4ea715-0f39-57da-8ed8-168aa8aea58e',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b4ea715-0f39-57da-8ed8-168aa8aea58e',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b4ea715-0f39-57da-8ed8-168aa8aea58e',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b4ea715-0f39-57da-8ed8-168aa8aea58e',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b4ea715-0f39-57da-8ed8-168aa8aea58e',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b4ea715-0f39-57da-8ed8-168aa8aea58e',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '64fb5af9-56c4-5649-a4ee-a51f3004ce9b',
  'LN-0058',
  '2bca9a10-ecdc-563a-9209-41a5b90592b8',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '64fb5af9-56c4-5649-a4ee-a51f3004ce9b',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '64fb5af9-56c4-5649-a4ee-a51f3004ce9b',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '64fb5af9-56c4-5649-a4ee-a51f3004ce9b',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '2de4b6dc-21e4-54c0-b6d0-0f566fda46b0',
  'BR-0024',
  'Ma.',
  'Stella D.',
  'Montano',
  'Ma. Stella D. Montano',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Montano, Ma. Stella D.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'eed46632-8628-5d52-aa5f-646d14e652af',
  'LN-0059',
  '2de4b6dc-21e4-54c0-b6d0-0f566fda46b0',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'eed46632-8628-5d52-aa5f-646d14e652af',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'eed46632-8628-5d52-aa5f-646d14e652af',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'eed46632-8628-5d52-aa5f-646d14e652af',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'eed46632-8628-5d52-aa5f-646d14e652af',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'eed46632-8628-5d52-aa5f-646d14e652af',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'eed46632-8628-5d52-aa5f-646d14e652af',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'eed46632-8628-5d52-aa5f-646d14e652af',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'eed46632-8628-5d52-aa5f-646d14e652af',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'eed46632-8628-5d52-aa5f-646d14e652af',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'eed46632-8628-5d52-aa5f-646d14e652af',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'eed46632-8628-5d52-aa5f-646d14e652af',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'f9eebe6d-b613-5131-959c-fde3f3f3c368',
  'LN-0060',
  '2de4b6dc-21e4-54c0-b6d0-0f566fda46b0',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f9eebe6d-b613-5131-959c-fde3f3f3c368',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f9eebe6d-b613-5131-959c-fde3f3f3c368',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f9eebe6d-b613-5131-959c-fde3f3f3c368',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f9eebe6d-b613-5131-959c-fde3f3f3c368',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f9eebe6d-b613-5131-959c-fde3f3f3c368',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f9eebe6d-b613-5131-959c-fde3f3f3c368',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f9eebe6d-b613-5131-959c-fde3f3f3c368',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f9eebe6d-b613-5131-959c-fde3f3f3c368',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f9eebe6d-b613-5131-959c-fde3f3f3c368',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f9eebe6d-b613-5131-959c-fde3f3f3c368',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f9eebe6d-b613-5131-959c-fde3f3f3c368',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '05f2ff9e-1d39-5482-97a7-83adecfc18bd',
  'LN-0061',
  '2de4b6dc-21e4-54c0-b6d0-0f566fda46b0',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '05f2ff9e-1d39-5482-97a7-83adecfc18bd',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '05f2ff9e-1d39-5482-97a7-83adecfc18bd',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '05f2ff9e-1d39-5482-97a7-83adecfc18bd',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '076439ff-b09b-53a5-a197-532bd8a870a4',
  'BR-0025',
  'John',
  'W.',
  'Soledad',
  'John W. Soledad',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Soledad, John W.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '9c771ca2-6552-5748-873a-69567a9d7030',
  'LN-0062',
  '076439ff-b09b-53a5-a197-532bd8a870a4',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-07-02',
  '2026-09-15',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9c771ca2-6552-5748-873a-69567a9d7030',
  2,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9c771ca2-6552-5748-873a-69567a9d7030',
  3,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9c771ca2-6552-5748-873a-69567a9d7030',
  4,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9c771ca2-6552-5748-873a-69567a9d7030',
  5,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9c771ca2-6552-5748-873a-69567a9d7030',
  6,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9c771ca2-6552-5748-873a-69567a9d7030',
  7,
  550.00,
  '2026-08-08'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9c771ca2-6552-5748-873a-69567a9d7030',
  8,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9c771ca2-6552-5748-873a-69567a9d7030',
  9,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9c771ca2-6552-5748-873a-69567a9d7030',
  10,
  550.00,
  '2026-08-29'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9c771ca2-6552-5748-873a-69567a9d7030',
  11,
  550.00,
  '2026-09-08'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9c771ca2-6552-5748-873a-69567a9d7030',
  12,
  550.00,
  '2026-09-15'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '00317869-7ea6-5aa3-a247-0f4c0fc0cc45',
  'LN-0063',
  '076439ff-b09b-53a5-a197-532bd8a870a4',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-09-26',
  '2026-11-20',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '00317869-7ea6-5aa3-a247-0f4c0fc0cc45',
  2,
  550.00,
  '2026-09-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '00317869-7ea6-5aa3-a247-0f4c0fc0cc45',
  3,
  550.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '00317869-7ea6-5aa3-a247-0f4c0fc0cc45',
  4,
  550.00,
  '2026-10-09'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '00317869-7ea6-5aa3-a247-0f4c0fc0cc45',
  5,
  550.00,
  '2026-10-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '00317869-7ea6-5aa3-a247-0f4c0fc0cc45',
  6,
  550.00,
  '2026-10-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '00317869-7ea6-5aa3-a247-0f4c0fc0cc45',
  7,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '00317869-7ea6-5aa3-a247-0f4c0fc0cc45',
  8,
  550.00,
  '2026-11-08'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '00317869-7ea6-5aa3-a247-0f4c0fc0cc45',
  9,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '00317869-7ea6-5aa3-a247-0f4c0fc0cc45',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '00317869-7ea6-5aa3-a247-0f4c0fc0cc45',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '00317869-7ea6-5aa3-a247-0f4c0fc0cc45',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '5cfa9387-ee00-57ee-8b46-e9c99b9281e4',
  'LN-0064',
  '076439ff-b09b-53a5-a197-532bd8a870a4',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5cfa9387-ee00-57ee-8b46-e9c99b9281e4',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5cfa9387-ee00-57ee-8b46-e9c99b9281e4',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5cfa9387-ee00-57ee-8b46-e9c99b9281e4',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '81f15bc0-3921-5152-b055-fa3d7d70b0a3',
  'BR-0026',
  'Gerald',
  'A.',
  'Soltron',
  'Gerald A. Soltron',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Soltron, Gerald A.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'b0edf9bc-43f8-53ac-9d69-d3d34042714c',
  'LN-0065',
  '81f15bc0-3921-5152-b055-fa3d7d70b0a3',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b0edf9bc-43f8-53ac-9d69-d3d34042714c',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b0edf9bc-43f8-53ac-9d69-d3d34042714c',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b0edf9bc-43f8-53ac-9d69-d3d34042714c',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b0edf9bc-43f8-53ac-9d69-d3d34042714c',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b0edf9bc-43f8-53ac-9d69-d3d34042714c',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b0edf9bc-43f8-53ac-9d69-d3d34042714c',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b0edf9bc-43f8-53ac-9d69-d3d34042714c',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b0edf9bc-43f8-53ac-9d69-d3d34042714c',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b0edf9bc-43f8-53ac-9d69-d3d34042714c',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b0edf9bc-43f8-53ac-9d69-d3d34042714c',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b0edf9bc-43f8-53ac-9d69-d3d34042714c',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '29f117dc-baf5-507d-91bb-1b479b554e5f',
  'LN-0066',
  '81f15bc0-3921-5152-b055-fa3d7d70b0a3',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '29f117dc-baf5-507d-91bb-1b479b554e5f',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '29f117dc-baf5-507d-91bb-1b479b554e5f',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '29f117dc-baf5-507d-91bb-1b479b554e5f',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '29f117dc-baf5-507d-91bb-1b479b554e5f',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '29f117dc-baf5-507d-91bb-1b479b554e5f',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '29f117dc-baf5-507d-91bb-1b479b554e5f',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '29f117dc-baf5-507d-91bb-1b479b554e5f',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '29f117dc-baf5-507d-91bb-1b479b554e5f',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '29f117dc-baf5-507d-91bb-1b479b554e5f',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '29f117dc-baf5-507d-91bb-1b479b554e5f',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '29f117dc-baf5-507d-91bb-1b479b554e5f',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '0a3f7c25-8bf9-5f5f-b03e-2c8764bb8977',
  'LN-0067',
  '81f15bc0-3921-5152-b055-fa3d7d70b0a3',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0a3f7c25-8bf9-5f5f-b03e-2c8764bb8977',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0a3f7c25-8bf9-5f5f-b03e-2c8764bb8977',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0a3f7c25-8bf9-5f5f-b03e-2c8764bb8977',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'd772963e-57b1-545f-a6db-fc7c3b9e7f16',
  'BR-0027',
  'Dedit',
  null,
  'Sante',
  'Dedit Sante',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Sante, Dedit',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '6bbdd538-348c-5cc5-bb74-573d1a3739bd',
  'LN-0068',
  'd772963e-57b1-545f-a6db-fc7c3b9e7f16',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6bbdd538-348c-5cc5-bb74-573d1a3739bd',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6bbdd538-348c-5cc5-bb74-573d1a3739bd',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6bbdd538-348c-5cc5-bb74-573d1a3739bd',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6bbdd538-348c-5cc5-bb74-573d1a3739bd',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6bbdd538-348c-5cc5-bb74-573d1a3739bd',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6bbdd538-348c-5cc5-bb74-573d1a3739bd',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6bbdd538-348c-5cc5-bb74-573d1a3739bd',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6bbdd538-348c-5cc5-bb74-573d1a3739bd',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6bbdd538-348c-5cc5-bb74-573d1a3739bd',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6bbdd538-348c-5cc5-bb74-573d1a3739bd',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6bbdd538-348c-5cc5-bb74-573d1a3739bd',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'f3d3f4c5-f2a7-5496-9784-6d0af4a5cabd',
  'LN-0069',
  'd772963e-57b1-545f-a6db-fc7c3b9e7f16',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f3d3f4c5-f2a7-5496-9784-6d0af4a5cabd',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f3d3f4c5-f2a7-5496-9784-6d0af4a5cabd',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f3d3f4c5-f2a7-5496-9784-6d0af4a5cabd',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f3d3f4c5-f2a7-5496-9784-6d0af4a5cabd',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f3d3f4c5-f2a7-5496-9784-6d0af4a5cabd',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f3d3f4c5-f2a7-5496-9784-6d0af4a5cabd',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f3d3f4c5-f2a7-5496-9784-6d0af4a5cabd',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f3d3f4c5-f2a7-5496-9784-6d0af4a5cabd',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f3d3f4c5-f2a7-5496-9784-6d0af4a5cabd',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f3d3f4c5-f2a7-5496-9784-6d0af4a5cabd',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f3d3f4c5-f2a7-5496-9784-6d0af4a5cabd',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '4e7855a8-b8e5-55fd-9741-9a0ce99ac4b2',
  'LN-0070',
  'd772963e-57b1-545f-a6db-fc7c3b9e7f16',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4e7855a8-b8e5-55fd-9741-9a0ce99ac4b2',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4e7855a8-b8e5-55fd-9741-9a0ce99ac4b2',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4e7855a8-b8e5-55fd-9741-9a0ce99ac4b2',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'ea80e999-9b8e-5d31-8820-350266204c05',
  'BR-0028',
  'Sunny',
  'Lita',
  'Brodit',
  'Sunny Lita Brodit',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Brodit, Sunny Lita',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '9d381030-b36b-539c-8881-cfbe90118910',
  'LN-0071',
  'ea80e999-9b8e-5d31-8820-350266204c05',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-07-02',
  '2026-09-04',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9d381030-b36b-539c-8881-cfbe90118910',
  2,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9d381030-b36b-539c-8881-cfbe90118910',
  3,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9d381030-b36b-539c-8881-cfbe90118910',
  4,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9d381030-b36b-539c-8881-cfbe90118910',
  5,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9d381030-b36b-539c-8881-cfbe90118910',
  6,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9d381030-b36b-539c-8881-cfbe90118910',
  7,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9d381030-b36b-539c-8881-cfbe90118910',
  8,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9d381030-b36b-539c-8881-cfbe90118910',
  9,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9d381030-b36b-539c-8881-cfbe90118910',
  10,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9d381030-b36b-539c-8881-cfbe90118910',
  11,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9d381030-b36b-539c-8881-cfbe90118910',
  12,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'efb0bdba-b17f-50bf-89b8-9e0e7758c0be',
  'LN-0072',
  'ea80e999-9b8e-5d31-8820-350266204c05',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  10000.00,
  1100.00,
  12,
  3,
  '2026-09-11',
  '2026-11-20',
  1100.00,
  13200.00,
  3200.00,
  'active',
  'Ledger fee/extra row: 10000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'efb0bdba-b17f-50bf-89b8-9e0e7758c0be',
  2,
  1100.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'efb0bdba-b17f-50bf-89b8-9e0e7758c0be',
  3,
  1100.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'efb0bdba-b17f-50bf-89b8-9e0e7758c0be',
  4,
  1100.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'efb0bdba-b17f-50bf-89b8-9e0e7758c0be',
  5,
  1100.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'efb0bdba-b17f-50bf-89b8-9e0e7758c0be',
  6,
  1100.00,
  '2026-10-09'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'efb0bdba-b17f-50bf-89b8-9e0e7758c0be',
  7,
  1100.00,
  '2026-10-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'efb0bdba-b17f-50bf-89b8-9e0e7758c0be',
  8,
  1100.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'efb0bdba-b17f-50bf-89b8-9e0e7758c0be',
  9,
  1100.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'efb0bdba-b17f-50bf-89b8-9e0e7758c0be',
  10,
  1100.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'efb0bdba-b17f-50bf-89b8-9e0e7758c0be',
  11,
  1100.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'efb0bdba-b17f-50bf-89b8-9e0e7758c0be',
  12,
  1100.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'cc07d4d1-7b5d-5e82-8b2d-8eb9b5e6ce11',
  'LN-0073',
  'ea80e999-9b8e-5d31-8820-350266204c05',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  10000.00,
  1100.00,
  12,
  3,
  null,
  null,
  9900.00,
  13200.00,
  3200.00,
  'active',
  'Ledger fee/extra row: 10000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc07d4d1-7b5d-5e82-8b2d-8eb9b5e6ce11',
  2,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc07d4d1-7b5d-5e82-8b2d-8eb9b5e6ce11',
  3,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc07d4d1-7b5d-5e82-8b2d-8eb9b5e6ce11',
  4,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '39bec12a-3467-5373-b7a8-48fa51434876',
  'BR-0029',
  'Dulcesima',
  null,
  'Flores',
  'Dulcesima Flores',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Flores, Dulcesima',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '797252df-948a-55d1-ba1a-d0fedc37abdf',
  'LN-0074',
  '39bec12a-3467-5373-b7a8-48fa51434876',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '797252df-948a-55d1-ba1a-d0fedc37abdf',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '797252df-948a-55d1-ba1a-d0fedc37abdf',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '797252df-948a-55d1-ba1a-d0fedc37abdf',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '797252df-948a-55d1-ba1a-d0fedc37abdf',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '797252df-948a-55d1-ba1a-d0fedc37abdf',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '797252df-948a-55d1-ba1a-d0fedc37abdf',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '797252df-948a-55d1-ba1a-d0fedc37abdf',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '797252df-948a-55d1-ba1a-d0fedc37abdf',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '797252df-948a-55d1-ba1a-d0fedc37abdf',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '797252df-948a-55d1-ba1a-d0fedc37abdf',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '797252df-948a-55d1-ba1a-d0fedc37abdf',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'fe2f9dfe-35c5-5aef-8699-1f4b5f082f93',
  'LN-0075',
  '39bec12a-3467-5373-b7a8-48fa51434876',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fe2f9dfe-35c5-5aef-8699-1f4b5f082f93',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fe2f9dfe-35c5-5aef-8699-1f4b5f082f93',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fe2f9dfe-35c5-5aef-8699-1f4b5f082f93',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fe2f9dfe-35c5-5aef-8699-1f4b5f082f93',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fe2f9dfe-35c5-5aef-8699-1f4b5f082f93',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fe2f9dfe-35c5-5aef-8699-1f4b5f082f93',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fe2f9dfe-35c5-5aef-8699-1f4b5f082f93',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fe2f9dfe-35c5-5aef-8699-1f4b5f082f93',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fe2f9dfe-35c5-5aef-8699-1f4b5f082f93',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fe2f9dfe-35c5-5aef-8699-1f4b5f082f93',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fe2f9dfe-35c5-5aef-8699-1f4b5f082f93',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '6ae0941f-1067-579d-885a-190db911283d',
  'LN-0076',
  '39bec12a-3467-5373-b7a8-48fa51434876',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6ae0941f-1067-579d-885a-190db911283d',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6ae0941f-1067-579d-885a-190db911283d',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6ae0941f-1067-579d-885a-190db911283d',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'c992a880-bd58-5761-8f46-7d8a119a874c',
  'BR-0030',
  'Marilyn',
  'G.',
  'Bueno',
  'Marilyn G. Bueno',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Bueno, Marilyn G.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '6fe657be-1226-57f7-b395-c97fa3110dcf',
  'LN-0077',
  'c992a880-bd58-5761-8f46-7d8a119a874c',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6fe657be-1226-57f7-b395-c97fa3110dcf',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6fe657be-1226-57f7-b395-c97fa3110dcf',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6fe657be-1226-57f7-b395-c97fa3110dcf',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6fe657be-1226-57f7-b395-c97fa3110dcf',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6fe657be-1226-57f7-b395-c97fa3110dcf',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6fe657be-1226-57f7-b395-c97fa3110dcf',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6fe657be-1226-57f7-b395-c97fa3110dcf',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6fe657be-1226-57f7-b395-c97fa3110dcf',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6fe657be-1226-57f7-b395-c97fa3110dcf',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6fe657be-1226-57f7-b395-c97fa3110dcf',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6fe657be-1226-57f7-b395-c97fa3110dcf',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'a828d1c3-70ee-5226-8629-0cb5c15796d6',
  'LN-0078',
  'c992a880-bd58-5761-8f46-7d8a119a874c',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a828d1c3-70ee-5226-8629-0cb5c15796d6',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a828d1c3-70ee-5226-8629-0cb5c15796d6',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a828d1c3-70ee-5226-8629-0cb5c15796d6',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a828d1c3-70ee-5226-8629-0cb5c15796d6',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a828d1c3-70ee-5226-8629-0cb5c15796d6',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a828d1c3-70ee-5226-8629-0cb5c15796d6',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a828d1c3-70ee-5226-8629-0cb5c15796d6',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a828d1c3-70ee-5226-8629-0cb5c15796d6',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a828d1c3-70ee-5226-8629-0cb5c15796d6',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a828d1c3-70ee-5226-8629-0cb5c15796d6',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a828d1c3-70ee-5226-8629-0cb5c15796d6',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '624044b0-a411-530a-ad3b-c637366cba54',
  'LN-0079',
  'c992a880-bd58-5761-8f46-7d8a119a874c',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '624044b0-a411-530a-ad3b-c637366cba54',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '624044b0-a411-530a-ad3b-c637366cba54',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '624044b0-a411-530a-ad3b-c637366cba54',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'cf4eebe2-6ca9-5180-8c9e-bda70c4b0713',
  'BR-0031',
  'Luisa',
  'P.',
  'Cornelia',
  'Luisa P. Cornelia',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Cornelia, Luisa P.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'a443ec7a-65d1-5605-a7d5-346965e51230',
  'LN-0080',
  'cf4eebe2-6ca9-5180-8c9e-bda70c4b0713',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a443ec7a-65d1-5605-a7d5-346965e51230',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a443ec7a-65d1-5605-a7d5-346965e51230',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a443ec7a-65d1-5605-a7d5-346965e51230',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a443ec7a-65d1-5605-a7d5-346965e51230',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a443ec7a-65d1-5605-a7d5-346965e51230',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a443ec7a-65d1-5605-a7d5-346965e51230',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a443ec7a-65d1-5605-a7d5-346965e51230',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a443ec7a-65d1-5605-a7d5-346965e51230',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a443ec7a-65d1-5605-a7d5-346965e51230',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a443ec7a-65d1-5605-a7d5-346965e51230',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a443ec7a-65d1-5605-a7d5-346965e51230',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'e707eee3-a6ea-5507-badf-df653afac76b',
  'LN-0081',
  'cf4eebe2-6ca9-5180-8c9e-bda70c4b0713',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-21',
  '2026-09-11',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e707eee3-a6ea-5507-badf-df653afac76b',
  2,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e707eee3-a6ea-5507-badf-df653afac76b',
  3,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e707eee3-a6ea-5507-badf-df653afac76b',
  4,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e707eee3-a6ea-5507-badf-df653afac76b',
  5,
  550.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e707eee3-a6ea-5507-badf-df653afac76b',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e707eee3-a6ea-5507-badf-df653afac76b',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e707eee3-a6ea-5507-badf-df653afac76b',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e707eee3-a6ea-5507-badf-df653afac76b',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e707eee3-a6ea-5507-badf-df653afac76b',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e707eee3-a6ea-5507-badf-df653afac76b',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e707eee3-a6ea-5507-badf-df653afac76b',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '87dcf44e-8a6a-5aea-9b7a-5b87bde2540d',
  'BR-0032',
  'Mary',
  'Ann H.',
  'Escanillan',
  'Mary Ann H. Escanillan',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Escanillan, Mary Ann H.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'df0f74eb-0ea2-5c71-bd0b-f9c8e410fa5d',
  'LN-0082',
  '87dcf44e-8a6a-5aea-9b7a-5b87bde2540d',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-11-13',
  '2026-11-27',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'df0f74eb-0ea2-5c71-bd0b-f9c8e410fa5d',
  2,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'df0f74eb-0ea2-5c71-bd0b-f9c8e410fa5d',
  3,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'df0f74eb-0ea2-5c71-bd0b-f9c8e410fa5d',
  4,
  550.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'df0f74eb-0ea2-5c71-bd0b-f9c8e410fa5d',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'df0f74eb-0ea2-5c71-bd0b-f9c8e410fa5d',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'df0f74eb-0ea2-5c71-bd0b-f9c8e410fa5d',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'df0f74eb-0ea2-5c71-bd0b-f9c8e410fa5d',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'df0f74eb-0ea2-5c71-bd0b-f9c8e410fa5d',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'df0f74eb-0ea2-5c71-bd0b-f9c8e410fa5d',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'df0f74eb-0ea2-5c71-bd0b-f9c8e410fa5d',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'df0f74eb-0ea2-5c71-bd0b-f9c8e410fa5d',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '7b2fe6c0-0322-54a9-b9ec-abce0ace1492',
  'BR-0033',
  'Ermie',
  'S.',
  'Apawan',
  'Ermie S. Apawan',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Apawan, Ermie S.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '8a01dead-11fb-5266-8e34-94564f7ab3ea',
  'LN-0083',
  '7b2fe6c0-0322-54a9-b9ec-abce0ace1492',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-11-13',
  '2026-11-27',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8a01dead-11fb-5266-8e34-94564f7ab3ea',
  2,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8a01dead-11fb-5266-8e34-94564f7ab3ea',
  3,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8a01dead-11fb-5266-8e34-94564f7ab3ea',
  4,
  550.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8a01dead-11fb-5266-8e34-94564f7ab3ea',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8a01dead-11fb-5266-8e34-94564f7ab3ea',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8a01dead-11fb-5266-8e34-94564f7ab3ea',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8a01dead-11fb-5266-8e34-94564f7ab3ea',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8a01dead-11fb-5266-8e34-94564f7ab3ea',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8a01dead-11fb-5266-8e34-94564f7ab3ea',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8a01dead-11fb-5266-8e34-94564f7ab3ea',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8a01dead-11fb-5266-8e34-94564f7ab3ea',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'b15c9c41-d817-5424-b9ce-2d4e1bfdcece',
  'BR-0034',
  'Cecile',
  'A.',
  'Malabo',
  'Cecile A. Malabo',
  '0953 957 3320',
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Malabo, Cecile A.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'b882733c-9d3d-528b-b492-e0dd8206a5dc',
  'LN-0084',
  'b15c9c41-d817-5424-b9ce-2d4e1bfdcece',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b882733c-9d3d-528b-b492-e0dd8206a5dc',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b882733c-9d3d-528b-b492-e0dd8206a5dc',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b882733c-9d3d-528b-b492-e0dd8206a5dc',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b882733c-9d3d-528b-b492-e0dd8206a5dc',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b882733c-9d3d-528b-b492-e0dd8206a5dc',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b882733c-9d3d-528b-b492-e0dd8206a5dc',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b882733c-9d3d-528b-b492-e0dd8206a5dc',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b882733c-9d3d-528b-b492-e0dd8206a5dc',
  9,
  550.00,
  '2026-08-03'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b882733c-9d3d-528b-b492-e0dd8206a5dc',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b882733c-9d3d-528b-b492-e0dd8206a5dc',
  11,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b882733c-9d3d-528b-b492-e0dd8206a5dc',
  12,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '159b34b8-5fad-553c-95c8-c3cb02bda712',
  'LN-0085',
  'b15c9c41-d817-5424-b9ce-2d4e1bfdcece',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  1350.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '159b34b8-5fad-553c-95c8-c3cb02bda712',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '159b34b8-5fad-553c-95c8-c3cb02bda712',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '159b34b8-5fad-553c-95c8-c3cb02bda712',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '159b34b8-5fad-553c-95c8-c3cb02bda712',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '159b34b8-5fad-553c-95c8-c3cb02bda712',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '159b34b8-5fad-553c-95c8-c3cb02bda712',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '159b34b8-5fad-553c-95c8-c3cb02bda712',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '159b34b8-5fad-553c-95c8-c3cb02bda712',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '159b34b8-5fad-553c-95c8-c3cb02bda712',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '159b34b8-5fad-553c-95c8-c3cb02bda712',
  12,
  300.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'a72be3cd-bfdf-59ee-97e8-2f2b4ffcdb8b',
  'BR-0035',
  'Justo',
  'M.',
  'Pabalan',
  'Justo M. Pabalan',
  '0906 894 2878',
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Pabalan, Justo M.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '3af90b52-f29e-577f-9b7c-2b116e665234',
  'LN-0086',
  'a72be3cd-bfdf-59ee-97e8-2f2b4ffcdb8b',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-10-23',
  '2026-11-27',
  3300.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3af90b52-f29e-577f-9b7c-2b116e665234',
  2,
  550.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3af90b52-f29e-577f-9b7c-2b116e665234',
  3,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3af90b52-f29e-577f-9b7c-2b116e665234',
  4,
  550.00,
  '2026-11-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3af90b52-f29e-577f-9b7c-2b116e665234',
  5,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3af90b52-f29e-577f-9b7c-2b116e665234',
  6,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3af90b52-f29e-577f-9b7c-2b116e665234',
  7,
  550.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  'eb2f0e9f-fabf-5f80-802f-e09f4090a418',
  'BR-0036',
  'Edgar',
  'B.',
  'Dela Cruz',
  'Edgar B. Dela Cruz',
  '0953 703 7404',
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Dela Cruz, Edgar B.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '5a1a869b-84ce-55a6-8b94-d8e04ae801f9',
  'LN-0087',
  'eb2f0e9f-fabf-5f80-802f-e09f4090a418',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-06-12',
  '2026-08-07',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5a1a869b-84ce-55a6-8b94-d8e04ae801f9',
  2,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5a1a869b-84ce-55a6-8b94-d8e04ae801f9',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5a1a869b-84ce-55a6-8b94-d8e04ae801f9',
  4,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5a1a869b-84ce-55a6-8b94-d8e04ae801f9',
  5,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5a1a869b-84ce-55a6-8b94-d8e04ae801f9',
  6,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5a1a869b-84ce-55a6-8b94-d8e04ae801f9',
  7,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5a1a869b-84ce-55a6-8b94-d8e04ae801f9',
  8,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5a1a869b-84ce-55a6-8b94-d8e04ae801f9',
  9,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5a1a869b-84ce-55a6-8b94-d8e04ae801f9',
  10,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5a1a869b-84ce-55a6-8b94-d8e04ae801f9',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5a1a869b-84ce-55a6-8b94-d8e04ae801f9',
  12,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '36d2e999-31e2-5368-a266-980d61b58097',
  'LN-0088',
  'eb2f0e9f-fabf-5f80-802f-e09f4090a418',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '36d2e999-31e2-5368-a266-980d61b58097',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '36d2e999-31e2-5368-a266-980d61b58097',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '36d2e999-31e2-5368-a266-980d61b58097',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '36d2e999-31e2-5368-a266-980d61b58097',
  5,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '36d2e999-31e2-5368-a266-980d61b58097',
  6,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '36d2e999-31e2-5368-a266-980d61b58097',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '36d2e999-31e2-5368-a266-980d61b58097',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '36d2e999-31e2-5368-a266-980d61b58097',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '36d2e999-31e2-5368-a266-980d61b58097',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '36d2e999-31e2-5368-a266-980d61b58097',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '36d2e999-31e2-5368-a266-980d61b58097',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'de2eaca4-7d42-5cc8-a303-19b95c4be16b',
  'LN-0089',
  'eb2f0e9f-fabf-5f80-802f-e09f4090a418',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  550.00,
  12,
  3,
  null,
  null,
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'de2eaca4-7d42-5cc8-a303-19b95c4be16b',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'de2eaca4-7d42-5cc8-a303-19b95c4be16b',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'de2eaca4-7d42-5cc8-a303-19b95c4be16b',
  4,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '63f7be51-883e-5240-a3fd-75525c64db9c',
  'BR-0037',
  'Janet',
  'B.',
  'Remegio',
  'Janet B. Remegio',
  null,
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Remegio, Janet B.',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'db1cd7e6-c9f0-59d7-8aa0-110f8f397a7f',
  'LN-0090',
  '63f7be51-883e-5240-a3fd-75525c64db9c',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-09-25',
  '2026-11-27',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'db1cd7e6-c9f0-59d7-8aa0-110f8f397a7f',
  2,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'db1cd7e6-c9f0-59d7-8aa0-110f8f397a7f',
  3,
  550.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'db1cd7e6-c9f0-59d7-8aa0-110f8f397a7f',
  4,
  550.00,
  '2026-10-09'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'db1cd7e6-c9f0-59d7-8aa0-110f8f397a7f',
  5,
  550.00,
  '2026-10-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'db1cd7e6-c9f0-59d7-8aa0-110f8f397a7f',
  6,
  550.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'db1cd7e6-c9f0-59d7-8aa0-110f8f397a7f',
  7,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'db1cd7e6-c9f0-59d7-8aa0-110f8f397a7f',
  8,
  550.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'db1cd7e6-c9f0-59d7-8aa0-110f8f397a7f',
  9,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'db1cd7e6-c9f0-59d7-8aa0-110f8f397a7f',
  10,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'db1cd7e6-c9f0-59d7-8aa0-110f8f397a7f',
  11,
  550.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'db1cd7e6-c9f0-59d7-8aa0-110f8f397a7f',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '8c1302d1-3c8f-58bd-84ce-8b0fb6e4f1d0',
  'BR-0038',
  'Gracella',
  null,
  'Nopueto',
  'Gracella Nopueto',
  '0955 335 0681',
  '92f46de4-74bb-5856-a6da-454155adc961',
  'active',
  'Nopueto, Gracella',
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '1f24dad9-7681-5f29-bf56-752fe2388c63',
  'LN-0091',
  '8c1302d1-3c8f-58bd-84ce-8b0fb6e4f1d0',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-10-23',
  '2026-11-27',
  550.00,
  6600.00,
  1600.00,
  'active',
  'Ledger fee/extra row: 5000.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1f24dad9-7681-5f29-bf56-752fe2388c63',
  2,
  550.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1f24dad9-7681-5f29-bf56-752fe2388c63',
  3,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1f24dad9-7681-5f29-bf56-752fe2388c63',
  4,
  550.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1f24dad9-7681-5f29-bf56-752fe2388c63',
  5,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1f24dad9-7681-5f29-bf56-752fe2388c63',
  6,
  550.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1f24dad9-7681-5f29-bf56-752fe2388c63',
  7,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1f24dad9-7681-5f29-bf56-752fe2388c63',
  8,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1f24dad9-7681-5f29-bf56-752fe2388c63',
  9,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1f24dad9-7681-5f29-bf56-752fe2388c63',
  10,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1f24dad9-7681-5f29-bf56-752fe2388c63',
  11,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '1f24dad9-7681-5f29-bf56-752fe2388c63',
  12,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;


-- Seed summary: borrowers=38, loans=91, payments=823
commit;