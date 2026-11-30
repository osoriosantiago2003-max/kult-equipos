// Análisis automático para RRHH.
// 1) Lectura de clima: clasifica cada comentario como positivo, neutro o negativo
//    con un léxico en español (análisis de sentimiento basado en reglas).
// 2) Predicción de asistencia: estima cuántos confirmados asistirán según el
//    historial de actividades del mismo tipo.
// 3) Recomendaciones: sugiere qué actividad organizar y a qué áreas reforzar,
//    cruzando intereses declarados, satisfacción y participación.
// Son modelos sencillos y explicables: el analista siempre ve por qué se sugiere algo.

const POSITIVAS = ['excelente', 'encant', 'buen', 'bien', 'genial', 'increíble', 'increible', 'divert', 'útil', 'util', 'motiva', 'agradable', 'gracias', 'interesante', 'entretenid', 'perfect', 'feliz', 'parte del equipo', 'conocernos', 'repita', 'organizada', 'disfrut', 'súper', 'super', 'me gustó', 'me gusto']
const NEGATIVAS = ['mal', 'desastre', 'aburrid', 'incómod', 'incomod', 'calor', 'espera', 'tarde', 'larga', 'poco organizada', 'no volvería', 'no volveria', 'nadie sabía', 'nadie sabia', 'pésim', 'pesim', 'falt', 'problema', 'caos', 'lento', 'regular', 'mejorar']
const NEGADORES = ['no ', 'nunca ', 'nada ']

function normalizar(t) { return ' ' + (t || '').toLowerCase().replace(/[.,;:!¡?¿()"]/g, ' ').replace(/\s+/g, ' ') + ' ' }

export function sentimiento(texto, puntaje) {
  const t = normalizar(texto)
  let s = 0
  for (const p of POSITIVAS) if (t.includes(p)) s += NEGADORES.some(n => t.includes(n + p)) ? -1 : 1
  for (const p of NEGATIVAS) if (t.includes(p)) s -= 1
  if (!texto || !texto.trim()) {
    // Sin comentario: se usa solo el puntaje
    if (puntaje >= 4) return 'positivo'
    if (puntaje <= 2) return 'negativo'
    return 'neutro'
  }
  if (typeof puntaje === 'number') s += (puntaje - 3) * 0.6
  if (s >= 0.8) return 'positivo'
  if (s <= -0.8) return 'negativo'
  return 'neutro'
}

const VACIAS = new Set('de la el en y a los las un una que con para por del al se es fue muy me nos lo le mas más pero no sin como estuvo ser hay sus su este esta poco solo ojalá ojala'.split(' '))

export function temasFrecuentes(opiniones, sentimientoBuscado, n = 5) {
  const cuenta = {}
  for (const o of opiniones) {
    if (!o.comentario || sentimiento(o.comentario, o.puntaje) !== sentimientoBuscado) continue
    for (const w of normalizar(o.comentario).trim().split(' ')) {
      if (w.length < 4 || VACIAS.has(w)) continue
      cuenta[w] = (cuenta[w] || 0) + 1
    }
  }
  return Object.entries(cuenta).sort((a, b) => b[1] - a[1]).slice(0, n).map(([palabra, veces]) => ({ palabra, veces }))
}

export function resumenClima(opiniones) {
  const total = opiniones.length
  const c = { positivo: 0, neutro: 0, negativo: 0 }
  for (const o of opiniones) c[sentimiento(o.comentario, o.puntaje)]++
  const promedio = total ? opiniones.reduce((s, o) => s + o.puntaje, 0) / total : 0
  // Índice de clima de -100 a 100 (tipo NPS)
  const indice = total ? Math.round(((c.positivo - c.negativo) / total) * 100) : 0
  return { total, ...c, promedio, indice }
}

export function esPasada(a, hoy = new Date()) {
  return new Date(`${a.fecha}T${a.hora || '00:00'}`) < hoy
}

export function tasaHistorica(actividades, inscripciones, tipo) {
  const pasadas = actividades.filter(a => esPasada(a) && (!tipo || a.tipo === tipo))
  const ids = new Set(pasadas.map(a => a.id))
  const ins = inscripciones.filter(i => ids.has(i.actividad_id))
  if (ins.length < 5) return null
  return ins.filter(i => i.asistio).length / ins.length
}

export function prediccionAsistencia(actividad, actividades, inscripciones) {
  const confirmados = inscripciones.filter(i => i.actividad_id === actividad.id).length
  const porTipo = tasaHistorica(actividades, inscripciones, actividad.tipo)
  const general = tasaHistorica(actividades, inscripciones)
  const tasa = porTipo ?? general ?? 0.75
  const base = porTipo != null ? `historial de actividades de ${actividad.tipo.toLowerCase()}` : general != null ? 'historial general de la empresa' : 'valor de referencia (aún no hay historial)'
  return { confirmados, esperados: Math.round(confirmados * tasa), tasa, base }
}

export function participacionPorArea(inscripciones, areas, plantilla) {
  return areas.map(area => {
    const ins = inscripciones.filter(i => i.area === area)
    const asist = ins.filter(i => i.asistio).length
    const personas = new Set(ins.map(i => i.correo)).size
    const total = plantilla?.[area] || null
    return { area, confirmaciones: ins.length, asistencias: asist, personas, total, alcance: total ? personas / total : null }
  })
}

export function recomendaciones({ actividades, inscripciones, opiniones, areas, plantilla }) {
  const recs = []
  // a) Tipo de actividad mejor valorado
  const porTipo = {}
  for (const o of opiniones) {
    const a = actividades.find(x => x.id === o.actividad_id); if (!a) continue
    porTipo[a.tipo] ??= { suma: 0, n: 0 }; porTipo[a.tipo].suma += o.puntaje; porTipo[a.tipo].n++
  }
  const ranking = Object.entries(porTipo).filter(([, v]) => v.n >= 3).map(([tipo, v]) => ({ tipo, prom: v.suma / v.n, n: v.n })).sort((a, b) => b.prom - a.prom)
  if (ranking.length) {
    const mejor = ranking[0], peor = ranking[ranking.length - 1]
    recs.push({ icono: '★', titulo: `Repite actividades de ${mejor.tipo.toLowerCase()}`, detalle: `Son las mejor valoradas: ${mejor.prom.toFixed(1)} de 5 en ${mejor.n} opiniones.` })
    if (peor.tipo !== mejor.tipo && peor.prom < 3.6) {
      recs.push({ icono: '⚠', titulo: `Revisa el formato de ${peor.tipo.toLowerCase()}`, detalle: `Promedian ${peor.prom.toFixed(1)} de 5. Mira los comentarios negativos para saber qué ajustar.` })
    }
  }
  // b) Interés declarado que todavía no se atiende
  const interes = {}
  for (const i of inscripciones) for (const t of i.intereses || []) interes[t] = (interes[t] || 0) + 1
  const mapaTipo = { 'Deporte': 'Deporte', 'Bienestar': 'Bienestar', 'Formación': 'Formación', 'Celebraciones': 'Celebración', 'Voluntariado': 'Voluntariado', 'Familia': 'Integración', 'Arte y cultura': null }
  const proximas = actividades.filter(a => !esPasada(a))
  const topInteres = Object.entries(interes).sort((a, b) => b[1] - a[1])
  for (const [tema, n] of topInteres.slice(0, 4)) {
    const tipo = mapaTipo[tema]
    if (!tipo || !proximas.some(a => a.tipo === tipo)) {
      recs.push({ icono: '✦', titulo: `Programa algo de ${tema.toLowerCase()}`, detalle: `${n} confirmaciones vienen de personas interesadas en ${tema.toLowerCase()} y no hay ninguna actividad próxima de ese tipo.` })
      break
    }
  }
  // c) Áreas con baja participación
  const part = participacionPorArea(inscripciones, areas, plantilla).filter(p => p.alcance != null)
  const bajas = part.filter(p => p.alcance < 0.5).sort((a, b) => a.alcance - b.alcance)
  if (bajas.length) {
    const nombres = bajas.slice(0, 2).map(b => `${b.area} (${Math.round(b.alcance * 100)} %)`).join(' y ')
    recs.push({ icono: '◎', titulo: 'Acerca las actividades a quienes menos participan', detalle: `${nombres} tienen el menor alcance. Prueba actividades en su horario o en planta, como las pausas activas.` })
  }
  return recs
}
