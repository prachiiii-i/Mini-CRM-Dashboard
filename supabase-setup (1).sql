-- Mini CRM Dashboard: database setup
-- Paste this whole file into Supabase > SQL Editor and click Run (run it only once).

-- 1. The table that stores the leads
create table if not exists public.leads (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  email text not null,
  phone text not null,
  business_name text not null,
  status text not null default 'New' check (status in ('New', 'Contacted', 'Converted')),
  created_at timestamptz not null default now()
);

-- 2. Security rules (Row Level Security).
-- This demo has no login, so we allow the public key to read, add, edit and delete leads.
alter table public.leads enable row level security;

-- Give the public (anon) key permission to use the table
grant usage on schema public to anon;
grant select, insert, update, delete on public.leads to anon;

create policy "Allow read leads" on public.leads for select to anon using (true);
create policy "Allow add leads" on public.leads for insert to anon with check (true);
create policy "Allow update leads" on public.leads for update to anon using (true) with check (true);
create policy "Allow delete leads" on public.leads for delete to anon using (true);

-- 3. OPTIONAL: a few sample leads so the dashboard is not empty when you test
insert into public.leads (name, email, phone, business_name, status) values
  ('Riya Sharma', 'riya@example.com', '9876543210', 'Sharma Crafts', 'New'),
  ('Arjun Mehta', 'arjun@example.com', '9123456780', 'Mehta Traders', 'Contacted'),
  ('Sana Khan', 'sana@example.com', '9988776655', 'Khan Bakery', 'Converted');
