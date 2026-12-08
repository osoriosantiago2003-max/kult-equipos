-- Correos y validación de códigos
-- 1) Correo enmascarado (m***@empresa.com) para que RRHH vea a quién se le escribió
--    sin exponer la dirección completa en la app pública.
alter table inscripciones add column if not exists correo_mascara text
  generated always as (
    left(split_part(correo, '@', 1), 1) || '***@' || split_part(correo, '@', 2)
  ) stored;
grant select (correo_mascara) on inscripciones to anon, authenticated;

-- 2) Bandeja de correos: cada correo que envía la app (por ejemplo, el código de entrada).
--    Solo la función del servidor (enviar-correo) puede escribir aquí.
create table if not exists correos (
  id uuid primary key default gen_random_uuid(),
  inscripcion_id uuid references inscripciones(id) on delete set null,
  actividad_id uuid references actividades(id) on delete cascade,
  para text not null,                 -- dirección enmascarada
  asunto text not null,
  cuerpo text not null,               -- texto del correo (sin datos sensibles)
  estado text not null check (estado in ('enviado', 'simulado', 'error')),
  detalle text default '',
  creado_en timestamptz not null default now()
);
create index if not exists correos_actividad_idx on correos(actividad_id);
alter table correos enable row level security;
create policy "leer correos" on correos for select using (true);
-- (sin política de insert: solo el rol de servicio de la función puede escribir)

-- 3) Historial de validación de códigos en la entrada.
create table if not exists validaciones (
  id uuid primary key default gen_random_uuid(),
  actividad_id uuid not null references actividades(id) on delete cascade,
  codigo text not null check (char_length(codigo) between 1 and 12),
  resultado text not null check (resultado in ('valido', 'repetido', 'invalido')),
  nombre text default '',
  area text default '',
  creada_en timestamptz not null default now()
);
create index if not exists validaciones_actividad_idx on validaciones(actividad_id);
alter table validaciones enable row level security;
create policy "leer validaciones" on validaciones for select using (true);
create policy "registrar validaciones" on validaciones for insert with check (true);
