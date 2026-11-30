import { listarActividades, listarInscripciones, listarOpiniones } from '../db'
import { esPasada, prediccionAsistencia } from '../analisis'
import { useCarga, Estado, fechaLarga, EMOJI_TIPO, pct } from '../util'

export default function PanelRRHH() {
  const { datos, cargando, error } = useCarga(async () => {
    const [a, i, o] = await Promise.all([listarActividades(), listarInscripciones(), listarOpiniones()])
    return { a, i, o }
  })
  if (cargando || error) return <Estado cargando={cargando} error={error} />
  const { a, i, o } = datos
  const proximas = a.filter(x => !esPasada(x))
  const pasadas = a.filter(x => esPasada(x)).reverse()
  const delAct = (id) => i.filter(x => x.actividad_id === id)
  const opsAct = (id) => o.filter(x => x.actividad_id === id)

  return (
    <>
      <div className="row between" style={{ marginTop: 30 }}>
        <div>
          <span className="pill pink">Panel de Talento Humano</span>
          <h1 style={{ marginTop: 10 }}>Actividades de la empresa</h1>
        </div>
        <a className="btn" href="#/rrhh/nueva">+ Nueva actividad</a>
      </div>

      <h2>Próximas</h2>
      {proximas.length === 0 && <div className="card vacio">No hay actividades programadas. Crea la primera.</div>}
      <div className="grid g2">
        {proximas.map(x => {
          const p = prediccionAsistencia(x, a, i)
          return (
            <a key={x.id} className="card link" href={`#/rrhh/actividad/${x.id}`}>
              <div className="row between"><span className="pill">{EMOJI_TIPO[x.tipo]} {x.tipo}</span><span className="muted small">{fechaLarga(x.fecha, x.hora)}</span></div>
              <h3 style={{ marginTop: 12, fontSize: 18 }}>{x.titulo}</h3>
              <div className="row small" style={{ marginTop: 10, gap: 18 }}>
                <div><div className="muted">Confirmados</div><b style={{ fontSize: 20 }}>{p.confirmados}</b><span className="muted"> / {x.cupo}</span></div>
                <div><div className="muted">Asistencia esperada</div><b style={{ fontSize: 20, color: 'var(--cyan)' }}>≈ {p.esperados}</b><span className="muted"> ({pct(p.tasa)})</span></div>
              </div>
              <div className="bar cyan" style={{ marginTop: 10 }}><i style={{ width: `${Math.min(100, (p.confirmados / x.cupo) * 100)}%` }} /></div>
            </a>
          )
        })}
      </div>

      <h2>Realizadas</h2>
      <div className="card scroll-x">
        <table>
          <thead><tr><th>Actividad</th><th>Fecha</th><th>Confirmados</th><th>Asistieron</th><th>Asistencia</th><th>Satisfacción</th></tr></thead>
          <tbody>
            {pasadas.map(x => {
              const ins = delAct(x.id), asis = ins.filter(y => y.asistio).length
              const ops = opsAct(x.id), prom = ops.length ? ops.reduce((s, y) => s + y.puntaje, 0) / ops.length : null
              const tasa = ins.length ? asis / ins.length : null
              return (
                <tr key={x.id} style={{ cursor: 'pointer' }} onClick={() => { window.location.hash = `/rrhh/actividad/${x.id}` }}>
                  <td><b>{EMOJI_TIPO[x.tipo]} {x.titulo}</b></td>
                  <td className="muted">{fechaLarga(x.fecha)}</td>
                  <td>{ins.length}</td>
                  <td>{asis}</td>
                  <td><span className={'pill ' + (tasa == null ? '' : tasa >= 0.75 ? 'ok' : tasa >= 0.6 ? 'warn' : 'bad')}>{pct(tasa)}</span></td>
                  <td>{prom == null ? <span className="muted">—</span> : <span style={{ color: prom >= 4 ? 'var(--success)' : prom >= 3.3 ? 'var(--warning)' : 'var(--error)' }}>★ {prom.toFixed(1)}</span>}</td>
                </tr>
              )
            })}
          </tbody>
        </table>
      </div>
    </>
  )
}
