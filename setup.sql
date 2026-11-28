-- Crie primeiro seu usuário em Authentication > Users.
-- Substitua o UUID abaixo pelo ID real do usuário administrador antes de executar.
create table if not exists public.gallery_admins (user_id uuid primary key references auth.users(id) on delete cascade);
alter table public.gallery_admins enable row level security;
revoke all on public.gallery_admins from anon, authenticated;
insert into public.gallery_admins values ('00000000-0000-0000-0000-000000000000') on conflict do nothing;
create or replace function public.is_gallery_admin() returns boolean language sql stable security definer set search_path = '' as $$ select exists(select 1 from public.gallery_admins where user_id = (select auth.uid())); $$;
revoke all on function public.is_gallery_admin() from public;
grant execute on function public.is_gallery_admin() to authenticated;
create table if not exists public.games (
 id text primary key, name text not null check (length(name) between 1 and 150),
 platform text not null check (length(platform) between 1 and 60), date date not null,
 status text not null check (status in ('Salvo','Jogando','Zerado','Abandonado')),
 genre text not null default '', notes text not null default '',
 cover text not null default '' check (length(cover)<= 1500000 and (cover='' or cover ~ '^data:image/webp;base64,[A-Za-z0-9+/=]+$')),
 created_at timestamptz not null default now()
);
alter table public.games enable row level security;
revoke all on public.games from anon, authenticated;
grant select on public.games to anon, authenticated;
grant insert, update, delete on public.games to authenticated;
drop policy if exists gallery_read on public.games;
create policy gallery_read on public.games for select to anon, authenticated using (true);
drop policy if exists gallery_write on public.games;
create policy gallery_write on public.games for all to authenticated using ((select public.is_gallery_admin())) with check ((select public.is_gallery_admin()));
