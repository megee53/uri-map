-- Supabase > SQL Editor 에 통째로 붙여넣고 Run 하세요.

-- 1) 기록 테이블
create table if not exists public.visits (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  address text,
  lat double precision,
  lng double precision,
  kind text not null default 'visited',   -- visited: 다녀온 곳 / wish: 가고 싶은 곳
  visit_date date default current_date,
  memo text,
  category text,
  photos text[] not null default '{}',
  created_by_email text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- 2) 로그인한 사람(= 둘)만 읽고 쓰기
alter table public.visits enable row level security;
drop policy if exists "members can do all" on public.visits;
create policy "members can do all" on public.visits
  for all to authenticated using (true) with check (true);

-- 3) 상대방이 입력하면 바로 화면에 반영되도록 실시간 켜기
alter publication supabase_realtime add table public.visits;

-- 4) 사진 저장소
insert into storage.buckets (id, name, public)
values ('photos', 'photos', true)
on conflict (id) do nothing;

drop policy if exists "members upload photos" on storage.objects;
create policy "members upload photos" on storage.objects
  for insert to authenticated with check (bucket_id = 'photos');

drop policy if exists "members delete photos" on storage.objects;
create policy "members delete photos" on storage.objects
  for delete to authenticated using (bucket_id = 'photos');

-- (이미 위 SQL을 실행한 적이 있다면 아래 네 줄만 실행하면 돼요)
alter table public.visits add column if not exists kind text not null default 'visited';
alter table public.visits alter column visit_date drop not null;
alter table public.visits add column if not exists category text;
alter table public.visits add column if not exists course_order int;
