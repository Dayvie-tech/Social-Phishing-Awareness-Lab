-- SPAL: safe awareness training data only. Never store credentials, OTPs, cookies or tokens.
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  created_at timestamptz not null default now()
);
create table if not exists public.lab_scenarios (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  platform text not null check (platform in ('Facebook','Instagram','X')),
  title text not null,
  difficulty text not null check (difficulty in ('Beginner','Intermediate','Advanced')),
  description text not null,
  warning_signs jsonb not null default '[]'::jsonb,
  is_published boolean not null default false,
  created_at timestamptz not null default now()
);
create table if not exists public.simulation_events (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  scenario_id uuid references public.lab_scenarios(id) on delete set null,
  event_type text not null check (event_type in ('scenario_opened','warning_signs_revealed','scenario_completed','quiz_completed','reported')),
  created_at timestamptz not null default now()
);
create table if not exists public.quiz_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  quiz_slug text not null,
  score integer not null check (score between 0 and 100),
  completed_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.lab_scenarios enable row level security;
alter table public.simulation_events enable row level security;
alter table public.quiz_attempts enable row level security;
create policy "Users can read own profile" on public.profiles for select to authenticated using ((select auth.uid()) = id);
create policy "Users can create own profile" on public.profiles for insert to authenticated with check ((select auth.uid()) = id);
create policy "Users can update own profile" on public.profiles for update to authenticated using ((select auth.uid()) = id) with check ((select auth.uid()) = id);
create policy "Authenticated users can read published scenarios" on public.lab_scenarios for select to authenticated using (is_published = true);
create policy "Users can read own simulation events" on public.simulation_events for select to authenticated using ((select auth.uid()) = user_id);
create policy "Users can record own safe events" on public.simulation_events for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "Users can read own quiz attempts" on public.quiz_attempts for select to authenticated using ((select auth.uid()) = user_id);
create policy "Users can record own quiz attempts" on public.quiz_attempts for insert to authenticated with check ((select auth.uid()) = user_id);
grant select, insert, update on public.profiles to authenticated;
grant select on public.lab_scenarios to authenticated;
grant select, insert on public.simulation_events to authenticated;
grant select, insert on public.quiz_attempts to authenticated;
