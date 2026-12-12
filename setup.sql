create table public.letters (
 id uuid primary key default gen_random_uuid(),
 name text not null check (char_length(trim(name)) between 1 and 80),
 message text not null check (char_length(trim(message)) between 1 and 4000),
 created_at timestamptz not null default now()
);
alter table public.letters enable row level security;
revoke all on public.letters from anon, authenticated;
grant insert (name,message) on public.letters to anon;
grant select on public.letters to authenticated;
create policy "Public can send" on public.letters for insert to anon with check (true);
create policy "Admin can read" on public.letters for select to authenticated using (auth.uid() = 'db9ed00b-54c1-4d4a-932c-52bd9f80144c'::uuid);
