import { useState } from 'react'
import { listarActividades, listarInscripciones } from '../db'
import { esPasada } from '../analisis'
import { AREAS, EMPRESA, META_SST_HORAS } from '../demoData'
import { useCarga, Estado, fechaLarga, pct } from '../util'

const TIPO_SST = 'Seguridad y salud'
const LS_META = 'kult-equipos-meta-sst'

function leerMeta() {
  try { const v = Number(localStorage.getItem(LS_META)); return v > 0 ? v : META_SST_HORAS } catch { return META_SST_HORAS }
}

// Suma las horas de formación SST de cada persona registrada en la plataforma.
export function horasPorPersona(actividades, inscripciones) {
  const sst = new Map(actividades.filter(a => a.tipo === TIPO_SST && esPasada(a)).map(a => [a.id, a]))
  const personas = new Map()
  for (const i of inscripciones) {
    const p = personas.get(i.persona) || { persona: i.persona, nombre: i.nombre, area: i.area, horas: 0, charlas: [] }
    const a = sst.get(i.actividad_id)
    if (a && i.asistio) { p.horas += Number(a.duracion_horas) || 0; p.charlas.push(a) }
    personas.set(i.persona, p)
  }
  return [...personas.values()].sort((x, y) => x.area.localeCompare(y.area) || x.nombre.localeCompare(y.nombre))
}

function descargarCSV(filas, meta) {
  const enc = ['Nombre', 'Área', 'Horas de formación SST', 'Charlas asistidas', `Estado (meta ${meta} h)`]
  const esc = (v) => `"${String(v).replace(/"/g, '""')}"`
  const lineas = [enc, ...filas.map(p => [p.nombre, p.area, p.horas, p.charlas.map(c => c.titulo).join(' / '), p.horas >= meta ? 'Al día' : `Atrasado (faltan ${meta - p.horas} h)`])]
  const blob = new Blob(['﻿' + lineas.map(l => l.map(esc).join(';')).join('\n')], { type: 'text/csv;charset=utf-8' })
  const a = document.createElement('a')
  a.href = URL.createObjectURL(blob); a.download = `formacion-sst-${new Date().toISOString().slice(0, 10)}.csv`
  a.click(); URL.revokeObjectURL(a.href)
}

const h = (v) => String(v).replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]))

function abrirConstancia(p, meta) {
  const filas = p.charlas.map(c => `<tr><td>${h(c.titulo)}</td><td>${c.fecha.split('-').reverse().join('/')}</td><td style="text-align:right">${c.duracion_horas} h</td></tr>`).join('')
  const html = `<!doctype html><html lang="es"><head><meta charset="utf-8"><title>Constancia de formación SST - ${h(p.nombre)}</title>
<style>body{font-family:Georgia,serif;max-width:680px;margin:40px auto;padding:0 20px;color:#111;line-height:1.5}h1{font-size:20px;text-align:center;margin-bottom:4px}
.s{text-align:center;color:#555;margin-top:0}table{width:100%;border-collapse:collapse;margin:16px 0}td,th{border:1px solid #bbb;padding:6px 8px;text-align:left}th{background:#f2f2f2}
.f{margin-top:60px;display:flex;justify-content:space-between}.f div{width:42%;border-top:1px solid #000;text-align:center;padding-top:4px;font-size:13px}.n{font-size:11px;color:#777;margin-top:30px}</style></head>
<body><h1>Constancia de formación en seguridad y salud laboral</h1><p class="s">${EMPRESA}</p>
<p>Se hace constar que <b>${h(p.nombre)}</b>, del área de <b>${h(p.area)}</b>, asistió a las siguientes actividades de formación en seguridad y salud laboral, con un total de <b>${p.horas} horas</b> (meta de la empresa: ${meta} horas).</p>
<table><tr><th>Actividad</th><th>Fecha</th><th style="text-align:right">Duración</th></tr>${filas || '<tr><td colspan="3">Sin actividades registradas.</td></tr>'}</table>
<p>La asistencia fue validada con el código personal de entrada del trabajador.</p>
<div class="f"><div>Talento Humano</div><div>Comité de Seguridad y Salud Laboral</div></div>
<p class="n">Emitida con Kult Equipos (prototipo académico) el ${new Date().toLocaleDateString('es-VE')}.</p>
<script>window.onload=()=>window.print()</script></body></html>`
  const w = window.open('', '_blank')
  if (w) { w.document.write(html); w.document.close() }
}

export default function FormacionSST() {
  const [meta, setMeta] = useState(leerMeta)
  const [area, setArea] = useState('Todas')
  const [estado, setEstado] = useState('Todos')
  const [busca, setBusca] = useState('')
  const { datos, cargando, error } = useCarga(async () => {
    const [a, i] = await Promise.all([listarActividades(), listarInscripciones()])
    return { a, i }
  })
  if (cargando || error) return <Estado cargando={cargando} error={error} />

  const cambiarMeta = (v) => { const n = Math.max(1, Math.min(200, Number(v) || 1)); setMeta(n); try { localStorage.setItem(LS_META, String(n)) } catch { /* ignorar */ } }
  const personas = horasPorPersona(datos.a, datos.i)
  const alDia = personas.filter(p => p.horas >= meta)
  const charlas = datos.a.filter(a => a.tipo === TIPO_SST)
  const realizadas = charlas.filter(a => esPasada(a))
  const proximas = charlas.filter(a => !esPasada(a))
  const horasProm = personas.length ? personas.reduce((s, p) => s + p.horas, 0) / personas.length : 0
  const porArea = AREAS.map(ar => {
    const ps = personas.filter(p => p.area === ar)
    return { ar, n: ps.length, ok: ps.filter(p => p.horas >= meta).length }
  }).filter(x => x.n)
  const filtradas = personas.filter(p =>
    (area === 'Todas' || p.area === area) &&
    (estado === 'Todos' || (estado === 'Al día') === (p.horas >= meta)) &&
    (!busca || p.nombre.toLowerCase().includes(busca.toLowerCase())))
  const peorArea = [...porArea].sort((x, y) => x.ok / x.n - y.ok / y.n)[0]

  return (
    <>
      <div style={{ marginTop: 30 }}><span className="pill warn">🦺 Cumplimiento · LOPCYMAT</span></div>
      <h1 style={{ marginTop: 10 }}>Formación en seguridad y salud</h1>
      <p className="lead">La empresa debe formar a su personal en seguridad y salud laboral y poder demostrarlo ante una inspección. Aquí se suman automáticamente las horas de cada trabajador a partir de su asistencia validada con código.</p>

      <div className="grid g4">
        <div className="kpi"><div className="l">Trabajadores al día</div><div className="v" style={{ color: alDia.length / Math.max(1, personas.length) >= 0.8 ? 'var(--success)' : 'var(--warning)' }}>{pct(personas.length ? alDia.length / personas.length : null)}</div><div className="s">{alDia.length} de {personas.length} registrados</div></div>
        <div className="kpi"><div className="l">Atrasados</div><div className="v" style={{ color: 'var(--error)' }}>{personas.length - alDia.length}</div><div className="s">con menos de {meta} h</div></div>
        <div className="kpi"><div className="l">Horas promedio</div><div className="v">{horasProm.toFixed(1)} h</div><div className="s">por trabajador</div></div>
        <div className="kpi"><div className="l">Meta por trabajador</div>
          <div className="row" style={{ marginTop: 6, flexWrap: 'nowrap' }}><input type="number" min={1} max={200} value={meta} onChange={e => cambiarMeta(e.target.value)} style={{ width: 90, fontWeight: 800, fontSize: 20 }} /><span className="muted">horas</span></div>
          <div className="s">la define la empresa</div></div>
      </div>

      {peorArea && peorArea.ok / peorArea.n < 0.8 && (
        <div className="aviso info" style={{ marginTop: 14 }}>
          ✦ Recomendación: {peorArea.ar} es el área con menos personal al día ({pct(peorArea.ok / peorArea.n)}).
          {proximas.length ? ` Invítalos a "${proximas[0].titulo}" (${fechaLarga(proximas[0].fecha, proximas[0].hora)}) o programa una charla en su turno.` : ' Programa una charla en su turno.'}
        </div>
      )}

      <div className="grid g2" style={{ marginTop: 14 }}>
        <div className="card">
          <h3>Personal al día por área</h3>
          {porArea.map(x => (
            <div key={x.ar} style={{ margin: '10px 0' }}>
              <div className="row between small"><span>{x.ar}</span><span><b>{pct(x.ok / x.n)}</b> <span className="muted">· {x.ok}/{x.n}</span></span></div>
              <div className="bar"><i style={{ width: `${(x.ok / x.n) * 100}%`, background: x.ok / x.n < 0.6 ? 'linear-gradient(90deg,#ff3340,#ff7a82)' : x.ok / x.n < 0.8 ? 'linear-gradient(90deg,#c9a800,#FFD700)' : 'linear-gradient(90deg,#1fb000,#2CFF05)' }} /></div>
            </div>
          ))}
        </div>
        <div className="card">
          <div className="row between"><h3 style={{ margin: 0 }}>Charlas y talleres</h3><a className="btn sm" href="#/rrhh/nueva">+ Programar</a></div>
          <div className="small muted" style={{ margin: '12px 0 4px' }}>Próximas</div>
          {proximas.length === 0 && <div className="muted small">No hay charlas programadas.</div>}
          {proximas.map(a => <a key={a.id} href={`#/rrhh/actividad/${a.id}`} className="row between small" style={{ padding: '6px 0' }}><span>🦺 {a.titulo}</span><span className="muted">{fechaLarga(a.fecha, a.hora)} · {a.duracion_horas} h</span></a>)}
          <div className="small muted" style={{ margin: '12px 0 4px' }}>Realizadas</div>
          {realizadas.map(a => {
            const ins = datos.i.filter(i => i.actividad_id === a.id)
            return <a key={a.id} href={`#/rrhh/actividad/${a.id}`} className="row between small" style={{ padding: '6px 0' }}><span>{a.titulo}</span><span className="muted">{a.duracion_horas} h · {ins.filter(i => i.asistio).length} asistentes</span></a>
          })}
        </div>
      </div>

      <div className="row between" style={{ marginTop: 34 }}>
        <h2 style={{ margin: 0 }}>Registro por trabajador</h2>
        <button className="btn ghost sm" onClick={() => descargarCSV(filtradas, meta)}>⬇ Descargar reporte (Excel/CSV)</button>
      </div>
      <div className="row" style={{ marginTop: 12 }}>
        <input value={busca} onChange={e => setBusca(e.target.value)} placeholder="Buscar por nombre" style={{ maxWidth: 240 }} />
        <select value={area} onChange={e => setArea(e.target.value)} style={{ maxWidth: 200 }}><option>Todas</option>{AREAS.map(x => <option key={x}>{x}</option>)}</select>
        <select value={estado} onChange={e => setEstado(e.target.value)} style={{ maxWidth: 160 }}><option>Todos</option><option>Al día</option><option>Atrasados</option></select>
        <span className="muted small">{filtradas.length} trabajadores</span>
      </div>
      <div className="card scroll-x" style={{ marginTop: 12 }}>
        {filtradas.length === 0 ? <div className="vacio">Sin resultados.</div> : (
          <table>
            <thead><tr><th>Trabajador</th><th>Área</th><th>Horas</th><th>Estado</th><th></th></tr></thead>
            <tbody>
              {filtradas.slice(0, 200).map(p => (
                <tr key={p.persona}>
                  <td>{p.nombre}<div className="muted small">{p.charlas.length} {p.charlas.length === 1 ? 'charla' : 'charlas'}</div></td>
                  <td>{p.area}</td>
                  <td style={{ minWidth: 120 }}><b>{p.horas} h</b><div className="bar" style={{ marginTop: 4, height: 6 }}><i style={{ width: `${Math.min(100, (p.horas / meta) * 100)}%` }} /></div></td>
                  <td>{p.horas >= meta ? <span className="pill ok">Al día</span> : <span className="pill bad">Faltan {meta - p.horas} h</span>}</td>
                  <td><button className="btn ghost sm" onClick={() => abrirConstancia(p, meta)}>Constancia</button></td>
                </tr>
              ))}
            </tbody>
          </table>
        )}
      </div>
      <p className="muted small" style={{ marginTop: 16, lineHeight: 1.6 }}>
        Solo cuentan las actividades de tipo «Seguridad y salud» ya realizadas y con asistencia validada. La lista incluye a los trabajadores que han confirmado al menos una actividad en la plataforma.
        La constancia sirve como respaldo interno; no sustituye los registros oficiales que exija el INPSASEL.
      </p>
    </>
  )
}
