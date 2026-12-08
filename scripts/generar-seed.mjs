// Genera supabase/seed.sql con los datos de ejemplo de Industrias Delta.
// Uso: node scripts/generar-seed.mjs
import { writeFileSync } from 'node:fs'
import { generarDatos } from '../src/demoData.js'

const { actividades, inscripciones, opiniones, correos, validaciones } = generarDatos()
const v = (x) => x === null || x === undefined ? 'null'
  : typeof x === 'number' || typeof x === 'boolean' ? String(x)
  : Array.isArray(x) ? `array[${x.map(v).join(',')}]::text[]`
  : `'${String(x).replace(/'/g, "''")}'`
const filas = (tabla, cols, datos) => datos.length
  ? `insert into ${tabla} (${cols.join(', ')}) values\n` + datos.map(d => `  (${cols.map(c => c === 'intereses' && !d[c]?.length ? "'{}'::text[]" : v(d[c])).join(', ')})`).join(',\n') + ';\n'
  : ''

const sql = [
  '-- Datos de ejemplo: Industrias Delta, C.A. (empresa ficticia). Generado por scripts/generar-seed.mjs',
  'truncate validaciones, correos, opiniones, inscripciones, actividades;',
  filas('actividades', ['id', 'titulo', 'tipo', 'descripcion', 'fecha', 'hora', 'lugar', 'cupo', 'area_dirigida', 'duracion_horas', 'creada_en'], actividades),
  filas('inscripciones', ['id', 'actividad_id', 'nombre', 'correo', 'area', 'intereses', 'codigo', 'asistio', 'creada_en'], inscripciones),
  filas('opiniones', ['id', 'actividad_id', 'area', 'puntaje', 'comentario', 'creada_en'], opiniones),
  filas('correos', ['id', 'inscripcion_id', 'actividad_id', 'para', 'asunto', 'cuerpo', 'estado', 'detalle', 'creado_en'], correos),
  filas('validaciones', ['id', 'actividad_id', 'codigo', 'resultado', 'nombre', 'area', 'creada_en'], validaciones),
].join('\n')
writeFileSync(new URL('../supabase/seed.sql', import.meta.url), sql)
console.log(`seed.sql: ${actividades.length} actividades, ${inscripciones.length} inscripciones, ${opiniones.length} opiniones, ${correos.length} correos, ${validaciones.length} validaciones`)
