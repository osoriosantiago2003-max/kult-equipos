import { listarActividades, listarInscripciones, listarOpiniones } from '../db'
import { resumenClima, esPasada } from '../analisis'
import { useCarga } from '../util'

export default function Inicio() {
  const { datos } = useCarga(async () => {
    const [a, i, o] = await Promise.all([listarActividades(), listarInscripciones(), listarOpiniones()])
    return { a, i, o }
  })
  const clima = datos ? resumenClima(datos.o) : null

  return (
    <>
      <section className="hero">
        <div className="hero-card">
          <span className="pill pink">Recursos Humanos · Integración y bienestar</span>
          <h1>Las actividades de tu empresa,<br />en un solo lugar y con datos.</h1>
          <p className="lead">
            Kult Equipos ayuda al área de RRHH a organizar fiestas, torneos, clases e inducciones sin grupos de WhatsApp ni hojas de cálculo:
            los trabajadores confirman desde el teléfono, la entrada se valida con un código y, al terminar, la app lee lo que opinó la gente para medir el clima.
          </p>
          <div className="row">
            <a className="btn" href="#/portales">Elegir portal</a>
            <a className="btn ghost" href="#/rrhh">Entrar como RRHH</a>
            <a className="btn ghost" href="#/actividades">Ver actividades como trabajador</a>
          </div>
        </div>
      </section>

      {datos && (
        <div className="grid g4" style={{ marginTop: 18 }}>
          <div className="kpi"><div className="l">Actividades registradas</div><div className="v">{datos.a.length}</div><div className="s">{datos.a.filter(x => !esPasada(x)).length} próximas</div></div>
          <div className="kpi"><div className="l">Confirmaciones</div><div className="v">{datos.i.length}</div><div className="s">{datos.i.filter(x => x.asistio).length} asistencias validadas</div></div>
          <div className="kpi"><div className="l">Opiniones recibidas</div><div className="v">{datos.o.length}</div><div className="s">promedio {clima.promedio.toFixed(1)} de 5</div></div>
          <div className="kpi"><div className="l">Índice de clima</div><div className="v" style={{ color: clima.indice >= 30 ? 'var(--success)' : clima.indice >= 0 ? 'var(--warning)' : 'var(--error)' }}>{clima.indice > 0 ? '+' : ''}{clima.indice}</div><div className="s">de −100 a +100</div></div>
        </div>
      )}

      <h2>Cómo funciona</h2>
      <div className="grid g3">
        {[
          ['RRHH crea la actividad', 'Tipo, fecha, lugar, cupo y a qué área va dirigida. Queda publicada al instante.'],
          ['El trabajador confirma', 'Elige la actividad, deja su área e intereses y recibe por correo un código personal de entrada.'],
          ['Se valida la asistencia', 'En la puerta, RRHH valida el código: la app detecta si es válido, si ya se usó o si no existe, y guarda cada intento.'],
          ['La gente opina', 'Al terminar, cada asistente califica de 1 a 5 y deja un comentario, de forma anónima.'],
          ['La app lee el clima', 'Clasifica los comentarios como positivos, neutros o negativos y detecta los temas que se repiten.'],
          ['RRHH decide con datos', 'Predicción de asistencia, alcance por área y recomendaciones de qué organizar después.'],
          ['Cumple con la formación obligatoria', 'Las charlas de seguridad y salud suman horas a cada trabajador: RRHH ve quién está atrasado y descarga el reporte o la constancia.'],
        ].map(([t, d], k) => (
          <div className="card paso" key={k}><span className="n">{k + 1}</span><div><h3>{t}</h3><div className="muted small">{d}</div></div></div>
        ))}
      </div>

      <h2>¿Por qué importa para Relaciones Industriales?</h2>
      <div className="card">
        <p className="muted" style={{ margin: 0, lineHeight: 1.6 }}>
          Las actividades de integración y bienestar forman parte de los procesos para mantener y retener a las personas, pero casi nunca se miden.
          Sin datos, RRHH no puede saber qué áreas no participan, qué actividades funcionan ni justificar el presupuesto ante la gerencia.
          Este prototipo convierte cada actividad en información útil para la gestión del clima y del compromiso.
        </p>
      </div>
    </>
  )
}
