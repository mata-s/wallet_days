alter table public.expenses
  add column if not exists recorded_at timestamptz;

update public.expenses
set recorded_at = created_at
where recorded_at is null;
