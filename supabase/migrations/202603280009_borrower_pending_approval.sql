-- Borrowers created by collectors start as pending until an admin approves.

alter table public.borrowers drop constraint if exists borrowers_status_check;

alter table public.borrowers
  add constraint borrowers_status_check
  check (status in ('active', 'inactive', 'overdue', 'pending', 'rejected'));

-- Collectors may only create pending accounts assigned to themselves.
drop policy if exists "Collectors insert own borrowers" on public.borrowers;
create policy "Collectors insert own borrowers"
on public.borrowers for insert to authenticated
with check (
  public.current_collector_id() is not null
  and collector_id = public.current_collector_id()
  and status = 'pending'
);

-- Collectors may edit their pending submissions only (cannot self-approve).
drop policy if exists "Collectors update own borrowers" on public.borrowers;
create policy "Collectors update own borrowers"
on public.borrowers for update to authenticated
using (
  public.current_collector_id() is not null
  and collector_id = public.current_collector_id()
  and status = 'pending'
)
with check (
  public.current_collector_id() is not null
  and collector_id = public.current_collector_id()
  and status = 'pending'
);
