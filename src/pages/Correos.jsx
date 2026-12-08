import { useState, useEffect } from 'react'
import { listarCorreos, listarActividades, escucharNuevos } from '../db'
import { useCarga, Estado } from '../util'

const ESTADO = {
  enviado: ['ok', '✓ Enviado'],
  simulado: ['warn', '◌ Simulado'],
  error: ['bad', '✕ Error'],
}

export function hora(iso) {
  const d = new Date(iso)
  return d.toLocaleString('es-VE', { day: '2-digit', month: 'short', hour: '2-digit', minute: '2-digit' })
}

// Bandeja de correos: todo lo que la app le ha escrito a los trabajadores.
export default function Correos() {
  const { datos, cargando, error, recargar } = useCarga(async () => {
    const [c, a] = await Promise.all([listarCorreos(), listarActividades()])
    return { c, a }
  })
  const [filtro, setFiltro] = useState('')
  const [abierto, setAbierto] = useState(null)
  const [nuevo, setNuevo] = useState(null)
  // En vivo: cuando un trabajador confirma, su correo aparece aquí sin recargar.
  useEffect(() => escucharNuevos('correos', async (fila) => {
    await recargar()
    if (fila) { setNuevo(fila.id); setAbierto(fila.id); setTimeout(() => setNuevo(null), 6000) }
  }), [recargar])
  if (cargando || error) return <Estado cargando={cargando} error={error} />
  const titulos = Object.fromEntries(datos.a.map(a => [a.id, a.titulo]))
  const lista = datos.c.filter(x => !filtro || x.actividad_id === filtro)
  const cuenta = (e) => lista.filter(x => x.estado === e).length
  const sel = lista.find(x => x.id === abierto)

  return (
    <>
      <div className="row between" style={{ marginTop: 28, alignItems: 'center' }}>
        <h1 style={{ margin: 0 }}>Correos enviados</h1>
        <span className="en-vivo"><i /> En vivo</span>
      </div>
      {nuevo && <div className="aviso ok llega">✉️ Acaba de llegar un correo nuevo</div>}
      <p className="muted" style={{ marginTop: 0, maxWidth: 680 }}>
        Cada vez que un trabajador confirma, la app le envía un correo con su código de entrada. Por privacidad,
        RRHH ve la dirección enmascarada: el correo completo solo lo lee la función del servidor que hace el envío.
      </p>
      <div className="grid g4">
        <div className="kpi"><div className="l">Correos</div><div className="v">{lista.length}</div><div className="s">en la bandeja</div></div>
        <div className="kpi"><div className="l">Enviados</div><div className="v" style={{ color: 'var(--success)' }}>{cuenta('enviado')}</div><div className="s">entregados al servicio de correo</div></div>
        <div className="kpi"><div className="l">Simulados</div><div className="v" style={{ color: 'var(--warning)' }}>{cuenta('simulado')}</div><div className="s">registrados sin enviar (demo)</div></div>
        <div className="kpi"><div className="l">Con error</div><div className="v" style={{ color: 'var(--error)' }}>{cuenta('error')}</div><div className="s">para reenviar</div></div>
      </div>

      <div className="row between" style={{ marginTop: 24 }}>
        <h2 style={{ margin: 0 }}>Bandeja</h2>
        <select value={filtro} onChange={e => { setFiltro(e.target.value); setAbierto(null) }} style={{ maxWidth: 320 }}>
          <option value="">Todas las actividades</option>
          {datos.a.map(a => <option key={a.id} value={a.id}>{a.titulo}</option>)}
        </select>
      </div>

      <div className="grid g2" style={{ marginTop: 12, alignItems: 'start' }}>
        <div className="card scroll-y" style={{ maxHeight: 560, padding: 0 }}>
          {lista.length === 0 && <div className="vacio">Todavía no hay correos.</div>}
          {lista.slice(0, 200).map(x => (
            <button key={x.id} className={'correo ' + (x.id === abierto ? 'on ' : '') + (x.id === nuevo ? 'recien' : '')} onClick={() => setAbierto(x.id)}>
              <div className="row between small"><b>{x.para}</b><span className="muted">{hora(x.creado_en)}</span></div>
              <div className="small" style={{ margin: '3px 0' }}>{x.asunto}</div>
              <div className="row between small"><span className="muted">{titulos[x.actividad_id] || ''}</span><span className={'pill ' + ESTADO[x.estado][0]}>{ESTADO[x.estado][1]}</span></div>
            </button>
          ))}
        </div>
        <div className="card">
          {!sel ? <div className="vacio">Elige un correo para verlo.</div> : (
            <>
              <div className="small muted">Para</div><div>{sel.para}</div>
              <div className="small muted" style={{ marginTop: 8 }}>Asunto</div><div><b>{sel.asunto}</b></div>
              <div className="small muted" style={{ marginTop: 8 }}>Enviado</div><div>{hora(sel.creado_en)} · <span className={'pill ' + ESTADO[sel.estado][0]}>{ESTADO[sel.estado][1]}</span></div>
              {sel.detalle && <div className="muted small" style={{ marginTop: 4 }}>{sel.detalle}</div>}
              <pre className="cuerpo-correo">{sel.cuerpo}</pre>
            </>
          )}
        </div>
      </div>
    </>
  )
}
