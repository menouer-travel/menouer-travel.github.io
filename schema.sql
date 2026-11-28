-- ============================================================
--  منصة منور ترافل — Menouer Travel Platform
--  مخطط قاعدة البيانات (PostgreSQL / Supabase)
--  Database schema — run this FIRST in the Supabase SQL Editor,
--  then run seed.sql.
-- ============================================================
--
--  ⚠️ ملاحظة أمنية صادقة / HONEST SECURITY NOTE ⚠️
--  ------------------------------------------------
--  هذي المنصة أداة داخلية لفريق صغير. الدخول يتم برقم سري (PIN)
--  لكل موظف، والتحقق منه يتم داخل التطبيق نفسه (app-level auth)،
--  ماشي بنظام حسابات Supabase Auth.
--
--  لهذا السبب، سياسات RLS هنا "مفتوحة" (permissive) لدور anon:
--  أي واحد عندو مفتاح anon يقدر يقرأ ويكتب في الجداول من الناحية
--  التقنية. الرقم السري يخزّن كبصمة SHA-256 (ماشي كنص واضح)، بصح
--  بصمة رقم من 4 أرقام ساهلة للتخمين بالقوة الغاشمة لو تسربت.
--
--  الخلاصة: هذي الحماية تصلح باش كل موظف يدخل لحسابو وما يختلطش
--  الشغل بين أعضاء الفريق، بصح ما تعتبرهاش حماية قوية ضد مهاجم
--  مصمم. ما تحطش فيها بيانات حساسة بزاف (أرقام بطاقات، كلمات سر
--  أخرى...). لو كبر الفريق ولا ولات البيانات حساسة، الخطوة الجاية
--  هي الترحيل لـ Supabase Auth الحقيقي.
--
--  This is an internal team tool. Authentication is app-level
--  (per-employee PIN checked in the app), NOT Supabase Auth.
--  RLS policies below are therefore permissive for the anon role:
--  anyone holding the anon key can technically read/write the
--  tables. PINs are stored as SHA-256 hashes (never plaintext),
--  but a 4-digit PIN hash is brute-forceable if leaked. Treat
--  the PIN as a convenience lock against mix-ups inside the
--  team, not as strong security. Do not store highly sensitive
--  data here. Migrate to real Supabase Auth if that changes.
-- ============================================================

-- ---------- أنواع مخصصة / Custom enum types ----------

do $$ begin
  create type employee_role as enum ('manager', 'reception', 'accounting');
exception when duplicate_object then null; end $$;

do $$ begin
  create type client_channel as enum ('whatsapp', 'phone', 'facebook', 'instagram', 'visit', 'other');
exception when duplicate_object then null; end $$;

do $$ begin
  create type client_priority as enum ('interested', 'very_interested', 'top');
exception when duplicate_object then null; end $$;

do $$ begin
  create type follow_status as enum ('new', 'following', 'converted');
exception when duplicate_object then null; end $$;

do $$ begin
  create type booking_stage as enum ('preliminary', 'paid', 'confirmed', 'cancelled');
exception when duplicate_object then null; end $$;

do $$ begin
  create type commission_status as enum ('due', 'paid');
exception when duplicate_object then null; end $$;

do $$ begin
  create type report_period as enum ('daily', 'weekly', 'half_monthly', 'monthly');
exception when duplicate_object then null; end $$;

-- ---------- الموظفون / Employees ----------
-- pin_hash: بصمة SHA-256 للرقم السري (hex). الرقم الأولي 1234
-- و must_change_pin = true يجبر الموظف يبدلو في أول دخول.

create table if not exists employees (
  id              integer primary key,
  name            text not null,
  role            employee_role not null,
  job_title       text not null default '',
  can_sell        boolean not null default false,  -- المحاسبة اللي تقدر تبيع عند التعويض (مروة)
  pin_hash        text not null,
  must_change_pin boolean not null default true,
  active          boolean not null default true,
  created_at      timestamptz not null default now()
);

-- ---------- الزبائن / Clients ----------

create table if not exists clients (
  id                   bigint generated always as identity primary key,
  first_name           text not null,
  last_name            text not null default '',
  phone                text not null,
  channel              client_channel not null default 'whatsapp',
  interest             text not null default '',
  priority             client_priority not null default 'interested',
  notes                text not null default '',
  assigned_employee_id integer references employees(id),
  created_by_id        integer references employees(id),
  follow_status        follow_status not null default 'new',
  created_at           timestamptz not null default now(),
  updated_at           timestamptz not null default now()
);

create index if not exists idx_clients_assigned on clients(assigned_employee_id);
create index if not exists idx_clients_priority on clients(priority);

-- ---------- الحجوزات / Bookings (مسار البيع بـ 3 مراحل) ----------
-- preliminary = حجز أولي عند الاستقبال
-- paid        = الدفع تسجل عند المحاسبة (كاين سطر في payments)
-- confirmed   = البيع النهائي تأكد عند الاستقبال (تتولد عمولة)
-- cancelled   = ملغي قبل التأكيد

create table if not exists bookings (
  id            bigint generated always as identity primary key,
  client_id     bigint not null references clients(id) on delete cascade,
  created_by_id integer not null references employees(id),  -- البائعة اللي فتحت الحجز
  service       text not null default '',                   -- وصف الخدمة / الرحلة
  specialty     text not null default 'أخرى',               -- التخصص (عمرة/تذاكر/سياحة...)
  trip_date     date,                                       -- تاريخ الرحلة (للتذكير)
  stage         booking_stage not null default 'preliminary',
  created_at    timestamptz not null default now(),
  updated_at    timestamptz not null default now()
);

create index if not exists idx_bookings_stage on bookings(stage);
create index if not exists idx_bookings_client on bookings(client_id);

-- ---------- الدفعات / Payments ----------

create table if not exists payments (
  id              bigint generated always as identity primary key,
  booking_id      bigint not null references bookings(id) on delete cascade,
  amount          numeric(12,2) not null,        -- المبلغ اللي خلصو الزبون
  cost            numeric(12,2) not null default 0,  -- التكلفة (باش يتحسب الربح)
  method          text not null default 'cash',      -- طريقة الدفع: cash = الصندوق / bank = البنك
  receipt_number  text not null,                 -- رقم وصل الدفع
  recorded_by_id  integer not null references employees(id),  -- المحاسبة
  created_at      timestamptz not null default now()
);

create index if not exists idx_payments_booking on payments(booking_id);

-- ---------- العمولات / Commissions ----------
-- amount يقدر يكون NULL لو النسبة ما كانتش مضبوطة وقت التأكيد؛
-- يتعاود حسابو أوتوماتيكيا كي المدير يحفظ الإعدادات.
-- profit_base / amount_base نخزنوهم باش يتعاود الحساب بلا ما نرجعو للدفعة.

create table if not exists commissions (
  id           bigint generated always as identity primary key,
  booking_id   bigint not null references bookings(id) on delete cascade,
  employee_id  integer not null references employees(id),  -- البائعة
  profit_base  numeric(12,2) not null default 0,           -- ربح الحجز (المبلغ - التكلفة)
  amount_base  numeric(12,2) not null default 0,           -- مبلغ الحجز الكلي
  amount       numeric(12,2),                              -- العمولة المحسوبة (NULL = تستنى النسبة)
  status       commission_status not null default 'due',
  created_at   timestamptz not null default now(),
  paid_at      timestamptz
);

create index if not exists idx_commissions_employee on commissions(employee_id);

-- ---------- الإشعارات / Notifications ----------

create table if not exists notifications (
  id          bigint generated always as identity primary key,
  employee_id integer not null references employees(id) on delete cascade,  -- المستلم
  type        text not null default 'info',
  message     text not null,
  booking_id  bigint references bookings(id) on delete set null,
  client_id   bigint references clients(id) on delete set null,
  is_read     boolean not null default false,
  created_at  timestamptz not null default now()
);

create index if not exists idx_notifications_employee on notifications(employee_id, is_read);

-- ---------- التقارير / Reports ----------
-- author_employee_id للموظفين، author_agent للوكلاء السبعة
-- (وكيل العمرة، وكيل التذاكر، وكيل جانت، وكيل الصين، وكيل الشركات،
--  وكيل الفريق، وكيل المدير المشرف).

create table if not exists reports (
  id                  bigint generated always as identity primary key,
  author_employee_id  integer references employees(id),
  author_agent        text,
  period_type         report_period not null default 'daily',
  conversations       integer not null default 0,
  qualified_requests  integer not null default 0,
  sales_count         integer not null default 0,
  sales_amount        numeric(12,2) not null default 0,
  profit              numeric(12,2) not null default 0,
  transfers           integer not null default 0,
  expenses            numeric(12,2) not null default 0,  -- مجموع المصاريف (تقارير المحاسبة المالية)
  special_cases       text not null default '',
  notes               text not null default '',
  created_at          timestamptz not null default now()
);

-- ---------- الإعدادات / Settings (سطر واحد، id = 1) ----------

create table if not exists settings (
  id              integer primary key,
  commission_base text not null default 'profit'
                  check (commission_base in ('profit', 'amount')),
  commission_rate numeric(5,2),   -- النسبة % (NULL = غير مضبوطة)
  quality_bonus   integer,        -- منحة الجودة (NULL = غير مضبوطة)
  monthly_target  integer,        -- هدف الشهر (NULL = غير مضبوط)
  cash_alert_threshold numeric(12,2) not null default 500000  -- عتبة تنبيه الصندوق (دج)
);

-- ---------- الأعباء / Expenses ----------

create table if not exists expenses (
  id             bigint generated always as identity primary key,
  label          text not null,
  category       text not null default '',
  amount         numeric(12,2) not null,
  method         text not null default 'cash'
                 check (method in ('cash','bank')),
  spent_on       date not null default current_date,
  recorded_by_id integer not null references employees(id),
  notes          text not null default '',
  created_at     timestamptz not null default now()
);

-- ---------- الفواتير والديون / Invoices & Debts ----------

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

-- ============================================================
--  Row Level Security — سياسات مفتوحة لدور anon
--  (شوف الملاحظة الأمنية في الأعلى: التحقق يتم في التطبيق)
-- ============================================================

alter table employees     enable row level security;
alter table clients       enable row level security;
alter table bookings      enable row level security;
alter table payments      enable row level security;
alter table commissions   enable row level security;
alter table notifications enable row level security;
alter table reports       enable row level security;
alter table settings      enable row level security;
alter table expenses      enable row level security;
alter table invoices      enable row level security;
alter table debts         enable row level security;

do $$
declare t text;
begin
  foreach t in array array['employees','clients','bookings','payments',
                           'commissions','notifications','reports','settings','expenses','invoices','debts']
  loop
    execute format('drop policy if exists anon_all on %I', t);
    execute format(
      'create policy anon_all on %I for all to anon, authenticated using (true) with check (true)', t);
  end loop;
end $$;

-- ============================================================
--  صلاحيات الجداول لأدوار PostgREST (لازمة وإلا خطأ 401)
-- ============================================================

do $$
declare t text;
begin
  foreach t in array array['employees','clients','bookings','payments',
                           'commissions','notifications','reports','settings','expenses','invoices','debts']
  loop
    execute format('grant all on table %I to anon, authenticated', t);
  end loop;
end $$;
grant usage, select on all sequences in schema public to anon, authenticated;

-- ============================================================
--  إضافة KPI والرواتب (2026-11-28): راتب شهري + حضور + أخطاء ISO
-- ============================================================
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

-- ============================================================
--  إضافة الجودة ISO (2026-11-28): رضا الزبائن + إجراءات تصحيحية
-- ============================================================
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
