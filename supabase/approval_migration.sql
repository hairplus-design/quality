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
