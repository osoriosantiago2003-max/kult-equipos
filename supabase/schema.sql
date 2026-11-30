-- Kult Equipos · esquema de la base de datos (Supabase / Postgres)
-- Tres tablas: actividades que organiza RRHH, confirmaciones de los trabajadores
-- y opiniones que dejan al terminar cada actividad.

create extension if not exists pgcrypto;

create table if not exists actividades (
  id uuid primary key default gen_random_uuid(),
  titulo text not null check (char_length(titulo) between 3 and 120),
  tipo text not null check (tipo in ('Integración','Bienestar','Deporte','Formación','Celebración','Voluntariado')),
  descripcion text default '',
  fecha date not null,
  hora time not null,
  lugar text not null,
  cupo int not null check (cupo > 0 and cupo <= 2000),
  area_dirigida text not null default 'Toda la empresa',
  creada_en timestamptz not null default now()
);

create table if not exists inscripciones (
  id uuid primary key default gen_random_uuid(),
  actividad_id uuid not null references actividades(id) on delete cascade,
  nombre text not null check (char_length(nombre) between 2 and 80),
  correo text not null check (correo ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  area text not null,
  intereses text[] not null default '{}',
  codigo text not null default upper(substr(md5(gen_random_uuid()::text), 1, 6)),
  asistio boolean not null default false,
  creada_en timestamptz not null default now(),
  unique (actividad_id, correo)
);

create table if not exists opiniones (
  id uuid primary key default gen_random_uuid(),
  actividad_id uuid not null references actividades(id) on delete cascade,
  area text not null,
  puntaje int not null check (puntaje between 1 and 5),
  comentario text default '' check (char_length(comentario) <= 600),
  creada_en timestamptz not null default now()
);

create index if not exists inscripciones_actividad_idx on inscripciones(actividad_id);
create index if not exists opiniones_actividad_idx on opiniones(actividad_id);

-- Seguridad (RLS). Es un prototipo académico sin inicio de sesión:
-- cualquiera puede leer y registrar, pero nadie puede borrar desde la app.
alter table actividades enable row level security;
alter table inscripciones enable row level security;
alter table opiniones enable row level security;

create policy "leer actividades" on actividades for select using (true);
create policy "crear actividades" on actividades for insert with check (true);

create policy "leer inscripciones" on inscripciones for select using (true);
create policy "crear inscripciones" on inscripciones for insert with check (true);
create policy "marcar asistencia" on inscripciones for update using (true) with check (true);

create policy "leer opiniones" on opiniones for select using (true);
create policy "crear opiniones" on opiniones for insert with check (true);
-- Privacidad: el correo de los trabajadores no se puede leer desde la app pública,
-- y desde la app solo se puede cambiar la asistencia (no nombres ni correos).
revoke select, update on inscripciones from anon, authenticated;
grant select (id, actividad_id, nombre, area, intereses, codigo, asistio, creada_en) on inscripciones to anon, authenticated;
grant update (asistio) on inscripciones to anon, authenticated;
-- Formación obligatoria en seguridad y salud laboral (SST)
-- 1) Nuevo tipo de actividad y duración en horas para acumular horas de formación.
alter table actividades drop constraint if exists actividades_tipo_check;
alter table actividades add constraint actividades_tipo_check
  check (tipo in ('Integración','Bienestar','Deporte','Formación','Celebración','Voluntariado','Seguridad y salud'));
alter table actividades add column if not exists duracion_horas numeric(4,1) not null default 1
  check (duracion_horas > 0 and duracion_horas <= 24);

-- 2) Identificador anónimo de la persona (hash del correo) para sumar sus horas
--    sin exponer el correo en la app pública.
alter table inscripciones add column if not exists persona text
  generated always as (md5(lower(correo))) stored;
grant select (persona) on inscripciones to anon, authenticated;
