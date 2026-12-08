// Datos de ejemplo: Industrias Delta, C.A. (empresa ficticia).
// Se usan para sembrar Supabase (scripts/generar-seed.mjs) y para el modo demo sin conexión.

export const EMPRESA = 'Industrias Delta, C.A.'

export const AREAS = ['Producción', 'Mantenimiento', 'Logística', 'Administración', 'Ventas', 'Talento Humano', 'Tecnología']

// Número de trabajadores por área (para medir el alcance de las actividades)
export const PLANTILLA = { 'Producción': 34, 'Mantenimiento': 14, 'Logística': 16, 'Administración': 14, 'Ventas': 16, 'Talento Humano': 8, 'Tecnología': 10 }

export const TIPOS = ['Integración', 'Bienestar', 'Deporte', 'Formación', 'Celebración', 'Voluntariado', 'Seguridad y salud']

// Meta de horas de formación en seguridad y salud laboral por trabajador (la define cada empresa)
export const META_SST_HORAS = 4

export const INTERESES = ['Deporte', 'Bienestar', 'Formación', 'Celebraciones', 'Voluntariado', 'Arte y cultura', 'Familia']

// Generador pseudoaleatorio con semilla, para que los datos sean siempre los mismos.
function rng(seed) {
  let s = seed >>> 0
  return () => {
    s = (s * 1664525 + 1013904223) >>> 0
    return s / 4294967296
  }
}

const NOMBRES = ['María', 'José', 'Andrea', 'Luis', 'Gabriela', 'Carlos', 'Daniela', 'Miguel', 'Valentina', 'Jesús', 'Paola', 'Ricardo', 'Mariana', 'Alejandro', 'Carolina', 'Javier', 'Fernanda', 'Rafael', 'Isabel', 'Pedro', 'Lucía', 'Manuel', 'Sofía', 'Héctor', 'Camila', 'Óscar', 'Elena', 'Gustavo', 'Natalia', 'Rodrigo', 'Verónica', 'Ángel', 'Patricia', 'Diego', 'Rosa', 'Eduardo', 'Adriana', 'Fernando', 'Laura', 'Víctor']
const APELLIDOS = ['Pérez', 'González', 'Rodríguez', 'Hernández', 'García', 'Martínez', 'López', 'Díaz', 'Ramírez', 'Torres', 'Rojas', 'Castillo', 'Mendoza', 'Silva', 'Vargas', 'Morales', 'Romero', 'Suárez', 'Gutiérrez', 'Medina']

const COMENTARIOS = {
  5: ['Excelente actividad, nos sirvió mucho para conocernos entre áreas.', 'Me encantó, ojalá se repita pronto.', 'Muy bien organizada y divertida, gracias a Talento Humano.', 'Increíble ambiente, me sentí parte del equipo.', 'Súper útil y motivador.'],
  4: ['Buena actividad, aunque el horario podría mejorar.', 'Me gustó bastante, fue agradable compartir con otros compañeros.', 'Bien organizada, solo faltó un poco más de tiempo.', 'Interesante y entretenida.'],
  3: ['Estuvo normal, nada fuera de lo común.', 'Regular, la idea es buena pero se puede mejorar.', 'Estuvo bien pero empezó tarde.'],
  2: ['Poco organizada, hubo mucha espera.', 'El lugar era incómodo y hacía mucho calor.', 'Me pareció aburrida y muy larga.'],
  1: ['Muy mala organización, no volvería.', 'Fue un desastre, nadie sabía qué hacer.'],
}

// Identificador anónimo de la persona en modo demo (en Supabase es md5 del correo)
export function personaDe(correo) {
  let h = 5381
  for (const c of correo.toLowerCase()) h = ((h << 5) + h + c.charCodeAt(0)) >>> 0
  return 'p' + h.toString(16)
}

function fechaISO(d) { return d.toISOString().slice(0, 10) }

export function generarDatos() {
  const r = rng(2026)
  const pick = (arr) => arr[Math.floor(r() * arr.length)]
  const id = () => 'xxxxxxxx-xxxx-4xxx-8xxx-xxxxxxxxxxxx'.replace(/x/g, () => Math.floor(r() * 16).toString(16))

  // Plantilla de personas (unos 120 trabajadores)
  const personas = []
  const pesosArea = PLANTILLA
  for (const area of AREAS) {
    for (let i = 0; i < pesosArea[area]; i++) {
      const nombre = `${pick(NOMBRES)} ${pick(APELLIDOS)}`
      const correo = `${nombre.toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/ /g, '.')}${personas.length}@industriasdelta.com`
      const intereses = INTERESES.filter(() => r() < 0.32)
      if (!intereses.length) intereses.push(pick(INTERESES))
      personas.push({ nombre, correo, area, intereses })
    }
  }

  const plan = [
    // [titulo, tipo, fecha, hora, lugar, cupo, area, descripcion, tasaInscripcion, tasaAsistencia, calidad, duracionHoras]
    ['Bienvenida a los nuevos ingresos', 'Formación', '2026-10-09', '09:00', 'Sala de reuniones, planta 1', 40, 'Toda la empresa', 'Inducción y desayuno para conocer a quienes se sumaron en el trimestre.', 0.22, 0.9, 4.3, 3],
    ['Uso correcto de los equipos de protección personal', 'Seguridad y salud', '2026-10-16', '08:00', 'Auditorio', 120, 'Toda la empresa', 'Charla obligatoria del Comité de Seguridad y Salud Laboral sobre cascos, guantes, protección auditiva y calzado.', 0.75, 0.82, 3.9, 2],
    ['Torneo de bolas criollas', 'Deporte', '2026-10-23', '16:00', 'Cancha del club Los Ríos', 60, 'Toda la empresa', 'Equipos mixtos entre áreas. Hay premio para el primer lugar.', 0.38, 0.78, 4.5, 3],
    ['Simulacro de evacuación', 'Seguridad y salud', '2026-11-05', '10:00', 'Todas las plantas', 120, 'Toda la empresa', 'Simulacro general con las brigadas de emergencia. Se cuenta como formación práctica.', 0.85, 0.88, 4.1, 2],
    ['Yoga de los viernes', 'Bienestar', '2026-11-06', '17:00', 'Terraza administrativa', 25, 'Toda la empresa', 'Clase de yoga para principiantes. Trae ropa cómoda.', 0.2, 0.7, 4.0, 1],
    ['Día de la familia Delta', 'Integración', '2026-11-14', '10:00', 'Parque recreacional del Este', 200, 'Toda la empresa', 'Juegos para niños, almuerzo y actividades para toda la familia.', 0.62, 0.81, 4.6, 6],
    ['Ergonomía en el puesto de trabajo', 'Seguridad y salud', '2026-11-19', '14:00', 'Sala de reuniones, planta 1', 60, 'Toda la empresa', 'Posturas, pausas y ajuste del puesto para prevenir lesiones. Dictado por el delegado de prevención.', 0.45, 0.7, 3.6, 2],
    ['Taller de finanzas personales', 'Formación', '2026-11-20', '14:00', 'Auditorio', 50, 'Toda la empresa', 'Cómo organizar tu presupuesto y ahorrar. Dictado por un asesor externo.', 0.27, 0.6, 3.1, 2],
    ['Siembra en el parque', 'Voluntariado', '2026-11-27', '08:00', 'Parque del Este', 40, 'Toda la empresa', 'Jornada de voluntariado ambiental junto a la comunidad.', 0.18, 0.72, 4.4, 4],
    ['Pausa activa en planta', 'Bienestar', '2026-12-04', '10:30', 'Planta 2, zona de descanso', 45, 'Producción', 'Estiramientos guiados de 20 minutos para el personal de planta.', 0.4, 0, 0, 0.5],
    ['Primeros auxilios básicos', 'Seguridad y salud', '2026-12-09', '08:30', 'Auditorio', 60, 'Toda la empresa', 'Taller práctico con la Cruz Roja: RCP, heridas y quemaduras. Cupo limitado.', 0.4, 0, 0, 3],
    ['Fiesta de fin de año Delta 2026', 'Celebración', '2026-12-12', '19:00', 'Salón Los Cedros', 220, 'Toda la empresa', 'Cena, música en vivo y reconocimientos del año. Puedes ir con un acompañante.', 0.7, 0, 0, 5],
    ['Intercambio de regalos por área', 'Integración', '2026-12-18', '15:00', 'Cada área en su espacio', 150, 'Toda la empresa', 'Amigo secreto por área con un monto sugerido.', 0.45, 0, 0, 2],
  ]

  const actividades = [], inscripciones = [], opiniones = []
  const hoy = '2026-12-01'
  plan.forEach(([titulo, tipo, fecha, hora, lugar, cupo, area_dirigida, descripcion, tIns, tAsis, calidad, duracion_horas], k) => {
    const aid = id()
    const creada = new Date(fecha); creada.setDate(creada.getDate() - 14)
    actividades.push({ id: aid, titulo, tipo, descripcion, fecha, hora, lugar, cupo, area_dirigida, duracion_horas, creada_en: creada.toISOString() })
    const pasada = fecha < hoy
    // Producción y Mantenimiento participan menos en actividades fuera de planta (patrón que el panel detecta)
    const sesgo = { 'Producción': 0.55, 'Mantenimiento': 0.6, 'Logística': 0.85, 'Administración': 1.25, 'Ventas': 1.15, 'Talento Humano': 1.4, 'Tecnología': 1.05 }
    const candidatos = personas.filter(p => area_dirigida === 'Toda la empresa' || p.area === area_dirigida)
    let n = 0
    for (const p of candidatos) {
      const factor = tipo === 'Seguridad y salud' ? (p.area === 'Producción' || p.area === 'Mantenimiento' ? 1.05 : 0.95) : area_dirigida === 'Toda la empresa' ? sesgo[p.area] : 1.6
      if (r() < tIns * factor && n < cupo) {
        n++
        const asistio = pasada && r() < tAsis
        const codigo = Array.from({ length: 6 }, () => 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'[Math.floor(r() * 32)]).join('')
        inscripciones.push({ id: id(), actividad_id: aid, nombre: p.nombre, correo: p.correo, persona: personaDe(p.correo), area: p.area, intereses: p.intereses, codigo, asistio, creada_en: creada.toISOString() })
        if (asistio && r() < 0.55) {
          let puntaje = Math.round(calidad + (r() - 0.5) * 2.2)
          puntaje = Math.max(1, Math.min(5, puntaje))
          const comentario = r() < 0.8 ? pick(COMENTARIOS[puntaje]) : ''
          opiniones.push({ id: id(), actividad_id: aid, area: p.area, puntaje, comentario, creada_en: new Date(fecha).toISOString() })
        }
      }
    }
  })
  // Correos con el código de entrada y validaciones en la puerta (con otro generador
  // para no alterar los datos anteriores).
  const r2 = rng(712)
  const correos = [], validaciones = []
  const mask = (c) => `${c[0]}***@${c.split('@')[1]}`
  const porId = Object.fromEntries(actividades.map(a => [a.id, a]))
  for (const i of inscripciones) {
    const a = porId[i.actividad_id]
    correos.push({
      id: id(), inscripcion_id: i.id, actividad_id: a.id, para: mask(i.correo),
      asunto: `Tu código de entrada: ${i.codigo} · ${a.titulo}`,
      cuerpo: `Hola, ${i.nombre}:\n\nConfirmaste tu asistencia a «${a.titulo}».\n\nTu código de entrada es: ${i.codigo}\n\nMuéstralo en la entrada para que Talento Humano registre tu asistencia.\n\nKult Equipos · Talento Humano`,
      estado: 'simulado', detalle: 'Dato de ejemplo (Industrias Delta).', creado_en: i.creada_en,
    })
  }
  const minutos = (a, m) => { const d = new Date(`${a.fecha}T${a.hora}:00-04:00`); d.setMinutes(d.getMinutes() + m); return d.toISOString() }
  for (const a of actividades.filter(x => x.fecha < hoy)) {
    const asis = inscripciones.filter(i => i.actividad_id === a.id && i.asistio)
    asis.forEach((i, k) => {
      validaciones.push({ id: id(), actividad_id: a.id, codigo: i.codigo, resultado: 'valido', nombre: i.nombre, area: i.area, creada_en: minutos(a, -10 + Math.floor(k * 35 / Math.max(1, asis.length))) })
      if (r2() < 0.04) validaciones.push({ id: id(), actividad_id: a.id, codigo: i.codigo, resultado: 'repetido', nombre: i.nombre, area: i.area, creada_en: minutos(a, 30) })
    })
    const malos = 1 + Math.floor(r2() * 3)
    for (let k = 0; k < malos; k++) {
      const c = Array.from({ length: 6 }, () => 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'[Math.floor(r2() * 32)]).join('')
      validaciones.push({ id: id(), actividad_id: a.id, codigo: c, resultado: 'invalido', nombre: '', area: '', creada_en: minutos(a, Math.floor(r2() * 20)) })
    }
  }
  return { actividades, inscripciones, opiniones, correos, validaciones }
}
