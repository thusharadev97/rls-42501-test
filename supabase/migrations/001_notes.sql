create table public.notes (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id),
  body text not null
);
alter table public.notes enable row level security;
-- simulate a project where new tables get no automatic Data API grants
revoke all on public.notes from anon, authenticated, service_role;
grant all on public.notes to anon, authenticated, service_role;
create policy notes_open on public.notes for all using (true) with check (true);
