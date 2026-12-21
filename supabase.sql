create table public.reviews (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name text not null check (char_length(name) between 1 and 40),
  stars int not null check (stars between 1 and 5),
  comment text not null check (char_length(comment) between 1 and 300),
  approved boolean not null default false
);
alter table public.reviews enable row level security;
grant select, insert on public.reviews to anon;
create policy "read approved" on public.reviews for select to anon using (approved);
create policy "send pending" on public.reviews for insert to anon with check (not approved);
