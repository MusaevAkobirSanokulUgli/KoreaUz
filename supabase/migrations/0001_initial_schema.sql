-- KoreaUz Database Schema

-- Profiles (extends auth.users)
create table public.profiles (
  id uuid references auth.users on delete cascade primary key,
  username text unique,
  full_name text,
  avatar_url text,
  language text not null default 'uz' check (language in ('uz', 'ru', 'ko')),
  goal text not null default 'eps_topik' check (goal in ('eps_topik', 'university', 'business')),
  country text not null default 'UZ' check (country in ('KR', 'UZ')),
  total_xp integer not null default 0,
  created_at timestamptz not null default now()
);

-- Auto-create profile on user sign-up
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, username, full_name, avatar_url)
  values (
    new.id,
    new.raw_user_meta_data ->> 'username',
    new.raw_user_meta_data ->> 'full_name',
    new.raw_user_meta_data ->> 'avatar_url'
  );
  return new;
end;
$$ language plpgsql security definer;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- Learning Units
create table public.learn_units (
  id uuid primary key default gen_random_uuid(),
  order_index integer not null,
  title_uz text not null,
  title_ru text not null default '',
  title_ko text not null default '',
  description_uz text not null default '',
  difficulty integer not null default 1,
  is_premium boolean not null default false
);

-- Learning Lessons
create table public.learn_lessons (
  id uuid primary key default gen_random_uuid(),
  unit_id uuid not null references public.learn_units on delete cascade,
  order_index integer not null,
  type text not null check (type in ('vocabulary', 'grammar', 'listening', 'quiz')),
  title_uz text not null,
  title_ru text not null default '',
  title_ko text not null default '',
  content jsonb not null default '{}',
  xp_reward integer not null default 10,
  is_premium boolean not null default false
);

-- User Progress
create table public.user_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles on delete cascade,
  lesson_id uuid not null references public.learn_lessons on delete cascade,
  status text not null default 'not_started' check (status in ('not_started', 'in_progress', 'completed')),
  score integer,
  attempts integer not null default 0,
  xp_earned integer not null default 0,
  completed_at timestamptz,
  unique (user_id, lesson_id)
);

-- Mock Tests
create table public.mock_tests (
  id uuid primary key default gen_random_uuid(),
  title_uz text not null,
  title_ru text not null default '',
  section text not null check (section in ('listening', 'reading')),
  questions jsonb not null default '[]',
  time_limit_secs integer not null default 1200,
  is_premium boolean not null default false
);

-- Test Attempts
create table public.test_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles on delete cascade,
  test_id uuid not null references public.mock_tests on delete cascade,
  score integer not null,
  answers jsonb not null default '[]',
  time_taken_secs integer not null,
  created_at timestamptz not null default now()
);

-- Guide Categories
create table public.guide_categories (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  title_uz text not null,
  title_ru text not null default '',
  title_ko text not null default '',
  icon text not null default 'file-text',
  order_index integer not null default 0
);

-- Guide Articles
create table public.guide_articles (
  id uuid primary key default gen_random_uuid(),
  category_id uuid not null references public.guide_categories on delete cascade,
  slug text not null,
  title_uz text not null,
  title_ru text not null default '',
  body_uz text not null default '',
  body_ru text not null default '',
  is_emergency boolean not null default false,
  order_index integer not null default 0,
  unique (category_id, slug)
);

-- Checklist Templates
create table public.checklist_templates (
  id uuid primary key default gen_random_uuid(),
  goal text not null check (goal in ('eps_topik', 'university', 'business')),
  title_uz text not null,
  title_ru text not null default '',
  items jsonb not null default '[]'
);

-- User Checklist Progress
create table public.user_checklist_progress (
  user_id uuid not null references public.profiles on delete cascade,
  template_id uuid not null references public.checklist_templates on delete cascade,
  completed_items text[] not null default '{}',
  primary key (user_id, template_id)
);

-- Forum Posts
create table public.posts (
  id uuid primary key default gen_random_uuid(),
  author_id uuid not null references public.profiles on delete cascade,
  category text not null check (category in ('jobs', 'housing', 'eps_topik', 'general')),
  title text not null,
  body text not null,
  upvotes integer not null default 0,
  comment_count integer not null default 0,
  created_at timestamptz not null default now()
);

-- Comments
create table public.comments (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.posts on delete cascade,
  author_id uuid not null references public.profiles on delete cascade,
  parent_id uuid references public.comments on delete cascade,
  body text not null,
  upvotes integer not null default 0,
  created_at timestamptz not null default now()
);

-- Post Votes
create table public.post_votes (
  user_id uuid not null references public.profiles on delete cascade,
  post_id uuid not null references public.posts on delete cascade,
  value smallint not null check (value in (1, -1)),
  primary key (user_id, post_id)
);

-- Comment Votes
create table public.comment_votes (
  user_id uuid not null references public.profiles on delete cascade,
  comment_id uuid not null references public.comments on delete cascade,
  value smallint not null check (value in (1, -1)),
  primary key (user_id, comment_id)
);

-- Indexes
create index idx_learn_lessons_unit on public.learn_lessons (unit_id, order_index);
create index idx_user_progress_user on public.user_progress (user_id);
create index idx_guide_articles_category on public.guide_articles (category_id, order_index);
create index idx_posts_category on public.posts (category, created_at desc);
create index idx_comments_post on public.comments (post_id, created_at);
create index idx_test_attempts_user on public.test_attempts (user_id, created_at desc);
