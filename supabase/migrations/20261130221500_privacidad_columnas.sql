-- Privacidad: el correo de los trabajadores no se puede leer desde la app pública,
-- y desde la app solo se puede cambiar la asistencia (no nombres ni correos).
revoke select, update on inscripciones from anon, authenticated;
grant select (id, actividad_id, nombre, area, intereses, codigo, asistio, creada_en) on inscripciones to anon, authenticated;
grant update (asistio) on inscripciones to anon, authenticated;
