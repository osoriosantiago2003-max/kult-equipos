import { useEffect, useState } from 'react'
import { modo } from './db'
import { EMPRESA } from './demoData'
import Inicio from './pages/Inicio'
import Actividades from './pages/Actividades'
import ActividadPublica from './pages/ActividadPublica'
import PanelRRHH from './pages/PanelRRHH'
import NuevaActividad from './pages/NuevaActividad'
import GestionActividad from './pages/GestionActividad'
import Clima from './pages/Clima'
import FormacionSST from './pages/FormacionSST'

// Enrutador mínimo basado en el hash (#/ruta) para que funcione en cualquier hosting estático.
function useRuta() {
  const leer = () => (window.location.hash.replace(/^#/, '') || '/').split('?')[0]
  const [ruta, setRuta] = useState(leer)
  useEffect(() => {
    const f = () => { setRuta(leer()); window.scrollTo(0, 0) }
    window.addEventListener('hashchange', f)
    return () => window.removeEventListener('hashchange', f)
  }, [])
  return ruta
}

export function ir(ruta) { window.location.hash = ruta }

export default function App() {
  const ruta = useRuta()
  const partes = ruta.split('/').filter(Boolean)
  let pagina
  if (partes.length === 0) pagina = <Inicio />
  else if (partes[0] === 'actividades') pagina = <Actividades />
  else if (partes[0] === 'actividad' && partes[1]) pagina = <ActividadPublica id={partes[1]} />
  else if (partes[0] === 'rrhh' && partes[1] === 'nueva') pagina = <NuevaActividad />
  else if (partes[0] === 'rrhh' && partes[1] === 'actividad' && partes[2]) pagina = <GestionActividad id={partes[2]} />
  else if (partes[0] === 'rrhh' && partes[1] === 'clima') pagina = <Clima />
  else if (partes[0] === 'rrhh' && partes[1] === 'sst') pagina = <FormacionSST />
  else if (partes[0] === 'rrhh') pagina = <PanelRRHH />
  else pagina = <div className="vacio"><h2>No encontramos esta página</h2><a className="btn" href="#/">Volver al inicio</a></div>

  const on = (p) => (('/' + partes.join('/')).startsWith(p) && (p !== '/rrhh' || !['clima', 'sst'].includes(partes[1])) ? 'on' : '')
  return (
    <>
      <header className="topbar">
        <div className="topbar-in">
          <a href="#/" className="logo">kult<b>.</b> <small>Equipos</small></a>
          <nav className="nav">
            <a href="#/actividades" className={on('/actividad')}>Actividades</a>
            <a href="#/rrhh" className={on('/rrhh')}>Panel RRHH</a>
            <a href="#/rrhh/sst" className={partes[1] === 'sst' ? 'on' : ''}>Formación SST</a>
            <a href="#/rrhh/clima" className={partes[1] === 'clima' ? 'on' : ''}>Clima</a>
          </nav>
          <span className={'badge-modo ' + (modo === 'supabase' ? 'live' : '')} title={modo === 'supabase' ? 'Conectado a Supabase' : 'Datos guardados en este navegador'}>
            {modo === 'supabase' ? '● Supabase' : '○ Modo demo'}
          </span>
        </div>
      </header>
      <main className="shell">
        {pagina}
        <footer className="foot">
          Prototipo académico · Cátedra de Inteligencia Artificial y Aplicaciones · Escuela de Relaciones Industriales, UCAB · Santiago Osorio, 2026.<br />
          Datos de ejemplo de {EMPRESA} (empresa ficticia). Inspirado en Kult, app venezolana de eventos.
        </footer>
      </main>
    </>
  )
}
