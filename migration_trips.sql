-- منصة منور ترافل — ترحيل تاريخ الرحلة (2026-11-28)
alter table bookings add column if not exists trip_date date;
