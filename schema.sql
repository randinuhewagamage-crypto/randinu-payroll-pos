-- RANDINU PAYROLL POS V5.2
create extension if not exists pgcrypto;
create table if not exists public.payroll_v52_employees (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 department text not null check (department in ('Sales','Production')),
 employee_type text not null,
 daily_rate numeric(12,2) not null default 1500,
 active boolean not null default true,
 created_at timestamptz not null default now()
);
create table if not exists public.payroll_v52_users (
 id uuid primary key default gen_random_uuid(),
 username text not null unique,
 password_hash text not null,
 password_salt text not null,
 role text not null check (role in ('owner','employee')),
 employee_id uuid unique references public.payroll_v52_employees(id) on delete cascade,
 display_name text not null,
 active boolean not null default true,
 created_at timestamptz not null default now(),
 constraint payroll_v52_role_employee check ((role='owner' and employee_id is null) or (role='employee' and employee_id is not null))
);
create table if not exists public.payroll_v52_payments (
 id uuid primary key default gen_random_uuid(),
 employee_id uuid not null references public.payroll_v52_employees(id) on delete cascade,
 pay_date date not null,
 amount numeric(12,2) not null check (amount>=0),
 sales numeric(12,2) not null default 0,
 department text not null,
 created_at timestamptz not null default now()
);
create table if not exists public.payroll_v52_advances (
 id uuid primary key default gen_random_uuid(),
 employee_id uuid not null references public.payroll_v52_employees(id) on delete cascade,
 advance_date date not null,
 amount numeric(12,2) not null check (amount>0),
 note text not null default '',
 created_at timestamptz not null default now()
);
-- Only the Worker service key can access these tables. Never put the service-role key in browser code.
alter table public.payroll_v52_employees enable row level security;
alter table public.payroll_v52_users enable row level security;
alter table public.payroll_v52_payments enable row level security;
alter table public.payroll_v52_advances enable row level security;
revoke all on public.payroll_v52_employees, public.payroll_v52_users, public.payroll_v52_payments, public.payroll_v52_advances from anon, authenticated;
