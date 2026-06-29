create table if not exists fonapa_direct_collaboration_requests (
  id uuid primary key default gen_random_uuid(),
  researcher_id text,
  researcher_name text,
  researcher_url text,
  requester_name text not null,
  requester_email text not null,
  requester_role text,
  interest_level text,
  message text,
  created_at timestamptz default now()
);

create table if not exists fonapa_priority_selections (
  id uuid primary key default gen_random_uuid(),
  organization text not null,
  contact_name text not null,
  contact_email text not null,
  comment text,
  selected_count integer default 0,
  selected_researchers jsonb default '[]'::jsonb,
  created_at timestamptz default now()
);

alter table fonapa_direct_collaboration_requests enable row level security;
alter table fonapa_priority_selections enable row level security;

create policy "Allow public direct collaboration inserts for FONAPA"
on fonapa_direct_collaboration_requests
for insert
with check (true);

create policy "Allow public priority selection inserts for FONAPA"
on fonapa_priority_selections
for insert
with check (true);
