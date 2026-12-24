create table public.notes (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id),
  body text not null
);
alter table public.notes enable row level security;
-- simulate a project where new tables get no automatic Data API grants
revoke all on public.notes from anon, authenticated, service_role;
grant select on public.notes to authenticated;
create policy notes_owner_read on public.notes
  for select to authenticated using (owner_id = auth.uid());
