// Capa de datos. Si hay credenciales de Supabase usa la base de datos real;
// si no (por ejemplo, sin internet el día de la demo), funciona en "modo demo"
// guardando en el navegador con los datos de ejemplo de Industrias Delta.
import { createClient } from '@supabase/supabase-js'
import { generarDatos, personaDe } from './demoData'

const URL = import.meta.env.VITE_SUPABASE_URL
const KEY = import.meta.env.VITE_SUPABASE_ANON_KEY
const COLS_INS = 'id, actividad_id, persona, nombre, area, intereses, codigo, asistio, creada_en'
const forzarDemo = typeof window !== 'undefined' && new URLSearchParams(window.location.search).has('demo')

export const supabase = URL && KEY && !forzarDemo ? createClient(URL, KEY) : null
export const modo = supabase ? 'supabase' : 'demo'

// ---------- modo demo (navegador) ----------
const LS = 'kult-equipos-demo-v3'
function leer() {
  try {
    const raw = localStorage.getItem(LS)
    if (raw) return JSON.parse(raw)
  } catch { /* sin almacenamiento disponible */ }
  const datos = generarDatos()
  guardar(datos)
  return datos
}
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
  const todas = leer().inscripciones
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
  return nueva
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

export function reiniciarDemo() {
  try { localStorage.removeItem(LS) } catch { /* ignorar */ }
}
