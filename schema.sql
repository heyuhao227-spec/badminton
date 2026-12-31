-- 已在 Supabase SQL Editor 执行过（2026-12-31）。留档备查。
create table players (
  id bigint generated always as identity primary key,
  name text not null unique,
  created_at timestamptz not null default now()
);

create table matches (
  id bigint generated always as identity primary key,
  played_on date not null default current_date,
  kind text not null check (kind in ('singles','doubles')),
  team_a bigint[] not null,          -- 球员 id
  team_b bigint[] not null,
  games jsonb not null,              -- [[21,15],[18,21],...]，每局 [A方得分, B方得分]
  points_per_game int,               -- 当场约定的每局分数
  best_of int,                       -- 当场约定的局数
  winner text not null check (winner in ('A','B')),
  note text,
  created_at timestamptz not null default now()
);

-- 朋友圈子使用：知道网址即可读写
alter table players enable row level security;
alter table matches enable row level security;
create policy open_all on players for all to anon, authenticated using (true) with check (true);
create policy open_all on matches for all to anon, authenticated using (true) with check (true);
grant select, insert, update, delete on players, matches to anon, authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;

-- 分组（2026-12-31 新增）
create table player_groups (
  id bigint generated always as identity primary key,
  name text not null unique,
  member_ids bigint[] not null default '{}',   -- 组内球员 id
  created_at timestamptz not null default now()
);
alter table player_groups enable row level security;
create policy open_all on player_groups for all to anon, authenticated using (true) with check (true);
grant select, insert, update, delete on player_groups to anon, authenticated;
