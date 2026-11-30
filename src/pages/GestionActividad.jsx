import { useState } from 'react'
import { obtenerActividad, listarActividades, listarInscripciones, listarOpiniones, marcarAsistencia } from '../db'
import { esPasada, prediccionAsistencia, resumenClima, sentimiento } from '../analisis'
import { AREAS } from '../demoData'
import { useCarga, Estado, fechaLarga, EMOJI_TIPO, pct } from '../util'

export default function GestionActividad({ id }) {
  const { datos, cargando, error, recargar } = useCarga(async () => {
    const [a, todas, insTodas, o] = await Promise.all([obtenerActividad(id), listarActividades(), listarInscripciones(), listarOpiniones(id)])
    return { a, todas, insTodas, o }
  }, [id])
  const [codigo, setCodigo] = useState('')
  const [msg, setMsg] = useState(null)
  const [busca, setBusca] = useState('')

  if (cargando || error) return <Estado cargando={cargando} error={error} />
  if (!datos.a) return <div className="vacio"><h2>Esta actividad no existe</h2><a className="btn" href="#/rrhh">Volver al panel</a></div>
  const { a, todas, insTodas, o } = datos
  const ins = insTodas.filter(x => x.actividad_id === a.id)
  const asis = ins.filter(x => x.asistio).length
  const pasada = esPasada(a)
  const pred = prediccionAsistencia(a, todas, insTodas)
  const clima = resumenClima(o)
  const enlace = `${window.location.origin}${window.location.pathname}#/actividad/${a.id}`

  async function validar(e) {
    e.preventDefault()
    const c = codigo.trim().toUpperCase()
    const x = ins.find(y => y.codigo === c)
    if (!x) return setMsg({ t: 'err', m: `No hay ninguna confirmación con el código ${c || '(vacío)'}.` })
    if (x.asistio) return setMsg({ t: 'info', m: `${x.nombre} ya había entrado.` })
    try { await marcarAsistencia(x.id, true); setMsg({ t: 'ok', m: `✓ Bienvenido(a), ${x.nombre} (${x.area}).` }); setCodigo(''); recargar() }
    catch (err) { setMsg({ t: 'err', m: err.message }) }
  }
  async function alternar(x) {
    try { await marcarAsistencia(x.id, !x.asistio); recargar() } catch (err) { setMsg({ t: 'err', m: err.message }) }
  }
  function copiar() {
    navigator.clipboard?.writeText(enlace).then(() => setMsg({ t: 'ok', m: 'Enlace copiado. Compártelo por correo o WhatsApp.' }), () => setMsg({ t: 'info', m: enlace }))
  }
  const porArea = AREAS.map(ar => ({ ar, n: ins.filter(x => x.area === ar).length })).filter(x => x.n)
  const maxArea = Math.max(1, ...porArea.map(x => x.n))
  const lista = ins.filter(x => !busca || (x.nombre + x.area + x.codigo).toLowerCase().includes(busca.toLowerCase()))

  return (
    <>
      <a href="#/rrhh" className="muted small" style={{ display: 'inline-block', marginTop: 24 }}>← Panel RRHH</a>
      <div className="row" style={{ marginTop: 14 }}><span className="pill">{EMOJI_TIPO[a.tipo]} {a.tipo}</span><span className={'pill ' + (pasada ? '' : 'ok')}>{pasada ? 'Finalizada' : 'Próxima'}</span></div>
      <h1 style={{ marginTop: 10 }}>{a.titulo}</h1>
      <p className="muted" style={{ marginTop: 0 }}>{fechaLarga(a.fecha, a.hora)} · {a.lugar} · {a.area_dirigida}</p>

      <div className="grid g4">
        <div className="kpi"><div className="l">Confirmados</div><div className="v">{ins.length}</div><div className="s">de {a.cupo} cupos</div></div>
        <div className="kpi"><div className="l">Asistieron</div><div className="v">{asis}</div><div className="s">{pct(ins.length ? asis / ins.length : null)} de los confirmados</div></div>
        {!pasada && <div className="kpi"><div className="l">Asistencia esperada</div><div className="v" style={{ color: 'var(--cyan)' }}>≈ {pred.esperados}</div><div className="s">según {pred.base}</div></div>}
        {pasada && <div className="kpi"><div className="l">Satisfacción</div><div className="v">{clima.total ? `★ ${clima.promedio.toFixed(1)}` : '—'}</div><div className="s">{clima.total} opiniones</div></div>}
        <div className="kpi"><div className="l">Compartir</div><button className="btn sm" style={{ marginTop: 10 }} onClick={copiar}>Copiar enlace</button><div className="s">para que confirmen</div></div>
      </div>

      {msg && <div className={'aviso ' + msg.t}>{msg.m}</div>}

      <div className="grid g2" style={{ marginTop: 14 }}>
        <form className="card" onSubmit={validar}>
          <h3>Control de entrada</h3>
          <p className="muted small" style={{ marginTop: 0 }}>Escribe el código que muestra el trabajador en su teléfono.</p>
          <div className="row" style={{ flexWrap: 'nowrap' }}>
            <input value={codigo} onChange={e => setCodigo(e.target.value.toUpperCase())} placeholder="Ej. K7M2QX" maxLength={6} style={{ letterSpacing: '0.2em', fontWeight: 700 }} />
            <button className="btn">Validar</button>
          </div>
        </form>
        <div className="card">
          <h3>Confirmaciones por área</h3>
          {porArea.length === 0 && <div className="muted small">Todavía nadie ha confirmado.</div>}
          {porArea.map(x => (
            <div key={x.ar} style={{ margin: '8px 0' }}>
              <div className="row between small"><span>{x.ar}</span><b>{x.n}</b></div>
              <div className="bar"><i style={{ width: `${(x.n / maxArea) * 100}%` }} /></div>
            </div>
          ))}
        </div>
      </div>

      {pasada && o.length > 0 && (
        <>
          <h2>Lo que opinó la gente</h2>
          <div className="card">
            <Sentimiento c={clima} />
            <div style={{ marginTop: 14 }}>
              {o.filter(x => x.comentario).slice(0, 8).map(x => {
                const s = sentimiento(x.comentario, x.puntaje)
                return (
                  <div key={x.id} className="row" style={{ padding: '10px 0', borderTop: '1px solid var(--border)', flexWrap: 'nowrap', alignItems: 'flex-start' }}>
                    <span className={'pill ' + (s === 'positivo' ? 'ok' : s === 'negativo' ? 'bad' : 'warn')} style={{ flex: 'none' }}>{s}</span>
                    <div><div>“{x.comentario}”</div><div className="muted small">★ {x.puntaje} · {x.area}</div></div>
                  </div>
                )
              })}
            </div>
          </div>
        </>
      )}

      <div className="row between" style={{ marginTop: 34 }}>
        <h2 style={{ margin: 0 }}>Lista de confirmados</h2>
        <input value={busca} onChange={e => setBusca(e.target.value)} placeholder="Buscar por nombre, área o código" style={{ maxWidth: 280 }} />
      </div>
      <div className="card scroll-x" style={{ marginTop: 12 }}>
        {lista.length === 0 ? <div className="vacio">Sin resultados.</div> : (
          <table>
            <thead><tr><th>Nombre</th><th>Área</th><th>Código</th><th>Asistencia</th></tr></thead>
            <tbody>
              {lista.map(x => (
                <tr key={x.id}>
                  <td>{x.nombre}<div className="muted small">{x.correo}</div></td>
                  <td>{x.area}</td>
                  <td style={{ fontWeight: 700, letterSpacing: '0.1em' }}>{x.codigo}</td>
                  <td><button className={'btn sm ' + (x.asistio ? '' : 'ghost')} onClick={() => alternar(x)}>{x.asistio ? '✓ Asistió' : 'Marcar'}</button></td>
                </tr>
              ))}
            </tbody>
          </table>
        )}
      </div>
    </>
  )
}

export function Sentimiento({ c }) {
  const t = c.total || 1
  return (
    <>
      <div className="row between small"><b>Lectura automática de comentarios</b><span className="muted">{c.total} opiniones</span></div>
      <div className="stack" style={{ marginTop: 10 }}>
        <span style={{ width: `${(c.positivo / t) * 100}%`, background: 'var(--success)' }} />
        <span style={{ width: `${(c.neutro / t) * 100}%`, background: 'var(--warning)' }} />
        <span style={{ width: `${(c.negativo / t) * 100}%`, background: 'var(--error)' }} />
      </div>
      <div className="row small" style={{ marginTop: 8, gap: 16 }}>
        <span style={{ color: 'var(--success)' }}>● Positivos {c.positivo}</span>
        <span style={{ color: 'var(--warning)' }}>● Neutros {c.neutro}</span>
        <span style={{ color: 'var(--error)' }}>● Negativos {c.negativo}</span>
      </div>
    </>
  )
}
