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

-- 안 본 기록 표시용 (사람별로 어떤 기록을 언제 봤는지)
alter table public.visits add column if not exists updated_by_email text;
create table if not exists public.visit_reads (
  user_id uuid not null default auth.uid(),
  visit_id uuid not null references public.visits(id) on delete cascade,
  seen_at timestamptz not null default now(),
  primary key (user_id, visit_id)
);
grant select, insert, update, delete on public.visit_reads to authenticated;
alter table public.visit_reads enable row level security;
drop policy if exists "own reads" on public.visit_reads;
create policy "own reads" on public.visit_reads
  for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());

-- 댓글 (상대방 댓글 1개 + 작성자 답글 1개)
alter table public.visits add column if not exists comment text;
alter table public.visits add column if not exists comment_by text;
alter table public.visits add column if not exists comment_at timestamptz;
alter table public.visits add column if not exists reply text;
alter table public.visits add column if not exists reply_at timestamptz;

-- 여러 번 방문 기록 (예전 방문은 history에 최신순으로 쌓여요)
alter table public.visits add column if not exists history jsonb not null default '[]'::jsonb;
alter table public.visits add column if not exists memo_by text;

-- 둘이 같이 쓰는 설정 (기념일 등)
create table if not exists public.app_settings (
  key text primary key,
  value jsonb,
  updated_at timestamptz not null default now()
);
grant select, insert, update on public.app_settings to authenticated;
alter table public.app_settings enable row level security;
drop policy if exists "members settings" on public.app_settings;
create policy "members settings" on public.app_settings
  for all to authenticated using (true) with check (true);
