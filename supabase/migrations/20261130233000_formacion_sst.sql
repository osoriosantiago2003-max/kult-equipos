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
