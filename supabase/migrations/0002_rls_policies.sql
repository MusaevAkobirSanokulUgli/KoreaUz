-- Enable RLS on all tables
alter table public.profiles enable row level security;
alter table public.learn_units enable row level security;
alter table public.learn_lessons enable row level security;
alter table public.user_progress enable row level security;
alter table public.mock_tests enable row level security;
alter table public.test_attempts enable row level security;
alter table public.guide_categories enable row level security;
alter table public.guide_articles enable row level security;
alter table public.checklist_templates enable row level security;
alter table public.user_checklist_progress enable row level security;
alter table public.posts enable row level security;
alter table public.comments enable row level security;
alter table public.post_votes enable row level security;
alter table public.comment_votes enable row level security;

-- Profiles: users can read all, update only own
create policy "Public profiles are viewable by everyone" on public.profiles for select using (true);
create policy "Users can update own profile" on public.profiles for update using (auth.uid() = id);
create policy "Users can insert own profile" on public.profiles for insert with check (auth.uid() = id);

-- Learn Units: public read
create policy "Units are viewable by everyone" on public.learn_units for select using (true);

-- Learn Lessons: public read (premium gating in app)
create policy "Lessons are viewable by everyone" on public.learn_lessons for select using (true);

-- User Progress: users manage own
create policy "Users can view own progress" on public.user_progress for select using (auth.uid() = user_id);
create policy "Users can insert own progress" on public.user_progress for insert with check (auth.uid() = user_id);
create policy "Users can update own progress" on public.user_progress for update using (auth.uid() = user_id);

-- Mock Tests: public read
create policy "Tests are viewable by everyone" on public.mock_tests for select using (true);

-- Test Attempts: users manage own
create policy "Users can view own attempts" on public.test_attempts for select using (auth.uid() = user_id);
create policy "Users can insert own attempts" on public.test_attempts for insert with check (auth.uid() = user_id);

-- Guide: public read
create policy "Categories are viewable by everyone" on public.guide_categories for select using (true);
create policy "Articles are viewable by everyone" on public.guide_articles for select using (true);

-- Checklists: templates public, progress user-owned
create policy "Templates are viewable by everyone" on public.checklist_templates for select using (true);
create policy "Users can view own checklist" on public.user_checklist_progress for select using (auth.uid() = user_id);
create policy "Users can insert own checklist" on public.user_checklist_progress for insert with check (auth.uid() = user_id);
create policy "Users can update own checklist" on public.user_checklist_progress for update using (auth.uid() = user_id);

-- Posts: public read, auth write
create policy "Posts are viewable by everyone" on public.posts for select using (true);
create policy "Auth users can create posts" on public.posts for insert with check (auth.uid() = author_id);
create policy "Users can update own posts" on public.posts for update using (auth.uid() = author_id);
create policy "Users can delete own posts" on public.posts for delete using (auth.uid() = author_id);

-- Comments: public read, auth write
create policy "Comments are viewable by everyone" on public.comments for select using (true);
create policy "Auth users can create comments" on public.comments for insert with check (auth.uid() = author_id);
create policy "Users can update own comments" on public.comments for update using (auth.uid() = author_id);
create policy "Users can delete own comments" on public.comments for delete using (auth.uid() = author_id);

-- Votes: user-scoped
create policy "Users can view own post votes" on public.post_votes for select using (auth.uid() = user_id);
create policy "Users can insert post votes" on public.post_votes for insert with check (auth.uid() = user_id);
create policy "Users can update post votes" on public.post_votes for update using (auth.uid() = user_id);
create policy "Users can delete post votes" on public.post_votes for delete using (auth.uid() = user_id);

create policy "Users can view own comment votes" on public.comment_votes for select using (auth.uid() = user_id);
create policy "Users can insert comment votes" on public.comment_votes for insert with check (auth.uid() = user_id);
create policy "Users can update comment votes" on public.comment_votes for update using (auth.uid() = user_id);
create policy "Users can delete comment votes" on public.comment_votes for delete using (auth.uid() = user_id);

-- Vote trigger: update post upvote count
create or replace function public.update_post_votes()
returns trigger as $$
begin
  if (TG_OP = 'INSERT') then
    update public.posts set upvotes = upvotes + NEW.value where id = NEW.post_id;
  elsif (TG_OP = 'UPDATE') then
    update public.posts set upvotes = upvotes - OLD.value + NEW.value where id = NEW.post_id;
  elsif (TG_OP = 'DELETE') then
    update public.posts set upvotes = upvotes - OLD.value where id = OLD.post_id;
  end if;
  return coalesce(NEW, OLD);
end;
$$ language plpgsql security definer;

create trigger on_post_vote_change
  after insert or update or delete on public.post_votes
  for each row execute procedure public.update_post_votes();

-- Comment count trigger
create or replace function public.update_comment_count()
returns trigger as $$
begin
  if (TG_OP = 'INSERT') then
    update public.posts set comment_count = comment_count + 1 where id = NEW.post_id;
  elsif (TG_OP = 'DELETE') then
    update public.posts set comment_count = comment_count - 1 where id = OLD.post_id;
  end if;
  return coalesce(NEW, OLD);
end;
$$ language plpgsql security definer;

create trigger on_comment_change
  after insert or delete on public.comments
  for each row execute procedure public.update_comment_count();

-- XP trigger: update profile total_xp when progress changes
create or replace function public.update_total_xp()
returns trigger as $$
begin
  update public.profiles
  set total_xp = (
    select coalesce(sum(xp_earned), 0) from public.user_progress where user_id = NEW.user_id
  )
  where id = NEW.user_id;
  return NEW;
end;
$$ language plpgsql security definer;

create trigger on_progress_change
  after insert or update on public.user_progress
  for each row execute procedure public.update_total_xp();
