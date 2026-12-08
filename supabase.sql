create table visite (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  bar text not null,
  loc text not null,
  b_s int default 0, b_n text default '', b_f text default '',
  c_s int default 0, c_n text default '', c_f text default '',
  created_at timestamptz not null default now()
);
alter table visite enable row level security;
create policy "solo le mie visite" on visite for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
