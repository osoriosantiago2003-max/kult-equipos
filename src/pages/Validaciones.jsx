import { useState, useEffect } from 'react'
import { listarActividades, listarValidaciones, validarCodigo, escucharNuevos } from '../db'
import { esPasada } from '../analisis'
import { useCarga, Estado, fechaLarga } from '../util'
import { hora } from './Correos'

export const RESULTADO = {
  valido: ['ok', '✓ Válido', 'Asistencia registrada'],
  repetido: ['warn', '↺ Ya usado', 'El código ya se había validado'],
  invalido: ['bad', '✕ No existe', 'No hay ninguna confirmación con ese código'],
}

// Validación de códigos: control de entrada con historial de cada intento.
export default function Validaciones() {
  const { datos, cargando, error, recargar } = useCarga(async () => {
    const [a, v] = await Promise.all([listarActividades(), listarValidaciones()])
    return { a, v }
  })
  const [actividad, setActividad] = useState('')
  const [codigo, setCodigo] = useState('')
  const [ultimo, setUltimo] = useState(null)
  const [enviando, setEnviando] = useState(false)
  // En vivo: si otra persona valida en otra puerta, el historial se actualiza solo.
  useEffect(() => escucharNuevos('validaciones', () => recargar()), [recargar])
  if (cargando || error) return <Estado cargando={cargando} error={error} />

  const proximas = datos.a.filter(x => !esPasada(x))
  const actId = actividad || proximas[0]?.id || datos.a[datos.a.length - 1]?.id
  const act = datos.a.find(x => x.id === actId)
  const titulos = Object.fromEntries(datos.a.map(a => [a.id, a.titulo]))
  const hist = datos.v.filter(x => x.actividad_id === actId)
  const cuenta = (r) => hist.filter(x => x.resultado === r).length

  async function validar(e) {
    e.preventDefault()
    if (!codigo.trim()) return
    setEnviando(true)
    try { const r = await validarCodigo(actId, codigo); setUltimo(r); setCodigo(''); recargar() }
    catch (err) { setUltimo({ resultado: 'error', mensaje: err.message }) }
    finally { setEnviando(false) }
  }

  return (
    <>
      <h1 style={{ marginTop: 28 }}>Validación de códigos</h1>
      <p className="muted" style={{ marginTop: 0, maxWidth: 680 }}>
        En la entrada, RRHH escribe el código que el trabajador recibió por correo. La app verifica que exista, que sea de esta
        actividad y que no se haya usado antes, y guarda cada intento para auditar la asistencia.
      </p>

      <div className="grid g2" style={{ alignItems: 'start' }}>
        <form className="card" onSubmit={validar}>
          <div className="field"><label>Actividad</label>
            <select value={actId} onChange={e => { setActividad(e.target.value); setUltimo(null) }}>
              {datos.a.map(a => <option key={a.id} value={a.id}>{a.titulo}{esPasada(a) ? ' (finalizada)' : ''}</option>)}
            </select>
          </div>
          {act && <div className="muted small" style={{ marginTop: -6, marginBottom: 12 }}>{fechaLarga(act.fecha, act.hora)} · {act.lugar}</div>}
          <div className="field"><label>Código de entrada</label>
            <div className="row" style={{ flexWrap: 'nowrap' }}>
              <input value={codigo} onChange={e => setCodigo(e.target.value.toUpperCase())} placeholder="Ej. K7M2QX" maxLength={6} style={{ letterSpacing: '0.25em', fontWeight: 700, fontSize: 20 }} autoFocus />
              <button className="btn" disabled={enviando}>{enviando ? '…' : 'Validar'}</button>
            </div>
          </div>
          {ultimo && ultimo.resultado !== 'error' && (
            <div className={'resultado ' + RESULTADO[ultimo.resultado][0]}>
              <div className="big">{RESULTADO[ultimo.resultado][1]}</div>
              <div><b>{ultimo.codigo}</b> · {ultimo.inscripcion ? `${ultimo.inscripcion.nombre} (${ultimo.inscripcion.area})` : RESULTADO[ultimo.resultado][2]}</div>
              {ultimo.resultado === 'valido' && <div className="small">Bienvenido(a). Su asistencia y sus horas quedaron registradas.</div>}
            </div>
          )}
          {ultimo?.resultado === 'error' && <div className="aviso err">{ultimo.mensaje}</div>}
        </form>

        <div className="grid g3">
          <div className="kpi"><div className="l">Válidos</div><div className="v" style={{ color: 'var(--success)' }}>{cuenta('valido')}</div><div className="s">entradas</div></div>
          <div className="kpi"><div className="l">Ya usados</div><div className="v" style={{ color: 'var(--warning)' }}>{cuenta('repetido')}</div><div className="s">intentos repetidos</div></div>
          <div className="kpi"><div className="l">Inválidos</div><div className="v" style={{ color: 'var(--error)' }}>{cuenta('invalido')}</div><div className="s">códigos que no existen</div></div>
        </div>
      </div>

      <h2>Historial de esta actividad</h2>
      <div className="card scroll-x">
        {hist.length === 0 ? <div className="vacio">Todavía no se ha validado ningún código en esta actividad.</div> : (
          <table>
            <thead><tr><th>Hora</th><th>Código</th><th>Resultado</th><th>Trabajador</th><th>Área</th></tr></thead>
            <tbody>
              {hist.slice(0, 150).map(x => (
                <tr key={x.id}>
                  <td className="muted">{hora(x.creada_en)}</td>
                  <td style={{ fontWeight: 700, letterSpacing: '0.1em' }}>{x.codigo}</td>
                  <td><span className={'pill ' + RESULTADO[x.resultado][0]}>{RESULTADO[x.resultado][1]}</span></td>
                  <td>{x.nombre || '—'}</td>
                  <td>{x.area || '—'}</td>
                </tr>
              ))}
            </tbody>
          </table>
        )}
      </div>
      <p className="muted small">Todas las actividades: {datos.v.length} intentos registrados{datos.v[0] ? `, el último en «${titulos[datos.v[0].actividad_id]}»` : ''}.</p>
    </>
  )
}
