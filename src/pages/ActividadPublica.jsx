import { useState } from 'react'
import { obtenerActividad, listarInscripciones, inscribir, opinar, enviarCorreoCodigo } from '../db'
import { esPasada } from '../analisis'
import { AREAS, INTERESES } from '../demoData'
import { useCarga, Estado, fechaLarga, EMOJI_TIPO } from '../util'

export default function ActividadPublica({ id }) {
  const { datos, cargando, error, recargar } = useCarga(async () => {
    const [a, i] = await Promise.all([obtenerActividad(id), listarInscripciones(id)])
    return { a, i }
  }, [id])
  if (cargando || error) return <Estado cargando={cargando} error={error} />
  if (!datos.a) return <div className="vacio"><h2>Esta actividad no existe</h2><a className="btn" href="#/actividades">Ver actividades</a></div>

  const a = datos.a
  const pasada = esPasada(a)
  const confirmados = datos.i.length
  return (
    <>
      <a href="#/actividades" className="muted small">← Todas las actividades</a>
      <div className="row" style={{ marginTop: 18 }}><span className="pill">{EMOJI_TIPO[a.tipo]} {a.tipo}</span>{a.area_dirigida !== 'Toda la empresa' && <span className="pill cyan">Para {a.area_dirigida}</span>}</div>
      <h1 style={{ marginTop: 12 }}>{a.titulo}</h1>
      <div className="grid g2">
        <div className="card">
          <div className="small muted">Cuándo</div><div style={{ marginBottom: 10 }}>{fechaLarga(a.fecha, a.hora)}</div>
          <div className="small muted">Dónde</div><div style={{ marginBottom: 10 }}>{a.lugar}</div>
          <div className="small muted">Confirmados</div><div style={{ marginBottom: 10 }}>{confirmados} de {a.cupo}</div>
          <div className="bar"><i style={{ width: `${Math.min(100, (confirmados / a.cupo) * 100)}%` }} /></div>
          {a.descripcion && <p className="muted" style={{ marginTop: 16, lineHeight: 1.55 }}>{a.descripcion}</p>}
        </div>
        {pasada ? <FormOpinion a={a} /> : <FormConfirmar a={a} lleno={confirmados >= a.cupo} alConfirmar={recargar} />}
      </div>
    </>
  )
}

function FormConfirmar({ a, lleno, alConfirmar }) {
  const [f, setF] = useState({ nombre: '', correo: '', area: '', intereses: [] })
  const [enviando, setEnviando] = useState(false)
  const [error, setError] = useState('')
  const [pase, setPase] = useState(null)
  const [correo, setCorreo] = useState(null)
  const toggle = (t) => setF(v => ({ ...v, intereses: v.intereses.includes(t) ? v.intereses.filter(x => x !== t) : [...v.intereses, t] }))

  async function enviar(e) {
    e.preventDefault(); setError('')
    if (f.nombre.trim().length < 2) return setError('Escribe tu nombre y apellido.')
    if (!/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(f.correo.trim())) return setError('Escribe un correo válido.')
    if (!f.area) return setError('Selecciona tu área.')
    setEnviando(true)
    try {
      const r = await inscribir({ actividad_id: a.id, ...f })
      setPase(r); alConfirmar()
      setCorreo({ estado: 'enviando' })
      enviarCorreoCodigo(r, a).then(c => setCorreo(c), err => setCorreo({ estado: 'error', detalle: err.message }))
    } catch (err) { setError(err.message) } finally { setEnviando(false) }
  }

  if (pase) return (
    <div className="pase">
      <span className="pill ok">✓ Asistencia confirmada</span>
      <p className="muted" style={{ marginBottom: 0 }}>Tu código de entrada es</p>
      <div className="codigo">{pase.codigo}</div>
      <p className="muted small">Muéstralo en la entrada el {fechaLarga(a.fecha, a.hora)}.</p>
      {correo?.estado === 'enviando' && <div className="aviso info">✉️ Enviando tu código por correo…</div>}
      {correo?.estado === 'enviado' && <div className="aviso ok">✉️ Te lo enviamos por correo a {correo.para}.</div>}
      {correo?.estado === 'simulado' && <div className="aviso info">✉️ Correo registrado para {correo.para} (simulado: el servicio de correo aún no está conectado). Guarda una captura de pantalla.</div>}
      {correo?.estado === 'error' && <div className="aviso err">No pudimos enviarte el correo. Guarda una captura de pantalla del código.</div>}
    </div>
  )
  if (lleno) return <div className="card"><h3>Cupo lleno</h3><p className="muted">Esta actividad ya alcanzó su cupo. Habla con Talento Humano si quieres entrar en lista de espera.</p></div>
  return (
    <form className="card" onSubmit={enviar}>
      <h3 style={{ fontSize: 18, marginBottom: 14 }}>Confirmar asistencia</h3>
      <div className="field"><label>Nombre y apellido</label><input value={f.nombre} onChange={e => setF({ ...f, nombre: e.target.value })} placeholder="Ej. María Pérez" maxLength={80} /></div>
      <div className="field"><label>Correo de la empresa</label><input type="email" value={f.correo} onChange={e => setF({ ...f, correo: e.target.value })} placeholder="nombre@empresa.com" /></div>
      <div className="field"><label>Área</label>
        <select value={f.area} onChange={e => setF({ ...f, area: e.target.value })}><option value="">Selecciona tu área</option>{AREAS.map(x => <option key={x}>{x}</option>)}</select>
      </div>
      <div className="field"><label>¿Qué tipo de actividades te interesan? (opcional)</label>
        <div className="chips">{INTERESES.map(t => <button type="button" key={t} className={'chip ' + (f.intereses.includes(t) ? 'on' : '')} onClick={() => toggle(t)}>{t}</button>)}</div>
      </div>
      {error && <div className="aviso err">{error}</div>}
      <button className="btn" disabled={enviando} style={{ width: '100%' }}>{enviando ? 'Confirmando…' : 'Confirmar y obtener mi código'}</button>
    </form>
  )
}

function FormOpinion({ a }) {
  const [puntaje, setPuntaje] = useState(0)
  const [area, setArea] = useState('')
  const [comentario, setComentario] = useState('')
  const [enviando, setEnviando] = useState(false)
  const [error, setError] = useState('')
  const [listo, setListo] = useState(false)

  async function enviar(e) {
    e.preventDefault(); setError('')
    if (!puntaje) return setError('Elige de 1 a 5 estrellas.')
    if (!area) return setError('Selecciona tu área.')
    setEnviando(true)
    try { await opinar({ actividad_id: a.id, area, puntaje, comentario: comentario.trim() }); setListo(true) }
    catch (err) { setError(err.message) } finally { setEnviando(false) }
  }

  if (listo) return <div className="pase"><span className="pill ok">✓ Gracias</span><h3 style={{ marginTop: 14 }}>Tu opinión ya está registrada</h3><p className="muted small">Talento Humano la verá de forma anónima junto con la de tus compañeros.</p></div>
  return (
    <form className="card" onSubmit={enviar}>
      <h3 style={{ fontSize: 18 }}>¿Qué te pareció?</h3>
      <p className="muted small" style={{ marginTop: 0 }}>Tu opinión es anónima: solo se guarda tu área.</p>
      <div className="field"><label>Calificación</label>
        <div className="stars">{[1, 2, 3, 4, 5].map(n => <button type="button" key={n} aria-label={`${n} estrellas`} className={'star ' + (n <= puntaje ? 'on' : '')} onClick={() => setPuntaje(n)}>★</button>)}</div>
      </div>
      <div className="field"><label>Tu área</label>
        <select value={area} onChange={e => setArea(e.target.value)}><option value="">Selecciona tu área</option>{AREAS.map(x => <option key={x}>{x}</option>)}</select>
      </div>
      <div className="field"><label>Comentario (opcional)</label><textarea value={comentario} onChange={e => setComentario(e.target.value)} maxLength={600} placeholder="¿Qué te gustó? ¿Qué mejorarías?" /></div>
      {error && <div className="aviso err">{error}</div>}
      <button className="btn" disabled={enviando} style={{ width: '100%' }}>{enviando ? 'Enviando…' : 'Enviar opinión'}</button>
    </form>
  )
}
