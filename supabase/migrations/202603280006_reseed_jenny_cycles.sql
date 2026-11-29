-- Reseed Jenny Pasikaran portfolio with corrected Excel cycle parsing
-- Cycle boxes: first box = original 3-month account, later boxes = renewals
begin;

-- Clear previous Jenny seed rows
delete from public.loan_payments
where loan_id in (
  select id from public.loans where collector_id = '92f46de4-74bb-5856-a6da-454155adc961'
);

delete from public.loans where collector_id = '92f46de4-74bb-5856-a6da-454155adc961';
delete from public.borrowers where collector_id = '92f46de4-74bb-5856-a6da-454155adc961';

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
  'Reseeded from Excel portfolio dated 11.28.26 (cycle boxes)'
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
  'b6125f41-4732-5718-a808-d50ee2341457',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b6125f41-4732-5718-a808-d50ee2341457',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b6125f41-4732-5718-a808-d50ee2341457',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b6125f41-4732-5718-a808-d50ee2341457',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b6125f41-4732-5718-a808-d50ee2341457',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b6125f41-4732-5718-a808-d50ee2341457',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b6125f41-4732-5718-a808-d50ee2341457',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b6125f41-4732-5718-a808-d50ee2341457',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b6125f41-4732-5718-a808-d50ee2341457',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b6125f41-4732-5718-a808-d50ee2341457',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b6125f41-4732-5718-a808-d50ee2341457',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b6125f41-4732-5718-a808-d50ee2341457',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b6125f41-4732-5718-a808-d50ee2341457',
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
  'ee60d310-ea93-59f6-b44b-d74a5d6c939e',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ee60d310-ea93-59f6-b44b-d74a5d6c939e',
  1,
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
  'd2785ca2-d743-558f-86d3-9cdf6989233b',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd2785ca2-d743-558f-86d3-9cdf6989233b',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd2785ca2-d743-558f-86d3-9cdf6989233b',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd2785ca2-d743-558f-86d3-9cdf6989233b',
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
  '637efae8-0956-5929-af81-9672e66260f2',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '637efae8-0956-5929-af81-9672e66260f2',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '637efae8-0956-5929-af81-9672e66260f2',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '637efae8-0956-5929-af81-9672e66260f2',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '637efae8-0956-5929-af81-9672e66260f2',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '637efae8-0956-5929-af81-9672e66260f2',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '637efae8-0956-5929-af81-9672e66260f2',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '637efae8-0956-5929-af81-9672e66260f2',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '637efae8-0956-5929-af81-9672e66260f2',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '637efae8-0956-5929-af81-9672e66260f2',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '637efae8-0956-5929-af81-9672e66260f2',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '637efae8-0956-5929-af81-9672e66260f2',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '637efae8-0956-5929-af81-9672e66260f2',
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
  'e462bbf5-9418-5854-a71a-9c652180f250',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e462bbf5-9418-5854-a71a-9c652180f250',
  1,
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
  '8ab1f74f-2d71-5a0d-97f7-87bf79b60dfa',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8ab1f74f-2d71-5a0d-97f7-87bf79b60dfa',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8ab1f74f-2d71-5a0d-97f7-87bf79b60dfa',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8ab1f74f-2d71-5a0d-97f7-87bf79b60dfa',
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
  'caa6b3e8-4f75-5065-a0b3-38deb20c18f2',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'caa6b3e8-4f75-5065-a0b3-38deb20c18f2',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'caa6b3e8-4f75-5065-a0b3-38deb20c18f2',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'caa6b3e8-4f75-5065-a0b3-38deb20c18f2',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'caa6b3e8-4f75-5065-a0b3-38deb20c18f2',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'caa6b3e8-4f75-5065-a0b3-38deb20c18f2',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'caa6b3e8-4f75-5065-a0b3-38deb20c18f2',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'caa6b3e8-4f75-5065-a0b3-38deb20c18f2',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'caa6b3e8-4f75-5065-a0b3-38deb20c18f2',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'caa6b3e8-4f75-5065-a0b3-38deb20c18f2',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'caa6b3e8-4f75-5065-a0b3-38deb20c18f2',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'caa6b3e8-4f75-5065-a0b3-38deb20c18f2',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'caa6b3e8-4f75-5065-a0b3-38deb20c18f2',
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
  '8dae2f0d-36e1-5daf-8a2d-825ce458f1e6',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8dae2f0d-36e1-5daf-8a2d-825ce458f1e6',
  1,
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
  '5febb566-9f83-5498-8739-c7bb24060ec1',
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
  -5000.00,
  'active',
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5febb566-9f83-5498-8739-c7bb24060ec1',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5febb566-9f83-5498-8739-c7bb24060ec1',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5febb566-9f83-5498-8739-c7bb24060ec1',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5febb566-9f83-5498-8739-c7bb24060ec1',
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
  'active',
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
  'a74f9ead-293e-5018-b349-c1b84aea2f83',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a74f9ead-293e-5018-b349-c1b84aea2f83',
  1,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a74f9ead-293e-5018-b349-c1b84aea2f83',
  2,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a74f9ead-293e-5018-b349-c1b84aea2f83',
  3,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a74f9ead-293e-5018-b349-c1b84aea2f83',
  4,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a74f9ead-293e-5018-b349-c1b84aea2f83',
  5,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a74f9ead-293e-5018-b349-c1b84aea2f83',
  6,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a74f9ead-293e-5018-b349-c1b84aea2f83',
  7,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a74f9ead-293e-5018-b349-c1b84aea2f83',
  8,
  550.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a74f9ead-293e-5018-b349-c1b84aea2f83',
  9,
  550.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a74f9ead-293e-5018-b349-c1b84aea2f83',
  10,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a74f9ead-293e-5018-b349-c1b84aea2f83',
  11,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a74f9ead-293e-5018-b349-c1b84aea2f83',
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
  '93138263-944d-5a59-855c-5fde71ac9c76',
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
  3300.00,
  13200.00,
  3200.00,
  'active',
  'Excel cycle box 2; fee=550.0; cycle_total=3750.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '93138263-944d-5a59-855c-5fde71ac9c76',
  1,
  1100.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '93138263-944d-5a59-855c-5fde71ac9c76',
  2,
  1100.00,
  '2026-10-09'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '93138263-944d-5a59-855c-5fde71ac9c76',
  3,
  1100.00,
  '2026-10-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '93138263-944d-5a59-855c-5fde71ac9c76',
  4,
  1100.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '93138263-944d-5a59-855c-5fde71ac9c76',
  5,
  1100.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '93138263-944d-5a59-855c-5fde71ac9c76',
  6,
  1100.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '93138263-944d-5a59-855c-5fde71ac9c76',
  7,
  1100.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '93138263-944d-5a59-855c-5fde71ac9c76',
  8,
  1100.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '93138263-944d-5a59-855c-5fde71ac9c76',
  9,
  1100.00,
  '2026-11-27'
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
  'a86a7244-aa6f-549a-b5dd-60d5cdd8b824',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a86a7244-aa6f-549a-b5dd-60d5cdd8b824',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a86a7244-aa6f-549a-b5dd-60d5cdd8b824',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a86a7244-aa6f-549a-b5dd-60d5cdd8b824',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a86a7244-aa6f-549a-b5dd-60d5cdd8b824',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a86a7244-aa6f-549a-b5dd-60d5cdd8b824',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a86a7244-aa6f-549a-b5dd-60d5cdd8b824',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a86a7244-aa6f-549a-b5dd-60d5cdd8b824',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a86a7244-aa6f-549a-b5dd-60d5cdd8b824',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a86a7244-aa6f-549a-b5dd-60d5cdd8b824',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a86a7244-aa6f-549a-b5dd-60d5cdd8b824',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a86a7244-aa6f-549a-b5dd-60d5cdd8b824',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a86a7244-aa6f-549a-b5dd-60d5cdd8b824',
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
  '9cadad14-7ce7-511d-a8d8-2f2dba0bd734',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9cadad14-7ce7-511d-a8d8-2f2dba0bd734',
  1,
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
  '7b25c509-67e9-54f4-bf0d-1ecb8da8753c',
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
  -5000.00,
  'active',
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b25c509-67e9-54f4-bf0d-1ecb8da8753c',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b25c509-67e9-54f4-bf0d-1ecb8da8753c',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b25c509-67e9-54f4-bf0d-1ecb8da8753c',
  3,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b25c509-67e9-54f4-bf0d-1ecb8da8753c',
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
  'b819a86e-e744-53b5-8e33-27c401fb6c1a',
  'LN-0015',
  '612161ae-a9ec-5028-acdf-404142aab5c8',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-07-24',
  '2026-10-09',
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b819a86e-e744-53b5-8e33-27c401fb6c1a',
  1,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b819a86e-e744-53b5-8e33-27c401fb6c1a',
  2,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b819a86e-e744-53b5-8e33-27c401fb6c1a',
  3,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b819a86e-e744-53b5-8e33-27c401fb6c1a',
  4,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b819a86e-e744-53b5-8e33-27c401fb6c1a',
  5,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b819a86e-e744-53b5-8e33-27c401fb6c1a',
  6,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b819a86e-e744-53b5-8e33-27c401fb6c1a',
  7,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b819a86e-e744-53b5-8e33-27c401fb6c1a',
  8,
  550.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b819a86e-e744-53b5-8e33-27c401fb6c1a',
  9,
  550.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b819a86e-e744-53b5-8e33-27c401fb6c1a',
  10,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b819a86e-e744-53b5-8e33-27c401fb6c1a',
  11,
  550.00,
  '2026-10-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b819a86e-e744-53b5-8e33-27c401fb6c1a',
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
  '6318642d-fa2b-50fe-a129-7e189d494e19',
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
  5500.00,
  13200.00,
  3200.00,
  'active',
  'Excel cycle box 2; fee=550.0; cycle_total=3750.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6318642d-fa2b-50fe-a129-7e189d494e19',
  1,
  1100.00,
  '2026-10-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6318642d-fa2b-50fe-a129-7e189d494e19',
  2,
  1100.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6318642d-fa2b-50fe-a129-7e189d494e19',
  3,
  1100.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6318642d-fa2b-50fe-a129-7e189d494e19',
  4,
  1100.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6318642d-fa2b-50fe-a129-7e189d494e19',
  5,
  1100.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6318642d-fa2b-50fe-a129-7e189d494e19',
  6,
  1100.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6318642d-fa2b-50fe-a129-7e189d494e19',
  7,
  1100.00,
  '2026-11-27'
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
  'dc75254e-7d1a-568b-8667-f8b3bb0f7c6f',
  'LN-0017',
  '5c1cfbc2-8005-51d2-bf91-7ed1bc1a8f1f',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-07-24',
  '2026-10-09',
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'dc75254e-7d1a-568b-8667-f8b3bb0f7c6f',
  1,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'dc75254e-7d1a-568b-8667-f8b3bb0f7c6f',
  2,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'dc75254e-7d1a-568b-8667-f8b3bb0f7c6f',
  3,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'dc75254e-7d1a-568b-8667-f8b3bb0f7c6f',
  4,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'dc75254e-7d1a-568b-8667-f8b3bb0f7c6f',
  5,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'dc75254e-7d1a-568b-8667-f8b3bb0f7c6f',
  6,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'dc75254e-7d1a-568b-8667-f8b3bb0f7c6f',
  7,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'dc75254e-7d1a-568b-8667-f8b3bb0f7c6f',
  8,
  550.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'dc75254e-7d1a-568b-8667-f8b3bb0f7c6f',
  9,
  550.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'dc75254e-7d1a-568b-8667-f8b3bb0f7c6f',
  10,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'dc75254e-7d1a-568b-8667-f8b3bb0f7c6f',
  11,
  550.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'dc75254e-7d1a-568b-8667-f8b3bb0f7c6f',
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
  '8db02857-e6d1-57d8-9f9d-0a25e60227a4',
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
  8800.00,
  13200.00,
  3200.00,
  'active',
  'Excel cycle box 2; fee=700.0; cycle_total=3900.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8db02857-e6d1-57d8-9f9d-0a25e60227a4',
  1,
  1100.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8db02857-e6d1-57d8-9f9d-0a25e60227a4',
  2,
  1100.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8db02857-e6d1-57d8-9f9d-0a25e60227a4',
  3,
  1100.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8db02857-e6d1-57d8-9f9d-0a25e60227a4',
  4,
  1100.00,
  '2026-11-27'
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
  'c77af5c8-eceb-51bd-bfbc-84d74a1f9f42',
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
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c77af5c8-eceb-51bd-bfbc-84d74a1f9f42',
  1,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c77af5c8-eceb-51bd-bfbc-84d74a1f9f42',
  2,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c77af5c8-eceb-51bd-bfbc-84d74a1f9f42',
  3,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c77af5c8-eceb-51bd-bfbc-84d74a1f9f42',
  4,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c77af5c8-eceb-51bd-bfbc-84d74a1f9f42',
  5,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c77af5c8-eceb-51bd-bfbc-84d74a1f9f42',
  6,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c77af5c8-eceb-51bd-bfbc-84d74a1f9f42',
  7,
  550.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c77af5c8-eceb-51bd-bfbc-84d74a1f9f42',
  8,
  550.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c77af5c8-eceb-51bd-bfbc-84d74a1f9f42',
  9,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c77af5c8-eceb-51bd-bfbc-84d74a1f9f42',
  10,
  550.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c77af5c8-eceb-51bd-bfbc-84d74a1f9f42',
  11,
  550.00,
  '2026-10-09'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c77af5c8-eceb-51bd-bfbc-84d74a1f9f42',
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
  'a6be610a-3d81-5b7a-b5e1-c9cba21b591b',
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
  2750.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6be610a-3d81-5b7a-b5e1-c9cba21b591b',
  1,
  550.00,
  '2026-10-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6be610a-3d81-5b7a-b5e1-c9cba21b591b',
  2,
  550.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6be610a-3d81-5b7a-b5e1-c9cba21b591b',
  3,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6be610a-3d81-5b7a-b5e1-c9cba21b591b',
  4,
  550.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6be610a-3d81-5b7a-b5e1-c9cba21b591b',
  5,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6be610a-3d81-5b7a-b5e1-c9cba21b591b',
  6,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6be610a-3d81-5b7a-b5e1-c9cba21b591b',
  7,
  550.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '63ce5a60-31af-59c2-93b4-50d6d4087fe3',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '63ce5a60-31af-59c2-93b4-50d6d4087fe3',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '63ce5a60-31af-59c2-93b4-50d6d4087fe3',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '63ce5a60-31af-59c2-93b4-50d6d4087fe3',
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
  'a85be58a-5f66-5d70-bec0-7848aea972e0',
  'LN-0022',
  'ffb3d964-d4fa-5f7e-9c33-09c29b3aa470',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-07',
  '2026-10-23',
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a85be58a-5f66-5d70-bec0-7848aea972e0',
  1,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a85be58a-5f66-5d70-bec0-7848aea972e0',
  2,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a85be58a-5f66-5d70-bec0-7848aea972e0',
  3,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a85be58a-5f66-5d70-bec0-7848aea972e0',
  4,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a85be58a-5f66-5d70-bec0-7848aea972e0',
  5,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a85be58a-5f66-5d70-bec0-7848aea972e0',
  6,
  550.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a85be58a-5f66-5d70-bec0-7848aea972e0',
  7,
  550.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a85be58a-5f66-5d70-bec0-7848aea972e0',
  8,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a85be58a-5f66-5d70-bec0-7848aea972e0',
  9,
  550.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a85be58a-5f66-5d70-bec0-7848aea972e0',
  10,
  550.00,
  '2026-10-09'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a85be58a-5f66-5d70-bec0-7848aea972e0',
  11,
  550.00,
  '2026-10-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a85be58a-5f66-5d70-bec0-7848aea972e0',
  12,
  550.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '22b10f03-35b1-5005-8681-e567aca10fd9',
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
  7700.00,
  13200.00,
  3200.00,
  'active',
  'Excel cycle box 2; fee=550.0; cycle_total=3750.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '22b10f03-35b1-5005-8681-e567aca10fd9',
  1,
  1100.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '22b10f03-35b1-5005-8681-e567aca10fd9',
  2,
  1100.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '22b10f03-35b1-5005-8681-e567aca10fd9',
  3,
  1100.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '22b10f03-35b1-5005-8681-e567aca10fd9',
  4,
  1100.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '22b10f03-35b1-5005-8681-e567aca10fd9',
  5,
  1100.00,
  '2026-11-27'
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
  'fed27a1f-f034-530d-a472-4b37a2ce8bab',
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
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fed27a1f-f034-530d-a472-4b37a2ce8bab',
  1,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fed27a1f-f034-530d-a472-4b37a2ce8bab',
  2,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fed27a1f-f034-530d-a472-4b37a2ce8bab',
  3,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fed27a1f-f034-530d-a472-4b37a2ce8bab',
  4,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fed27a1f-f034-530d-a472-4b37a2ce8bab',
  5,
  550.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fed27a1f-f034-530d-a472-4b37a2ce8bab',
  6,
  550.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fed27a1f-f034-530d-a472-4b37a2ce8bab',
  7,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fed27a1f-f034-530d-a472-4b37a2ce8bab',
  8,
  550.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fed27a1f-f034-530d-a472-4b37a2ce8bab',
  9,
  550.00,
  '2026-10-09'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fed27a1f-f034-530d-a472-4b37a2ce8bab',
  10,
  550.00,
  '2026-10-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fed27a1f-f034-530d-a472-4b37a2ce8bab',
  11,
  550.00,
  '2026-09-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fed27a1f-f034-530d-a472-4b37a2ce8bab',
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
  'bf54c589-2c77-5ecb-9d33-928831e80fa5',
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
  6600.00,
  13200.00,
  3200.00,
  'active',
  'Excel cycle box 2; fee=550.0; cycle_total=3750.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bf54c589-2c77-5ecb-9d33-928831e80fa5',
  1,
  1100.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bf54c589-2c77-5ecb-9d33-928831e80fa5',
  2,
  1100.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bf54c589-2c77-5ecb-9d33-928831e80fa5',
  3,
  1100.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bf54c589-2c77-5ecb-9d33-928831e80fa5',
  4,
  1100.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bf54c589-2c77-5ecb-9d33-928831e80fa5',
  5,
  1100.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bf54c589-2c77-5ecb-9d33-928831e80fa5',
  6,
  1100.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  'fe7be796-e75a-5cf9-9b45-4a01519aa5ff',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fe7be796-e75a-5cf9-9b45-4a01519aa5ff',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fe7be796-e75a-5cf9-9b45-4a01519aa5ff',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fe7be796-e75a-5cf9-9b45-4a01519aa5ff',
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
  'd3601884-4365-580a-9cf5-06480b0f1394',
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
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd3601884-4365-580a-9cf5-06480b0f1394',
  1,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd3601884-4365-580a-9cf5-06480b0f1394',
  2,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd3601884-4365-580a-9cf5-06480b0f1394',
  3,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd3601884-4365-580a-9cf5-06480b0f1394',
  4,
  550.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd3601884-4365-580a-9cf5-06480b0f1394',
  5,
  550.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd3601884-4365-580a-9cf5-06480b0f1394',
  6,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd3601884-4365-580a-9cf5-06480b0f1394',
  7,
  550.00,
  '2026-10-03'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd3601884-4365-580a-9cf5-06480b0f1394',
  8,
  550.00,
  '2026-10-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd3601884-4365-580a-9cf5-06480b0f1394',
  9,
  550.00,
  '2026-10-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd3601884-4365-580a-9cf5-06480b0f1394',
  10,
  550.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd3601884-4365-580a-9cf5-06480b0f1394',
  11,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd3601884-4365-580a-9cf5-06480b0f1394',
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
  '8cb32c54-c4dc-52c8-8f00-10bf34d40e70',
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
  4400.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8cb32c54-c4dc-52c8-8f00-10bf34d40e70',
  1,
  550.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8cb32c54-c4dc-52c8-8f00-10bf34d40e70',
  2,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8cb32c54-c4dc-52c8-8f00-10bf34d40e70',
  3,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '8cb32c54-c4dc-52c8-8f00-10bf34d40e70',
  4,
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
  'a40f3982-e9f0-5e85-9e94-7cf9d9c58475',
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
  3850.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a40f3982-e9f0-5e85-9e94-7cf9d9c58475',
  1,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a40f3982-e9f0-5e85-9e94-7cf9d9c58475',
  2,
  550.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a40f3982-e9f0-5e85-9e94-7cf9d9c58475',
  3,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a40f3982-e9f0-5e85-9e94-7cf9d9c58475',
  4,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a40f3982-e9f0-5e85-9e94-7cf9d9c58475',
  5,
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
  '4920a61b-8cc2-535d-9e9a-5a83d45ecca3',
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
  3850.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4920a61b-8cc2-535d-9e9a-5a83d45ecca3',
  1,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4920a61b-8cc2-535d-9e9a-5a83d45ecca3',
  2,
  550.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4920a61b-8cc2-535d-9e9a-5a83d45ecca3',
  3,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4920a61b-8cc2-535d-9e9a-5a83d45ecca3',
  4,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '4920a61b-8cc2-535d-9e9a-5a83d45ecca3',
  5,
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
  '9ca96406-9523-5fad-ac9f-2a2c45336025',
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
  3850.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9ca96406-9523-5fad-ac9f-2a2c45336025',
  1,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9ca96406-9523-5fad-ac9f-2a2c45336025',
  2,
  550.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9ca96406-9523-5fad-ac9f-2a2c45336025',
  3,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9ca96406-9523-5fad-ac9f-2a2c45336025',
  4,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9ca96406-9523-5fad-ac9f-2a2c45336025',
  5,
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
  '59f26cff-142d-58bb-b8e5-d2c8655e2980',
  'LN-0032',
  'e69a9fee-aa86-5e7e-90bd-4e0722c33876',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '59f26cff-142d-58bb-b8e5-d2c8655e2980',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '59f26cff-142d-58bb-b8e5-d2c8655e2980',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '59f26cff-142d-58bb-b8e5-d2c8655e2980',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '59f26cff-142d-58bb-b8e5-d2c8655e2980',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '59f26cff-142d-58bb-b8e5-d2c8655e2980',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '59f26cff-142d-58bb-b8e5-d2c8655e2980',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '59f26cff-142d-58bb-b8e5-d2c8655e2980',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '59f26cff-142d-58bb-b8e5-d2c8655e2980',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '59f26cff-142d-58bb-b8e5-d2c8655e2980',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '59f26cff-142d-58bb-b8e5-d2c8655e2980',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '59f26cff-142d-58bb-b8e5-d2c8655e2980',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '59f26cff-142d-58bb-b8e5-d2c8655e2980',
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
  '12debb70-280f-5a79-98b4-26f5562d5e6f',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '12debb70-280f-5a79-98b4-26f5562d5e6f',
  1,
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
  'cda4fe6b-1417-565a-81bd-118ccbf220a3',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cda4fe6b-1417-565a-81bd-118ccbf220a3',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cda4fe6b-1417-565a-81bd-118ccbf220a3',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cda4fe6b-1417-565a-81bd-118ccbf220a3',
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
  'f758707a-e744-5448-8521-520fe2def62d',
  'LN-0035',
  'b812dbfa-1043-5785-9d7f-6465e40cc896',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f758707a-e744-5448-8521-520fe2def62d',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f758707a-e744-5448-8521-520fe2def62d',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f758707a-e744-5448-8521-520fe2def62d',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f758707a-e744-5448-8521-520fe2def62d',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f758707a-e744-5448-8521-520fe2def62d',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f758707a-e744-5448-8521-520fe2def62d',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f758707a-e744-5448-8521-520fe2def62d',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f758707a-e744-5448-8521-520fe2def62d',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f758707a-e744-5448-8521-520fe2def62d',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f758707a-e744-5448-8521-520fe2def62d',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f758707a-e744-5448-8521-520fe2def62d',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f758707a-e744-5448-8521-520fe2def62d',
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
  '96129264-b525-5900-89fb-ee0162401c83',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '96129264-b525-5900-89fb-ee0162401c83',
  1,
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
  'd2b29a39-af60-5bc1-8972-3ece859267b3',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd2b29a39-af60-5bc1-8972-3ece859267b3',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd2b29a39-af60-5bc1-8972-3ece859267b3',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd2b29a39-af60-5bc1-8972-3ece859267b3',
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
  '034acb24-7f4f-5b14-b956-9b835abe216a',
  'LN-0038',
  '69f71fe7-4066-5cdf-b9fc-3a5622a5eb59',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '034acb24-7f4f-5b14-b956-9b835abe216a',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '034acb24-7f4f-5b14-b956-9b835abe216a',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '034acb24-7f4f-5b14-b956-9b835abe216a',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '034acb24-7f4f-5b14-b956-9b835abe216a',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '034acb24-7f4f-5b14-b956-9b835abe216a',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '034acb24-7f4f-5b14-b956-9b835abe216a',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '034acb24-7f4f-5b14-b956-9b835abe216a',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '034acb24-7f4f-5b14-b956-9b835abe216a',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '034acb24-7f4f-5b14-b956-9b835abe216a',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '034acb24-7f4f-5b14-b956-9b835abe216a',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '034acb24-7f4f-5b14-b956-9b835abe216a',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '034acb24-7f4f-5b14-b956-9b835abe216a',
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
  '537177eb-bb4d-5813-a189-7975ae1ad95a',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '537177eb-bb4d-5813-a189-7975ae1ad95a',
  1,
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
  '6145d786-eae2-5aab-94d7-9b0edf6cf32f',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6145d786-eae2-5aab-94d7-9b0edf6cf32f',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6145d786-eae2-5aab-94d7-9b0edf6cf32f',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6145d786-eae2-5aab-94d7-9b0edf6cf32f',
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
  'ef64dd06-089d-5739-96a7-3a15141705d2',
  'LN-0041',
  '9339613d-5d28-5238-8819-f7031fd6a941',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef64dd06-089d-5739-96a7-3a15141705d2',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef64dd06-089d-5739-96a7-3a15141705d2',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef64dd06-089d-5739-96a7-3a15141705d2',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef64dd06-089d-5739-96a7-3a15141705d2',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef64dd06-089d-5739-96a7-3a15141705d2',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef64dd06-089d-5739-96a7-3a15141705d2',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef64dd06-089d-5739-96a7-3a15141705d2',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef64dd06-089d-5739-96a7-3a15141705d2',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef64dd06-089d-5739-96a7-3a15141705d2',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef64dd06-089d-5739-96a7-3a15141705d2',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef64dd06-089d-5739-96a7-3a15141705d2',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'ef64dd06-089d-5739-96a7-3a15141705d2',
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
  'c3c6eb6a-0bc8-5400-a4d7-5408be4093e6',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c3c6eb6a-0bc8-5400-a4d7-5408be4093e6',
  1,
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
  '9c8f7bbd-23b5-5d4d-b0d1-940f000404e6',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9c8f7bbd-23b5-5d4d-b0d1-940f000404e6',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9c8f7bbd-23b5-5d4d-b0d1-940f000404e6',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9c8f7bbd-23b5-5d4d-b0d1-940f000404e6',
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
  '2a051c8c-b366-51bf-9b5c-d6608498ef4e',
  'LN-0044',
  'e735fe6c-6af2-5261-8744-c50653daadc2',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '2a051c8c-b366-51bf-9b5c-d6608498ef4e',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '2a051c8c-b366-51bf-9b5c-d6608498ef4e',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '2a051c8c-b366-51bf-9b5c-d6608498ef4e',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '2a051c8c-b366-51bf-9b5c-d6608498ef4e',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '2a051c8c-b366-51bf-9b5c-d6608498ef4e',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '2a051c8c-b366-51bf-9b5c-d6608498ef4e',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '2a051c8c-b366-51bf-9b5c-d6608498ef4e',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '2a051c8c-b366-51bf-9b5c-d6608498ef4e',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '2a051c8c-b366-51bf-9b5c-d6608498ef4e',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '2a051c8c-b366-51bf-9b5c-d6608498ef4e',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '2a051c8c-b366-51bf-9b5c-d6608498ef4e',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '2a051c8c-b366-51bf-9b5c-d6608498ef4e',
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
  '32cb78cf-8aa4-55ee-aa0b-a61b6c2fbdc1',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '32cb78cf-8aa4-55ee-aa0b-a61b6c2fbdc1',
  1,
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
  'aa9072e2-d651-539d-b0f3-5734431aef3f',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'aa9072e2-d651-539d-b0f3-5734431aef3f',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'aa9072e2-d651-539d-b0f3-5734431aef3f',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'aa9072e2-d651-539d-b0f3-5734431aef3f',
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
  '348704eb-2e5e-5817-9366-7c9dcf840dd2',
  'LN-0047',
  '1f2b0f5b-eb07-543a-9d46-548935e785fd',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '348704eb-2e5e-5817-9366-7c9dcf840dd2',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '348704eb-2e5e-5817-9366-7c9dcf840dd2',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '348704eb-2e5e-5817-9366-7c9dcf840dd2',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '348704eb-2e5e-5817-9366-7c9dcf840dd2',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '348704eb-2e5e-5817-9366-7c9dcf840dd2',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '348704eb-2e5e-5817-9366-7c9dcf840dd2',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '348704eb-2e5e-5817-9366-7c9dcf840dd2',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '348704eb-2e5e-5817-9366-7c9dcf840dd2',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '348704eb-2e5e-5817-9366-7c9dcf840dd2',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '348704eb-2e5e-5817-9366-7c9dcf840dd2',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '348704eb-2e5e-5817-9366-7c9dcf840dd2',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '348704eb-2e5e-5817-9366-7c9dcf840dd2',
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
  '66d7d574-5a21-5f1b-99bc-d6f0ee8a2603',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '66d7d574-5a21-5f1b-99bc-d6f0ee8a2603',
  1,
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
  '308f57a9-6315-5d27-bccd-c1e744eb7cac',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '308f57a9-6315-5d27-bccd-c1e744eb7cac',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '308f57a9-6315-5d27-bccd-c1e744eb7cac',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '308f57a9-6315-5d27-bccd-c1e744eb7cac',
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
  '6e1ea032-5b1c-5636-93d0-fca36c19db5a',
  'LN-0050',
  '628b0e1a-2b5f-50df-8c86-ea1a305c41d5',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6e1ea032-5b1c-5636-93d0-fca36c19db5a',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6e1ea032-5b1c-5636-93d0-fca36c19db5a',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6e1ea032-5b1c-5636-93d0-fca36c19db5a',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6e1ea032-5b1c-5636-93d0-fca36c19db5a',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6e1ea032-5b1c-5636-93d0-fca36c19db5a',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6e1ea032-5b1c-5636-93d0-fca36c19db5a',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6e1ea032-5b1c-5636-93d0-fca36c19db5a',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6e1ea032-5b1c-5636-93d0-fca36c19db5a',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6e1ea032-5b1c-5636-93d0-fca36c19db5a',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6e1ea032-5b1c-5636-93d0-fca36c19db5a',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6e1ea032-5b1c-5636-93d0-fca36c19db5a',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6e1ea032-5b1c-5636-93d0-fca36c19db5a',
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
  'b028b7fb-879e-5617-aca0-1c19fc06b4ad',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'b028b7fb-879e-5617-aca0-1c19fc06b4ad',
  1,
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
  'a46b035b-d309-590b-ad15-dd15b1ab28c7',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a46b035b-d309-590b-ad15-dd15b1ab28c7',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a46b035b-d309-590b-ad15-dd15b1ab28c7',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a46b035b-d309-590b-ad15-dd15b1ab28c7',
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
  'fdba582f-e164-541c-b545-587163671007',
  'LN-0053',
  'd01a0cbb-9fc9-5d16-8f34-a69b6af1c761',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fdba582f-e164-541c-b545-587163671007',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fdba582f-e164-541c-b545-587163671007',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fdba582f-e164-541c-b545-587163671007',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fdba582f-e164-541c-b545-587163671007',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fdba582f-e164-541c-b545-587163671007',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fdba582f-e164-541c-b545-587163671007',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fdba582f-e164-541c-b545-587163671007',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fdba582f-e164-541c-b545-587163671007',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fdba582f-e164-541c-b545-587163671007',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fdba582f-e164-541c-b545-587163671007',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fdba582f-e164-541c-b545-587163671007',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'fdba582f-e164-541c-b545-587163671007',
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
  'd966c78e-8b3a-5c1b-957c-38a2958e384e',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd966c78e-8b3a-5c1b-957c-38a2958e384e',
  1,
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
  'd2e6b6df-5e21-5ab4-bf86-9e3025a9e692',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd2e6b6df-5e21-5ab4-bf86-9e3025a9e692',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd2e6b6df-5e21-5ab4-bf86-9e3025a9e692',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd2e6b6df-5e21-5ab4-bf86-9e3025a9e692',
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
  'bcb8fd71-3a1b-50d8-a581-2d26247438c6',
  'LN-0056',
  '2bca9a10-ecdc-563a-9209-41a5b90592b8',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bcb8fd71-3a1b-50d8-a581-2d26247438c6',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bcb8fd71-3a1b-50d8-a581-2d26247438c6',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bcb8fd71-3a1b-50d8-a581-2d26247438c6',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bcb8fd71-3a1b-50d8-a581-2d26247438c6',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bcb8fd71-3a1b-50d8-a581-2d26247438c6',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bcb8fd71-3a1b-50d8-a581-2d26247438c6',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bcb8fd71-3a1b-50d8-a581-2d26247438c6',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bcb8fd71-3a1b-50d8-a581-2d26247438c6',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bcb8fd71-3a1b-50d8-a581-2d26247438c6',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bcb8fd71-3a1b-50d8-a581-2d26247438c6',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bcb8fd71-3a1b-50d8-a581-2d26247438c6',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bcb8fd71-3a1b-50d8-a581-2d26247438c6',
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
  '705c4487-49f2-523b-8abb-95207dbef956',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '705c4487-49f2-523b-8abb-95207dbef956',
  1,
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
  '3a0cbdd7-6acb-52cd-914e-d36bb76b0a65',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3a0cbdd7-6acb-52cd-914e-d36bb76b0a65',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3a0cbdd7-6acb-52cd-914e-d36bb76b0a65',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '3a0cbdd7-6acb-52cd-914e-d36bb76b0a65',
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
  '15a67dde-2e97-5d0c-986a-2f5660ba18dd',
  'LN-0059',
  '2de4b6dc-21e4-54c0-b6d0-0f566fda46b0',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15a67dde-2e97-5d0c-986a-2f5660ba18dd',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15a67dde-2e97-5d0c-986a-2f5660ba18dd',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15a67dde-2e97-5d0c-986a-2f5660ba18dd',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15a67dde-2e97-5d0c-986a-2f5660ba18dd',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15a67dde-2e97-5d0c-986a-2f5660ba18dd',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15a67dde-2e97-5d0c-986a-2f5660ba18dd',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15a67dde-2e97-5d0c-986a-2f5660ba18dd',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15a67dde-2e97-5d0c-986a-2f5660ba18dd',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15a67dde-2e97-5d0c-986a-2f5660ba18dd',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15a67dde-2e97-5d0c-986a-2f5660ba18dd',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15a67dde-2e97-5d0c-986a-2f5660ba18dd',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '15a67dde-2e97-5d0c-986a-2f5660ba18dd',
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
  'f09f0a3b-8103-513a-96ed-3327eece01c8',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'f09f0a3b-8103-513a-96ed-3327eece01c8',
  1,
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
  '7ceb5498-0f66-5374-a924-66d2c3d5e92c',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7ceb5498-0f66-5374-a924-66d2c3d5e92c',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7ceb5498-0f66-5374-a924-66d2c3d5e92c',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7ceb5498-0f66-5374-a924-66d2c3d5e92c',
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
  'e62dce91-c48b-5170-b9b4-07a800af831c',
  'LN-0062',
  '076439ff-b09b-53a5-a197-532bd8a870a4',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-07-02',
  '2026-09-18',
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e62dce91-c48b-5170-b9b4-07a800af831c',
  1,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e62dce91-c48b-5170-b9b4-07a800af831c',
  2,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e62dce91-c48b-5170-b9b4-07a800af831c',
  3,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e62dce91-c48b-5170-b9b4-07a800af831c',
  4,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e62dce91-c48b-5170-b9b4-07a800af831c',
  5,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e62dce91-c48b-5170-b9b4-07a800af831c',
  6,
  550.00,
  '2026-08-08'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e62dce91-c48b-5170-b9b4-07a800af831c',
  7,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e62dce91-c48b-5170-b9b4-07a800af831c',
  8,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e62dce91-c48b-5170-b9b4-07a800af831c',
  9,
  550.00,
  '2026-08-29'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e62dce91-c48b-5170-b9b4-07a800af831c',
  10,
  550.00,
  '2026-09-08'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e62dce91-c48b-5170-b9b4-07a800af831c',
  11,
  550.00,
  '2026-09-15'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e62dce91-c48b-5170-b9b4-07a800af831c',
  12,
  550.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '77b0db7e-3ab4-586e-aa62-d5f852dff224',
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
  2200.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '77b0db7e-3ab4-586e-aa62-d5f852dff224',
  1,
  550.00,
  '2026-09-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '77b0db7e-3ab4-586e-aa62-d5f852dff224',
  2,
  550.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '77b0db7e-3ab4-586e-aa62-d5f852dff224',
  3,
  550.00,
  '2026-10-09'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '77b0db7e-3ab4-586e-aa62-d5f852dff224',
  4,
  550.00,
  '2026-10-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '77b0db7e-3ab4-586e-aa62-d5f852dff224',
  5,
  550.00,
  '2026-10-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '77b0db7e-3ab4-586e-aa62-d5f852dff224',
  6,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '77b0db7e-3ab4-586e-aa62-d5f852dff224',
  7,
  550.00,
  '2026-11-08'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '77b0db7e-3ab4-586e-aa62-d5f852dff224',
  8,
  550.00,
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
  '6a10c5ac-1ca0-5d59-8fb4-fe4d691240aa',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6a10c5ac-1ca0-5d59-8fb4-fe4d691240aa',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6a10c5ac-1ca0-5d59-8fb4-fe4d691240aa',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6a10c5ac-1ca0-5d59-8fb4-fe4d691240aa',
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
  '78cdfd36-4459-59b8-b290-d3ae37440c10',
  'LN-0065',
  '81f15bc0-3921-5152-b055-fa3d7d70b0a3',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '78cdfd36-4459-59b8-b290-d3ae37440c10',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '78cdfd36-4459-59b8-b290-d3ae37440c10',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '78cdfd36-4459-59b8-b290-d3ae37440c10',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '78cdfd36-4459-59b8-b290-d3ae37440c10',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '78cdfd36-4459-59b8-b290-d3ae37440c10',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '78cdfd36-4459-59b8-b290-d3ae37440c10',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '78cdfd36-4459-59b8-b290-d3ae37440c10',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '78cdfd36-4459-59b8-b290-d3ae37440c10',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '78cdfd36-4459-59b8-b290-d3ae37440c10',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '78cdfd36-4459-59b8-b290-d3ae37440c10',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '78cdfd36-4459-59b8-b290-d3ae37440c10',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '78cdfd36-4459-59b8-b290-d3ae37440c10',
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
  '78c5283a-c0a0-5fac-a90d-597d5a104c34',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '78c5283a-c0a0-5fac-a90d-597d5a104c34',
  1,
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
  '7b9065f9-f298-5967-a7b0-3e84383846cf',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b9065f9-f298-5967-a7b0-3e84383846cf',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b9065f9-f298-5967-a7b0-3e84383846cf',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '7b9065f9-f298-5967-a7b0-3e84383846cf',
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
  'a6937bd8-a2ba-5949-81a1-05b36cd9c475',
  'LN-0068',
  'd772963e-57b1-545f-a6db-fc7c3b9e7f16',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6937bd8-a2ba-5949-81a1-05b36cd9c475',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6937bd8-a2ba-5949-81a1-05b36cd9c475',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6937bd8-a2ba-5949-81a1-05b36cd9c475',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6937bd8-a2ba-5949-81a1-05b36cd9c475',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6937bd8-a2ba-5949-81a1-05b36cd9c475',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6937bd8-a2ba-5949-81a1-05b36cd9c475',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6937bd8-a2ba-5949-81a1-05b36cd9c475',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6937bd8-a2ba-5949-81a1-05b36cd9c475',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6937bd8-a2ba-5949-81a1-05b36cd9c475',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6937bd8-a2ba-5949-81a1-05b36cd9c475',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6937bd8-a2ba-5949-81a1-05b36cd9c475',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a6937bd8-a2ba-5949-81a1-05b36cd9c475',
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
  '5e93aebc-b8ed-5524-9588-d3d26038606b',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '5e93aebc-b8ed-5524-9588-d3d26038606b',
  1,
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
  'a82245a3-e05b-5238-a56e-af689b695e8d',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a82245a3-e05b-5238-a56e-af689b695e8d',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a82245a3-e05b-5238-a56e-af689b695e8d',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a82245a3-e05b-5238-a56e-af689b695e8d',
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
  '0c856382-c073-5ef8-97ed-7649d8510ce0',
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
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c856382-c073-5ef8-97ed-7649d8510ce0',
  1,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c856382-c073-5ef8-97ed-7649d8510ce0',
  2,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c856382-c073-5ef8-97ed-7649d8510ce0',
  3,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c856382-c073-5ef8-97ed-7649d8510ce0',
  4,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c856382-c073-5ef8-97ed-7649d8510ce0',
  5,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c856382-c073-5ef8-97ed-7649d8510ce0',
  6,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c856382-c073-5ef8-97ed-7649d8510ce0',
  7,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c856382-c073-5ef8-97ed-7649d8510ce0',
  8,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c856382-c073-5ef8-97ed-7649d8510ce0',
  9,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c856382-c073-5ef8-97ed-7649d8510ce0',
  10,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c856382-c073-5ef8-97ed-7649d8510ce0',
  11,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0c856382-c073-5ef8-97ed-7649d8510ce0',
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
  'bb9c3014-1a1e-5e2d-a520-e32bed384481',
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
  0.00,
  13200.00,
  3200.00,
  'completed',
  'Excel cycle box 2; fee=550.0; cycle_total=3750.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bb9c3014-1a1e-5e2d-a520-e32bed384481',
  1,
  1100.00,
  '2026-09-11'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bb9c3014-1a1e-5e2d-a520-e32bed384481',
  2,
  1100.00,
  '2026-09-18'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bb9c3014-1a1e-5e2d-a520-e32bed384481',
  3,
  1100.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bb9c3014-1a1e-5e2d-a520-e32bed384481',
  4,
  1100.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bb9c3014-1a1e-5e2d-a520-e32bed384481',
  5,
  1100.00,
  '2026-10-09'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bb9c3014-1a1e-5e2d-a520-e32bed384481',
  6,
  1100.00,
  '2026-10-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bb9c3014-1a1e-5e2d-a520-e32bed384481',
  7,
  1100.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bb9c3014-1a1e-5e2d-a520-e32bed384481',
  8,
  1100.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bb9c3014-1a1e-5e2d-a520-e32bed384481',
  9,
  1100.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bb9c3014-1a1e-5e2d-a520-e32bed384481',
  10,
  1100.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bb9c3014-1a1e-5e2d-a520-e32bed384481',
  11,
  1100.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bb9c3014-1a1e-5e2d-a520-e32bed384481',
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
  'd57a6894-86f2-50ee-a0fd-ed2907aa5564',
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
  'Excel cycle box 3; fee=700.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd57a6894-86f2-50ee-a0fd-ed2907aa5564',
  1,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd57a6894-86f2-50ee-a0fd-ed2907aa5564',
  2,
  1100.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd57a6894-86f2-50ee-a0fd-ed2907aa5564',
  3,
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
  'beaa42c1-97aa-55d2-9ea2-754f70ba7ea2',
  'LN-0074',
  '39bec12a-3467-5373-b7a8-48fa51434876',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'beaa42c1-97aa-55d2-9ea2-754f70ba7ea2',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'beaa42c1-97aa-55d2-9ea2-754f70ba7ea2',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'beaa42c1-97aa-55d2-9ea2-754f70ba7ea2',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'beaa42c1-97aa-55d2-9ea2-754f70ba7ea2',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'beaa42c1-97aa-55d2-9ea2-754f70ba7ea2',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'beaa42c1-97aa-55d2-9ea2-754f70ba7ea2',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'beaa42c1-97aa-55d2-9ea2-754f70ba7ea2',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'beaa42c1-97aa-55d2-9ea2-754f70ba7ea2',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'beaa42c1-97aa-55d2-9ea2-754f70ba7ea2',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'beaa42c1-97aa-55d2-9ea2-754f70ba7ea2',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'beaa42c1-97aa-55d2-9ea2-754f70ba7ea2',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'beaa42c1-97aa-55d2-9ea2-754f70ba7ea2',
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
  '95fd5553-02d6-5d35-93e4-d17c7b2ba133',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '95fd5553-02d6-5d35-93e4-d17c7b2ba133',
  1,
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
  'bd6ac104-ceb3-5196-a7b0-41ccbd52bc0b',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bd6ac104-ceb3-5196-a7b0-41ccbd52bc0b',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bd6ac104-ceb3-5196-a7b0-41ccbd52bc0b',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'bd6ac104-ceb3-5196-a7b0-41ccbd52bc0b',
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
  'cb6611b2-7ff6-5e0b-8bd7-731ccfe0218b',
  'LN-0077',
  'c992a880-bd58-5761-8f46-7d8a119a874c',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cb6611b2-7ff6-5e0b-8bd7-731ccfe0218b',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cb6611b2-7ff6-5e0b-8bd7-731ccfe0218b',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cb6611b2-7ff6-5e0b-8bd7-731ccfe0218b',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cb6611b2-7ff6-5e0b-8bd7-731ccfe0218b',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cb6611b2-7ff6-5e0b-8bd7-731ccfe0218b',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cb6611b2-7ff6-5e0b-8bd7-731ccfe0218b',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cb6611b2-7ff6-5e0b-8bd7-731ccfe0218b',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cb6611b2-7ff6-5e0b-8bd7-731ccfe0218b',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cb6611b2-7ff6-5e0b-8bd7-731ccfe0218b',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cb6611b2-7ff6-5e0b-8bd7-731ccfe0218b',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cb6611b2-7ff6-5e0b-8bd7-731ccfe0218b',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cb6611b2-7ff6-5e0b-8bd7-731ccfe0218b',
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
  '694fd707-17b5-59b5-9ca3-704f4771260b',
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
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '694fd707-17b5-59b5-9ca3-704f4771260b',
  1,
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
  'cc7ac7d0-721c-56bd-8595-7b7b6d2847d5',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc7ac7d0-721c-56bd-8595-7b7b6d2847d5',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc7ac7d0-721c-56bd-8595-7b7b6d2847d5',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cc7ac7d0-721c-56bd-8595-7b7b6d2847d5',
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
  'd12e08ad-ca1a-58d3-9560-d3375b83cef3',
  'LN-0080',
  'cf4eebe2-6ca9-5180-8c9e-bda70c4b0713',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd12e08ad-ca1a-58d3-9560-d3375b83cef3',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd12e08ad-ca1a-58d3-9560-d3375b83cef3',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd12e08ad-ca1a-58d3-9560-d3375b83cef3',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd12e08ad-ca1a-58d3-9560-d3375b83cef3',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd12e08ad-ca1a-58d3-9560-d3375b83cef3',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd12e08ad-ca1a-58d3-9560-d3375b83cef3',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd12e08ad-ca1a-58d3-9560-d3375b83cef3',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd12e08ad-ca1a-58d3-9560-d3375b83cef3',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd12e08ad-ca1a-58d3-9560-d3375b83cef3',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd12e08ad-ca1a-58d3-9560-d3375b83cef3',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd12e08ad-ca1a-58d3-9560-d3375b83cef3',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'd12e08ad-ca1a-58d3-9560-d3375b83cef3',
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
  '850c7c5b-5dd5-5fde-b605-e40ecfc1fc84',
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
  4400.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '850c7c5b-5dd5-5fde-b605-e40ecfc1fc84',
  1,
  550.00,
  '2026-08-21'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '850c7c5b-5dd5-5fde-b605-e40ecfc1fc84',
  2,
  550.00,
  '2026-08-28'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '850c7c5b-5dd5-5fde-b605-e40ecfc1fc84',
  3,
  550.00,
  '2026-09-04'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '850c7c5b-5dd5-5fde-b605-e40ecfc1fc84',
  4,
  550.00,
  '2026-09-11'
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
  'eb178e27-2139-5e1b-8a49-5bbecce7b73f',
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
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'eb178e27-2139-5e1b-8a49-5bbecce7b73f',
  1,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'eb178e27-2139-5e1b-8a49-5bbecce7b73f',
  2,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'eb178e27-2139-5e1b-8a49-5bbecce7b73f',
  3,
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
  'cba85334-75b4-5b02-9f45-dca2335a3794',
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
  4950.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cba85334-75b4-5b02-9f45-dca2335a3794',
  1,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cba85334-75b4-5b02-9f45-dca2335a3794',
  2,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'cba85334-75b4-5b02-9f45-dca2335a3794',
  3,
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
  '61a7c3c2-880f-528b-be9c-06c94d195354',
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
  0.00,
  6600.00,
  1600.00,
  'completed',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '61a7c3c2-880f-528b-be9c-06c94d195354',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '61a7c3c2-880f-528b-be9c-06c94d195354',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '61a7c3c2-880f-528b-be9c-06c94d195354',
  3,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '61a7c3c2-880f-528b-be9c-06c94d195354',
  4,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '61a7c3c2-880f-528b-be9c-06c94d195354',
  5,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '61a7c3c2-880f-528b-be9c-06c94d195354',
  6,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '61a7c3c2-880f-528b-be9c-06c94d195354',
  7,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '61a7c3c2-880f-528b-be9c-06c94d195354',
  8,
  550.00,
  '2026-08-03'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '61a7c3c2-880f-528b-be9c-06c94d195354',
  9,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '61a7c3c2-880f-528b-be9c-06c94d195354',
  10,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '61a7c3c2-880f-528b-be9c-06c94d195354',
  11,
  550.00,
  '2026-08-14'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '61a7c3c2-880f-528b-be9c-06c94d195354',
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
  'e26737fe-89a3-5125-b7a5-bb52fbe381e1',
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
  5000.00,
  5550.00,
  550.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=750.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e26737fe-89a3-5125-b7a5-bb52fbe381e1',
  1,
  550.00,
  '2026-08-14'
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
  '9cd23e69-a9b3-5b21-922e-826a9c7a4054',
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
  0.00,
  3300.00,
  -1700.00,
  'completed',
  'Excel cycle box 1; fee=350.0; cycle_total=-1350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9cd23e69-a9b3-5b21-922e-826a9c7a4054',
  1,
  550.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9cd23e69-a9b3-5b21-922e-826a9c7a4054',
  2,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9cd23e69-a9b3-5b21-922e-826a9c7a4054',
  3,
  550.00,
  '2026-11-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9cd23e69-a9b3-5b21-922e-826a9c7a4054',
  4,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9cd23e69-a9b3-5b21-922e-826a9c7a4054',
  5,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '9cd23e69-a9b3-5b21-922e-826a9c7a4054',
  6,
  550.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '2ce0d05f-f57d-58ac-b2b5-def0bf9f7b10',
  'LN-0087',
  'a72be3cd-bfdf-59ee-97e8-2f2b4ffcdb8b',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  null,
  12,
  3,
  null,
  null,
  0.00,
  0.00,
  -5000.00,
  'completed',
  'Excel cycle box 2; fee=200.0; cycle_total=-4800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '52a8eca3-779a-5b00-98eb-c4e4ab2cf159',
  'LN-0088',
  'a72be3cd-bfdf-59ee-97e8-2f2b4ffcdb8b',
  '92f46de4-74bb-5856-a6da-454155adc961',
  3,
  5000.00,
  null,
  12,
  3,
  null,
  null,
  0.00,
  0.00,
  0.00,
  'active',
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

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
  '0adf6b2d-2377-5e76-9c14-99ebad52a22d',
  'LN-0089',
  'eb2f0e9f-fabf-5f80-802f-e09f4090a418',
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
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0adf6b2d-2377-5e76-9c14-99ebad52a22d',
  1,
  550.00,
  '2026-06-12'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0adf6b2d-2377-5e76-9c14-99ebad52a22d',
  2,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0adf6b2d-2377-5e76-9c14-99ebad52a22d',
  3,
  550.00,
  '2026-06-19'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0adf6b2d-2377-5e76-9c14-99ebad52a22d',
  4,
  550.00,
  '2026-06-26'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0adf6b2d-2377-5e76-9c14-99ebad52a22d',
  5,
  550.00,
  '2026-07-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0adf6b2d-2377-5e76-9c14-99ebad52a22d',
  6,
  550.00,
  '2026-07-10'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0adf6b2d-2377-5e76-9c14-99ebad52a22d',
  7,
  550.00,
  '2026-07-17'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0adf6b2d-2377-5e76-9c14-99ebad52a22d',
  8,
  550.00,
  '2026-07-24'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0adf6b2d-2377-5e76-9c14-99ebad52a22d',
  9,
  550.00,
  '2026-07-31'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0adf6b2d-2377-5e76-9c14-99ebad52a22d',
  10,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0adf6b2d-2377-5e76-9c14-99ebad52a22d',
  11,
  550.00,
  '2026-08-07'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '0adf6b2d-2377-5e76-9c14-99ebad52a22d',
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
  'c1490645-581c-520b-b904-44067da791c5',
  'LN-0090',
  'eb2f0e9f-fabf-5f80-802f-e09f4090a418',
  '92f46de4-74bb-5856-a6da-454155adc961',
  2,
  5000.00,
  550.00,
  12,
  3,
  '2026-08-14',
  '2026-08-14',
  6050.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 2; fee=200.0; cycle_total=1800.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'c1490645-581c-520b-b904-44067da791c5',
  1,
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
  '6f5340bb-5aca-5037-8727-c9cf0a459ac5',
  'LN-0091',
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
  'Excel cycle box 3; fee=350.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6f5340bb-5aca-5037-8727-c9cf0a459ac5',
  1,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6f5340bb-5aca-5037-8727-c9cf0a459ac5',
  2,
  550.00,
  null
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '6f5340bb-5aca-5037-8727-c9cf0a459ac5',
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
  'e82d9397-5b73-5b07-81f3-d952f8984345',
  'LN-0092',
  '63f7be51-883e-5240-a3fd-75525c64db9c',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-09-25',
  '2026-11-27',
  1100.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82d9397-5b73-5b07-81f3-d952f8984345',
  1,
  550.00,
  '2026-09-25'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82d9397-5b73-5b07-81f3-d952f8984345',
  2,
  550.00,
  '2026-10-02'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82d9397-5b73-5b07-81f3-d952f8984345',
  3,
  550.00,
  '2026-10-09'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82d9397-5b73-5b07-81f3-d952f8984345',
  4,
  550.00,
  '2026-10-16'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82d9397-5b73-5b07-81f3-d952f8984345',
  5,
  550.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82d9397-5b73-5b07-81f3-d952f8984345',
  6,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82d9397-5b73-5b07-81f3-d952f8984345',
  7,
  550.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82d9397-5b73-5b07-81f3-d952f8984345',
  8,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82d9397-5b73-5b07-81f3-d952f8984345',
  9,
  550.00,
  '2026-11-20'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'e82d9397-5b73-5b07-81f3-d952f8984345',
  10,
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
  'a5033a3d-14cb-5bc6-b513-1aa4db667ed2',
  'LN-0093',
  '8c1302d1-3c8f-58bd-84ce-8b0fb6e4f1d0',
  '92f46de4-74bb-5856-a6da-454155adc961',
  1,
  5000.00,
  550.00,
  12,
  3,
  '2026-10-23',
  '2026-11-27',
  3850.00,
  6600.00,
  1600.00,
  'active',
  'Excel cycle box 1; fee=350.0; cycle_total=1950.0'
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a5033a3d-14cb-5bc6-b513-1aa4db667ed2',
  1,
  550.00,
  '2026-10-23'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a5033a3d-14cb-5bc6-b513-1aa4db667ed2',
  2,
  550.00,
  '2026-10-30'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a5033a3d-14cb-5bc6-b513-1aa4db667ed2',
  3,
  550.00,
  '2026-11-06'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a5033a3d-14cb-5bc6-b513-1aa4db667ed2',
  4,
  550.00,
  '2026-11-13'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;

insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  'a5033a3d-14cb-5bc6-b513-1aa4db667ed2',
  5,
  550.00,
  '2026-11-27'
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;


-- Seed summary: borrowers=38, cycles=93, payments=559
commit;