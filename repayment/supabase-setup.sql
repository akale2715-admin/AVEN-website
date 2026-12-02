-- AVEN Repayment Manager database setup
create extension if not exists pgcrypto;
create table if not exists public.repayments (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 amount integer not null check (amount > 0),
 constraint repayments_name_unique unique(name),
 is_paid boolean not null default false,
 utr text,
 paid_at timestamptz,
 qr_path text,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
alter table public.repayments enable row level security;
drop policy if exists "approved users can read repayments" on public.repayments;
create policy "approved users can read repayments" on public.repayments for select to authenticated
using (lower(coalesce(auth.jwt()->>'email','')) in ('atharvakale.co@gmail.com','siddhitijare77@gmail.com'));
drop policy if exists "Siddhi can update repayments" on public.repayments;
create policy "Siddhi can update repayments" on public.repayments for update to authenticated
using (lower(coalesce(auth.jwt()->>'email','')) = 'siddhitijare77@gmail.com')
with check (lower(coalesce(auth.jwt()->>'email','')) = 'siddhitijare77@gmail.com');
insert into public.repayments(name,amount) values
 ('Santosh',6000),('Grunesh Bhai',2000),('Om',1000),('Shashank',1000),
 ('Sumit (Box Office)',350),('Mukund Gupta',1200),('Salesh',1400),('Kapil',3000)
on conflict do nothing;
insert into storage.buckets(id,name,public) values ('recipient-qr','recipient-qr',false)
on conflict (id) do nothing;
drop policy if exists "approved users can view recipient QR" on storage.objects;
create policy "approved users can view recipient QR" on storage.objects for select to authenticated
using (bucket_id='recipient-qr' and lower(coalesce(auth.jwt()->>'email','')) in ('atharvakale.co@gmail.com','siddhitijare77@gmail.com'));
drop policy if exists "approved users can upload recipient QR" on storage.objects;
create policy "approved users can upload recipient QR" on storage.objects for insert to authenticated
with check (bucket_id='recipient-qr' and lower(coalesce(auth.jwt()->>'email','')) = 'siddhitijare77@gmail.com');
