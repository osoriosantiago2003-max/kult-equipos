// Selector de portales: cada tipo de usuario entra a su propio espacio.
export default function Portales() {
  const portales = [
    {
      icono: '🙋', titulo: 'Portal del Trabajador', color: 'var(--cyan)', href: '#/actividades',
      para: 'Para todo el personal, desde el teléfono.',
      puede: ['Ver las actividades próximas de su empresa', 'Confirmar asistencia y recibir su código por correo', 'Mostrar el código en la entrada', 'Opinar de forma anónima al terminar'],
      boton: 'Entrar como trabajador',
    },
    {
      icono: '🧑‍💼', titulo: 'Portal de RRHH', color: 'var(--pink)', href: '#/rrhh',
      para: 'Para el equipo de Talento Humano.',
      puede: ['Crear actividades y compartir el enlace', 'Validar los códigos en la entrada', 'Ver la bandeja de correos enviados', 'Medir formación SST, participación y clima'],
      boton: 'Entrar como RRHH',
      extra: [['#/rrhh/codigos', 'Validación de códigos'], ['#/rrhh/correos', 'Correos enviados']],
    },
  ]
  return (
    <>
      <h1 style={{ marginTop: 28 }}>Elige tu portal</h1>
      <p className="muted" style={{ marginTop: 0, maxWidth: 640 }}>
        Kult Equipos tiene dos portales que comparten la misma base de datos en Supabase:
        lo que hace el trabajador en el suyo aparece al instante en el de RRHH.
      </p>
      <div className="grid g2" style={{ marginTop: 18 }}>
        {portales.map(p => (
          <div className="card portal" key={p.titulo} style={{ borderTop: `4px solid ${p.color}` }}>
            <div style={{ fontSize: 40 }}>{p.icono}</div>
            <h2 style={{ margin: '8px 0 4px' }}>{p.titulo}</h2>
            <div className="muted small">{p.para}</div>
            <ul className="lista-check">
              {p.puede.map(x => <li key={x}>{x}</li>)}
            </ul>
            <div className="row">
              <a className="btn" href={p.href}>{p.boton}</a>
              {p.extra?.map(([h, t]) => <a key={h} className="btn ghost sm" href={h}>{t}</a>)}
            </div>
          </div>
        ))}
      </div>
      <div className="card" style={{ marginTop: 18 }}>
        <h3>Cómo se conectan</h3>
        <div className="flujo">
          <span>🙋 Confirma</span><b>→</b><span>✉️ Recibe su código por correo</span><b>→</b><span>🔐 RRHH valida el código</span><b>→</b><span>📊 Asistencia, horas SST y clima</span>
        </div>
      </div>
    </>
  )
}
