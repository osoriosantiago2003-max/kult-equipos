import { useCallback, useEffect, useState } from 'react'

const DIAS = ['dom', 'lun', 'mar', 'mié', 'jue', 'vie', 'sáb']
const MESES = ['ene', 'feb', 'mar', 'abr', 'may', 'jun', 'jul', 'ago', 'sep', 'oct', 'nov', 'dic']

export function fechaLarga(fecha, hora) {
  const d = new Date(`${fecha}T${hora || '00:00'}`)
  const h = (hora || '').slice(0, 5)
  let hh = Number(h.slice(0, 2)), mm = h.slice(3, 5)
  const ampm = hh >= 12 ? 'pm' : 'am'
  hh = hh % 12 || 12
  return `${DIAS[d.getDay()]} ${d.getDate()} ${MESES[d.getMonth()]}${h ? ` · ${hh}:${mm} ${ampm}` : ''}`
}

export const EMOJI_TIPO = { 'Integración': '🤝', 'Bienestar': '🧘', 'Deporte': '🏆', 'Formación': '📚', 'Celebración': '🎉', 'Voluntariado': '🌱', 'Seguridad y salud': '🦺' }

export function pct(x) { return x == null ? '—' : `${Math.round(x * 100)} %` }

// Carga datos asíncronos con estado de carga y error.
export function useCarga(fn, deps = []) {
  const [estado, setEstado] = useState({ cargando: true, error: null, datos: null })
  const recargar = useCallback(async () => {
    try {
      const datos = await fn()
      setEstado({ cargando: false, error: null, datos })
    } catch (e) {
      setEstado({ cargando: false, error: e.message || String(e), datos: null })
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, deps)
  useEffect(() => { recargar() }, [recargar])
  return { ...estado, recargar }
}

export function Estado({ cargando, error }) {
  if (cargando) return <div className="cargando">Cargando…</div>
  if (error) return <div className="aviso err">No se pudieron cargar los datos: {error}</div>
  return null
}
