create table if not exists public.rescue_issues (
 id uuid primary key default gen_random_uuid(),
 created_at timestamptz not null default now(),
 complaint text not null,
 category text not null,
 priority text not null check (priority in ('low','medium','high','critical')),
 department text not null,
 plan text not null,
 status text not null default 'open' check (status in ('open','in_progress','resolved'))
);
create table if not exists public.rescue_actions (
 id bigint generated always as identity primary key,
 issue_id uuid not null references public.rescue_issues(id),
 created_at timestamptz not null default now(),
 action text not null
);
alter table public.rescue_issues enable row level security;
alter table public.rescue_actions enable row level security;
revoke all on public.rescue_issues, public.rescue_actions from anon, authenticated;
grant select, insert, update on public.rescue_issues, public.rescue_actions to service_role;
grant usage, select on sequence public.rescue_actions_id_seq to service_role;
