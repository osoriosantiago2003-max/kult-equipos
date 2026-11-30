import { useState } from 'react'
import { listarActividades, listarInscripciones } from '../db'
import { esPasada } from '../analisis'
import { TIPOS } from '../demoData'
import { useCarga, Estado, fechaLarga, EMOJI_TIPO } from '../util'

export default function Actividades() {
  const [filtro, setFiltro] = useState('Todas')
  const { datos, cargando, error } = useCarga(async () => {
    const [a, i] = await Promise.all([listarActividades(), listarInscripciones()])
    return { a, i }
  })
  if (cargando || error) return <Estado cargando={cargando} error={error} />

  const cuenta = (id) => datos.i.filter(x => x.actividad_id === id).length
  const visibles = datos.a.filter(a => filtro === 'Todas' || a.tipo === filtro)
  const proximas = visibles.filter(a => !esPasada(a))
  const pasadas = visibles.filter(a => esPasada(a)).reverse()

  const Tarjeta = ({ a, pasada }) => {
    const n = cuenta(a.id)
    const lleno = n >= a.cupo
    return (
      <a className="card link" href={`#/actividad/${a.id}`}>
        <div className="row between">
          <span className="pill">{EMOJI_TIPO[a.tipo]} {a.tipo}</span>
          {pasada ? <span className="pill">Finalizada · opina</span> : lleno ? <span className="pill bad">Cupo lleno</span> : <span className="pill ok">{a.cupo - n} cupos</span>}
        </div>
        <h3 style={{ marginTop: 12, fontSize: 18 }}>{a.titulo}</h3>
        <div className="muted small">{fechaLarga(a.fecha, a.hora)}</div>
        <div className="muted small">📍 {a.lugar}</div>
        {a.area_dirigida !== 'Toda la empresa' && <div className="small" style={{ color: 'var(--cyan)', marginTop: 6 }}>Para: {a.area_dirigida}</div>}
      </a>
    )
  }

  return (
    <>
      <h1>Actividades</h1>
      <p className="lead">Elige una actividad para confirmar tu asistencia. Si ya fuiste a una, entra y cuéntanos qué te pareció.</p>
      <div className="chips" style={{ marginBottom: 8 }}>
        {['Todas', ...TIPOS].map(t => <button key={t} className={'chip ' + (filtro === t ? 'on' : '')} onClick={() => setFiltro(t)}>{t === 'Todas' ? t : `${EMOJI_TIPO[t]} ${t}`}</button>)}
      </div>
      <h2>Próximas</h2>
      {proximas.length ? <div className="grid g3">{proximas.map(a => <Tarjeta key={a.id} a={a} />)}</div> : <div className="card vacio">No hay actividades próximas de este tipo.</div>}
      <h2>Ya pasaron</h2>
      {pasadas.length ? <div className="grid g3">{pasadas.map(a => <Tarjeta key={a.id} a={a} pasada />)}</div> : <div className="card vacio">Todavía no hay actividades finalizadas.</div>}
    </>
  )
}
