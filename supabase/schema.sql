-- TACLOBAN MISSION starter database schema
create extension if not exists pgcrypto;

create table if not exists public.site_settings (
 id boolean primary key default true check (id=true),
 theme text not null default 'tropical',
 departure_date date,
 mission_start date,
 mission_end date,
 home_title text not null default 'TACLOBAN MISSION',
 home_slogan text not null default '사랑을 전하고, 함께 희망을 세우다.',
 home_background_url text,
 gallery_visibility text not null default 'public',
 gallery_upload_permission text not null default 'authenticated',
 updated_at timestamptz not null default now()
);
create table if not exists public.content_sections (
 id uuid primary key default gen_random_uuid(), section text not null,
 title text not null, body text not null default '', sort_order int not null default 0
);
create table if not exists public.schedules (
 id uuid primary key default gen_random_uuid(), title text not null, detail text not null default '',
 event_date date not null, start_time time not null, end_time time not null,
 sort_order int not null default 0, check(end_time>start_time)
);
create table if not exists public.packing_items (
 id uuid primary key default gen_random_uuid(), title text not null,
 category text not null default '기타', detail text not null default '', sort_order int not null default 0
);
create table if not exists public.language_items (
 id uuid primary key default gen_random_uuid(), language text not null check(language in ('en','waray')),
 phrase text not null, pronunciation text not null default '', part_of_speech text not null default '',
 meaning_ko text not null, sort_order int not null default 0
);
create table if not exists public.faqs (
 id uuid primary key default gen_random_uuid(), question text not null, answer text not null, sort_order int not null default 0
);
create table if not exists public.gallery_photos (
 id uuid primary key default gen_random_uuid(), storage_path text not null,
 caption text not null default '', uploaded_by uuid references auth.users(id) on delete set null,
 created_at timestamptz not null default now()
);
create table if not exists public.ccm_tracks (
 id uuid primary key default gen_random_uuid(), title text not null, composer text not null default '',
 lyrics text not null default '', audio_path text, cover_path text, sort_order int not null default 0
);
create table if not exists public.flight_segments (
 id uuid primary key default gen_random_uuid(), direction text not null check(direction in ('outbound','return')),
 segment_order int not null default 0, airline text not null default '', flight_number text not null default '',
 departure_airport text not null default '', arrival_airport text not null default '',
 departure_at timestamptz, arrival_at timestamptz
);
create table if not exists public.applications (
 id uuid primary key default gen_random_uuid(), name text not null, phone text not null,
 email text not null default '', note text not null default '', status text not null default 'received',
 created_at timestamptz not null default now()
);

insert into public.site_settings(id) values(true) on conflict(id) do nothing;

-- Enable RLS. No public write policy is created.
alter table public.site_settings enable row level security;
alter table public.content_sections enable row level security;
alter table public.schedules enable row level security;
alter table public.packing_items enable row level security;
alter table public.language_items enable row level security;
alter table public.faqs enable row level security;
alter table public.gallery_photos enable row level security;
alter table public.ccm_tracks enable row level security;
alter table public.flight_segments enable row level security;
alter table public.applications enable row level security;

do $$ begin create policy "public read site settings" on public.site_settings for select using(true); exception when duplicate_object then null; end $$;
do $$ begin create policy "public read content" on public.content_sections for select using(true); exception when duplicate_object then null; end $$;
do $$ begin create policy "public read schedules" on public.schedules for select using(true); exception when duplicate_object then null; end $$;
do $$ begin create policy "public read packing" on public.packing_items for select using(true); exception when duplicate_object then null; end $$;
do $$ begin create policy "public read language" on public.language_items for select using(true); exception when duplicate_object then null; end $$;
do $$ begin create policy "public read faq" on public.faqs for select using(true); exception when duplicate_object then null; end $$;
do $$ begin create policy "public read ccm" on public.ccm_tracks for select using(true); exception when duplicate_object then null; end $$;
do $$ begin create policy "public read flights" on public.flight_segments for select using(true); exception when duplicate_object then null; end $$;

-- IMPORTANT:
-- 1) Add authenticated/admin-only INSERT, UPDATE, DELETE policies after configuring Supabase Auth.
-- 2) Keep applications private: do not add public SELECT policies.
-- 3) Create Storage buckets: mission-gallery, mission-audio, mission-covers, mission-home.
-- 4) Set Storage policies independently for each bucket and gallery access mode.
