-- নিচের YOUR_EMAIL@gmail.com (ছোট হাতের অক্ষরে) আপনার Gmail দিয়ে বদলান
create function public.is_admin() returns boolean language sql stable
as $$ select coalesce(auth.jwt()->>'email','') = 'YOUR_EMAIL@gmail.com' $$;

create table public.settings (id int primary key, data jsonb not null default '{}');
create table public.apps (id bigint generated always as identity primary key,
  name text not null, version text, description text, icon text, url text not null);

alter table public.settings enable row level security;
alter table public.apps enable row level security;
grant select on public.settings, public.apps to anon, authenticated;
grant insert, update, delete on public.settings, public.apps to authenticated;

create policy r1 on public.settings for select using (true);
create policy r2 on public.apps for select using (true);
create policy w1 on public.settings for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy w2 on public.apps for all to authenticated using (public.is_admin()) with check (public.is_admin());

insert into storage.buckets (id, name, public) values ('files','files',true);
create policy f1 on storage.objects for all to authenticated
  using (bucket_id='files' and public.is_admin()) with check (bucket_id='files' and public.is_admin());
