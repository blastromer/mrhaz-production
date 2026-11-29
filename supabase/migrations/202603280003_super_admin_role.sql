-- Super admin role + assign to founding user

insert into public.roles (code, name)
values ('super_admin', 'Super Admin')
on conflict (code) do nothing;

update public.profiles
set role_id = (select id from public.roles where code = 'super_admin' limit 1)
where id = 'e9df002f-b4b1-4400-8ade-e9e3f86815ca';
