create table visite (
  id uuid primary key default gen_random_uuid(),
  autore text not null default '',
  bar text not null, loc text not null,
  b_s int default 0, b_n text default '', b_f text default '',
  c_s int default 0, c_n text default '', c_f text default '',
  created_at timestamptz not null default now(),
  constraint visite_limiti check (
    char_length(bar) between 1 and 80 and char_length(loc) between 1 and 120
    and char_length(autore) <= 30 and b_s between 0 and 5 and c_s between 0 and 5
    and char_length(b_n) <= 500 and char_length(c_n) <= 500
    and char_length(b_f) <= 150000 and char_length(c_f) <= 150000)
);
alter table visite enable row level security;
create policy "tutti leggono" on visite for select to anon, authenticated using (true);
create policy "tutti scrivono" on visite for insert to anon, authenticated with check (true);
