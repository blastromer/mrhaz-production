-- Roles + profiles foundation for MR. HAZ system users

create extension if not exists "pgcrypto";

create table if not exists public.roles (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  name text not null,
  created_at timestamptz not null default now()
);

insert into public.roles (code, name)
values
  ('admin', 'Admin'),
  ('manager', 'Manager'),
  ('collector', 'Collector'),
  ('accountant', 'Accountant'),
  ('viewer', 'Viewer')
on conflict (code) do nothing;

create table if not exists public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  first_name text,
  middle_name text,
  last_name text,
  full_name text,
  phone text,
  avatar_url text,
  role_id uuid references public.roles (id),
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists profiles_role_id_idx on public.profiles (role_id);
create index if not exists profiles_phone_idx on public.profiles (phone);

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists profiles_set_updated_at on public.profiles;
create trigger profiles_set_updated_at
before update on public.profiles
for each row
execute function public.set_updated_at();

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  viewer_role_id uuid;
begin
  select id into viewer_role_id from public.roles where code = 'viewer' limit 1;

  insert into public.profiles (
    id,
    first_name,
    middle_name,
    last_name,
    full_name,
    phone,
    role_id
  )
  values (
    new.id,
    nullif(new.raw_user_meta_data ->> 'first_name', ''),
    nullif(new.raw_user_meta_data ->> 'middle_name', ''),
    nullif(new.raw_user_meta_data ->> 'last_name', ''),
    nullif(new.raw_user_meta_data ->> 'full_name', ''),
    nullif(new.raw_user_meta_data ->> 'phone', ''),
    viewer_role_id
  )
  on conflict (id) do nothing;

  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
after insert on auth.users
for each row
execute function public.handle_new_user();

alter table public.roles enable row level security;
alter table public.profiles enable row level security;

drop policy if exists "Roles are readable by authenticated users" on public.roles;
create policy "Roles are readable by authenticated users"
on public.roles
for select
to authenticated
using (true);

drop policy if exists "Users can view own profile" on public.profiles;
create policy "Users can view own profile"
on public.profiles
for select
to authenticated
using (auth.uid() = id);

drop policy if exists "Users can update own profile" on public.profiles;
create policy "Users can update own profile"
on public.profiles
for update
to authenticated
using (auth.uid() = id)
with check (auth.uid() = id);
