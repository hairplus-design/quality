-- Hairplus Quality: shared records available to authenticated users.
create table if not exists public.qc_records (
  id text primary key,
  created_by uuid references auth.users(id) on delete set null,
  record jsonb not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Invitation-based login: only authenticated users can access shared QC records.
alter table public.qc_records enable row level security;

revoke all on public.qc_records from public, anon;
grant select, insert, update, delete on public.qc_records to authenticated;

drop policy if exists "Authenticated users can read QC records" on public.qc_records;
drop policy if exists "Authenticated users can insert QC records" on public.qc_records;
drop policy if exists "Authenticated users can update QC records" on public.qc_records;
drop policy if exists "Authenticated users can delete QC records" on public.qc_records;
drop policy if exists "Approved users can read QC records" on public.qc_records;
drop policy if exists "Approved users can insert QC records" on public.qc_records;
drop policy if exists "Approved users can update QC records" on public.qc_records;
drop policy if exists "Approved users can delete QC records" on public.qc_records;
drop policy if exists "Public can read QC records" on public.qc_records;
drop policy if exists "Public can insert QC records" on public.qc_records;
drop policy if exists "Public can update QC records" on public.qc_records;
drop policy if exists "Public can delete QC records" on public.qc_records;

create policy "Authenticated users can read QC records"
  on public.qc_records for select to authenticated using (true);
create policy "Authenticated users can insert QC records"
  on public.qc_records for insert to authenticated with check (true);
create policy "Authenticated users can update QC records"
  on public.qc_records for update to authenticated using (true) with check (true);
create policy "Authenticated users can delete QC records"
  on public.qc_records for delete to authenticated using (true);

create or replace function public.set_qc_records_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists qc_records_updated_at on public.qc_records;
create trigger qc_records_updated_at
  before update on public.qc_records
  for each row execute function public.set_qc_records_updated_at();
