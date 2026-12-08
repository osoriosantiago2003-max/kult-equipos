-- Tiempo real: la bandeja de correos y el historial de validaciones se actualizan solos.
alter publication supabase_realtime add table correos;
alter publication supabase_realtime add table validaciones;
