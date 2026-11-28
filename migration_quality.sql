-- منصة منور ترافل — ترحيل الجودة ISO والذكاء التسييري (2026-11-28)
create table if not exists satisfaction (
  id             bigserial primary key,
  booking_id     bigint references bookings(id) on delete set null,
  client_id      bigint references clients(id) on delete set null,
  rating         int not null check (rating between 1 and 5),
  comment        text not null default '',
  is_complaint   boolean not null default false,
  recorded_by_id int references employees(id),
  created_at     timestamptz not null default now()
);
alter table satisfaction enable row level security;
drop policy if exists anon_all on satisfaction;
create policy anon_all on satisfaction for all to anon, authenticated using (true) with check (true);
grant all on satisfaction to anon, authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;
alter table incidents add column if not exists action_taken text not null default '';
alter table incidents add column if not exists closed boolean not null default false;
