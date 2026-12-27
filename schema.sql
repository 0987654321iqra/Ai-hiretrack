-- HireTrack AI database (Supabase / PostgreSQL)

create table if not exists jobs (
  id             bigserial primary key,
  job_key        text unique not null,      -- prevents duplicate jobs
  source         text,
  company        text,
  title          text,
  location       text,
  url            text,
  description    text,
  posted_at      timestamptz,
  collected_at   timestamptz default now(),
  match_score    int,                       -- 0 to 100, set by the AI
  match_reason   text,
  missing_skills text,
  matched_at     timestamptz,
  emailed_at     timestamptz                -- set once a job has been emailed
);

create table if not exists profiles (
  id               bigserial primary key,
  name             text,
  email            text unique,
  headline         text,
  skills           text,
  years_experience numeric,
  profile          jsonb,
  cv_text          text,
  created_at       timestamptz default now()
);
