// Función del servidor (Supabase Edge Function): envía al trabajador el correo
// con su código de entrada y lo registra en la bandeja de correos.
// - Lee el correo completo con la llave de servicio (la app pública no puede leerlo).
// - Si hay RESEND_API_KEY configurada, el correo sale de verdad por Resend.
//   Si no, queda registrado como "simulado" para la demo.
import { createClient } from 'npm:@supabase/supabase-js@2'

const cors = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
}
const json = (b: unknown, s = 200) => new Response(JSON.stringify(b), { status: s, headers: { ...cors, 'Content-Type': 'application/json' } })

const DIAS = ['domingo', 'lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado']
const MESES = ['enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio', 'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre']
function fecha(f: string, h: string) {
  const d = new Date(`${f}T00:00:00`)
  let hh = Number(h.slice(0, 2)); const mm = h.slice(3, 5); const ap = hh >= 12 ? 'pm' : 'am'; hh = hh % 12 || 12
  return `${DIAS[d.getUTCDay()]} ${d.getUTCDate()} de ${MESES[d.getUTCMonth()]} a las ${hh}:${mm} ${ap}`
}
const esc = (s: string) => s.replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]!))

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: cors })
  try {
    const { inscripcion_id } = await req.json()
    if (!inscripcion_id) return json({ error: 'Falta inscripcion_id' }, 400)
    const db = createClient(Deno.env.get('SUPABASE_URL')!, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!)

    const { data: ins, error: e1 } = await db.from('inscripciones')
      .select('id, nombre, correo, correo_mascara, codigo, actividad_id').eq('id', inscripcion_id).maybeSingle()
    if (e1 || !ins) return json({ error: 'No existe esa confirmación' }, 404)
    const { data: act } = await db.from('actividades').select('titulo, fecha, hora, lugar').eq('id', ins.actividad_id).single()

    const asunto = `Tu código de entrada: ${ins.codigo} · ${act.titulo}`
    const cuerpo = `Hola, ${ins.nombre}:\n\nConfirmaste tu asistencia a «${act.titulo}», el ${fecha(act.fecha, act.hora)} en ${act.lugar}.\n\nTu código de entrada es: ${ins.codigo}\n\nMuéstralo en la entrada para que Talento Humano registre tu asistencia.\n\nKult Equipos · Talento Humano`
    const html = `<div style="font-family:Arial,sans-serif;max-width:480px;margin:auto;color:#111">
      <p>Hola, <b>${esc(ins.nombre)}</b>:</p>
      <p>Confirmaste tu asistencia a <b>${esc(act.titulo)}</b>, el ${fecha(act.fecha, act.hora)} en ${esc(act.lugar)}.</p>
      <p style="margin:24px 0 6px">Tu código de entrada es</p>
      <div style="font-size:34px;font-weight:800;letter-spacing:8px;background:#111;color:#fff;padding:16px;text-align:center;border-radius:12px">${ins.codigo}</div>
      <p>Muéstralo en la entrada para que Talento Humano registre tu asistencia.</p>
      <p style="color:#777;font-size:12px">Kult Equipos · prototipo académico (UCAB)</p></div>`

    let estado = 'simulado', detalle = 'Sin servicio de correo configurado: se registró sin enviar.'
    const key = Deno.env.get('RESEND_API_KEY')
    if (key) {
      const r = await fetch('https://api.resend.com/emails', {
        method: 'POST',
        headers: { Authorization: `Bearer ${key}`, 'Content-Type': 'application/json' },
        body: JSON.stringify({ from: Deno.env.get('CORREO_REMITENTE') || 'Kult Equipos <onboarding@resend.dev>', to: [ins.correo], subject: asunto, html, text: cuerpo }),
      })
      const out = await r.json().catch(() => ({}))
      if (r.ok) { estado = 'enviado'; detalle = `Resend ${out.id ?? ''}`.trim() }
      else if (r.status === 403) { estado = 'simulado'; detalle = 'Resend en modo de prueba: solo entrega al correo dueño de la cuenta.' }
      else { estado = 'error'; detalle = String(out.message || `Resend respondió ${r.status}`).slice(0, 200) }
    }

    const { data: fila, error: e3 } = await db.from('correos').insert({
      inscripcion_id: ins.id, actividad_id: ins.actividad_id, para: ins.correo_mascara, asunto, cuerpo, estado, detalle,
    }).select().single()
    if (e3) return json({ error: e3.message }, 500)
    return json(fila)
  } catch (e) {
    return json({ error: String(e) }, 500)
  }
})
