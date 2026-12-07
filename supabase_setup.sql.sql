create table if not exists public.tutor_sessions (
  id uuid default gen_random_uuid() primary key,
  created_at timestamp with time zone default now(),
  mode text not null default 'Casual Chat',
  voice text not null default 'Aoede',
  duration_seconds integer default 0,
  summary text default '',
  corrections text default ''
);

alter table public.tutor_sessions enable row level security;

-- Personal / demo use ke liye open policy (production mein auth user_id ke saath restrict karein)
create policy "Allow public read and insert for tutor_sessions"
on public.tutor_sessions
for all
using (true)
with check (true);