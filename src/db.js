// Capa de datos. Si hay credenciales de Supabase usa la base de datos real;
// si no (por ejemplo, sin internet el día de la demo), funciona en "modo demo"
// guardando en el navegador con los datos de ejemplo de Industrias Delta.
import { createClient } from '@supabase/supabase-js'
import { generarDatos, personaDe } from './demoData'

const URL = import.meta.env.VITE_SUPABASE_URL
const KEY = import.meta.env.VITE_SUPABASE_ANON_KEY
const COLS_INS = 'id, actividad_id, persona, nombre, correo_mascara, area, intereses, codigo, asistio, creada_en'
const forzarDemo = typeof window !== 'undefined' && new URLSearchParams(window.location.search).has('demo')

export const supabase = URL && KEY && !forzarDemo ? createClient(URL, KEY) : null
export const modo = supabase ? 'supabase' : 'demo'

// ---------- modo demo (navegador) ----------
const LS = 'kult-equipos-demo-v4'
function leer() {
  try {
    const raw = localStorage.getItem(LS)
    if (raw) return JSON.parse(raw)
  } catch { /* sin almacenamiento disponible */ }
  const datos = generarDatos()
  guardar(datos)
  return datos
}
// En modo demo el correo se enmascara igual que en la base de datos.
export function mascara(correo = '') {
  const [u, d] = correo.split('@')
  return u ? `${u[0]}***@${d}` : ''
}
const conMascara = (i) => ({ ...i, correo_mascara: i.correo_mascara || mascara(i.correo) })
function guardar(d) { try { localStorage.setItem(LS, JSON.stringify(d)) } catch { /* ignorar */ } }
const uuid = () => (crypto.randomUUID ? crypto.randomUUID() : String(Date.now()) + Math.random())
const codigo = () => Array.from({ length: 6 }, () => 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'[Math.floor(Math.random() * 32)]).join('')

function ordenar(acts) {
  return [...acts].sort((a, b) => (a.fecha + a.hora).localeCompare(b.fecha + b.hora))
}

async function q(promesa) {
  const { data, error } = await promesa
  if (error) throw new Error(traducirError(error))
  return data
}

function traducirError(e) {
  const m = e.message || String(e)
  if (e.code === '23505' || /duplicate key/i.test(m)) return 'Ese correo ya está confirmado en esta actividad.'
  if (/check constraint/i.test(m)) return 'Revisa los datos: hay un campo con un valor no válido.'
  if (/Failed to fetch|NetworkError/i.test(m)) return 'No hay conexión con la base de datos. Intenta de nuevo.'
  return m
}

// ---------- API ----------
export async function listarActividades() {
  if (supabase) return q(supabase.from('actividades').select('*').order('fecha').order('hora'))
  return ordenar(leer().actividades)
}

export async function obtenerActividad(id) {
  if (supabase) return q(supabase.from('actividades').select('*').eq('id', id).maybeSingle())
  return leer().actividades.find(a => a.id === id) || null
}

export async function crearActividad(a) {
  if (supabase) return q(supabase.from('actividades').insert(a).select().single())
  const d = leer()
  const nueva = { ...a, id: uuid(), creada_en: new Date().toISOString() }
  d.actividades.push(nueva); guardar(d)
  return nueva
}

export async function listarInscripciones(actividadId) {
  if (supabase) {
    let consulta = supabase.from('inscripciones').select(COLS_INS).order('creada_en')
    if (actividadId) consulta = consulta.eq('actividad_id', actividadId)
    return q(consulta)
  }
  const todas = leer().inscripciones.map(conMascara)
  return actividadId ? todas.filter(i => i.actividad_id === actividadId) : todas
}

export async function inscribir(i) {
  const datos = { ...i, correo: i.correo.trim().toLowerCase(), nombre: i.nombre.trim() }
  if (supabase) return q(supabase.from('inscripciones').insert(datos).select(COLS_INS).single())
  const d = leer()
  if (d.inscripciones.some(x => x.actividad_id === datos.actividad_id && x.correo === datos.correo)) {
    throw new Error('Ese correo ya está confirmado en esta actividad.')
  }
  const nueva = { ...datos, id: uuid(), persona: personaDe(datos.correo), codigo: codigo(), asistio: false, creada_en: new Date().toISOString() }
  d.inscripciones.push(nueva); guardar(d)
  return conMascara(nueva)
}

export async function marcarAsistencia(id, asistio) {
  if (supabase) return q(supabase.from('inscripciones').update({ asistio }).eq('id', id).select(COLS_INS).single())
  const d = leer()
  const x = d.inscripciones.find(i => i.id === id)
  if (x) { x.asistio = asistio; guardar(d) }
  return x
}

export async function listarOpiniones(actividadId) {
  if (supabase) {
    let consulta = supabase.from('opiniones').select('*').order('creada_en', { ascending: false })
    if (actividadId) consulta = consulta.eq('actividad_id', actividadId)
    return q(consulta)
  }
  const todas = leer().opiniones
  return actividadId ? todas.filter(o => o.actividad_id === actividadId) : todas
}

export async function opinar(o) {
  if (supabase) return q(supabase.from('opiniones').insert(o).select().single())
  const d = leer()
  const nueva = { ...o, id: uuid(), creada_en: new Date().toISOString() }
  d.opiniones.push(nueva); guardar(d)
  return nueva
}

// ---------- Correos ----------
// Envía (o simula) el correo con el código de entrada. En Supabase lo hace la
// función del servidor «enviar-correo», que es la única que puede leer el correo completo.
export async function enviarCorreoCodigo(inscripcion, actividad) {
  if (supabase) {
    const { data, error } = await supabase.functions.invoke('enviar-correo', { body: { inscripcion_id: inscripcion.id } })
    if (error) throw new Error('No se pudo enviar el correo. Intenta reenviarlo desde el panel.')
    if (data?.error) throw new Error(data.error)
    return data
  }
  const d = leer(); d.correos ||= []
  const fila = {
    id: uuid(), inscripcion_id: inscripcion.id, actividad_id: actividad.id, para: conMascara(inscripcion).correo_mascara,
    asunto: `Tu código de entrada: ${inscripcion.codigo} · ${actividad.titulo}`,
    cuerpo: `Hola, ${inscripcion.nombre}:\n\nConfirmaste tu asistencia a «${actividad.titulo}».\n\nTu código de entrada es: ${inscripcion.codigo}\n\nMuéstralo en la entrada para que Talento Humano registre tu asistencia.\n\nKult Equipos · Talento Humano`,
    estado: 'simulado', detalle: 'Modo demo: el correo se registra sin enviarse.', creado_en: new Date().toISOString(),
  }
  d.correos.push(fila); guardar(d)
  return fila
}

export async function listarCorreos(actividadId) {
  if (supabase) {
    let c = supabase.from('correos').select('*').order('creado_en', { ascending: false }).limit(2000)
    if (actividadId) c = c.eq('actividad_id', actividadId)
    return q(c)
  }
  const todos = [...(leer().correos || [])].sort((a, b) => b.creado_en.localeCompare(a.creado_en))
  return actividadId ? todos.filter(x => x.actividad_id === actividadId) : todos
}

// ---------- Validación de códigos ----------
// Busca el código entre las confirmaciones de la actividad, marca la asistencia
// si corresponde y deja constancia de cada intento (válido, repetido o inválido).
export async function validarCodigo(actividadId, codigoEscrito) {
  const c = codigoEscrito.trim().toUpperCase()
  const ins = await listarInscripciones(actividadId)
  const x = ins.find(y => y.codigo === c)
  const resultado = !x ? 'invalido' : x.asistio ? 'repetido' : 'valido'
  if (resultado === 'valido') await marcarAsistencia(x.id, true)
  const fila = { actividad_id: actividadId, codigo: c || '(vacío)', resultado, nombre: x?.nombre || '', area: x?.area || '' }
  if (supabase) await q(supabase.from('validaciones').insert(fila))
  else { const d = leer(); d.validaciones ||= []; d.validaciones.push({ ...fila, id: uuid(), creada_en: new Date().toISOString() }); guardar(d) }
  return { resultado, inscripcion: x || null, codigo: c }
}

export async function listarValidaciones(actividadId) {
  if (supabase) {
    let c = supabase.from('validaciones').select('*').order('creada_en', { ascending: false }).limit(2000)
    if (actividadId) c = c.eq('actividad_id', actividadId)
    return q(c)
  }
  const todas = [...(leer().validaciones || [])].sort((a, b) => b.creada_en.localeCompare(a.creada_en))
  return actividadId ? todas.filter(x => x.actividad_id === actividadId) : todas
}

export function reiniciarDemo() {
  try { localStorage.removeItem(LS) } catch { /* ignorar */ }
}

// Tiempo real: avisa cuando entra una fila nueva en `tabla`. Devuelve la función para dejar de escuchar.
// Con Supabase usa Realtime; en modo demo escucha los cambios del navegador entre pestañas.
export function escucharNuevos(tabla, alLlegar) {
  if (supabase) {
    const canal = supabase
      .channel('en-vivo-' + tabla + '-' + Math.random().toString(36).slice(2))
      .on('postgres_changes', { event: 'INSERT', schema: 'public', table: tabla }, (p) => alLlegar(p.new))
      .subscribe()
    return () => { supabase.removeChannel(canal) }
  }
  const f = (e) => { if (e.key === LS) alLlegar(null) }
  window.addEventListener('storage', f)
  return () => window.removeEventListener('storage', f)
}
