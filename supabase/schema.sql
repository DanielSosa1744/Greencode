-- ============================================================================
-- GreenCode SaaS — Esquema PostgreSQL / Supabase
-- ============================================================================

-- Extensión para UUIDs
create extension if not exists "pgcrypto";

-- ----------------------------------------------------------------------------
-- 1. VIVEROS (Tenants)
-- ----------------------------------------------------------------------------
create table if not exists public.nurseries (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  slug text not null unique,
  whatsapp_phone text,
  logo_url text,
  brand_color text not null default '#2E7D32',
  plan text not null default 'free' check (plan in ('free', 'pro', 'enterprise')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists idx_nurseries_owner on public.nurseries(owner_id);
create index if not exists idx_nurseries_slug on public.nurseries(slug);

-- ----------------------------------------------------------------------------
-- 2. CATÁLOGO MAESTRO DE ESPECIES (Para importación en 1 clic)
-- ----------------------------------------------------------------------------
create table if not exists public.master_species (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  scientific_name text not null,
  category text not null check (category in ('Interior', 'Exterior', 'Suculentas', 'Aromáticas', 'Cactus', 'Árboles y Arbustos', 'Frutales', 'Nativas Argentinas', 'Trepadoras y Cubresuelos', 'Acuáticas')),
  difficulty text not null default 'Fácil' check (difficulty in ('Fácil', 'Intermedia', 'Avanzada')),
  light text not null,
  water text not null,
  location text not null,
  substrate text not null,
  pets text not null,
  description text not null,
  default_image_url text,
  gallery_urls text[] not null default '{}',
  care_details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

-- ----------------------------------------------------------------------------
-- 3. PLANTAS DEL VIVERO (Fichas y Códigos QR)
-- ----------------------------------------------------------------------------
create table if not exists public.plants (
  id uuid primary key default gen_random_uuid(),
  nursery_id uuid not null references public.nurseries(id) on delete cascade,
  short_code text not null unique, -- Ej: "m4k9p2" -> https://greencode.app/q/m4k9p2
  slug text not null,
  name text not null,
  scientific_name text not null,
  category text not null check (category in ('Interior', 'Exterior', 'Suculentas', 'Aromáticas', 'Cactus', 'Árboles y Arbustos', 'Frutales', 'Nativas Argentinas', 'Trepadoras y Cubresuelos', 'Acuáticas')),
  difficulty text not null default 'Fácil' check (difficulty in ('Fácil', 'Intermedia', 'Avanzada')),
  light text not null,
  water text not null,
  location text not null default 'Interior luminoso',
  substrate text not null default 'Universal bien drenado',
  pets text not null default 'Consultar',
  description text not null,
  image_url text,
  gallery_urls text[] not null default '{}',
  care_details jsonb not null default '{}'::jsonb,
  qr_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (nursery_id, slug)
);

create index if not exists idx_plants_nursery on public.plants(nursery_id);
create index if not exists idx_plants_short_code on public.plants(short_code);

-- ----------------------------------------------------------------------------
-- 4. EVENTOS DE ESCANEO Y CONVERSIÓN (Analítica)
-- ----------------------------------------------------------------------------
create table if not exists public.scan_events (
  id bigint generated always as identity primary key,
  plant_id uuid not null references public.plants(id) on delete cascade,
  nursery_id uuid not null references public.nurseries(id) on delete cascade,
  event_type text not null default 'scan' check (event_type in ('scan', 'whatsapp_click')),
  user_agent text,
  created_at timestamptz not null default now()
);

create index if not exists idx_scan_events_nursery_date on public.scan_events(nursery_id, created_at desc);
create index if not exists idx_scan_events_plant on public.scan_events(plant_id);

-- ----------------------------------------------------------------------------
-- 5. ROW LEVEL SECURITY (RLS)
-- ----------------------------------------------------------------------------
alter table public.nurseries enable row level security;
alter table public.master_species enable row level security;
alter table public.plants enable row level security;
alter table public.scan_events enable row level security;

-- Nurseries: lectura pública para fichas QR y edición solo por el dueño
create policy "nurseries_public_read" on public.nurseries
  for select using (true);

create policy "nurseries_owner_all" on public.nurseries
  for all using (auth.uid() = owner_id)
  with check (auth.uid() = owner_id);

-- Master species: lectura pública para usuarios autenticados
create policy "master_species_read_auth" on public.master_species
  for select using (auth.role() = 'authenticated');

-- Plants:
-- 1) Cualquiera puede leer fichas con QR activo (página pública /q/[code])
create policy "plants_public_read_active" on public.plants
  for select using (qr_active = true);

-- 2) Solo el dueño del vivero puede crear/editar/eliminar sus plantas
create policy "plants_owner_all" on public.plants
  for all using (
    exists (
      select 1 from public.nurseries n
      where n.id = plants.nursery_id and n.owner_id = auth.uid()
    )
  )
  with check (
    exists (
      select 1 from public.nurseries n
      where n.id = plants.nursery_id and n.owner_id = auth.uid()
    )
  );

-- Scan events:
-- 1) Cualquiera puede registrar un escaneo o clic de WhatsApp en plantas activas
create policy "scan_events_public_insert" on public.scan_events
  for insert with check (
    exists (
      select 1 from public.plants p
      where p.id = scan_events.plant_id
        and p.nursery_id = scan_events.nursery_id
        and p.qr_active = true
    )
  );

-- 2) Solo el dueño del vivero puede consultar sus estadísticas
create policy "scan_events_owner_read" on public.scan_events
  for select using (
    exists (
      select 1 from public.nurseries n
      where n.id = scan_events.nursery_id and n.owner_id = auth.uid()
    )
  );

-- ----------------------------------------------------------------------------
-- 6. VISTA AGREGADA PARA TOP PLANTAS (Dashboard Estadísticas)
-- ----------------------------------------------------------------------------
create or replace view public.plant_analytics as
select
  p.id as plant_id,
  p.nursery_id,
  p.name,
  p.short_code,
  count(*) filter (where e.event_type = 'scan') as total_scans,
  count(*) filter (where e.event_type = 'whatsapp_click') as total_whatsapp_clicks
from public.plants p
left join public.scan_events e on e.plant_id = p.id
group by p.id, p.nursery_id, p.name, p.short_code;
