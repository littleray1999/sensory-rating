-- =====================================================================
--  Sensory Rating — database setup for Supabase
--  Paste this whole file into Supabase: SQL Editor → New query → Run.
--  Safe to run more than once.
-- =====================================================================

-- ---------- Places ----------
create table if not exists public.places (
  id          uuid primary key default gen_random_uuid(),
  name        text not null check (char_length(name) between 1 and 80),
  category    text not null default 'Other' check (char_length(category) <= 40),
  address     text not null default '' check (char_length(address) <= 120),
  created_by  uuid default auth.uid() references auth.users(id) on delete set null,
  created_at  timestamptz not null default now()
);
-- Stops exact duplicates like two "Mill Mall, Tempe" entries
create unique index if not exists places_unique_name_addr
  on public.places (lower(name), lower(address));

-- ---------- Reviews (ratings) ----------
create table if not exists public.reviews (
  id          uuid primary key default gen_random_uuid(),
  place_id    uuid not null references public.places(id) on delete cascade,
  user_id     uuid not null default auth.uid() references auth.users(id) on delete cascade,
  author      text not null default '' check (char_length(author) <= 40),
  visit_date  date not null check (visit_date <= current_date + 1),
  visit_time  time not null,
  noise       smallint not null check (noise   between 1 and 5),
  crowd       smallint not null check (crowd   between 1 and 5),
  light       smallint not null check (light   between 1 and 5),
  smell       smallint not null check (smell   between 1 and 5),
  visual      smallint not null check (visual  between 1 and 5),
  temp        smallint not null check (temp    between 1 and 5),
  predict     smallint not null check (predict between 1 and 5),
  acc         text[] not null default '{}' check (cardinality(acc) <= 20),
  expect      text not null default '' check (char_length(expect) <= 1000),
  tips        text not null default '' check (char_length(tips) <= 1000),
  hidden      boolean not null default false,
  created_at  timestamptz not null default now()
);
create index if not exists reviews_place_idx on public.reviews (place_id) where not hidden;

-- ---------- Reports ----------
create table if not exists public.reports (
  id          uuid primary key default gen_random_uuid(),
  review_id   uuid not null references public.reviews(id) on delete cascade,
  reporter    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  reason      text not null default '' check (char_length(reason) <= 200),
  created_at  timestamptz not null default now(),
  unique (review_id, reporter)          -- one report per person per rating
);

-- When 3 different people report a rating, hide it for everyone.
create or replace function public.hide_reported_review()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if (select count(*) from public.reports where review_id = new.review_id) >= 3 then
    update public.reviews set hidden = true where id = new.review_id;
  end if;
  return new;
end $$;
drop trigger if exists on_report_hide on public.reports;
create trigger on_report_hide after insert on public.reports
  for each row execute function public.hide_reported_review();

-- Simple anti-spam: at most 20 ratings per person per day.
create or replace function public.limit_reviews()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if (select count(*) from public.reviews
      where user_id = auth.uid() and created_at > now() - interval '1 day') >= 20 then
    raise exception 'Too many ratings today. Please try again tomorrow.';
  end if;
  return new;
end $$;
drop trigger if exists on_review_limit on public.reviews;
create trigger on_review_limit before insert on public.reviews
  for each row execute function public.limit_reviews();

-- ---------- Table permissions for the app ----------
-- (Newer Supabase projects don't grant these automatically. The security rules above still decide which rows.)
grant usage on schema public to anon, authenticated;
grant select on public.places, public.reviews to anon, authenticated;
grant insert on public.places to authenticated;
grant insert, delete on public.reviews to authenticated;
grant insert on public.reports to authenticated;

-- ---------- Security rules (Row Level Security) ----------
alter table public.places  enable row level security;
alter table public.reviews enable row level security;
alter table public.reports enable row level security;

drop policy if exists "places readable by all"   on public.places;
drop policy if exists "signed-in users add places" on public.places;
create policy "places readable by all" on public.places
  for select using (true);
create policy "signed-in users add places" on public.places
  for insert to authenticated with check (created_by = auth.uid());

drop policy if exists "visible reviews readable" on public.reviews;
drop policy if exists "users add own reviews"    on public.reviews;
drop policy if exists "users delete own reviews" on public.reviews;
create policy "visible reviews readable" on public.reviews
  for select using (hidden = false or user_id = auth.uid());
create policy "users add own reviews" on public.reviews
  for insert to authenticated with check (user_id = auth.uid() and hidden = false);
create policy "users delete own reviews" on public.reviews
  for delete to authenticated using (user_id = auth.uid());

drop policy if exists "users can report" on public.reports;
create policy "users can report" on public.reports
  for insert to authenticated with check (reporter = auth.uid());
-- (No one can read reports through the app. You see them in the Supabase dashboard.)

-- Handy view for you, the owner: reported ratings, most-reported first.
-- Open it in Supabase: Table Editor → moderation_queue.
create or replace view public.moderation_queue with (security_invoker = true) as
  select r.id as review_id, p.name as place, r.author, r.expect, r.tips, r.hidden,
         count(rep.id) as reports, string_agg(rep.reason, ' | ') as reasons
  from public.reviews r
  join public.places p on p.id = r.place_id
  join public.reports rep on rep.review_id = r.id
  group by r.id, p.name
  order by reports desc;
revoke all on public.moderation_queue from anon, authenticated;

-- ---------- Account deletion (required by Google Play) ----------
-- Lets a signed-in person delete their account and all their ratings from inside the app.
create or replace function public.delete_my_account()
returns void language plpgsql security definer set search_path = public, auth as $$
begin
  if auth.uid() is null then raise exception 'Not signed in'; end if;
  delete from public.reviews where user_id = auth.uid();
  delete from public.reports where reporter = auth.uid();
  update public.places set created_by = null where created_by = auth.uid();
  delete from auth.users where id = auth.uid();
end $$;
revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
