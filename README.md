# Kult Equipos

Prototipo para que el área de **Recursos Humanos** organice sus actividades de integración y bienestar (fiestas, torneos, clases, inducciones) y mida su efecto en el clima laboral.

Proyecto final de la cátedra **Inteligencia Artificial y Aplicaciones** · Escuela de Relaciones Industriales · Universidad Católica Andrés Bello (UCAB).
Estudiante: **Santiago Ignacio Osorio Valdés** · Profesor: Gabriel Toro · 2026.

🔗 **App en vivo:** https://kult-equipos-ucab.netlify.app

- Portales (trabajador y RRHH): https://kult-equipos-ucab.netlify.app/#/portales
- Vista del trabajador: https://kult-equipos-ucab.netlify.app/#/actividades
- Panel de RRHH: https://kult-equipos-ucab.netlify.app/#/rrhh
- Formación en seguridad y salud: https://kult-equipos-ucab.netlify.app/#/rrhh/sst
- Validación de códigos: https://kult-equipos-ucab.netlify.app/#/rrhh/codigos
- Correos enviados: https://kult-equipos-ucab.netlify.app/#/rrhh/correos
- Clima y participación: https://kult-equipos-ucab.netlify.app/#/rrhh/clima
- Modo demo sin conexión (plan B): https://kult-equipos-ucab.netlify.app/?demo

## El problema

Las empresas organizan actividades para su gente con grupos de WhatsApp, formularios y hojas de cálculo. Cuando terminan, nadie puede decir con datos quién participó, qué áreas se quedaron fuera ni si la actividad sirvió para mejorar el clima. Sin esa información, RRHH no puede justificar el presupuesto ni decidir qué organizar después.

## La solución

Una app web inspirada en Kult (app venezolana de eventos) con dos vistas:

**Para el trabajador**
- Ve las actividades próximas y confirma su asistencia con nombre, correo, área e intereses.
- Recibe un **código personal de entrada** en pantalla y **por correo**.
- Después de la actividad, la califica de 1 a 5 y deja un comentario **anónimo** (solo se guarda su área).

**Para RRHH**
- Crea actividades (tipo, fecha, lugar, cupo y área a la que van dirigidas) y comparte el enlace.
- **Portales**: cada usuario entra a su espacio (Trabajador o RRHH), conectados a la misma base de datos.
- **Validación de códigos**: en la entrada, la app distingue códigos válidos, ya usados e inexistentes, marca la asistencia y guarda el historial de cada intento.
- **Correos enviados**: bandeja con cada correo que mandó la app (dirección enmascarada), con su estado y la opción de reenviar.
- **Formación obligatoria en seguridad y salud laboral (LOPCYMAT)**: las charlas de tipo «Seguridad y salud» suman horas a cada trabajador con entrada validada. RRHH fija la meta de horas, ve quién está atrasado y qué área va peor, descarga el reporte en CSV para una inspección y emite una constancia imprimible por trabajador.
- **Tablero de clima** con análisis automático:
  - *Lectura de clima*: clasifica cada comentario como positivo, neutro o negativo (análisis de sentimiento con un léxico en español) y calcula un índice de −100 a +100.
  - *Predicción de asistencia*: estima cuántos confirmados asistirán según el historial de actividades del mismo tipo.
  - *Participación por área*: detecta las áreas que participan menos que el promedio.
  - *Recomendaciones*: qué tipo de actividad repetir, cuál revisar y qué intereses del personal aún no se atienden.

## Tecnología

| Herramienta | Uso |
|---|---|
| **Claude Code** | Todo el código se construyó desde la terminal con Claude Code. |
| **React + Vite** | Interfaz web (frontend). |
| **Supabase** | Base de datos Postgres (tablas `actividades`, `inscripciones`, `opiniones`, `correos` y `validaciones`, con políticas RLS) y la función del servidor `enviar-correo`. |
| **GitHub** | Repositorio con el historial de construcción. |
| **Netlify** | Despliegue público; cada cambio en `main` se publica solo. |

## Base de datos

El esquema está en [`supabase/schema.sql`](supabase/schema.sql):

- **actividades**: título, tipo, descripción, fecha, hora, duración en horas, lugar, cupo y área dirigida.
- **inscripciones**: actividad, nombre, correo, área, intereses, código de entrada y si asistió. Un mismo correo no puede confirmar dos veces la misma actividad. La columna `persona` (hash del correo) permite sumar las horas de cada trabajador sin exponer su correo.
- **opiniones**: actividad, área, puntaje de 1 a 5 y comentario (anónimas).
- **correos**: cada correo enviado con el código de entrada (destinatario enmascarado, asunto, texto y estado: enviado, simulado o error). Solo la función del servidor puede escribir en ella.
- **validaciones**: cada intento de validar un código en la entrada (código, resultado, trabajador y hora).

### Envío de correos

La función `supabase/functions/enviar-correo` lee el correo completo con la llave de servicio y lo envía con [Resend](https://resend.com). Para activar el envío real: `supabase secrets set RESEND_API_KEY=...`. Sin esa llave, el correo queda registrado como «simulado».

Los datos de ejemplo son de **Industrias Delta, C.A.**, una empresa ficticia de unos 110 trabajadores ([`supabase/seed.sql`](supabase/seed.sql), generado con `node scripts/generar-seed.mjs`).

## Cómo correrlo en local

```bash
npm install
cp .env.example .env.local   # completa VITE_SUPABASE_URL y VITE_SUPABASE_ANON_KEY
npm run dev
```

Sin las variables de entorno, o abriendo la app con `?demo` en la URL, funciona en **modo demo**: usa los datos de ejemplo y guarda en el navegador. Sirve como plan B si falla el internet durante la presentación.

## Estructura

```
src/
  App.jsx            navegación entre pantallas
  db.js              conexión con Supabase (y modo demo)
  analisis.js        lectura de clima, predicción de asistencia y recomendaciones
  demoData.js        datos de ejemplo de Industrias Delta
  pages/             Inicio, Portales, Actividades, ActividadPublica, PanelRRHH,
                     NuevaActividad, GestionActividad, Validaciones, Correos,
                     FormacionSST, Clima
supabase/            schema.sql, migraciones, seed.sql y functions/enviar-correo
scripts/             generador de seed.sql
```

## Límites del prototipo

- No tiene inicio de sesión: el panel de RRHH está abierto para la demo. En una versión real cada empresa tendría su cuenta y roles.
- El análisis de sentimiento usa reglas y un léxico, no un modelo entrenado. Es simple, pero explicable: RRHH puede ver por qué un comentario se clasificó así.
- Los datos personales se limitan a nombre, correo y área. Las opiniones no guardan el nombre, y la base de datos no deja leer los correos desde la app pública ni modificar nada de una confirmación salvo la asistencia (permisos por columna en Supabase).
