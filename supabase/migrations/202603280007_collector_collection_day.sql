-- Collector weekly collection day (e.g. Jenny = Friday)
alter table public.collectors
  add column if not exists collection_day text
  check (
    collection_day is null
    or collection_day in (
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday'
    )
  );

update public.collectors
set collection_day = 'Friday'
where collector_no = 'COL-0001'
  and collection_day is null;
