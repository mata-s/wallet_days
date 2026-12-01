create table public.wishlist_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  local_id bigint not null,
  name text not null check (length(trim(name)) > 0),
  amount bigint not null check (amount > 0),
  currency text not null check (currency in ('JPY', 'USD')),
  created_at timestamptz not null,
  updated_at timestamptz not null,
  unique (user_id, local_id)
);

create index wishlist_items_user_created_at_idx
  on public.wishlist_items (user_id, created_at desc);

create table public.purchase_decisions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  local_id bigint not null,
  item_name text,
  amount bigint not null check (amount > 0),
  currency text not null check (currency in ('JPY', 'USD')),
  decision text not null check (decision in ('purchased', 'skipped')),
  current_remaining_budget bigint not null,
  current_daily_budget bigint not null,
  remaining_budget_after_purchase bigint not null,
  daily_budget_after_purchase bigint not null,
  remaining_days integer not null check (remaining_days > 0),
  created_at timestamptz not null,
  unique (user_id, local_id)
);

create index purchase_decisions_user_created_at_idx
  on public.purchase_decisions (user_id, created_at desc);

create index purchase_decisions_user_decision_created_at_idx
  on public.purchase_decisions (user_id, decision, created_at desc);

alter table public.wishlist_items enable row level security;
alter table public.purchase_decisions enable row level security;

create policy "Users can read their wishlist backup"
  on public.wishlist_items for select
  using (auth.uid() = user_id);

create policy "Users can create their wishlist backup"
  on public.wishlist_items for insert
  with check (auth.uid() = user_id);

create policy "Users can update their wishlist backup"
  on public.wishlist_items for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "Users can delete their wishlist backup"
  on public.wishlist_items for delete
  using (auth.uid() = user_id);

create policy "Users can read their purchase decision backup"
  on public.purchase_decisions for select
  using (auth.uid() = user_id);

create policy "Users can create their purchase decision backup"
  on public.purchase_decisions for insert
  with check (auth.uid() = user_id);

create policy "Users can update their purchase decision backup"
  on public.purchase_decisions for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "Users can delete their purchase decision backup"
  on public.purchase_decisions for delete
  using (auth.uid() = user_id);

create or replace function public.delete_user()
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  delete from public.purchase_decisions where user_id = auth.uid();
  delete from public.wishlist_items where user_id = auth.uid();
  delete from public.profiles where id = auth.uid();
  delete from public.expenses where user_id = auth.uid();
  delete from public.budget_settings where user_id = auth.uid();
  delete from public.budget_histories where user_id = auth.uid();

  delete from auth.users where id = auth.uid();
end;
$$;
