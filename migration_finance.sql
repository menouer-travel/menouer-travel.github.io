-- منصة منور ترافل — ترحيل المالية الكاملة (2026-11-28): فوترة + ديون + تنبيه الصندوق + مصاريف التقارير
create table if not exists invoices (
  id           bigserial primary key,
  number       text not null,
  booking_id   bigint references bookings(id) on delete set null,
  client_name  text not null,
  client_info  text not null default '',
  description  text not null default '',
  amount_ht    numeric(12,2) not null default 0,
  tva_rate     numeric(5,2) not null default 19,
  amount_ttc   numeric(12,2) not null default 0,
  method       text not null default 'cash',
  issued_by_id int references employees(id),
  created_at   timestamptz not null default now()
);
create table if not exists debts (
  id             bigserial primary key,
  direction      text not null check (direction in ('receivable','payable')),
  party_name     text not null,
  label          text not null default '',
  amount_total   numeric(12,2) not null default 0,
  amount_paid    numeric(12,2) not null default 0,
  due_date       date,
  notes          text not null default '',
  recorded_by_id int references employees(id),
  created_at     timestamptz not null default now()
);
alter table reports  add column if not exists expenses numeric(12,2) not null default 0;
alter table settings add column if not exists cash_alert_threshold numeric(12,2) not null default 500000;
alter table invoices enable row level security;
alter table debts    enable row level security;
drop policy if exists anon_all on invoices;
create policy anon_all on invoices for all to anon, authenticated using (true) with check (true);
drop policy if exists anon_all on debts;
create policy anon_all on debts for all to anon, authenticated using (true) with check (true);
grant all on invoices, debts to anon, authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;
