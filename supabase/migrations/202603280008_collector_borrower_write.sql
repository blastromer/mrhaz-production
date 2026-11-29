-- Allow active collectors (linked via collectors.profile_id) to create/update
-- borrowers assigned to themselves. Admins/managers keep full manage policy.

create or replace function public.current_collector_id()
returns uuid
language sql
stable
security definer
set search_path = public
as $$
  select c.id
  from public.collectors c
  where c.profile_id = auth.uid()
    and c.is_active = true
  limit 1;
$$;

drop policy if exists "Collectors insert own borrowers" on public.borrowers;
create policy "Collectors insert own borrowers"
on public.borrowers for insert to authenticated
with check (
  public.current_collector_id() is not null
  and collector_id = public.current_collector_id()
);

drop policy if exists "Collectors update own borrowers" on public.borrowers;
create policy "Collectors update own borrowers"
on public.borrowers for update to authenticated
using (
  public.current_collector_id() is not null
  and collector_id = public.current_collector_id()
)
with check (
  public.current_collector_id() is not null
  and collector_id = public.current_collector_id()
);
