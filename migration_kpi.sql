-- منصة منور ترافل — ترحيل تقييم الموظفين KPI (2026-11-28): رواتب + حضور + أخطاء ISO
alter table employees add column if not exists monthly_salary numeric(12,2);
create table if not exists attendance (
  id             bigserial primary key,
  employee_id    int not null references employees(id),
  work_date      date not null,
  check_in       timestamptz,
  late_minutes   int not null default 0,
  status         text not null default 'present'
                 check (status in ('present','late','absent_justified','absent_unjustified','leave')),
  note           text not null default '',
  recorded_by_id int references employees(id),
  created_at     timestamptz not null default now(),
  unique (employee_id, work_date)
);
create table if not exists incidents (
  id             bigserial primary key,
  employee_id    int not null references employees(id),
  incident_date  date not null default current_date,
  type           text not null default 'خطأ',
  severity       text not null default 'light' check (severity in ('light','medium','serious')),
  description    text not null default '',
  recorded_by_id int references employees(id),
  created_at     timestamptz not null default now()
);
alter table attendance enable row level security;
alter table incidents  enable row level security;
drop policy if exists anon_all on attendance;
create policy anon_all on attendance for all to anon, authenticated using (true) with check (true);
drop policy if exists anon_all on incidents;
create policy anon_all on incidents for all to anon, authenticated using (true) with check (true);
grant all on attendance, incidents to anon, authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;
