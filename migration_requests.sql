-- منصة منور ترافل — طلبات البحث المرتبطة بموس (2026-11-28)
create table if not exists search_requests (
  id           bigserial primary key,
  employee_id  int not null references employees(id),
  topic        text not null,
  travel_dates text not null default '',
  passengers   int not null default 1,
  details      text not null default '',
  status       text not null default 'pending' check (status in ('pending','answered')),
  answer       text not null default '',
  answered_at  timestamptz,
  created_at   timestamptz not null default now()
);
alter table search_requests enable row level security;
drop policy if exists anon_all on search_requests;
create policy anon_all on search_requests for all to anon, authenticated using (true) with check (true);
grant all on search_requests to anon, authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;
