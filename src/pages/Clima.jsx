import { listarActividades, listarInscripciones, listarOpiniones } from '../db'
import { resumenClima, participacionPorArea, recomendaciones, temasFrecuentes, esPasada, tasaHistorica } from '../analisis'
import { AREAS, PLANTILLA, TIPOS } from '../demoData'
import { useCarga, Estado, pct, EMOJI_TIPO } from '../util'
import { Sentimiento } from './GestionActividad'

export default function Clima() {
  const { datos, cargando, error } = useCarga(async () => {
    const [a, i, o] = await Promise.all([listarActividades(), listarInscripciones(), listarOpiniones()])
    return { a, i, o }
  })
  if (cargando || error) return <Estado cargando={cargando} error={error} />
  const { a, i, o } = datos
  const clima = resumenClima(o)
  const pasadasEmpresa = a.filter(x => esPasada(x) && x.area_dirigida === 'Toda la empresa' && x.tipo !== 'Seguridad y salud')
  const pasadasIds = new Set(a.filter(x => esPasada(x)).map(x => x.id))
  const insPasadas = i.filter(x => pasadasIds.has(x.actividad_id))
  const idsEmp = new Set(pasadasEmpresa.map(x => x.id))
  const part = participacionPorArea(i.filter(x => idsEmp.has(x.actividad_id)), AREAS, PLANTILLA, pasadasEmpresa.length)
  const maxTasa = Math.max(0.01, ...part.map(p => p.tasa || 0))
  const mediaTasa = part.reduce((s, p) => s + p.confirmaciones, 0) / (Object.values(PLANTILLA).reduce((s, n) => s + n, 0) * Math.max(1, pasadasEmpresa.length))
  const recs = recomendaciones({ actividades: a, inscripciones: i, opiniones: o, areas: AREAS, plantilla: PLANTILLA })
  const tasa = tasaHistorica(a, i)
  const temasPos = temasFrecuentes(o, 'positivo')
  const temasNeg = temasFrecuentes(o, 'negativo')
  const porTipo = TIPOS.map(t => {
    const ids = new Set(a.filter(x => x.tipo === t).map(x => x.id))
    const ops = o.filter(x => ids.has(x.actividad_id))
    return { t, n: ops.length, prom: ops.length ? ops.reduce((s, x) => s + x.puntaje, 0) / ops.length : null }
  }).filter(x => x.n)
  const porArea = AREAS.map(ar => {
    const ops = o.filter(x => x.area === ar)
    return { ar, ...resumenClima(ops) }
  }).filter(x => x.total)

  return (
    <>
      <div style={{ marginTop: 30 }}><span className="pill cyan">Análisis automático</span></div>
      <h1 style={{ marginTop: 10 }}>Clima y participación</h1>
      <p className="lead">Lo que dicen los datos de todas las actividades: quién participa, qué opina la gente y qué conviene hacer después.</p>

      <div className="grid g4">
        <div className="kpi"><div className="l">Índice de clima</div><div className="v" style={{ color: clima.indice >= 30 ? 'var(--success)' : clima.indice >= 0 ? 'var(--warning)' : 'var(--error)' }}>{clima.indice > 0 ? '+' : ''}{clima.indice}</div><div className="s">% positivos − % negativos</div></div>
        <div className="kpi"><div className="l">Satisfacción promedio</div><div className="v">★ {clima.promedio.toFixed(1)}</div><div className="s">{clima.total} opiniones</div></div>
        <div className="kpi"><div className="l">Asistencia histórica</div><div className="v">{pct(tasa)}</div><div className="s">de los que confirman, asisten</div></div>
        <div className="kpi"><div className="l">Personas alcanzadas</div><div className="v">{new Set(insPasadas.map(x => x.nombre + x.area)).size}</div><div className="s">de {Object.values(PLANTILLA).reduce((s, n) => s + n, 0)} trabajadores</div></div>
      </div>

      <h2>Recomendaciones para RRHH</h2>
      <div className="grid g3">
        {recs.map((r, k) => (
          <div className="card" key={k} style={{ borderColor: 'rgba(255,20,147,0.35)' }}>
            <div style={{ fontSize: 22, color: 'var(--pink)' }}>{r.icono}</div>
            <h3 style={{ marginTop: 6 }}>{r.titulo}</h3>
            <div className="muted small" style={{ lineHeight: 1.5 }}>{r.detalle}</div>
          </div>
        ))}
        {recs.length === 0 && <div className="card vacio">Aún no hay suficientes datos para recomendar.</div>}
      </div>

      <div className="grid g2" style={{ marginTop: 14 }}>
        <div className="card">
          <h3>Participación por área</h3>
          <p className="muted small" style={{ marginTop: 0 }}>Qué porcentaje del personal de cada área confirma, en promedio, en cada actividad voluntaria abierta a toda la empresa (no cuenta las charlas obligatorias de seguridad). Promedio de la empresa: <b>{pct(mediaTasa)}</b>.</p>
          {part.map(p => (
            <div key={p.area} style={{ margin: '10px 0' }}>
              <div className="row between small"><span>{p.area}</span><span><b>{pct(p.tasa)}</b> <span className="muted">· {p.total} trabajadores</span></span></div>
              <div className="bar"><i style={{ width: `${Math.min(100, ((p.tasa || 0) / maxTasa) * 100)}%`, background: p.tasa < mediaTasa * 0.7 ? 'linear-gradient(90deg,#ff3340,#ff7a82)' : undefined }} /></div>
            </div>
          ))}
        </div>
        <div className="card">
          <Sentimiento c={clima} />
          <h3 style={{ marginTop: 22 }}>Satisfacción por tipo de actividad</h3>
          {porTipo.map(x => (
            <div key={x.t} style={{ margin: '10px 0' }}>
              <div className="row between small"><span>{EMOJI_TIPO[x.t]} {x.t}</span><b>★ {x.prom.toFixed(1)}</b></div>
              <div className="bar cyan"><i style={{ width: `${(x.prom / 5) * 100}%` }} /></div>
            </div>
          ))}
        </div>
      </div>

      <div className="grid g2" style={{ marginTop: 14 }}>
        <div className="card">
          <h3>Lo que más se repite</h3>
          <div className="small muted" style={{ margin: '10px 0 6px' }}>En comentarios positivos</div>
          <div className="chips">{temasPos.map(x => <span key={x.palabra} className="pill ok">{x.palabra} · {x.veces}</span>)}</div>
          <div className="small muted" style={{ margin: '14px 0 6px' }}>En comentarios negativos</div>
          <div className="chips">{temasNeg.length ? temasNeg.map(x => <span key={x.palabra} className="pill bad">{x.palabra} · {x.veces}</span>) : <span className="muted small">Sin comentarios negativos.</span>}</div>
        </div>
        <div className="card scroll-x">
          <h3>Clima por área</h3>
          <table>
            <thead><tr><th>Área</th><th>Opiniones</th><th>Promedio</th><th>Índice</th></tr></thead>
            <tbody>{porArea.map(x => (
              <tr key={x.ar}><td>{x.ar}</td><td>{x.total}</td><td>★ {x.promedio.toFixed(1)}</td>
                <td><span className={'pill ' + (x.indice >= 30 ? 'ok' : x.indice >= 0 ? 'warn' : 'bad')}>{x.indice > 0 ? '+' : ''}{x.indice}</span></td></tr>
            ))}</tbody>
          </table>
        </div>
      </div>

      <p className="muted small" style={{ marginTop: 22, lineHeight: 1.6 }}>
        Cómo funciona: los comentarios se clasifican con un análisis de sentimiento basado en un léxico en español, combinado con la calificación de 1 a 5.
        La asistencia esperada usa la proporción histórica de confirmados que realmente asistieron, por tipo de actividad.
        Las opiniones son anónimas: solo se guarda el área, nunca el nombre.
      </p>
    </>
  )
}
