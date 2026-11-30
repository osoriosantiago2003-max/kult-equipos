import { useState } from 'react'
import { crearActividad } from '../db'
import { AREAS, TIPOS } from '../demoData'
import { EMOJI_TIPO } from '../util'

const hoyISO = () => new Date().toISOString().slice(0, 10)

export default function NuevaActividad() {
  const [f, setF] = useState({ titulo: '', tipo: 'Integración', fecha: '', hora: '17:00', lugar: '', cupo: 30, area_dirigida: 'Toda la empresa', descripcion: '', duracion_horas: 2 })
  const [error, setError] = useState('')
  const [enviando, setEnviando] = useState(false)
  const set = (k) => (e) => setF({ ...f, [k]: e.target.value })

  async function enviar(e) {
    e.preventDefault(); setError('')
    if (f.titulo.trim().length < 3) return setError('El título debe tener al menos 3 caracteres.')
    if (!f.fecha) return setError('Elige la fecha.')
    if (f.fecha < hoyISO()) return setError('La fecha no puede ser anterior a hoy.')
    if (!f.lugar.trim()) return setError('Indica el lugar.')
    const cupo = Number(f.cupo)
    if (!Number.isInteger(cupo) || cupo < 1 || cupo > 2000) return setError('El cupo debe ser un número entre 1 y 2.000.')
    const duracion_horas = Number(f.duracion_horas)
    if (!(duracion_horas > 0 && duracion_horas <= 24)) return setError('La duración debe estar entre 0,5 y 24 horas.')
    setEnviando(true)
    try {
      const nueva = await crearActividad({ ...f, titulo: f.titulo.trim(), lugar: f.lugar.trim(), descripcion: f.descripcion.trim(), cupo, duracion_horas })
      window.location.hash = `/rrhh/actividad/${nueva.id}`
    } catch (err) { setError(err.message); setEnviando(false) }
  }

  return (
    <>
      <a href="#/rrhh" className="muted small" style={{ display: 'inline-block', marginTop: 24 }}>← Panel RRHH</a>
      <h1>Nueva actividad</h1>
      <p className="lead">Se publica al instante en la lista de actividades para que los trabajadores confirmen.</p>
      <form className="card" onSubmit={enviar} style={{ maxWidth: 720 }}>
        <div className="field"><label>Título</label><input value={f.titulo} onChange={set('titulo')} placeholder="Ej. Torneo de dominó entre áreas" maxLength={120} /></div>
        <div className="field"><label>Tipo de actividad</label>
          <div className="chips">{TIPOS.map(t => <button type="button" key={t} className={'chip ' + (f.tipo === t ? 'on' : '')} onClick={() => setF({ ...f, tipo: t })}>{EMOJI_TIPO[t]} {t}</button>)}</div>
        </div>
        <div className="grid g3">
          <div className="field"><label>Fecha</label><input type="date" min={hoyISO()} value={f.fecha} onChange={set('fecha')} /></div>
          <div className="field"><label>Hora</label><input type="time" value={f.hora} onChange={set('hora')} /></div>
          <div className="field"><label>Cupo</label><input type="number" min={1} max={2000} value={f.cupo} onChange={set('cupo')} /></div>
          <div className="field"><label>Duración (horas)</label><input type="number" min={0.5} max={24} step={0.5} value={f.duracion_horas} onChange={set('duracion_horas')} /></div>
        </div>
        {f.tipo === 'Seguridad y salud' && <div className="aviso info">🦺 Las horas de esta actividad se sumarán a la formación en seguridad y salud de cada asistente con entrada validada.</div>}
        <div className="grid g2">
          <div className="field"><label>Lugar</label><input value={f.lugar} onChange={set('lugar')} placeholder="Ej. Cancha techada, planta 1" /></div>
          <div className="field"><label>Dirigida a</label>
            <select value={f.area_dirigida} onChange={set('area_dirigida')}><option>Toda la empresa</option>{AREAS.map(x => <option key={x}>{x}</option>)}</select>
          </div>
        </div>
        <div className="field"><label>Descripción</label><textarea value={f.descripcion} onChange={set('descripcion')} placeholder="Qué se va a hacer, qué deben llevar, si pueden ir con acompañante…" /></div>
        {error && <div className="aviso err">{error}</div>}
        <div className="row"><button className="btn" disabled={enviando}>{enviando ? 'Publicando…' : 'Publicar actividad'}</button><a className="btn ghost" href="#/rrhh">Cancelar</a></div>
      </form>
    </>
  )
}
