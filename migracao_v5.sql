begin;
alter table public.games add column if not exists kind text not null default 'game';
alter table public.games add column if not exists recommendation text not null default '';
alter table public.games add column if not exists seasons integer;
alter table public.games drop constraint if exists games_status_check;
alter table public.games drop constraint if exists games_kind_status_check;
alter table public.games add constraint games_kind_status_check check (
 (kind='game' and status in ('Salvo','Jogando','Zerado','Zerado 100%','Abandonado')) or
 (kind='series' and status in ('Quero assistir','Assistindo','Finalizada','Aguardando temporada','Abandonada')) or
 (kind='movie' and status in ('Quero assistir','Assistindo','Assistido','Abandonado'))
);
alter table public.games drop constraint if exists games_recommendation_check;
alter table public.games add constraint games_recommendation_check check (recommendation in ('','good','recommend','must'));
alter table public.games drop constraint if exists games_seasons_check;
alter table public.games add constraint games_seasons_check check (seasons is null or (kind='series' and seasons between 0 and 999));
commit;
