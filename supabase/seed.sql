-- Datos de ejemplo: Industrias Delta, C.A. (empresa ficticia). Generado por scripts/generar-seed.mjs
truncate validaciones, correos, opiniones, inscripciones, actividades;
insert into actividades (id, titulo, tipo, descripcion, fecha, hora, lugar, cupo, area_dirigida, duracion_horas, creada_en) values
  ('8b341fa5-a989-4878-8fce-f54f729797e9', 'Bienvenida a los nuevos ingresos', 'Formación', 'Inducción y desayuno para conocer a quienes se sumaron en el trimestre.', '2026-10-09', '09:00', 'Sala de reuniones, planta 1', 40, 'Toda la empresa', 3, '2026-09-25T00:00:00.000Z'),
  ('1707dde3-a78f-40e6-8b1d-0db22a594009', 'Uso correcto de los equipos de protección personal', 'Seguridad y salud', 'Charla obligatoria del Comité de Seguridad y Salud Laboral sobre cascos, guantes, protección auditiva y calzado.', '2026-10-16', '08:00', 'Auditorio', 120, 'Toda la empresa', 2, '2026-10-02T00:00:00.000Z'),
  ('dd3285ff-d2c4-4042-8930-243ef9189309', 'Torneo de bolas criollas', 'Deporte', 'Equipos mixtos entre áreas. Hay premio para el primer lugar.', '2026-10-23', '16:00', 'Cancha del club Los Ríos', 60, 'Toda la empresa', 3, '2026-10-09T00:00:00.000Z'),
  ('fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Simulacro de evacuación', 'Seguridad y salud', 'Simulacro general con las brigadas de emergencia. Se cuenta como formación práctica.', '2026-11-05', '10:00', 'Todas las plantas', 120, 'Toda la empresa', 2, '2026-10-22T00:00:00.000Z'),
  ('0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Yoga de los viernes', 'Bienestar', 'Clase de yoga para principiantes. Trae ropa cómoda.', '2026-11-06', '17:00', 'Terraza administrativa', 25, 'Toda la empresa', 1, '2026-10-23T00:00:00.000Z'),
  ('aa00e2ab-3e05-43bd-845f-43f226368871', 'Día de la familia Delta', 'Integración', 'Juegos para niños, almuerzo y actividades para toda la familia.', '2026-11-14', '10:00', 'Parque recreacional del Este', 200, 'Toda la empresa', 6, '2026-10-31T00:00:00.000Z'),
  ('23c96214-c63c-40be-8c54-2e61fbe29c50', 'Ergonomía en el puesto de trabajo', 'Seguridad y salud', 'Posturas, pausas y ajuste del puesto para prevenir lesiones. Dictado por el delegado de prevención.', '2026-11-19', '14:00', 'Sala de reuniones, planta 1', 60, 'Toda la empresa', 2, '2026-11-05T00:00:00.000Z'),
  ('71c9aad5-76de-46b4-8c74-5912afd91040', 'Taller de finanzas personales', 'Formación', 'Cómo organizar tu presupuesto y ahorrar. Dictado por un asesor externo.', '2026-11-20', '14:00', 'Auditorio', 50, 'Toda la empresa', 2, '2026-11-06T00:00:00.000Z'),
  ('1e446ed3-c621-4edb-87e0-3d54038770ab', 'Siembra en el parque', 'Voluntariado', 'Jornada de voluntariado ambiental junto a la comunidad.', '2026-11-27', '08:00', 'Parque del Este', 40, 'Toda la empresa', 4, '2026-11-13T00:00:00.000Z'),
  ('4741c47e-0356-432a-833c-7d66624f912c', 'Pausa activa en planta', 'Bienestar', 'Estiramientos guiados de 20 minutos para el personal de planta.', '2026-12-04', '10:30', 'Planta 2, zona de descanso', 45, 'Producción', 0.5, '2026-11-20T00:00:00.000Z'),
  ('4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Primeros auxilios básicos', 'Seguridad y salud', 'Taller práctico con la Cruz Roja: RCP, heridas y quemaduras. Cupo limitado.', '2026-12-09', '08:30', 'Auditorio', 60, 'Toda la empresa', 3, '2026-11-25T00:00:00.000Z'),
  ('6b673535-86e9-43c7-86cc-4e093f1116d2', 'Fiesta de fin de año Delta 2026', 'Celebración', 'Cena, música en vivo y reconocimientos del año. Puedes ir con un acompañante.', '2026-12-12', '19:00', 'Salón Los Cedros', 220, 'Toda la empresa', 5, '2026-11-28T00:00:00.000Z'),
  ('0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Intercambio de regalos por área', 'Integración', 'Amigo secreto por área con un monto sugerido.', '2026-12-18', '15:00', 'Cada área en su espacio', 150, 'Toda la empresa', 2, '2026-12-04T00:00:00.000Z');

insert into inscripciones (id, actividad_id, nombre, correo, area, intereses, codigo, asistio, creada_en) values
  ('4563aee3-df79-4976-8cb4-a5a69f458a33', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Mariana Martínez', 'mariana.martinez2@industriasdelta.com', 'Producción', array['Formación','Familia']::text[], 'BBK7J3', true, '2026-09-25T00:00:00.000Z'),
  ('da7ef27d-05df-460d-893b-a5c7813c0e73', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Mariana Mendoza', 'mariana.mendoza16@industriasdelta.com', 'Producción', array['Bienestar','Voluntariado']::text[], 'DZWPVK', true, '2026-09-25T00:00:00.000Z'),
  ('dc523088-bddb-425a-8476-474640891e20', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Rosa Silva', 'rosa.silva17@industriasdelta.com', 'Producción', array['Deporte','Formación','Celebraciones','Voluntariado','Arte y cultura']::text[], 'LUPDGF', true, '2026-09-25T00:00:00.000Z'),
  ('d0b5b6c1-ce4b-4dcc-87eb-11925c1b4329', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Elena Rodríguez', 'elena.rodriguez32@industriasdelta.com', 'Producción', array['Arte y cultura']::text[], 'AXKP29', true, '2026-09-25T00:00:00.000Z'),
  ('bfa900d9-7222-4ecb-893c-b7359804ea23', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Laura Rodríguez', 'laura.rodriguez34@industriasdelta.com', 'Mantenimiento', array['Voluntariado']::text[], 'JR26HC', true, '2026-09-25T00:00:00.000Z'),
  ('1309d442-78ab-4046-84ea-70534fdd146a', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Manuel Vargas', 'manuel.vargas37@industriasdelta.com', 'Mantenimiento', array['Deporte','Bienestar','Formación','Voluntariado']::text[], '45J4CR', true, '2026-09-25T00:00:00.000Z'),
  ('50c068a2-ac7f-40da-8e98-cb987d5bf402', '8b341fa5-a989-4878-8fce-f54f729797e9', 'José Gutiérrez', 'jose.gutierrez62@industriasdelta.com', 'Logística', array['Deporte','Voluntariado']::text[], 'WREWYJ', true, '2026-09-25T00:00:00.000Z'),
  ('676cce2e-ce5b-45e4-85a0-00b0279dfd07', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Manuel Silva', 'manuel.silva65@industriasdelta.com', 'Administración', array['Celebraciones','Familia']::text[], 'TDLGTL', true, '2026-09-25T00:00:00.000Z'),
  ('80767ee4-5cfe-49bb-8f0c-14f873431b32', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Daniela Hernández', 'daniela.hernandez66@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'CG7BN7', true, '2026-09-25T00:00:00.000Z'),
  ('9c5de40b-11a8-4978-808f-41955da1b94f', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Mariana Romero', 'mariana.romero69@industriasdelta.com', 'Administración', array['Bienestar','Formación']::text[], 'RZ5KJD', true, '2026-09-25T00:00:00.000Z'),
  ('6ecb9b62-8d50-4322-81f0-b26bb23cedf3', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Sofía Rojas', 'sofia.rojas70@industriasdelta.com', 'Administración', array['Deporte','Arte y cultura']::text[], 'Y4DHFG', true, '2026-09-25T00:00:00.000Z'),
  ('326084d6-7e6f-45ef-8c32-63b1a204174b', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Mariana Rodríguez', 'mariana.rodriguez72@industriasdelta.com', 'Administración', array['Celebraciones','Voluntariado']::text[], 'QV7LNE', true, '2026-09-25T00:00:00.000Z'),
  ('1b496f11-2b50-4104-81c5-b692c6dd1f2e', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Ángel Medina', 'angel.medina77@industriasdelta.com', 'Administración', array['Deporte','Bienestar','Celebraciones','Familia']::text[], 'WCK68M', true, '2026-09-25T00:00:00.000Z'),
  ('dba36619-4e89-48e1-8dfc-b2d664e95448', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Rosa Medina', 'rosa.medina81@industriasdelta.com', 'Ventas', array['Celebraciones','Arte y cultura','Familia']::text[], 'BKZ3Z5', true, '2026-09-25T00:00:00.000Z'),
  ('2cefbf0a-d5ae-486a-8cd0-231059e9803f', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Alejandro Pérez', 'alejandro.perez86@industriasdelta.com', 'Ventas', array['Formación','Celebraciones','Familia']::text[], '22D3MR', true, '2026-09-25T00:00:00.000Z'),
  ('e14ef294-c2a5-4097-8b69-19627be6a12a', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Jesús García', 'jesus.garcia89@industriasdelta.com', 'Ventas', array['Familia']::text[], 'VTQX9F', false, '2026-09-25T00:00:00.000Z'),
  ('96a1693f-bb05-4f5a-825e-4276e4561e63', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Valentina Mendoza', 'valentina.mendoza92@industriasdelta.com', 'Ventas', array['Deporte']::text[], 'PSEK9T', true, '2026-09-25T00:00:00.000Z'),
  ('4840e74b-9b83-4540-86bc-a306239319ec', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Adriana Castillo', 'adriana.castillo93@industriasdelta.com', 'Ventas', array['Formación','Celebraciones']::text[], '7Q5XME', true, '2026-09-25T00:00:00.000Z'),
  ('e1821615-5280-4bd4-8511-a920a0edf025', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Ricardo Morales', 'ricardo.morales95@industriasdelta.com', 'Talento Humano', array['Formación','Voluntariado']::text[], 'AKAKNY', true, '2026-09-25T00:00:00.000Z'),
  ('f73a9147-ae05-442a-8ec2-d760a290b770', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Natalia Rojas', 'natalia.rojas97@industriasdelta.com', 'Talento Humano', array['Formación','Voluntariado']::text[], 'RS2YQD', true, '2026-09-25T00:00:00.000Z'),
  ('baec2cca-5df7-4967-8920-0e69838ba922', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Eduardo Castillo', 'eduardo.castillo101@industriasdelta.com', 'Talento Humano', array['Voluntariado','Arte y cultura','Familia']::text[], 'UHLVTM', true, '2026-09-25T00:00:00.000Z'),
  ('bda80c7c-c48c-4da3-8288-aaef1eecdc93', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Pedro González', 'pedro.gonzalez107@industriasdelta.com', 'Tecnología', array['Deporte','Bienestar','Familia']::text[], 'KUTQTB', false, '2026-09-25T00:00:00.000Z'),
  ('381ac558-d524-4637-8dc0-f909bc2a7664', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'María Pérez', 'maria.perez0@industriasdelta.com', 'Producción', array['Deporte','Familia']::text[], 'FX9CJ8', true, '2026-10-02T00:00:00.000Z'),
  ('e86e06e0-def9-4698-89c9-0e3b5979cbfb', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Laura Pérez', 'laura.perez1@industriasdelta.com', 'Producción', array['Deporte','Formación','Familia']::text[], 'UDZQBQ', false, '2026-10-02T00:00:00.000Z'),
  ('28be8d72-9a60-4992-8325-7a3aa2daa689', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mariana Martínez', 'mariana.martinez2@industriasdelta.com', 'Producción', array['Formación','Familia']::text[], '52JTZC', true, '2026-10-02T00:00:00.000Z'),
  ('be4b8fb1-a693-44a9-8ef2-d9dc83eb581f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Natalia García', 'natalia.garcia3@industriasdelta.com', 'Producción', array['Formación','Celebraciones','Arte y cultura','Familia']::text[], 'YH6RWP', true, '2026-10-02T00:00:00.000Z'),
  ('876186ab-4450-4d2c-8acf-525846baf70b', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Carolina Díaz', 'carolina.diaz5@industriasdelta.com', 'Producción', array['Voluntariado','Arte y cultura','Familia']::text[], 'WKKH2D', true, '2026-10-02T00:00:00.000Z'),
  ('7c96f4ce-5bf6-4ec2-8c9a-75cd10088194', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Carlos Castillo', 'carlos.castillo6@industriasdelta.com', 'Producción', array['Bienestar','Familia']::text[], '9524BG', true, '2026-10-02T00:00:00.000Z'),
  ('a07320fc-a0c6-4b24-894c-cb6239802588', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Miguel Rodríguez', 'miguel.rodriguez7@industriasdelta.com', 'Producción', array['Celebraciones','Voluntariado']::text[], 'UZN7HE', true, '2026-10-02T00:00:00.000Z'),
  ('ffe2e1fb-e2f3-4ea0-8c97-636130ecdc21', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Carlos García', 'carlos.garcia8@industriasdelta.com', 'Producción', array['Celebraciones']::text[], 'DQ6WJR', true, '2026-10-02T00:00:00.000Z'),
  ('f1a52868-189d-476e-8dd0-7f3334fdc265', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mariana Silva', 'mariana.silva9@industriasdelta.com', 'Producción', array['Celebraciones','Arte y cultura','Familia']::text[], '7KHMDL', true, '2026-10-02T00:00:00.000Z'),
  ('62db5da5-410a-489f-8e2e-bd985666a74d', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Sofía Vargas', 'sofia.vargas11@industriasdelta.com', 'Producción', array['Voluntariado']::text[], 'TGXFVY', true, '2026-10-02T00:00:00.000Z'),
  ('23fdf16e-2e0c-4e24-86c9-757325c523c3', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mariana Silva', 'mariana.silva12@industriasdelta.com', 'Producción', array['Bienestar']::text[], 'P8HMN5', true, '2026-10-02T00:00:00.000Z'),
  ('5b4f21dc-b6ed-434c-83ff-ecb2e332eb1f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Óscar Morales', 'oscar.morales13@industriasdelta.com', 'Producción', array['Voluntariado']::text[], 'DNYETB', true, '2026-10-02T00:00:00.000Z'),
  ('fa5c69f7-3534-47e5-89ce-c900355d9e74', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mariana Ramírez', 'mariana.ramirez14@industriasdelta.com', 'Producción', array['Bienestar','Formación']::text[], 'LLWAYL', true, '2026-10-02T00:00:00.000Z'),
  ('6eb8c7fe-94c9-4847-89e2-5904ce72dd48', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Alejandro Ramírez', 'alejandro.ramirez15@industriasdelta.com', 'Producción', array['Deporte','Voluntariado']::text[], 'G8VAG3', true, '2026-10-02T00:00:00.000Z'),
  ('208cd85f-ee49-4695-8f66-09dc91edfbe9', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Rosa Silva', 'rosa.silva17@industriasdelta.com', 'Producción', array['Deporte','Formación','Celebraciones','Voluntariado','Arte y cultura']::text[], '3SPZBF', true, '2026-10-02T00:00:00.000Z'),
  ('237221d1-d345-4536-843a-541c32785491', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mariana Rodríguez', 'mariana.rodriguez18@industriasdelta.com', 'Producción', array['Bienestar','Celebraciones']::text[], '7BGPA9', true, '2026-10-02T00:00:00.000Z'),
  ('663c761b-d2f8-41d4-8517-8613000547a4', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Sofía Romero', 'sofia.romero19@industriasdelta.com', 'Producción', array['Voluntariado']::text[], 'QATCFH', true, '2026-10-02T00:00:00.000Z'),
  ('31f23dc1-5436-4d7d-8c58-7a988a2a1a48', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Alejandro Rodríguez', 'alejandro.rodriguez20@industriasdelta.com', 'Producción', array['Bienestar','Formación','Familia']::text[], 'G8TMMD', false, '2026-10-02T00:00:00.000Z'),
  ('c1dc279b-197c-4dd9-8103-4fb199ceae6c', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Héctor Martínez', 'hector.martinez21@industriasdelta.com', 'Producción', array['Deporte','Bienestar','Formación','Familia']::text[], 'J22PF6', false, '2026-10-02T00:00:00.000Z'),
  ('b25ce0ae-dd73-46ed-81a6-4473748730ed', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Eduardo Ramírez', 'eduardo.ramirez22@industriasdelta.com', 'Producción', array['Bienestar','Voluntariado','Arte y cultura']::text[], '5689WK', true, '2026-10-02T00:00:00.000Z'),
  ('89687ddc-d85b-495d-870b-1fefb9df4567', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Carlos Rodríguez', 'carlos.rodriguez23@industriasdelta.com', 'Producción', array['Deporte','Celebraciones','Voluntariado','Familia']::text[], 'MG4CSY', true, '2026-10-02T00:00:00.000Z'),
  ('ec4464b4-4e42-499e-8ecc-2ba459cd817e', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mariana Rodríguez', 'mariana.rodriguez25@industriasdelta.com', 'Producción', array['Deporte','Formación']::text[], 'NND3N8', true, '2026-10-02T00:00:00.000Z'),
  ('eb50b881-01b3-43bb-8beb-e08f36c03ed8', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Eduardo Mendoza', 'eduardo.mendoza26@industriasdelta.com', 'Producción', array['Formación','Celebraciones','Voluntariado']::text[], 'RLGVGW', true, '2026-10-02T00:00:00.000Z'),
  ('6ba041ed-4b7c-479d-8df5-772f801d54d7', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Adriana Silva', 'adriana.silva27@industriasdelta.com', 'Producción', array['Deporte','Familia']::text[], 'VEEGCH', true, '2026-10-02T00:00:00.000Z'),
  ('96033af6-9943-4ed0-842a-c85ded085a38', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Lucía Romero', 'lucia.romero29@industriasdelta.com', 'Producción', array['Deporte','Formación','Arte y cultura']::text[], 'U644KL', true, '2026-10-02T00:00:00.000Z'),
  ('bee620cb-689f-4ed0-8a67-c377367ef52b', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Carolina Martínez', 'carolina.martinez30@industriasdelta.com', 'Producción', array['Familia']::text[], 'U4T6KD', false, '2026-10-02T00:00:00.000Z'),
  ('744fc293-7e50-40fd-8557-ff6b60981f13', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Alejandro Ramírez', 'alejandro.ramirez31@industriasdelta.com', 'Producción', array['Formación','Familia']::text[], 'S4Q3ES', true, '2026-10-02T00:00:00.000Z'),
  ('7a728306-1414-4cad-8bd4-1ad90e3611a4', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Elena Rodríguez', 'elena.rodriguez32@industriasdelta.com', 'Producción', array['Arte y cultura']::text[], '823Z4J', true, '2026-10-02T00:00:00.000Z'),
  ('915f2731-537e-4782-81b8-c8c66a1c94cf', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Elena Mendoza', 'elena.mendoza33@industriasdelta.com', 'Producción', array['Formación','Celebraciones','Familia']::text[], 'Z6ESL8', true, '2026-10-02T00:00:00.000Z'),
  ('11db3ff5-89ab-4ee0-8a29-81acd4d05384', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Laura Rodríguez', 'laura.rodriguez34@industriasdelta.com', 'Mantenimiento', array['Voluntariado']::text[], 'QV6U8Y', true, '2026-10-02T00:00:00.000Z'),
  ('ef8cb8aa-1e7b-42b8-8c3f-b79398c449cb', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Rosa González', 'rosa.gonzalez35@industriasdelta.com', 'Mantenimiento', array['Formación']::text[], 'A9ELH3', true, '2026-10-02T00:00:00.000Z'),
  ('6d6185fc-4f4e-4010-8557-60b10b19b39f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Carolina González', 'carolina.gonzalez36@industriasdelta.com', 'Mantenimiento', array['Bienestar','Formación','Celebraciones','Voluntariado','Familia']::text[], 'ZFMPA6', true, '2026-10-02T00:00:00.000Z'),
  ('69252b77-a8b7-4956-8bdd-b1e47ac52dce', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Manuel Vargas', 'manuel.vargas37@industriasdelta.com', 'Mantenimiento', array['Deporte','Bienestar','Formación','Voluntariado']::text[], '2BWHC9', true, '2026-10-02T00:00:00.000Z'),
  ('5c986ca1-234b-47ed-88c5-dbcde9f4bcbf', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Gustavo Medina', 'gustavo.medina38@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Voluntariado','Arte y cultura']::text[], 'YCAB67', true, '2026-10-02T00:00:00.000Z'),
  ('1b173f9a-ffe4-40f0-8701-e38f666f4954', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Héctor Medina', 'hector.medina40@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], 'LUJQ3X', true, '2026-10-02T00:00:00.000Z'),
  ('3f56629b-a06d-439a-890b-ee8fce402cb4', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Valentina Hernández', 'valentina.hernandez41@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Familia']::text[], 'FVH94L', true, '2026-10-02T00:00:00.000Z'),
  ('c80c8a72-4d47-4e5c-8f5c-1b868385c087', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'María Ramírez', 'maria.ramirez42@industriasdelta.com', 'Mantenimiento', array['Formación','Familia']::text[], '7YCBA9', true, '2026-10-02T00:00:00.000Z'),
  ('cf1f870c-9452-4122-8025-914f8aa74d24', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Rodrigo Gutiérrez', 'rodrigo.gutierrez43@industriasdelta.com', 'Mantenimiento', array['Deporte']::text[], 'YRRLEN', true, '2026-10-02T00:00:00.000Z'),
  ('cdf42468-4bb3-4a05-84e2-b6559361b4d1', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Alejandro Hernández', 'alejandro.hernandez44@industriasdelta.com', 'Mantenimiento', array['Deporte','Bienestar','Formación','Voluntariado']::text[], 'PU3LAR', false, '2026-10-02T00:00:00.000Z'),
  ('2fffb287-ac25-4eba-8fe1-cfdf4f7cb039', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Luis Morales', 'luis.morales45@industriasdelta.com', 'Mantenimiento', array['Bienestar','Arte y cultura']::text[], '6MXZP4', true, '2026-10-02T00:00:00.000Z'),
  ('2e51d8e5-4bd9-420d-83b0-3e74059d7dbc', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Fernanda González', 'fernanda.gonzalez46@industriasdelta.com', 'Mantenimiento', array['Deporte','Bienestar','Formación','Familia']::text[], 'Z7WXTP', true, '2026-10-02T00:00:00.000Z'),
  ('59e2d33a-159b-4350-8f06-d9216f73cb65', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Diego Martínez', 'diego.martinez47@industriasdelta.com', 'Mantenimiento', array['Deporte','Celebraciones','Arte y cultura','Familia']::text[], 'Q58KML', true, '2026-10-02T00:00:00.000Z'),
  ('fcfcabce-c615-49df-8a99-b3fc0cfa22b8', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Adriana Torres', 'adriana.torres49@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Familia']::text[], 'W5234F', true, '2026-10-02T00:00:00.000Z'),
  ('1af7bcb1-ad26-4006-8199-3dcac5c43e84', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'José Rojas', 'jose.rojas50@industriasdelta.com', 'Logística', array['Voluntariado']::text[], '5G3FSS', true, '2026-10-02T00:00:00.000Z'),
  ('becdf902-3d05-41cb-8055-85101d439277', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Víctor Hernández', 'victor.hernandez52@industriasdelta.com', 'Logística', array['Familia']::text[], '56T8ZE', true, '2026-10-02T00:00:00.000Z'),
  ('1f377aab-89c3-4f9e-843e-5d1a5f5a2734', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Héctor García', 'hector.garcia53@industriasdelta.com', 'Logística', array['Familia']::text[], 'UTCLUA', true, '2026-10-02T00:00:00.000Z'),
  ('039af95a-afd2-4147-8de7-6b5d0c117c36', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Gabriela Castillo', 'gabriela.castillo54@industriasdelta.com', 'Logística', array['Celebraciones','Arte y cultura']::text[], 'VLWYJH', true, '2026-10-02T00:00:00.000Z'),
  ('3ba67937-d00e-4d8b-878c-ee99fa422e39', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Eduardo Rodríguez', 'eduardo.rodriguez55@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Familia']::text[], '382Y8P', true, '2026-10-02T00:00:00.000Z'),
  ('fc03d685-4fe5-46b6-8104-88a463e24908', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Diego Ramírez', 'diego.ramirez57@industriasdelta.com', 'Logística', array['Bienestar']::text[], '8PX83W', true, '2026-10-02T00:00:00.000Z'),
  ('ceb04285-5c5b-47a1-8951-74e95e6c0746', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Natalia García', 'natalia.garcia58@industriasdelta.com', 'Logística', array['Deporte','Formación','Celebraciones','Voluntariado']::text[], 'SE2E8W', true, '2026-10-02T00:00:00.000Z'),
  ('0491af8e-302a-46b6-8b08-49e2f3157a9e', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Manuel López', 'manuel.lopez59@industriasdelta.com', 'Logística', array['Voluntariado','Arte y cultura']::text[], '8NX8F3', true, '2026-10-02T00:00:00.000Z'),
  ('d4baf905-bf88-42df-81cf-56a5bdda1a8e', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Carolina Romero', 'carolina.romero60@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Celebraciones','Voluntariado']::text[], 'Z4Q76R', false, '2026-10-02T00:00:00.000Z'),
  ('1316ccc0-c605-4af1-8a56-177c8bc74169', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Javier Castillo', 'javier.castillo61@industriasdelta.com', 'Logística', array['Bienestar','Arte y cultura','Familia']::text[], 'WUTSDG', true, '2026-10-02T00:00:00.000Z'),
  ('00bb5437-6553-40f5-8223-98a9e301ee3a', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'José Gutiérrez', 'jose.gutierrez62@industriasdelta.com', 'Logística', array['Deporte','Voluntariado']::text[], 'J9VJWC', true, '2026-10-02T00:00:00.000Z'),
  ('0ebe6ba4-9b59-4f5e-8f16-c24aa5e58867', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Gabriela Morales', 'gabriela.morales63@industriasdelta.com', 'Logística', array['Celebraciones']::text[], '7PM5WU', true, '2026-10-02T00:00:00.000Z'),
  ('105286a0-63e6-4fbf-8978-2bade95a100f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Daniela Hernández', 'daniela.hernandez66@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], '8R2SWJ', true, '2026-10-02T00:00:00.000Z'),
  ('40c95b46-9184-4076-8a64-6a2cf376acdf', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'María Torres', 'maria.torres68@industriasdelta.com', 'Administración', array['Bienestar','Voluntariado','Arte y cultura','Familia']::text[], '8ZBYWG', true, '2026-10-02T00:00:00.000Z'),
  ('035ae104-039e-4a28-8486-4144f0ad7447', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mariana Romero', 'mariana.romero69@industriasdelta.com', 'Administración', array['Bienestar','Formación']::text[], 'SE6TRZ', false, '2026-10-02T00:00:00.000Z'),
  ('e627b3c6-dbb1-4915-8e4d-3e0e08505184', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Luis González', 'luis.gonzalez71@industriasdelta.com', 'Administración', array['Deporte','Voluntariado','Familia']::text[], '9F38UQ', true, '2026-10-02T00:00:00.000Z'),
  ('51b384a8-c401-4a63-8195-dfcb6b10ba00', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Ángel Rodríguez', 'angel.rodriguez74@industriasdelta.com', 'Administración', array['Bienestar']::text[], 'WBF9TK', true, '2026-10-02T00:00:00.000Z'),
  ('803edea1-c0aa-4f38-8dbf-88bc43889e9f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Patricia Torres', 'patricia.torres75@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'ZXMCYT', true, '2026-10-02T00:00:00.000Z'),
  ('15ab4f78-861d-4e9b-8c28-b4000c3dc8c9', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Verónica Silva', 'veronica.silva76@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'R8RFE3', true, '2026-10-02T00:00:00.000Z'),
  ('505a3d60-30b7-4f4b-8433-967e0b02af2a', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Ángel Medina', 'angel.medina77@industriasdelta.com', 'Administración', array['Deporte','Bienestar','Celebraciones','Familia']::text[], 'VXPG7S', true, '2026-10-02T00:00:00.000Z'),
  ('c2b97dac-a84f-4488-8805-98e6deaa40e5', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Alejandro Morales', 'alejandro.morales78@industriasdelta.com', 'Ventas', array['Deporte','Celebraciones','Arte y cultura']::text[], 'Q5EQP7', true, '2026-10-02T00:00:00.000Z'),
  ('586fd937-318d-465a-8764-47293b10f41f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Valentina Mendoza', 'valentina.mendoza80@industriasdelta.com', 'Ventas', array['Bienestar','Familia']::text[], '9M43V4', true, '2026-10-02T00:00:00.000Z'),
  ('d31b7dcb-43f8-42a3-806d-bffc8e9aa04b', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Rosa Medina', 'rosa.medina81@industriasdelta.com', 'Ventas', array['Celebraciones','Arte y cultura','Familia']::text[], 'DL7ZED', false, '2026-10-02T00:00:00.000Z'),
  ('8d7024b6-261d-4ca3-8d35-3ffeb24f94cd', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Isabel Romero', 'isabel.romero82@industriasdelta.com', 'Ventas', array['Celebraciones','Familia']::text[], 'HXZQKZ', true, '2026-10-02T00:00:00.000Z'),
  ('b93ebf99-cec8-46d7-80cb-05e70cee599b', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'María López', 'maria.lopez83@industriasdelta.com', 'Ventas', array['Arte y cultura']::text[], 'UQ53U3', false, '2026-10-02T00:00:00.000Z'),
  ('0057349e-4a28-46ed-8f71-bd2b5b133222', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Isabel Vargas', 'isabel.vargas84@industriasdelta.com', 'Ventas', array['Familia']::text[], 'B9VPEX', true, '2026-10-02T00:00:00.000Z'),
  ('ee92e0ad-13b6-4cf0-8c00-aaa858bb7301', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Ricardo Mendoza', 'ricardo.mendoza87@industriasdelta.com', 'Ventas', array['Celebraciones']::text[], 'GCAYED', true, '2026-10-02T00:00:00.000Z'),
  ('c68e493a-0dbe-427a-8df4-82fdd9e5e6b0', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Jesús Ramírez', 'jesus.ramirez88@industriasdelta.com', 'Ventas', array['Bienestar']::text[], 'QJW43P', true, '2026-10-02T00:00:00.000Z'),
  ('eb4fcf94-5be0-4908-81c7-91c965811c4d', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Jesús García', 'jesus.garcia89@industriasdelta.com', 'Ventas', array['Familia']::text[], 'CUBXA9', true, '2026-10-02T00:00:00.000Z'),
  ('da884201-e5fc-48ef-8359-f3253de570b3', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Andrea González', 'andrea.gonzalez90@industriasdelta.com', 'Ventas', array['Bienestar','Arte y cultura']::text[], 'DGCWU3', false, '2026-10-02T00:00:00.000Z'),
  ('21af316b-3cb2-43a4-8c9e-f25b7927ce2f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Carolina García', 'carolina.garcia91@industriasdelta.com', 'Ventas', array['Deporte','Bienestar','Formación','Celebraciones','Voluntariado']::text[], 'S5PLJE', false, '2026-10-02T00:00:00.000Z'),
  ('61f50eec-7142-4784-80a8-7fec5c9b6cba', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Valentina Mendoza', 'valentina.mendoza92@industriasdelta.com', 'Ventas', array['Deporte']::text[], 'JBCQ24', true, '2026-10-02T00:00:00.000Z'),
  ('c4e3dd9b-f910-40e3-835e-b7363b80e8dc', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Ricardo Morales', 'ricardo.morales95@industriasdelta.com', 'Talento Humano', array['Formación','Voluntariado']::text[], 'KBEWKW', true, '2026-10-02T00:00:00.000Z'),
  ('07c5537f-53c8-4e92-82ff-8c568b457937', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Manuel García', 'manuel.garcia96@industriasdelta.com', 'Talento Humano', array['Deporte','Formación','Celebraciones']::text[], 'QAKR5K', true, '2026-10-02T00:00:00.000Z'),
  ('3930e3d4-ff52-4a7b-845a-5cfcdb6c1569', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Natalia Rojas', 'natalia.rojas97@industriasdelta.com', 'Talento Humano', array['Formación','Voluntariado']::text[], 'Z4HRZV', true, '2026-10-02T00:00:00.000Z'),
  ('4d7cfaf9-5f1f-4263-8cd7-d3b0bced27a0', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Gabriela Silva', 'gabriela.silva98@industriasdelta.com', 'Talento Humano', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], 'BD3GSV', true, '2026-10-02T00:00:00.000Z'),
  ('612ee74c-1c77-454f-8b1e-70c26a0e3423', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'María Castillo', 'maria.castillo102@industriasdelta.com', 'Tecnología', array['Formación']::text[], 'SLCBB4', true, '2026-10-02T00:00:00.000Z'),
  ('d88228d8-5728-4f54-89f9-e476930526c8', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Carlos Castillo', 'carlos.castillo104@industriasdelta.com', 'Tecnología', array['Celebraciones','Voluntariado','Familia']::text[], '3VVLEW', true, '2026-10-02T00:00:00.000Z'),
  ('e9854425-393e-406f-8264-f0a3e6205185', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Diego Rojas', 'diego.rojas105@industriasdelta.com', 'Tecnología', array['Voluntariado','Familia']::text[], 'FFXVJA', false, '2026-10-02T00:00:00.000Z'),
  ('1f22ac74-bd44-4f54-860b-7da66e803498', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Rodrigo Rodríguez', 'rodrigo.rodriguez106@industriasdelta.com', 'Tecnología', array['Formación']::text[], 'Y4DW39', true, '2026-10-02T00:00:00.000Z'),
  ('5d010964-23ff-4a34-833b-22088c90f1dd', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Pedro González', 'pedro.gonzalez107@industriasdelta.com', 'Tecnología', array['Deporte','Bienestar','Familia']::text[], 'NWJWLM', true, '2026-10-02T00:00:00.000Z'),
  ('4c2c14e0-3a2b-4701-8ab7-959466bc0dae', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Carlos Mendoza', 'carlos.mendoza108@industriasdelta.com', 'Tecnología', array['Bienestar']::text[], 'BJ8FX3', true, '2026-10-02T00:00:00.000Z'),
  ('03f6b396-6cae-476e-818c-cf2834f2378f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mariana Ramírez', 'mariana.ramirez109@industriasdelta.com', 'Tecnología', array['Bienestar','Formación','Voluntariado','Familia']::text[], '582P8A', false, '2026-10-02T00:00:00.000Z'),
  ('ef46ef16-4ae4-4afe-8d82-d5c4d027b896', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Natalia Silva', 'natalia.silva110@industriasdelta.com', 'Tecnología', array['Deporte','Voluntariado']::text[], 'QWFDLC', false, '2026-10-02T00:00:00.000Z'),
  ('5ea2c069-d5cb-492b-8322-c23bf6757968', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Carolina Gutiérrez', 'carolina.gutierrez111@industriasdelta.com', 'Tecnología', array['Deporte','Celebraciones','Voluntariado','Familia']::text[], 'SSDKFK', true, '2026-10-02T00:00:00.000Z'),
  ('5c8cd8b4-60dc-4f1c-86f0-4b08721c198f', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'María Pérez', 'maria.perez0@industriasdelta.com', 'Producción', array['Deporte','Familia']::text[], 'VGDD26', false, '2026-10-09T00:00:00.000Z'),
  ('c59648ac-c6ba-45ed-8b4a-718fb0935a10', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Carlos Castillo', 'carlos.castillo6@industriasdelta.com', 'Producción', array['Bienestar','Familia']::text[], 'CPF3WF', true, '2026-10-09T00:00:00.000Z'),
  ('ed3df487-ba0a-41c6-8b98-597ca06dd33a', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Mariana Silva', 'mariana.silva9@industriasdelta.com', 'Producción', array['Celebraciones','Arte y cultura','Familia']::text[], '5JKTGS', true, '2026-10-09T00:00:00.000Z'),
  ('aa7a4be4-8c0b-4b79-8e06-e2e31f8d7b9b', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Mariana Silva', 'mariana.silva12@industriasdelta.com', 'Producción', array['Bienestar']::text[], 'GXZFMU', true, '2026-10-09T00:00:00.000Z'),
  ('606f7bbb-d197-412f-851f-55bc9209c474', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Rosa Silva', 'rosa.silva17@industriasdelta.com', 'Producción', array['Deporte','Formación','Celebraciones','Voluntariado','Arte y cultura']::text[], 'SHA8WM', true, '2026-10-09T00:00:00.000Z'),
  ('2ef68a38-c32d-4c73-8405-dc7edcc41b52', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Mariana Rodríguez', 'mariana.rodriguez18@industriasdelta.com', 'Producción', array['Bienestar','Celebraciones']::text[], '8BYQNS', false, '2026-10-09T00:00:00.000Z'),
  ('a586ac58-67ea-4fa0-8f2f-55c554f531d1', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Mariana Rodríguez', 'mariana.rodriguez25@industriasdelta.com', 'Producción', array['Deporte','Formación']::text[], 'K6594M', true, '2026-10-09T00:00:00.000Z'),
  ('310b0685-7b38-476f-8b51-fba18753a9f5', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Adriana Silva', 'adriana.silva27@industriasdelta.com', 'Producción', array['Deporte','Familia']::text[], 'WUS9D3', true, '2026-10-09T00:00:00.000Z'),
  ('590ffa17-299f-429a-8dd6-54af2b471d25', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Lucía Romero', 'lucia.romero29@industriasdelta.com', 'Producción', array['Deporte','Formación','Arte y cultura']::text[], '8V6VL4', true, '2026-10-09T00:00:00.000Z'),
  ('550f03b2-7d86-440b-84a5-57220d5ebad9', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Rosa González', 'rosa.gonzalez35@industriasdelta.com', 'Mantenimiento', array['Formación']::text[], 'Z8PCA3', false, '2026-10-09T00:00:00.000Z'),
  ('38e8f0f0-4b7e-4feb-8be3-998bb07701f4', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Carolina González', 'carolina.gonzalez36@industriasdelta.com', 'Mantenimiento', array['Bienestar','Formación','Celebraciones','Voluntariado','Familia']::text[], 'QAQBH2', true, '2026-10-09T00:00:00.000Z'),
  ('a364f7f7-71b9-4b04-820b-210a984bb7ec', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Gustavo Medina', 'gustavo.medina38@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Voluntariado','Arte y cultura']::text[], 'JSXBCZ', true, '2026-10-09T00:00:00.000Z'),
  ('50207a5a-2bce-42b3-8938-684164cd7ed1', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Héctor Medina', 'hector.medina40@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], 'Z4T7AT', true, '2026-10-09T00:00:00.000Z'),
  ('ff37ccc7-9a30-4b90-8cb4-8d6aa239f7f8', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Fernanda González', 'fernanda.gonzalez46@industriasdelta.com', 'Mantenimiento', array['Deporte','Bienestar','Formación','Familia']::text[], '8R926Z', true, '2026-10-09T00:00:00.000Z'),
  ('07bdcae7-a83f-40c8-81dc-e71551542062', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Víctor Hernández', 'victor.hernandez52@industriasdelta.com', 'Logística', array['Familia']::text[], 'CQMC6W', true, '2026-10-09T00:00:00.000Z'),
  ('81e72838-9d24-4cb0-8334-2bbae71836ce', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Eduardo Rodríguez', 'eduardo.rodriguez55@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Familia']::text[], '5K6VWG', true, '2026-10-09T00:00:00.000Z'),
  ('fb35eda4-7467-4690-8cc6-614e602ceb86', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Gabriela Morales', 'gabriela.morales63@industriasdelta.com', 'Logística', array['Celebraciones']::text[], 'TU5EZP', true, '2026-10-09T00:00:00.000Z'),
  ('d085f628-ac03-4182-8467-0e2935852bab', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Gustavo García', 'gustavo.garcia64@industriasdelta.com', 'Administración', array['Deporte','Bienestar']::text[], '83CQFA', true, '2026-10-09T00:00:00.000Z'),
  ('5ec8cc56-9b21-469a-8494-9242e62fa8bd', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Mariana Romero', 'mariana.romero69@industriasdelta.com', 'Administración', array['Bienestar','Formación']::text[], 'HP9CQW', true, '2026-10-09T00:00:00.000Z'),
  ('895ac713-f31e-447f-8214-cfca8912f602', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Mariana Rodríguez', 'mariana.rodriguez72@industriasdelta.com', 'Administración', array['Celebraciones','Voluntariado']::text[], 'AUQRDJ', true, '2026-10-09T00:00:00.000Z'),
  ('df7f7e55-cf1a-43d9-8174-cab30aabc739', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Fernando González', 'fernando.gonzalez73@industriasdelta.com', 'Administración', array['Formación']::text[], '7RZ5CY', true, '2026-10-09T00:00:00.000Z'),
  ('ca2de776-4027-46cf-8577-3ff9f0004e6e', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Ángel Medina', 'angel.medina77@industriasdelta.com', 'Administración', array['Deporte','Bienestar','Celebraciones','Familia']::text[], 'XC3EB2', true, '2026-10-09T00:00:00.000Z'),
  ('0f2f0cbf-6c75-4c7a-8c57-8704f4cb80da', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Luis García', 'luis.garcia79@industriasdelta.com', 'Ventas', array['Voluntariado','Familia']::text[], 'R3DDBT', true, '2026-10-09T00:00:00.000Z'),
  ('adf8d551-8ac3-4d2e-867e-375ad7bd29ea', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Valentina Mendoza', 'valentina.mendoza80@industriasdelta.com', 'Ventas', array['Bienestar','Familia']::text[], 'JAPCPE', true, '2026-10-09T00:00:00.000Z'),
  ('98e9ca12-9b94-444f-8d84-c8bd8016a24a', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Rosa Medina', 'rosa.medina81@industriasdelta.com', 'Ventas', array['Celebraciones','Arte y cultura','Familia']::text[], 'KGMUGX', true, '2026-10-09T00:00:00.000Z'),
  ('28ef2a36-e90a-4f5d-8c03-9e31a14f997d', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'María López', 'maria.lopez83@industriasdelta.com', 'Ventas', array['Arte y cultura']::text[], '2QTZDV', true, '2026-10-09T00:00:00.000Z'),
  ('8d5932d2-a4f2-464a-811b-113f740ec234', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Ricardo Mendoza', 'ricardo.mendoza87@industriasdelta.com', 'Ventas', array['Celebraciones']::text[], '58J3UB', true, '2026-10-09T00:00:00.000Z'),
  ('77d9dd97-934e-4d12-8c43-9331cef5a220', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Jesús Ramírez', 'jesus.ramirez88@industriasdelta.com', 'Ventas', array['Bienestar']::text[], '7K3WAK', true, '2026-10-09T00:00:00.000Z'),
  ('fdab561f-97ed-4faa-80e8-e94a5de88e40', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Andrea González', 'andrea.gonzalez90@industriasdelta.com', 'Ventas', array['Bienestar','Arte y cultura']::text[], '2T3W9B', true, '2026-10-09T00:00:00.000Z'),
  ('fb16e80d-0b67-4475-863a-9eb3ba5b36ef', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Carolina García', 'carolina.garcia91@industriasdelta.com', 'Ventas', array['Deporte','Bienestar','Formación','Celebraciones','Voluntariado']::text[], 'CYY7XL', true, '2026-10-09T00:00:00.000Z'),
  ('a40ea73e-b474-43ba-88db-31b07288892e', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Adriana Castillo', 'adriana.castillo93@industriasdelta.com', 'Ventas', array['Formación','Celebraciones']::text[], 'A6PWV2', true, '2026-10-09T00:00:00.000Z'),
  ('c5430a51-de55-4b82-8f8c-d4fbacf5474c', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Patricia Rodríguez', 'patricia.rodriguez94@industriasdelta.com', 'Talento Humano', array['Bienestar']::text[], 'AFNNT2', false, '2026-10-09T00:00:00.000Z'),
  ('5aaf8695-fd93-4443-83a8-8f954ff3d5d3', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Manuel García', 'manuel.garcia96@industriasdelta.com', 'Talento Humano', array['Deporte','Formación','Celebraciones']::text[], '9MW4WD', true, '2026-10-09T00:00:00.000Z'),
  ('399b2497-b3dd-49d0-8315-b7cdd7a0d808', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Natalia Rojas', 'natalia.rojas97@industriasdelta.com', 'Talento Humano', array['Formación','Voluntariado']::text[], 'UPLZEF', true, '2026-10-09T00:00:00.000Z'),
  ('cf770526-f56e-4d2e-8f42-6aa51cb91033', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Isabel Torres', 'isabel.torres99@industriasdelta.com', 'Talento Humano', array['Voluntariado']::text[], '836MBP', true, '2026-10-09T00:00:00.000Z'),
  ('d9bc2ae8-f381-4150-8a99-673ce8d81d09', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Ricardo López', 'ricardo.lopez100@industriasdelta.com', 'Talento Humano', array['Celebraciones']::text[], 'FF2VCX', true, '2026-10-09T00:00:00.000Z'),
  ('004469ba-1636-442c-885c-49dcc0b3bbe2', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Diego Rojas', 'diego.rojas105@industriasdelta.com', 'Tecnología', array['Voluntariado','Familia']::text[], 'A8MH27', true, '2026-10-09T00:00:00.000Z'),
  ('4df5797b-936f-4059-8db0-a8f8e97e0a24', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Carlos Mendoza', 'carlos.mendoza108@industriasdelta.com', 'Tecnología', array['Bienestar']::text[], 'M2QNSP', true, '2026-10-09T00:00:00.000Z'),
  ('bf829848-6ee5-4edf-88b7-02202abf032b', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'María Pérez', 'maria.perez0@industriasdelta.com', 'Producción', array['Deporte','Familia']::text[], '2B8SKH', true, '2026-10-22T00:00:00.000Z'),
  ('ab901347-90d1-4be2-8836-283e18559a01', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Laura Pérez', 'laura.perez1@industriasdelta.com', 'Producción', array['Deporte','Formación','Familia']::text[], 'HUTNND', true, '2026-10-22T00:00:00.000Z'),
  ('4e82017c-2104-4e39-8b9c-d903e3516cfd', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Mariana Martínez', 'mariana.martinez2@industriasdelta.com', 'Producción', array['Formación','Familia']::text[], '7AZQJH', false, '2026-10-22T00:00:00.000Z'),
  ('bd8ace53-5102-4e39-80c3-a53057902b42', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Natalia García', 'natalia.garcia3@industriasdelta.com', 'Producción', array['Formación','Celebraciones','Arte y cultura','Familia']::text[], 'UHVD4L', true, '2026-10-22T00:00:00.000Z'),
  ('09693cd9-2367-428f-8e85-e2121ea5641a', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Carolina Díaz', 'carolina.diaz5@industriasdelta.com', 'Producción', array['Voluntariado','Arte y cultura','Familia']::text[], 'MVUT7R', true, '2026-10-22T00:00:00.000Z'),
  ('d83a2f47-e61c-4ee8-8908-444359b55401', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Carlos García', 'carlos.garcia8@industriasdelta.com', 'Producción', array['Celebraciones']::text[], '3UPXX8', true, '2026-10-22T00:00:00.000Z'),
  ('93caa7e4-4a4d-4c38-80cc-fbbc27f019fa', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Mariana Silva', 'mariana.silva9@industriasdelta.com', 'Producción', array['Celebraciones','Arte y cultura','Familia']::text[], 'QV8ZLE', true, '2026-10-22T00:00:00.000Z'),
  ('dac0d243-8a90-450d-83c5-a8da4d850d4a', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Sofía Vargas', 'sofia.vargas11@industriasdelta.com', 'Producción', array['Voluntariado']::text[], 'AC489W', true, '2026-10-22T00:00:00.000Z'),
  ('dc17f86b-9560-464e-834f-d952e3e84b48', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Mariana Silva', 'mariana.silva12@industriasdelta.com', 'Producción', array['Bienestar']::text[], 'W42RPE', true, '2026-10-22T00:00:00.000Z'),
  ('3d50700f-36ec-4937-842e-fec0c7150239', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Óscar Morales', 'oscar.morales13@industriasdelta.com', 'Producción', array['Voluntariado']::text[], '9EUEL2', true, '2026-10-22T00:00:00.000Z'),
  ('439a6117-8a6a-4d07-8382-23223a666dd3', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Mariana Ramírez', 'mariana.ramirez14@industriasdelta.com', 'Producción', array['Bienestar','Formación']::text[], '43W8AL', true, '2026-10-22T00:00:00.000Z'),
  ('cfa92d05-33a9-476d-8e80-a107d3841425', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Alejandro Ramírez', 'alejandro.ramirez15@industriasdelta.com', 'Producción', array['Deporte','Voluntariado']::text[], 'XRHQAD', true, '2026-10-22T00:00:00.000Z'),
  ('072ed97d-3d2d-40a1-8eb7-a1f898dcd95e', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Mariana Mendoza', 'mariana.mendoza16@industriasdelta.com', 'Producción', array['Bienestar','Voluntariado']::text[], 'FYT2H5', false, '2026-10-22T00:00:00.000Z'),
  ('3242eeef-1ebb-41c7-8435-6694964a92a1', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Rosa Silva', 'rosa.silva17@industriasdelta.com', 'Producción', array['Deporte','Formación','Celebraciones','Voluntariado','Arte y cultura']::text[], 'DYXMT7', true, '2026-10-22T00:00:00.000Z'),
  ('45b5c45a-852e-4484-809a-a168e2750494', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Alejandro Rodríguez', 'alejandro.rodriguez20@industriasdelta.com', 'Producción', array['Bienestar','Formación','Familia']::text[], 'NK9NVF', true, '2026-10-22T00:00:00.000Z'),
  ('f5c22d33-fda1-4178-8c28-1ce56c99de0d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Héctor Martínez', 'hector.martinez21@industriasdelta.com', 'Producción', array['Deporte','Bienestar','Formación','Familia']::text[], 'K38B6A', true, '2026-10-22T00:00:00.000Z'),
  ('8bef0702-9b6f-4f32-8e05-076e9ec83bc3', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Eduardo Ramírez', 'eduardo.ramirez22@industriasdelta.com', 'Producción', array['Bienestar','Voluntariado','Arte y cultura']::text[], 'MBT53A', true, '2026-10-22T00:00:00.000Z'),
  ('5a7fec31-ad7e-4ae4-8094-15d67fdb1562', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Carlos Rodríguez', 'carlos.rodriguez23@industriasdelta.com', 'Producción', array['Deporte','Celebraciones','Voluntariado','Familia']::text[], '5ZDYMW', false, '2026-10-22T00:00:00.000Z'),
  ('0eb6c826-d70b-4a27-8683-0b7f63338869', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Pedro Suárez', 'pedro.suarez24@industriasdelta.com', 'Producción', array['Familia']::text[], 'M44BQ5', true, '2026-10-22T00:00:00.000Z'),
  ('bd4ac9f2-dcd2-489e-8fe7-213628c595b2', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Mariana Rodríguez', 'mariana.rodriguez25@industriasdelta.com', 'Producción', array['Deporte','Formación']::text[], 'UNUCZG', true, '2026-10-22T00:00:00.000Z'),
  ('4e809a6a-e86b-47c2-8cd3-5e7bc5c4dda6', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Eduardo Mendoza', 'eduardo.mendoza26@industriasdelta.com', 'Producción', array['Formación','Celebraciones','Voluntariado']::text[], 'NNZHTZ', true, '2026-10-22T00:00:00.000Z'),
  ('3d0f8314-1b53-48dd-86cc-6307e5fb83ff', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Adriana Silva', 'adriana.silva27@industriasdelta.com', 'Producción', array['Deporte','Familia']::text[], 'GWY9CJ', true, '2026-10-22T00:00:00.000Z'),
  ('6453eda8-f993-471a-8537-01316a6027fb', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Daniela Díaz', 'daniela.diaz28@industriasdelta.com', 'Producción', array['Deporte','Voluntariado']::text[], 'BT5NKY', true, '2026-10-22T00:00:00.000Z'),
  ('b6bd7be1-faa8-4387-823a-56583a6db901', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Lucía Romero', 'lucia.romero29@industriasdelta.com', 'Producción', array['Deporte','Formación','Arte y cultura']::text[], 'TKBQYS', true, '2026-10-22T00:00:00.000Z'),
  ('cfffd201-4616-40da-82ab-fadc9a1d28f9', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Carolina Martínez', 'carolina.martinez30@industriasdelta.com', 'Producción', array['Familia']::text[], 'QQ2785', true, '2026-10-22T00:00:00.000Z'),
  ('d2d48ae6-361e-4ba3-8725-569759a23f65', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Alejandro Ramírez', 'alejandro.ramirez31@industriasdelta.com', 'Producción', array['Formación','Familia']::text[], '9P9ZYA', true, '2026-10-22T00:00:00.000Z'),
  ('84cb53f9-f196-43c8-85da-8657687b5f50', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Elena Rodríguez', 'elena.rodriguez32@industriasdelta.com', 'Producción', array['Arte y cultura']::text[], 'PMGHJS', true, '2026-10-22T00:00:00.000Z'),
  ('5d297a41-6c3f-4d80-8afe-edf63b6b9fe3', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Elena Mendoza', 'elena.mendoza33@industriasdelta.com', 'Producción', array['Formación','Celebraciones','Familia']::text[], 'TX5PDT', true, '2026-10-22T00:00:00.000Z'),
  ('def569ff-4149-4f45-8a39-2d904ec6925d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Carolina González', 'carolina.gonzalez36@industriasdelta.com', 'Mantenimiento', array['Bienestar','Formación','Celebraciones','Voluntariado','Familia']::text[], 'NV8W66', true, '2026-10-22T00:00:00.000Z'),
  ('47611526-ee12-457b-84af-5cc90ac5d182', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Manuel Vargas', 'manuel.vargas37@industriasdelta.com', 'Mantenimiento', array['Deporte','Bienestar','Formación','Voluntariado']::text[], '5TRYF9', true, '2026-10-22T00:00:00.000Z'),
  ('c6278bfe-8950-4b53-8cf2-e2a6be89235c', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Gustavo Medina', 'gustavo.medina38@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Voluntariado','Arte y cultura']::text[], 'TAW7M7', true, '2026-10-22T00:00:00.000Z'),
  ('951fa1d3-14d0-4bbb-8642-c54b916875b8', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Carolina Rodríguez', 'carolina.rodriguez39@industriasdelta.com', 'Mantenimiento', array['Celebraciones']::text[], '6KSECK', true, '2026-10-22T00:00:00.000Z'),
  ('6520dc24-fed0-400b-8084-8516016ca447', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Héctor Medina', 'hector.medina40@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], '57AYAF', true, '2026-10-22T00:00:00.000Z'),
  ('47b97c0d-f97a-4f07-8e12-5ee77ceacebf', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Valentina Hernández', 'valentina.hernandez41@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Familia']::text[], 'UJKEQB', true, '2026-10-22T00:00:00.000Z'),
  ('9451df97-9528-4cbf-881e-5beb2b9704b3', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'María Ramírez', 'maria.ramirez42@industriasdelta.com', 'Mantenimiento', array['Formación','Familia']::text[], 'UJQGUR', true, '2026-10-22T00:00:00.000Z'),
  ('44e139f0-ebc2-4118-88bd-ebd8846780d8', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Rodrigo Gutiérrez', 'rodrigo.gutierrez43@industriasdelta.com', 'Mantenimiento', array['Deporte']::text[], 'HFDZSN', true, '2026-10-22T00:00:00.000Z'),
  ('fc370958-2781-47c9-8b95-c87dc30cb2f7', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Alejandro Hernández', 'alejandro.hernandez44@industriasdelta.com', 'Mantenimiento', array['Deporte','Bienestar','Formación','Voluntariado']::text[], '65H7SK', true, '2026-10-22T00:00:00.000Z'),
  ('c1e4b0c8-faef-40fd-8d30-dc9f8b72ba9d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Luis Morales', 'luis.morales45@industriasdelta.com', 'Mantenimiento', array['Bienestar','Arte y cultura']::text[], 'BT6D5T', true, '2026-10-22T00:00:00.000Z'),
  ('453d3ba7-f727-4b52-8074-0c31180a4d3e', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Fernanda González', 'fernanda.gonzalez46@industriasdelta.com', 'Mantenimiento', array['Deporte','Bienestar','Formación','Familia']::text[], '4YJXNB', true, '2026-10-22T00:00:00.000Z'),
  ('0eee6db5-d2c3-449c-8e79-7e845b321a27', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Diego Martínez', 'diego.martinez47@industriasdelta.com', 'Mantenimiento', array['Deporte','Celebraciones','Arte y cultura','Familia']::text[], 'JCAYRV', true, '2026-10-22T00:00:00.000Z'),
  ('8ea697d0-2c33-4a26-8da8-b02fe926342e', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Valentina Ramírez', 'valentina.ramirez48@industriasdelta.com', 'Logística', array['Voluntariado','Arte y cultura']::text[], 'UQJZM7', true, '2026-10-22T00:00:00.000Z'),
  ('dce8101f-b05a-49e1-8e7c-62aaa2e03ef0', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'José Rojas', 'jose.rojas50@industriasdelta.com', 'Logística', array['Voluntariado']::text[], 'URLZUS', true, '2026-10-22T00:00:00.000Z'),
  ('39b33cbf-2158-4f0f-82cc-ec0cce2f5391', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Diego González', 'diego.gonzalez51@industriasdelta.com', 'Logística', array['Bienestar','Celebraciones','Voluntariado','Familia']::text[], '5RN693', false, '2026-10-22T00:00:00.000Z'),
  ('7a4326ab-7260-4276-8409-53a35ebe677c', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Héctor García', 'hector.garcia53@industriasdelta.com', 'Logística', array['Familia']::text[], '98RX25', true, '2026-10-22T00:00:00.000Z'),
  ('9ea24dd6-e9ca-492b-89ad-413eaca1b9d5', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Gabriela Castillo', 'gabriela.castillo54@industriasdelta.com', 'Logística', array['Celebraciones','Arte y cultura']::text[], '7GG8QZ', true, '2026-10-22T00:00:00.000Z'),
  ('fbe57f83-0efb-4748-8cb1-913508efa5a4', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Eduardo Rodríguez', 'eduardo.rodriguez55@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Familia']::text[], 'XWTN7Y', true, '2026-10-22T00:00:00.000Z'),
  ('c7eecfcf-cbe4-473b-8dfb-fcf0a667e1b1', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Diego Ramírez', 'diego.ramirez57@industriasdelta.com', 'Logística', array['Bienestar']::text[], '9GJF9J', true, '2026-10-22T00:00:00.000Z'),
  ('fe55b9f5-8d74-4ef5-886c-dd44985bb71d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Natalia García', 'natalia.garcia58@industriasdelta.com', 'Logística', array['Deporte','Formación','Celebraciones','Voluntariado']::text[], 'J8YU3S', true, '2026-10-22T00:00:00.000Z'),
  ('76a6151d-8099-4f31-8f21-d07e7595bf6b', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Manuel López', 'manuel.lopez59@industriasdelta.com', 'Logística', array['Voluntariado','Arte y cultura']::text[], 'K5AUVQ', true, '2026-10-22T00:00:00.000Z'),
  ('0083a354-08a4-4624-88b6-7fcb02e038cd', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Carolina Romero', 'carolina.romero60@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Celebraciones','Voluntariado']::text[], 'HJ75G8', true, '2026-10-22T00:00:00.000Z'),
  ('f808bbbb-9c1f-4c81-889d-7e62503d6eb3', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Gabriela Morales', 'gabriela.morales63@industriasdelta.com', 'Logística', array['Celebraciones']::text[], 'HWL667', true, '2026-10-22T00:00:00.000Z'),
  ('f23377ab-9edc-4ff1-81eb-bad158282369', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Gustavo García', 'gustavo.garcia64@industriasdelta.com', 'Administración', array['Deporte','Bienestar']::text[], '3S8QUC', true, '2026-10-22T00:00:00.000Z'),
  ('6b4a5247-0f12-49ce-8d25-33d622ad7598', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Manuel Silva', 'manuel.silva65@industriasdelta.com', 'Administración', array['Celebraciones','Familia']::text[], 'HKCN6M', true, '2026-10-22T00:00:00.000Z'),
  ('f5bc31d1-9a6a-4b52-85ec-b85dd2a79909', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Daniela Hernández', 'daniela.hernandez66@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'TCL87D', true, '2026-10-22T00:00:00.000Z'),
  ('2b52463d-2f9a-424e-8dbd-cd65640d00b6', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Carolina Ramírez', 'carolina.ramirez67@industriasdelta.com', 'Administración', array['Deporte','Familia']::text[], 'A9ZER8', true, '2026-10-22T00:00:00.000Z'),
  ('89409ac4-b218-4fd7-8b7b-5c4086881c71', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'María Torres', 'maria.torres68@industriasdelta.com', 'Administración', array['Bienestar','Voluntariado','Arte y cultura','Familia']::text[], '86B677', true, '2026-10-22T00:00:00.000Z'),
  ('1d2693e2-a767-4899-84cd-393cde9ab5ca', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Mariana Romero', 'mariana.romero69@industriasdelta.com', 'Administración', array['Bienestar','Formación']::text[], '2FQTGE', true, '2026-10-22T00:00:00.000Z'),
  ('4806e7b8-f086-45a4-8e8a-d40bbe73258d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Sofía Rojas', 'sofia.rojas70@industriasdelta.com', 'Administración', array['Deporte','Arte y cultura']::text[], '6QQJSV', true, '2026-10-22T00:00:00.000Z'),
  ('d6cf3453-5e1f-42db-8efd-af8fe6a223a8', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Mariana Rodríguez', 'mariana.rodriguez72@industriasdelta.com', 'Administración', array['Celebraciones','Voluntariado']::text[], 'EEVYWX', true, '2026-10-22T00:00:00.000Z'),
  ('9d29a5bc-c8da-4dc3-863f-981d5223fe81', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Fernando González', 'fernando.gonzalez73@industriasdelta.com', 'Administración', array['Formación']::text[], '5GPQKG', true, '2026-10-22T00:00:00.000Z'),
  ('c8e61704-833a-4ad0-8f46-5c4496b2d54d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Patricia Torres', 'patricia.torres75@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'WQUP4G', true, '2026-10-22T00:00:00.000Z'),
  ('de9165a9-19b1-4411-893b-fb95cac6ca51', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Verónica Silva', 'veronica.silva76@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'XBRD4Z', true, '2026-10-22T00:00:00.000Z'),
  ('c70a0479-1ba7-4b7a-8122-8bd035350682', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Ángel Medina', 'angel.medina77@industriasdelta.com', 'Administración', array['Deporte','Bienestar','Celebraciones','Familia']::text[], '4BFL8V', true, '2026-10-22T00:00:00.000Z'),
  ('af64daae-7560-4d10-8432-35e2275fb2a7', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Alejandro Morales', 'alejandro.morales78@industriasdelta.com', 'Ventas', array['Deporte','Celebraciones','Arte y cultura']::text[], 'V4GLHP', true, '2026-10-22T00:00:00.000Z'),
  ('e9a6357d-4073-4f62-89d9-6129f5a166ea', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Luis García', 'luis.garcia79@industriasdelta.com', 'Ventas', array['Voluntariado','Familia']::text[], 'WPR877', true, '2026-10-22T00:00:00.000Z'),
  ('d09cb0e7-b738-4e47-8d86-a5e741bd8436', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Valentina Mendoza', 'valentina.mendoza80@industriasdelta.com', 'Ventas', array['Bienestar','Familia']::text[], '952AWL', true, '2026-10-22T00:00:00.000Z'),
  ('91edfe4c-d314-4c3b-84ef-78b96f446815', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Rosa Medina', 'rosa.medina81@industriasdelta.com', 'Ventas', array['Celebraciones','Arte y cultura','Familia']::text[], '8ZRNGH', true, '2026-10-22T00:00:00.000Z'),
  ('d26f27fa-2c3c-4b9b-80e7-3154d00038f9', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Isabel Romero', 'isabel.romero82@industriasdelta.com', 'Ventas', array['Celebraciones','Familia']::text[], 'DK9JHA', true, '2026-10-22T00:00:00.000Z'),
  ('88704fe7-9760-4cad-8bae-84704d1b3ce7', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'María López', 'maria.lopez83@industriasdelta.com', 'Ventas', array['Arte y cultura']::text[], 'NMBT56', true, '2026-10-22T00:00:00.000Z'),
  ('a0e824b6-0b3a-44af-8163-eaeb5ed6a6b0', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Isabel Vargas', 'isabel.vargas84@industriasdelta.com', 'Ventas', array['Familia']::text[], 'SBPJAV', true, '2026-10-22T00:00:00.000Z'),
  ('63f4b4f5-e9d6-497c-8e9b-afa2abf4df7d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Javier Rodríguez', 'javier.rodriguez85@industriasdelta.com', 'Ventas', array['Bienestar','Celebraciones','Voluntariado','Arte y cultura']::text[], 'Q64BFK', true, '2026-10-22T00:00:00.000Z'),
  ('6187578f-d853-4dc8-8485-90a82890ef72', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Alejandro Pérez', 'alejandro.perez86@industriasdelta.com', 'Ventas', array['Formación','Celebraciones','Familia']::text[], 'RCL3GH', true, '2026-10-22T00:00:00.000Z'),
  ('cefbad46-983c-4b91-833d-0d3c6f7f2a8b', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Ricardo Mendoza', 'ricardo.mendoza87@industriasdelta.com', 'Ventas', array['Celebraciones']::text[], 'G4QJ74', true, '2026-10-22T00:00:00.000Z'),
  ('50b7b5b9-dafd-4385-8496-ea55fb3f67a1', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Jesús Ramírez', 'jesus.ramirez88@industriasdelta.com', 'Ventas', array['Bienestar']::text[], 'HXCM4X', false, '2026-10-22T00:00:00.000Z'),
  ('a74f7062-0ac2-4e93-89a7-3d618f7de2dc', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Jesús García', 'jesus.garcia89@industriasdelta.com', 'Ventas', array['Familia']::text[], 'B58DT2', true, '2026-10-22T00:00:00.000Z'),
  ('269c65d6-2a25-417b-8ba4-12d3f82c6d26', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Carolina García', 'carolina.garcia91@industriasdelta.com', 'Ventas', array['Deporte','Bienestar','Formación','Celebraciones','Voluntariado']::text[], 'XJ8XTQ', true, '2026-10-22T00:00:00.000Z'),
  ('6521af8b-548d-4171-8b03-9e441a9bd9f2', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Patricia Rodríguez', 'patricia.rodriguez94@industriasdelta.com', 'Talento Humano', array['Bienestar']::text[], 'XUXJVW', true, '2026-10-22T00:00:00.000Z'),
  ('9351dd6e-9f18-4b9c-8143-ef9dec96d0be', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Ricardo Morales', 'ricardo.morales95@industriasdelta.com', 'Talento Humano', array['Formación','Voluntariado']::text[], '4YPWHW', true, '2026-10-22T00:00:00.000Z'),
  ('085d760b-dd7b-4081-89f3-0811488da5e4', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Manuel García', 'manuel.garcia96@industriasdelta.com', 'Talento Humano', array['Deporte','Formación','Celebraciones']::text[], '5H3QAW', false, '2026-10-22T00:00:00.000Z'),
  ('e8445a05-54e1-458c-801f-e9c1f3cbe384', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Natalia Rojas', 'natalia.rojas97@industriasdelta.com', 'Talento Humano', array['Formación','Voluntariado']::text[], '8MPY67', true, '2026-10-22T00:00:00.000Z'),
  ('773779cd-8ac7-42aa-89ba-fe4381b3899e', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Isabel Torres', 'isabel.torres99@industriasdelta.com', 'Talento Humano', array['Voluntariado']::text[], 'V8C4AM', true, '2026-10-22T00:00:00.000Z'),
  ('3e83790c-a32e-40c5-83bf-010f1743014c', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Eduardo Castillo', 'eduardo.castillo101@industriasdelta.com', 'Talento Humano', array['Voluntariado','Arte y cultura','Familia']::text[], 'Q4AFF5', false, '2026-10-22T00:00:00.000Z'),
  ('7dc31316-86b7-44db-85d5-2d11c85727d0', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'María Castillo', 'maria.castillo102@industriasdelta.com', 'Tecnología', array['Formación']::text[], 'X4R6UD', true, '2026-10-22T00:00:00.000Z'),
  ('288c8aa9-10c7-4ab0-8baf-b1bf84a55b8e', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Diego Rojas', 'diego.rojas105@industriasdelta.com', 'Tecnología', array['Voluntariado','Familia']::text[], '3GRDK7', true, '2026-10-22T00:00:00.000Z'),
  ('a26606a7-bac3-44e4-824c-a742d29be9b8', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Rodrigo Rodríguez', 'rodrigo.rodriguez106@industriasdelta.com', 'Tecnología', array['Formación']::text[], 'QF4W5J', true, '2026-10-22T00:00:00.000Z'),
  ('1b6a0956-40de-4d82-852d-355753dd21be', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Carlos Mendoza', 'carlos.mendoza108@industriasdelta.com', 'Tecnología', array['Bienestar']::text[], 'EXYFHE', true, '2026-10-22T00:00:00.000Z'),
  ('6d1e7fe0-09fa-4166-8b15-478331ef65f4', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Mariana Ramírez', 'mariana.ramirez109@industriasdelta.com', 'Tecnología', array['Bienestar','Formación','Voluntariado','Familia']::text[], 'M3C4B4', true, '2026-10-22T00:00:00.000Z'),
  ('15ce86f3-9b73-4ef8-8da9-06e079c15f3b', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Natalia Silva', 'natalia.silva110@industriasdelta.com', 'Tecnología', array['Deporte','Voluntariado']::text[], 'FSXDFG', true, '2026-10-22T00:00:00.000Z'),
  ('c3074d44-2bb8-46f5-87a6-27917e4db6f7', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Carolina Gutiérrez', 'carolina.gutierrez111@industriasdelta.com', 'Tecnología', array['Deporte','Celebraciones','Voluntariado','Familia']::text[], '9STJFM', true, '2026-10-22T00:00:00.000Z'),
  ('46c792aa-5695-4eb7-8d2d-7ffd0990c9bf', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Carlos Castillo', 'carlos.castillo6@industriasdelta.com', 'Producción', array['Bienestar','Familia']::text[], 'LFJNCK', false, '2026-10-23T00:00:00.000Z'),
  ('700d7fff-20bd-4f8f-86b2-43bbc86748dd', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Sofía Romero', 'sofia.romero19@industriasdelta.com', 'Producción', array['Voluntariado']::text[], 'TSK7WR', true, '2026-10-23T00:00:00.000Z'),
  ('150e7280-8133-4388-8222-eacfe83d8ea4', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Carlos Rodríguez', 'carlos.rodriguez23@industriasdelta.com', 'Producción', array['Deporte','Celebraciones','Voluntariado','Familia']::text[], 'A4QD7T', false, '2026-10-23T00:00:00.000Z'),
  ('82946d86-1773-4366-877d-7ca1cb24d3dd', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Héctor Medina', 'hector.medina40@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], 'D7SF5R', true, '2026-10-23T00:00:00.000Z'),
  ('c0cf2402-8eee-49e1-891e-a789d1a58d6d', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Rodrigo Gutiérrez', 'rodrigo.gutierrez43@industriasdelta.com', 'Mantenimiento', array['Deporte']::text[], 'XR5LBG', false, '2026-10-23T00:00:00.000Z'),
  ('c7afe853-02d5-4172-8a73-97fe6a5f8aab', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Adriana Torres', 'adriana.torres49@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Familia']::text[], '7TP4MB', false, '2026-10-23T00:00:00.000Z'),
  ('93f1a7e0-9662-4f47-8bad-9767cf41226c', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Diego González', 'diego.gonzalez51@industriasdelta.com', 'Logística', array['Bienestar','Celebraciones','Voluntariado','Familia']::text[], 'JKPFWQ', true, '2026-10-23T00:00:00.000Z'),
  ('b071f518-76f3-4f8a-89c5-778532c07549', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Eduardo Rodríguez', 'eduardo.rodriguez55@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Familia']::text[], 'GQJRK3', true, '2026-10-23T00:00:00.000Z'),
  ('4fc4dabc-40ce-4717-8d1e-abd228d6b55e', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'José Gutiérrez', 'jose.gutierrez62@industriasdelta.com', 'Logística', array['Deporte','Voluntariado']::text[], '9RTYTF', true, '2026-10-23T00:00:00.000Z'),
  ('2a95a007-4f11-43ab-8e0e-db00e742b9e7', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Manuel Silva', 'manuel.silva65@industriasdelta.com', 'Administración', array['Celebraciones','Familia']::text[], 'JXZH6H', false, '2026-10-23T00:00:00.000Z'),
  ('a18e4012-777a-4f94-8773-825145283237', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Carolina Ramírez', 'carolina.ramirez67@industriasdelta.com', 'Administración', array['Deporte','Familia']::text[], 'UXS4PB', true, '2026-10-23T00:00:00.000Z'),
  ('5c353cbf-8691-4e51-8dd1-7ed09202eedb', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Mariana Rodríguez', 'mariana.rodriguez72@industriasdelta.com', 'Administración', array['Celebraciones','Voluntariado']::text[], '8MY6SG', true, '2026-10-23T00:00:00.000Z'),
  ('5f43091d-6c94-4663-82c1-ca6ea316d140', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Patricia Torres', 'patricia.torres75@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'T2BC8Y', true, '2026-10-23T00:00:00.000Z'),
  ('31cdeae9-c263-40db-8665-c8324217a2ce', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Verónica Silva', 'veronica.silva76@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'ZMN5QU', true, '2026-10-23T00:00:00.000Z'),
  ('484b8bcd-6635-4110-81a0-87216a225839', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Luis García', 'luis.garcia79@industriasdelta.com', 'Ventas', array['Voluntariado','Familia']::text[], '94Y5WY', false, '2026-10-23T00:00:00.000Z'),
  ('eb506914-ac78-4f37-80b2-fb0544d3b04d', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Isabel Vargas', 'isabel.vargas84@industriasdelta.com', 'Ventas', array['Familia']::text[], '5ZRU5Y', true, '2026-10-23T00:00:00.000Z'),
  ('fb2f5fd0-45a7-4b40-8e02-744845f7928e', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Alejandro Pérez', 'alejandro.perez86@industriasdelta.com', 'Ventas', array['Formación','Celebraciones','Familia']::text[], 'BN7NEZ', true, '2026-10-23T00:00:00.000Z'),
  ('e7d960f1-25e8-4c17-841a-dbbc74630219', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Andrea González', 'andrea.gonzalez90@industriasdelta.com', 'Ventas', array['Bienestar','Arte y cultura']::text[], 'Y9C66M', true, '2026-10-23T00:00:00.000Z'),
  ('bb61f90b-e80c-4a7e-8edb-89fa29579cd7', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Isabel Torres', 'isabel.torres99@industriasdelta.com', 'Talento Humano', array['Voluntariado']::text[], 'J9VCMF', true, '2026-10-23T00:00:00.000Z'),
  ('b8264ae5-cf23-4833-8530-1ee6fbf0a1b4', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Natalia González', 'natalia.gonzalez103@industriasdelta.com', 'Tecnología', array['Deporte','Arte y cultura']::text[], 'JVYM7Y', true, '2026-10-23T00:00:00.000Z'),
  ('4d6dbe77-6340-43bb-80d1-715709484014', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Diego Rojas', 'diego.rojas105@industriasdelta.com', 'Tecnología', array['Voluntariado','Familia']::text[], 'PUAZYA', true, '2026-10-23T00:00:00.000Z'),
  ('6cac8e9c-2767-4b65-8488-51e5c0d5b0eb', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Laura Pérez', 'laura.perez1@industriasdelta.com', 'Producción', array['Deporte','Formación','Familia']::text[], 'RXXTCM', false, '2026-10-31T00:00:00.000Z'),
  ('73a096da-cd0a-4d8a-8393-b2fda65e8d4e', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'José Rojas', 'jose.rojas4@industriasdelta.com', 'Producción', array['Deporte','Formación','Voluntariado']::text[], 'DEUBHE', false, '2026-10-31T00:00:00.000Z'),
  ('e8720599-8e3c-4d6e-8fcd-c825ebccf0ef', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Carlos Castillo', 'carlos.castillo6@industriasdelta.com', 'Producción', array['Bienestar','Familia']::text[], '5KU5NX', true, '2026-10-31T00:00:00.000Z'),
  ('42406d8b-ff24-4506-896f-da1db54d83cf', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Carlos García', 'carlos.garcia8@industriasdelta.com', 'Producción', array['Celebraciones']::text[], 'J2T555', false, '2026-10-31T00:00:00.000Z'),
  ('7e8e120b-28a1-4a9c-891b-d9b9a0af75b9', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Mariana Silva', 'mariana.silva9@industriasdelta.com', 'Producción', array['Celebraciones','Arte y cultura','Familia']::text[], 'FP2SA8', true, '2026-10-31T00:00:00.000Z'),
  ('be516658-1adc-4332-8823-42881fae67b5', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Sofía Vargas', 'sofia.vargas11@industriasdelta.com', 'Producción', array['Voluntariado']::text[], 'WMKCTD', true, '2026-10-31T00:00:00.000Z'),
  ('4dd5cc2f-98a5-4883-8754-891c0f55ceed', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Óscar Morales', 'oscar.morales13@industriasdelta.com', 'Producción', array['Voluntariado']::text[], 'YND6B9', true, '2026-10-31T00:00:00.000Z'),
  ('271006b6-9fac-45c2-8105-c83d27196c36', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Mariana Ramírez', 'mariana.ramirez14@industriasdelta.com', 'Producción', array['Bienestar','Formación']::text[], 'B386EX', true, '2026-10-31T00:00:00.000Z'),
  ('f860ae5a-ebef-4af3-8c7b-46322877ec5a', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Alejandro Ramírez', 'alejandro.ramirez15@industriasdelta.com', 'Producción', array['Deporte','Voluntariado']::text[], 'E3NWEY', false, '2026-10-31T00:00:00.000Z'),
  ('4538cc98-dc0a-4ef3-8148-ca0fa1e66e31', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Mariana Mendoza', 'mariana.mendoza16@industriasdelta.com', 'Producción', array['Bienestar','Voluntariado']::text[], 'USK3V4', true, '2026-10-31T00:00:00.000Z'),
  ('ee845302-2241-42a2-8b2f-f39077e7230a', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Sofía Romero', 'sofia.romero19@industriasdelta.com', 'Producción', array['Voluntariado']::text[], 'VEMUDT', true, '2026-10-31T00:00:00.000Z'),
  ('9d0be4a1-1fbc-4d0e-84c2-7bfe0274adcc', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Alejandro Rodríguez', 'alejandro.rodriguez20@industriasdelta.com', 'Producción', array['Bienestar','Formación','Familia']::text[], 'PV3CZ5', true, '2026-10-31T00:00:00.000Z'),
  ('8f822060-2012-46ae-82f0-789741bc06cb', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Carlos Rodríguez', 'carlos.rodriguez23@industriasdelta.com', 'Producción', array['Deporte','Celebraciones','Voluntariado','Familia']::text[], 'P7SLL3', true, '2026-10-31T00:00:00.000Z'),
  ('d3f442e6-cafd-445d-8af2-1e46b5269858', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Mariana Rodríguez', 'mariana.rodriguez25@industriasdelta.com', 'Producción', array['Deporte','Formación']::text[], 'PLKR5M', true, '2026-10-31T00:00:00.000Z'),
  ('a3a15dc9-1bfe-4d26-819d-3b5d7f55396b', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Eduardo Mendoza', 'eduardo.mendoza26@industriasdelta.com', 'Producción', array['Formación','Celebraciones','Voluntariado']::text[], 'WWK87V', true, '2026-10-31T00:00:00.000Z'),
  ('2c8572ad-a3b8-4ece-8329-14e63a4dc408', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Rosa González', 'rosa.gonzalez35@industriasdelta.com', 'Mantenimiento', array['Formación']::text[], '5T2G3Y', true, '2026-10-31T00:00:00.000Z'),
  ('9c04d12b-a6e2-40b3-8fbe-371b573da88b', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Gustavo Medina', 'gustavo.medina38@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Voluntariado','Arte y cultura']::text[], 'ASL685', true, '2026-10-31T00:00:00.000Z'),
  ('b97c264e-a37b-413b-8802-a94b0751b9bc', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Luis Morales', 'luis.morales45@industriasdelta.com', 'Mantenimiento', array['Bienestar','Arte y cultura']::text[], '28XWML', true, '2026-10-31T00:00:00.000Z'),
  ('54da9099-95a0-4cb4-8861-b4fd26bcd96f', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Diego Martínez', 'diego.martinez47@industriasdelta.com', 'Mantenimiento', array['Deporte','Celebraciones','Arte y cultura','Familia']::text[], 'N6MKJF', true, '2026-10-31T00:00:00.000Z'),
  ('f43d105a-d0c0-477b-8b26-bd94d63a9445', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Adriana Torres', 'adriana.torres49@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Familia']::text[], 'LPYCD6', true, '2026-10-31T00:00:00.000Z'),
  ('552f9b13-f2b1-4fbf-89bc-f1adfdda7493', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'José Rojas', 'jose.rojas50@industriasdelta.com', 'Logística', array['Voluntariado']::text[], '4L4PYB', false, '2026-10-31T00:00:00.000Z'),
  ('cb075faa-4401-4b1c-854d-3ef26f635abe', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Diego González', 'diego.gonzalez51@industriasdelta.com', 'Logística', array['Bienestar','Celebraciones','Voluntariado','Familia']::text[], 'DAJPBP', true, '2026-10-31T00:00:00.000Z'),
  ('72c51bd1-d1f0-4ec3-88f7-574f77ab5ddf', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Diego Ramírez', 'diego.ramirez57@industriasdelta.com', 'Logística', array['Bienestar']::text[], '2VYYHQ', true, '2026-10-31T00:00:00.000Z'),
  ('b4746c28-a645-4d55-8c4f-db5811bfafc7', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'José Gutiérrez', 'jose.gutierrez62@industriasdelta.com', 'Logística', array['Deporte','Voluntariado']::text[], 'ZD4JB4', true, '2026-10-31T00:00:00.000Z'),
  ('e38b8ef5-cb4c-40ce-8c26-5aeaff45973a', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Gustavo García', 'gustavo.garcia64@industriasdelta.com', 'Administración', array['Deporte','Bienestar']::text[], 'JGADUE', true, '2026-10-31T00:00:00.000Z'),
  ('12674f5c-50df-4e9a-8110-7acfd141eeee', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Manuel Silva', 'manuel.silva65@industriasdelta.com', 'Administración', array['Celebraciones','Familia']::text[], 'S7LPSR', false, '2026-10-31T00:00:00.000Z'),
  ('80a36f0e-5433-4b87-8499-54b3f41de2c9', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Daniela Hernández', 'daniela.hernandez66@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'YC9PNQ', false, '2026-10-31T00:00:00.000Z'),
  ('5d553ce9-2100-4daf-8910-802254a58a10', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Mariana Romero', 'mariana.romero69@industriasdelta.com', 'Administración', array['Bienestar','Formación']::text[], 'LC92K4', true, '2026-10-31T00:00:00.000Z'),
  ('4f04e229-3b75-4cf4-86ac-06093b8d095e', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Luis González', 'luis.gonzalez71@industriasdelta.com', 'Administración', array['Deporte','Voluntariado','Familia']::text[], 'SWJU8W', true, '2026-10-31T00:00:00.000Z'),
  ('ed8bc863-b580-43c4-874f-01a23eab7a91', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Mariana Rodríguez', 'mariana.rodriguez72@industriasdelta.com', 'Administración', array['Celebraciones','Voluntariado']::text[], 'YWQK6R', true, '2026-10-31T00:00:00.000Z'),
  ('609fed94-85b6-4bb3-85e2-7539684f41af', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Fernando González', 'fernando.gonzalez73@industriasdelta.com', 'Administración', array['Formación']::text[], 'GMZ3M5', false, '2026-10-31T00:00:00.000Z'),
  ('65558ae2-57bb-495e-8ca7-9ee7a6616b5c', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Patricia Torres', 'patricia.torres75@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'YQMGX4', true, '2026-10-31T00:00:00.000Z'),
  ('db09b330-787d-4ff5-842c-55749c61b131', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Verónica Silva', 'veronica.silva76@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'F2Z4ZH', true, '2026-10-31T00:00:00.000Z'),
  ('e07c7319-e52d-45be-8a78-0b74d75c5121', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Ángel Medina', 'angel.medina77@industriasdelta.com', 'Administración', array['Deporte','Bienestar','Celebraciones','Familia']::text[], '2CSVYA', false, '2026-10-31T00:00:00.000Z'),
  ('31ecb01e-27cf-4d88-8e9a-78d5cabd4b98', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Alejandro Morales', 'alejandro.morales78@industriasdelta.com', 'Ventas', array['Deporte','Celebraciones','Arte y cultura']::text[], '57XFPQ', true, '2026-10-31T00:00:00.000Z'),
  ('785fc946-0ef2-4ac8-8c40-ebb6d48c8608', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Luis García', 'luis.garcia79@industriasdelta.com', 'Ventas', array['Voluntariado','Familia']::text[], 'PQCHDX', true, '2026-10-31T00:00:00.000Z'),
  ('9a634d0f-2b8b-4c12-8ebf-d65ef7faef3a', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Valentina Mendoza', 'valentina.mendoza80@industriasdelta.com', 'Ventas', array['Bienestar','Familia']::text[], 'HJJDGE', true, '2026-10-31T00:00:00.000Z'),
  ('862530bf-c14c-4117-8538-f6d9ec5d8086', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Rosa Medina', 'rosa.medina81@industriasdelta.com', 'Ventas', array['Celebraciones','Arte y cultura','Familia']::text[], 'FMJ5LF', false, '2026-10-31T00:00:00.000Z'),
  ('e1d37024-0f46-41eb-8654-065b896a78a2', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'María López', 'maria.lopez83@industriasdelta.com', 'Ventas', array['Arte y cultura']::text[], '8KSVLN', true, '2026-10-31T00:00:00.000Z'),
  ('5d9ffdd7-c199-4ab8-806a-c28816ec1e9d', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Javier Rodríguez', 'javier.rodriguez85@industriasdelta.com', 'Ventas', array['Bienestar','Celebraciones','Voluntariado','Arte y cultura']::text[], 'MUUAFA', true, '2026-10-31T00:00:00.000Z'),
  ('c317a25b-080d-4b84-8f26-fd821c7d837b', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Alejandro Pérez', 'alejandro.perez86@industriasdelta.com', 'Ventas', array['Formación','Celebraciones','Familia']::text[], 'WKR5PA', true, '2026-10-31T00:00:00.000Z'),
  ('b5aeeeca-08e0-4629-8c2c-4932d5c8ecc3', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Ricardo Mendoza', 'ricardo.mendoza87@industriasdelta.com', 'Ventas', array['Celebraciones']::text[], 'Z2HHB8', true, '2026-10-31T00:00:00.000Z'),
  ('8df30a82-19bb-4412-80ce-a9ff7cfceb2f', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Jesús Ramírez', 'jesus.ramirez88@industriasdelta.com', 'Ventas', array['Bienestar']::text[], '72VAL7', true, '2026-10-31T00:00:00.000Z'),
  ('6e27ea2f-51c3-4f77-8435-ad6210c82888', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Jesús García', 'jesus.garcia89@industriasdelta.com', 'Ventas', array['Familia']::text[], '55UUVD', true, '2026-10-31T00:00:00.000Z'),
  ('085746bf-725d-4b7d-8056-52d12c6d3d3d', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Andrea González', 'andrea.gonzalez90@industriasdelta.com', 'Ventas', array['Bienestar','Arte y cultura']::text[], 'WGHR4F', true, '2026-10-31T00:00:00.000Z'),
  ('caa57db5-b348-4596-81be-474d14e90211', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Valentina Mendoza', 'valentina.mendoza92@industriasdelta.com', 'Ventas', array['Deporte']::text[], '9FTJAK', true, '2026-10-31T00:00:00.000Z'),
  ('37e8e6a2-1428-4a42-81f9-6b034a8aad27', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Patricia Rodríguez', 'patricia.rodriguez94@industriasdelta.com', 'Talento Humano', array['Bienestar']::text[], '9CFYJR', true, '2026-10-31T00:00:00.000Z'),
  ('f14f0f42-8805-4097-8a5e-ce779abfd698', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Ricardo Morales', 'ricardo.morales95@industriasdelta.com', 'Talento Humano', array['Formación','Voluntariado']::text[], 'M4S5SV', true, '2026-10-31T00:00:00.000Z'),
  ('c92e0175-c439-4b95-827f-a381d1d8aa6f', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Manuel García', 'manuel.garcia96@industriasdelta.com', 'Talento Humano', array['Deporte','Formación','Celebraciones']::text[], '62ZZ3G', true, '2026-10-31T00:00:00.000Z'),
  ('066dd56e-f05e-452a-871c-b3f9bf1cd38d', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Natalia Rojas', 'natalia.rojas97@industriasdelta.com', 'Talento Humano', array['Formación','Voluntariado']::text[], '7JPSXZ', true, '2026-10-31T00:00:00.000Z'),
  ('4a73a207-2191-44fe-844c-81d50ddd8e4e', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Gabriela Silva', 'gabriela.silva98@industriasdelta.com', 'Talento Humano', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], '3FVGC7', true, '2026-10-31T00:00:00.000Z'),
  ('d9619d48-f4d9-47ee-808a-e68b7701696b', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Isabel Torres', 'isabel.torres99@industriasdelta.com', 'Talento Humano', array['Voluntariado']::text[], '32R894', false, '2026-10-31T00:00:00.000Z'),
  ('dd0c5fdf-c6bb-47a3-8aa5-5f549f381b19', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Eduardo Castillo', 'eduardo.castillo101@industriasdelta.com', 'Talento Humano', array['Voluntariado','Arte y cultura','Familia']::text[], 'WFQZKZ', true, '2026-10-31T00:00:00.000Z'),
  ('520482d6-0478-4f8a-8855-f4097ff2f15a', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'María Castillo', 'maria.castillo102@industriasdelta.com', 'Tecnología', array['Formación']::text[], '9NHLA2', true, '2026-10-31T00:00:00.000Z'),
  ('870e9bc9-a84a-4e41-8c84-eb5bc17fba30', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Pedro González', 'pedro.gonzalez107@industriasdelta.com', 'Tecnología', array['Deporte','Bienestar','Familia']::text[], '92S3MQ', true, '2026-10-31T00:00:00.000Z'),
  ('1150115c-4db3-4bbb-8534-8651d1f0a87d', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Carlos Mendoza', 'carlos.mendoza108@industriasdelta.com', 'Tecnología', array['Bienestar']::text[], '4AJ6X5', true, '2026-10-31T00:00:00.000Z'),
  ('c0dbc8ce-b576-4a39-8926-ee74db10c2b5', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Mariana Ramírez', 'mariana.ramirez109@industriasdelta.com', 'Tecnología', array['Bienestar','Formación','Voluntariado','Familia']::text[], 'YY4HHS', false, '2026-10-31T00:00:00.000Z'),
  ('098b1e76-235f-4a2f-88f9-9d896fba8552', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Natalia Silva', 'natalia.silva110@industriasdelta.com', 'Tecnología', array['Deporte','Voluntariado']::text[], 'Z4TCGB', false, '2026-10-31T00:00:00.000Z'),
  ('562cf7c2-0b94-4995-89ce-b8ad28d89232', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Carolina Gutiérrez', 'carolina.gutierrez111@industriasdelta.com', 'Tecnología', array['Deporte','Celebraciones','Voluntariado','Familia']::text[], '3MZWE7', true, '2026-10-31T00:00:00.000Z'),
  ('b09bc0ab-62bf-4906-8f89-a93c8e2c1d02', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Natalia García', 'natalia.garcia3@industriasdelta.com', 'Producción', array['Formación','Celebraciones','Arte y cultura','Familia']::text[], '9EPTC9', true, '2026-11-05T00:00:00.000Z'),
  ('51c5c6c1-f810-44ef-8a15-5b92d0c808c0', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Carlos Castillo', 'carlos.castillo6@industriasdelta.com', 'Producción', array['Bienestar','Familia']::text[], 'T2SBDK', true, '2026-11-05T00:00:00.000Z'),
  ('dfa3a301-0372-4c39-834b-81252584fd40', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Miguel Rodríguez', 'miguel.rodriguez7@industriasdelta.com', 'Producción', array['Celebraciones','Voluntariado']::text[], 'HJDSTP', true, '2026-11-05T00:00:00.000Z'),
  ('c44c59e4-5ca5-42b6-8f82-3034d6fe4d3e', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Carlos Rojas', 'carlos.rojas10@industriasdelta.com', 'Producción', array['Deporte','Celebraciones']::text[], '4HV39A', true, '2026-11-05T00:00:00.000Z'),
  ('4ebe3cb1-0ab0-4037-86c5-ec53773d552b', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Óscar Morales', 'oscar.morales13@industriasdelta.com', 'Producción', array['Voluntariado']::text[], '3BDTQ3', true, '2026-11-05T00:00:00.000Z'),
  ('d5b791ed-9bac-478b-8cb4-22bcbdb25328', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Mariana Ramírez', 'mariana.ramirez14@industriasdelta.com', 'Producción', array['Bienestar','Formación']::text[], 'ASQFR3', true, '2026-11-05T00:00:00.000Z'),
  ('e17fc449-28b7-45ae-8926-695c7a6cb1f3', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Carlos Rodríguez', 'carlos.rodriguez23@industriasdelta.com', 'Producción', array['Deporte','Celebraciones','Voluntariado','Familia']::text[], 'W9XPPK', true, '2026-11-05T00:00:00.000Z'),
  ('3a86e9b7-82a6-49b9-8019-99ef8df37963', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Pedro Suárez', 'pedro.suarez24@industriasdelta.com', 'Producción', array['Familia']::text[], 'SWZ86C', true, '2026-11-05T00:00:00.000Z'),
  ('fedf7be6-b45c-44b5-84c8-00e42de85c20', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Adriana Silva', 'adriana.silva27@industriasdelta.com', 'Producción', array['Deporte','Familia']::text[], 'UXFYJA', true, '2026-11-05T00:00:00.000Z'),
  ('98433267-938e-4f20-878c-ba72f263f7f2', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Daniela Díaz', 'daniela.diaz28@industriasdelta.com', 'Producción', array['Deporte','Voluntariado']::text[], 'B4G79U', true, '2026-11-05T00:00:00.000Z'),
  ('e62f2fc8-94b5-46b4-8689-94f7d6916b7c', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Elena Mendoza', 'elena.mendoza33@industriasdelta.com', 'Producción', array['Formación','Celebraciones','Familia']::text[], 'PTNS3N', true, '2026-11-05T00:00:00.000Z'),
  ('8b88320a-5fb7-4a6d-8735-5d0bc0ab61ef', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Rosa González', 'rosa.gonzalez35@industriasdelta.com', 'Mantenimiento', array['Formación']::text[], 'Y2DGQW', true, '2026-11-05T00:00:00.000Z'),
  ('8dc23c75-5984-486e-8b5f-4beda336af04', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Manuel Vargas', 'manuel.vargas37@industriasdelta.com', 'Mantenimiento', array['Deporte','Bienestar','Formación','Voluntariado']::text[], '9DQUGK', true, '2026-11-05T00:00:00.000Z'),
  ('773c0957-2644-4388-8a17-d1f3f30211d4', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Héctor Medina', 'hector.medina40@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], '428ELR', true, '2026-11-05T00:00:00.000Z'),
  ('fd2e0565-156f-4377-8e9f-2bd530ddde59', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Valentina Hernández', 'valentina.hernandez41@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Familia']::text[], '9K6F5W', true, '2026-11-05T00:00:00.000Z'),
  ('86045674-ebcb-466b-8989-b1f16315997d', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Luis Morales', 'luis.morales45@industriasdelta.com', 'Mantenimiento', array['Bienestar','Arte y cultura']::text[], '8QMBWG', true, '2026-11-05T00:00:00.000Z'),
  ('4e6db70b-bfe1-4cf7-877a-ebfb924fa740', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Diego Martínez', 'diego.martinez47@industriasdelta.com', 'Mantenimiento', array['Deporte','Celebraciones','Arte y cultura','Familia']::text[], 'ZG9YGM', true, '2026-11-05T00:00:00.000Z'),
  ('ffd80d81-b6cb-4002-8615-66a6eb4e86a6', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Valentina Ramírez', 'valentina.ramirez48@industriasdelta.com', 'Logística', array['Voluntariado','Arte y cultura']::text[], 'U8DKF6', true, '2026-11-05T00:00:00.000Z'),
  ('f11b6f84-6716-42fb-8e9e-b25270ede143', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Diego González', 'diego.gonzalez51@industriasdelta.com', 'Logística', array['Bienestar','Celebraciones','Voluntariado','Familia']::text[], 'ANTCGR', true, '2026-11-05T00:00:00.000Z'),
  ('e7c2faeb-7c11-4792-8cf3-42af5d61de6b', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Diego Ramírez', 'diego.ramirez57@industriasdelta.com', 'Logística', array['Bienestar']::text[], 'ZGUDHH', false, '2026-11-05T00:00:00.000Z'),
  ('58d1a522-cc98-469a-863e-1ac6811b95aa', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Javier Castillo', 'javier.castillo61@industriasdelta.com', 'Logística', array['Bienestar','Arte y cultura','Familia']::text[], '8JQ8WJ', true, '2026-11-05T00:00:00.000Z'),
  ('e1cbab18-6451-482c-8832-b509e9cfd01a', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'José Gutiérrez', 'jose.gutierrez62@industriasdelta.com', 'Logística', array['Deporte','Voluntariado']::text[], 'YAWPLW', true, '2026-11-05T00:00:00.000Z'),
  ('b525256d-814c-429f-8f61-a68a84140450', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Gabriela Morales', 'gabriela.morales63@industriasdelta.com', 'Logística', array['Celebraciones']::text[], 'Z8ZG65', true, '2026-11-05T00:00:00.000Z'),
  ('a606491c-3d55-4307-8fdc-f56fe7a41649', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Gustavo García', 'gustavo.garcia64@industriasdelta.com', 'Administración', array['Deporte','Bienestar']::text[], 'G5TCFL', true, '2026-11-05T00:00:00.000Z'),
  ('6d71a62b-6e15-4e79-878a-00d4e6f2d01b', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Manuel Silva', 'manuel.silva65@industriasdelta.com', 'Administración', array['Celebraciones','Familia']::text[], 'BXV2KY', true, '2026-11-05T00:00:00.000Z'),
  ('d45117f8-ca3f-4695-88e7-34e34979fa8d', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'María Torres', 'maria.torres68@industriasdelta.com', 'Administración', array['Bienestar','Voluntariado','Arte y cultura','Familia']::text[], 'Z3E2KD', true, '2026-11-05T00:00:00.000Z'),
  ('f49603eb-63c0-4cd9-8a21-f8e22c3a90f4', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Mariana Romero', 'mariana.romero69@industriasdelta.com', 'Administración', array['Bienestar','Formación']::text[], 'XWTQLM', false, '2026-11-05T00:00:00.000Z'),
  ('c931ec0f-f9d0-4593-8ba0-6d0a76b7fae1', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Luis González', 'luis.gonzalez71@industriasdelta.com', 'Administración', array['Deporte','Voluntariado','Familia']::text[], '87VLZ4', false, '2026-11-05T00:00:00.000Z'),
  ('c13e7dac-7f8a-413d-8dff-8e9c14afed4c', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Verónica Silva', 'veronica.silva76@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'YJGNDH', true, '2026-11-05T00:00:00.000Z'),
  ('b5660d16-7691-40f0-86e3-c17c0812abf4', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Rosa Medina', 'rosa.medina81@industriasdelta.com', 'Ventas', array['Celebraciones','Arte y cultura','Familia']::text[], 'EM5C96', true, '2026-11-05T00:00:00.000Z'),
  ('f1519fa4-6fbc-408a-8f91-5215778f9253', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'María López', 'maria.lopez83@industriasdelta.com', 'Ventas', array['Arte y cultura']::text[], 'V2BK73', true, '2026-11-05T00:00:00.000Z'),
  ('d5b95bf0-2b9a-406c-806d-ba03ba287fab', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Isabel Vargas', 'isabel.vargas84@industriasdelta.com', 'Ventas', array['Familia']::text[], 'R4PD36', true, '2026-11-05T00:00:00.000Z'),
  ('05462823-1a64-4bb7-8351-f60ac8c36d20', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Valentina Mendoza', 'valentina.mendoza92@industriasdelta.com', 'Ventas', array['Deporte']::text[], '9WHX2P', true, '2026-11-05T00:00:00.000Z'),
  ('a2428c2e-784e-416e-807d-b476edfe01c0', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Adriana Castillo', 'adriana.castillo93@industriasdelta.com', 'Ventas', array['Formación','Celebraciones']::text[], 'AWHDUF', true, '2026-11-05T00:00:00.000Z'),
  ('081eaf0f-c00c-4956-8b01-46a6da7a6836', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Patricia Rodríguez', 'patricia.rodriguez94@industriasdelta.com', 'Talento Humano', array['Bienestar']::text[], '9DKDW9', true, '2026-11-05T00:00:00.000Z'),
  ('eb3dd6d4-992c-4886-83d5-d27a4fa63290', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Ricardo Morales', 'ricardo.morales95@industriasdelta.com', 'Talento Humano', array['Formación','Voluntariado']::text[], 'B2WXSS', true, '2026-11-05T00:00:00.000Z'),
  ('986261a3-0105-4a9e-86ad-116513b12e37', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Natalia Rojas', 'natalia.rojas97@industriasdelta.com', 'Talento Humano', array['Formación','Voluntariado']::text[], '7ECBMF', true, '2026-11-05T00:00:00.000Z'),
  ('42f9666c-8d66-40e3-81c2-907df0707bea', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Gabriela Silva', 'gabriela.silva98@industriasdelta.com', 'Talento Humano', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], 'PBLCG2', true, '2026-11-05T00:00:00.000Z'),
  ('1df4607f-524f-490a-83ba-362e468f2857', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Ricardo López', 'ricardo.lopez100@industriasdelta.com', 'Talento Humano', array['Celebraciones']::text[], 'U8RNXS', true, '2026-11-05T00:00:00.000Z'),
  ('c80f0ca8-db26-4f9f-8e79-9ac6cb45f039', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Carlos Castillo', 'carlos.castillo104@industriasdelta.com', 'Tecnología', array['Celebraciones','Voluntariado','Familia']::text[], 'TLNZAW', true, '2026-11-05T00:00:00.000Z'),
  ('9cd5320b-819a-469f-87e9-2aafa6744158', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Rodrigo Rodríguez', 'rodrigo.rodriguez106@industriasdelta.com', 'Tecnología', array['Formación']::text[], 'W4REE2', true, '2026-11-05T00:00:00.000Z'),
  ('66bf5977-3025-4020-8965-bbb68601f46f', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Pedro González', 'pedro.gonzalez107@industriasdelta.com', 'Tecnología', array['Deporte','Bienestar','Familia']::text[], '8JFPM7', true, '2026-11-05T00:00:00.000Z'),
  ('128a1174-6dad-4b4c-88d4-1ab74ae5df4c', '71c9aad5-76de-46b4-8c74-5912afd91040', 'José Rojas', 'jose.rojas4@industriasdelta.com', 'Producción', array['Deporte','Formación','Voluntariado']::text[], 'CXPZS3', true, '2026-11-06T00:00:00.000Z'),
  ('fbf568a8-6239-49a2-8e80-3863ee3dc87c', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Héctor Martínez', 'hector.martinez21@industriasdelta.com', 'Producción', array['Deporte','Bienestar','Formación','Familia']::text[], '9MEALE', false, '2026-11-06T00:00:00.000Z'),
  ('e49c154c-f996-4b06-882f-134900b5b687', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Pedro Suárez', 'pedro.suarez24@industriasdelta.com', 'Producción', array['Familia']::text[], 'RW6ACP', false, '2026-11-06T00:00:00.000Z'),
  ('8c620699-a4c7-4976-8622-78fa8cdf82ed', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Lucía Romero', 'lucia.romero29@industriasdelta.com', 'Producción', array['Deporte','Formación','Arte y cultura']::text[], '95VVPB', true, '2026-11-06T00:00:00.000Z'),
  ('3c09f29d-a506-48c4-853a-d00a172c1db1', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Carolina González', 'carolina.gonzalez36@industriasdelta.com', 'Mantenimiento', array['Bienestar','Formación','Celebraciones','Voluntariado','Familia']::text[], 'NBY6SE', false, '2026-11-06T00:00:00.000Z'),
  ('380c4c52-adf0-49da-80c9-ada0ba91f0d4', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Héctor Medina', 'hector.medina40@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], 'U2B3LG', false, '2026-11-06T00:00:00.000Z'),
  ('76303f1d-73fb-43b4-8a84-86513e60b14b', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Valentina Hernández', 'valentina.hernandez41@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Familia']::text[], '7SHAJQ', true, '2026-11-06T00:00:00.000Z'),
  ('1f6217d0-6e18-4d35-8991-9bae55267cc0', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Alejandro Hernández', 'alejandro.hernandez44@industriasdelta.com', 'Mantenimiento', array['Deporte','Bienestar','Formación','Voluntariado']::text[], 'VEHDEV', false, '2026-11-06T00:00:00.000Z'),
  ('aa030c38-524e-4a3d-8a66-0a71cb6c1ef8', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Diego Martínez', 'diego.martinez47@industriasdelta.com', 'Mantenimiento', array['Deporte','Celebraciones','Arte y cultura','Familia']::text[], '5EDLQ2', false, '2026-11-06T00:00:00.000Z'),
  ('e2b5d627-ab4b-4bf6-8a5e-51283a2744ae', '71c9aad5-76de-46b4-8c74-5912afd91040', 'José Rojas', 'jose.rojas50@industriasdelta.com', 'Logística', array['Voluntariado']::text[], '2J7J3B', true, '2026-11-06T00:00:00.000Z'),
  ('7ec45b06-d83d-448b-8036-cc6d45883cae', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Diego González', 'diego.gonzalez51@industriasdelta.com', 'Logística', array['Bienestar','Celebraciones','Voluntariado','Familia']::text[], 'T3H5G3', true, '2026-11-06T00:00:00.000Z'),
  ('bb89d377-e84c-4e18-8256-e10b63540a08', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Víctor Hernández', 'victor.hernandez52@industriasdelta.com', 'Logística', array['Familia']::text[], 'K9PGNH', true, '2026-11-06T00:00:00.000Z'),
  ('96e06f49-8583-4691-8804-c8301a855f13', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Gabriela Castillo', 'gabriela.castillo54@industriasdelta.com', 'Logística', array['Celebraciones','Arte y cultura']::text[], 'BEA6G8', true, '2026-11-06T00:00:00.000Z'),
  ('3416a3aa-d825-45b5-8cfe-93866657406e', '71c9aad5-76de-46b4-8c74-5912afd91040', 'José Gutiérrez', 'jose.gutierrez62@industriasdelta.com', 'Logística', array['Deporte','Voluntariado']::text[], 'JGAM8H', true, '2026-11-06T00:00:00.000Z'),
  ('5f4bee3e-3625-457e-8aee-3cab7f196986', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Gabriela Morales', 'gabriela.morales63@industriasdelta.com', 'Logística', array['Celebraciones']::text[], '5BFF62', true, '2026-11-06T00:00:00.000Z'),
  ('cfb7ac47-9963-4f53-8c21-03d0f5203b77', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Manuel Silva', 'manuel.silva65@industriasdelta.com', 'Administración', array['Celebraciones','Familia']::text[], 'HJUP2F', true, '2026-11-06T00:00:00.000Z'),
  ('f76d2539-6acb-4e3a-8403-1b492ba89255', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Daniela Hernández', 'daniela.hernandez66@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'C5Q9QC', true, '2026-11-06T00:00:00.000Z'),
  ('53b7a388-1401-48a5-84a9-cb4df1bdcfac', '71c9aad5-76de-46b4-8c74-5912afd91040', 'María Torres', 'maria.torres68@industriasdelta.com', 'Administración', array['Bienestar','Voluntariado','Arte y cultura','Familia']::text[], 'XGWN4X', false, '2026-11-06T00:00:00.000Z'),
  ('7cf7d941-b299-4082-8f4b-75f994cbddca', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Mariana Romero', 'mariana.romero69@industriasdelta.com', 'Administración', array['Bienestar','Formación']::text[], 'XZEVU7', true, '2026-11-06T00:00:00.000Z'),
  ('796c2767-ca3b-488b-8832-30bfe8103612', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Sofía Rojas', 'sofia.rojas70@industriasdelta.com', 'Administración', array['Deporte','Arte y cultura']::text[], 'TBDFX2', false, '2026-11-06T00:00:00.000Z'),
  ('32cefa11-151a-4853-8b5a-55a4d1615f49', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Mariana Rodríguez', 'mariana.rodriguez72@industriasdelta.com', 'Administración', array['Celebraciones','Voluntariado']::text[], 'FMSTUP', false, '2026-11-06T00:00:00.000Z'),
  ('3b21fa7b-2742-454c-8d6f-66943ce7d85e', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Fernando González', 'fernando.gonzalez73@industriasdelta.com', 'Administración', array['Formación']::text[], 'QPVBKQ', true, '2026-11-06T00:00:00.000Z'),
  ('232eab57-9e04-4849-8568-326df931def2', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Ángel Rodríguez', 'angel.rodriguez74@industriasdelta.com', 'Administración', array['Bienestar']::text[], 'NTHWAA', true, '2026-11-06T00:00:00.000Z'),
  ('9e48ffbe-6e9f-43ba-8891-5fe44b455e69', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Alejandro Morales', 'alejandro.morales78@industriasdelta.com', 'Ventas', array['Deporte','Celebraciones','Arte y cultura']::text[], 'VSCYTJ', true, '2026-11-06T00:00:00.000Z'),
  ('de4d73f9-6097-45eb-80ce-b816f9e1ea77', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Valentina Mendoza', 'valentina.mendoza80@industriasdelta.com', 'Ventas', array['Bienestar','Familia']::text[], 'DBEW5E', false, '2026-11-06T00:00:00.000Z'),
  ('7c44f903-a290-4a5f-8d0d-4bb547a11bf2', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Rosa Medina', 'rosa.medina81@industriasdelta.com', 'Ventas', array['Celebraciones','Arte y cultura','Familia']::text[], 'PCJ5E9', true, '2026-11-06T00:00:00.000Z'),
  ('3f9058a6-1d43-4bf8-8cbd-7d0c707fa579', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Andrea González', 'andrea.gonzalez90@industriasdelta.com', 'Ventas', array['Bienestar','Arte y cultura']::text[], '3R46SF', true, '2026-11-06T00:00:00.000Z'),
  ('16e93b23-cd91-477a-8f2c-83e61bb76865', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Valentina Mendoza', 'valentina.mendoza92@industriasdelta.com', 'Ventas', array['Deporte']::text[], 'PCL46D', true, '2026-11-06T00:00:00.000Z'),
  ('1258e552-03d7-422c-8fa9-fb82347ebad1', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Natalia Rojas', 'natalia.rojas97@industriasdelta.com', 'Talento Humano', array['Formación','Voluntariado']::text[], 'VX3L77', false, '2026-11-06T00:00:00.000Z'),
  ('1865ac04-1fae-43cb-822a-577ddddc39b1', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Gabriela Silva', 'gabriela.silva98@industriasdelta.com', 'Talento Humano', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], 'TFFD64', false, '2026-11-06T00:00:00.000Z'),
  ('3e68a6b5-c12b-44e7-8f46-2342800d07dc', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Diego Rojas', 'diego.rojas105@industriasdelta.com', 'Tecnología', array['Voluntariado','Familia']::text[], 'V8Q6GB', true, '2026-11-06T00:00:00.000Z'),
  ('d14c5532-575a-4cb5-8646-427e1ae46b6d', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Rodrigo Rodríguez', 'rodrigo.rodriguez106@industriasdelta.com', 'Tecnología', array['Formación']::text[], 'PPXJLF', false, '2026-11-06T00:00:00.000Z'),
  ('6b9f609f-791b-40b8-8377-01f5dd15e4d6', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Carlos Mendoza', 'carlos.mendoza108@industriasdelta.com', 'Tecnología', array['Bienestar']::text[], 'MCEF49', false, '2026-11-06T00:00:00.000Z'),
  ('01efc617-0730-4027-8cc3-bccac77a36ff', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Carlos Castillo', 'carlos.castillo6@industriasdelta.com', 'Producción', array['Bienestar','Familia']::text[], 'GUFREX', true, '2026-11-13T00:00:00.000Z'),
  ('5d82cc8b-f2d7-4ad4-8c50-e49886d1b0f8', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Miguel Rodríguez', 'miguel.rodriguez7@industriasdelta.com', 'Producción', array['Celebraciones','Voluntariado']::text[], 'H4VKJP', false, '2026-11-13T00:00:00.000Z'),
  ('bbc319c7-6a9e-4a3a-82fc-c3dc26d5c11a', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Héctor Martínez', 'hector.martinez21@industriasdelta.com', 'Producción', array['Deporte','Bienestar','Formación','Familia']::text[], 'HDRWX9', true, '2026-11-13T00:00:00.000Z'),
  ('553c1c19-89d4-424b-8b21-87a3598484fc', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Pedro Suárez', 'pedro.suarez24@industriasdelta.com', 'Producción', array['Familia']::text[], 'X9KBN8', true, '2026-11-13T00:00:00.000Z'),
  ('4ad7adaa-dc45-4474-88ca-08a380dd37e7', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Valentina Hernández', 'valentina.hernandez41@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Familia']::text[], 'LQ3ALH', true, '2026-11-13T00:00:00.000Z'),
  ('a76065cc-b9ed-4b86-86cb-7af400409bf6', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Carolina Romero', 'carolina.romero60@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Celebraciones','Voluntariado']::text[], 'QZL9FB', false, '2026-11-13T00:00:00.000Z'),
  ('0d9a02a8-39ab-4684-8413-0079c02e5ef7', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'María Torres', 'maria.torres68@industriasdelta.com', 'Administración', array['Bienestar','Voluntariado','Arte y cultura','Familia']::text[], 'RH7CYM', false, '2026-11-13T00:00:00.000Z'),
  ('48b3cbf4-994e-4262-8f26-f512bcb57559', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Ángel Rodríguez', 'angel.rodriguez74@industriasdelta.com', 'Administración', array['Bienestar']::text[], 'MQE66C', true, '2026-11-13T00:00:00.000Z'),
  ('559db846-08e4-4ab9-8983-550cfd5e5727', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Rosa Medina', 'rosa.medina81@industriasdelta.com', 'Ventas', array['Celebraciones','Arte y cultura','Familia']::text[], 'S7SRL7', false, '2026-11-13T00:00:00.000Z'),
  ('be87fdd0-8c9d-43a5-81d4-56f392f8b3a3', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Isabel Vargas', 'isabel.vargas84@industriasdelta.com', 'Ventas', array['Familia']::text[], 'TUVS3K', false, '2026-11-13T00:00:00.000Z'),
  ('9c45879c-2e5c-4f6e-8645-886a96dfee6d', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Javier Rodríguez', 'javier.rodriguez85@industriasdelta.com', 'Ventas', array['Bienestar','Celebraciones','Voluntariado','Arte y cultura']::text[], '9D9NAQ', false, '2026-11-13T00:00:00.000Z'),
  ('abab74b5-453e-40ea-87b7-d11d086d9c5d', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Andrea González', 'andrea.gonzalez90@industriasdelta.com', 'Ventas', array['Bienestar','Arte y cultura']::text[], 'LLRVJJ', true, '2026-11-13T00:00:00.000Z'),
  ('dab02157-bf53-4d6f-8c89-ccb40b3c713a', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Carolina García', 'carolina.garcia91@industriasdelta.com', 'Ventas', array['Deporte','Bienestar','Formación','Celebraciones','Voluntariado']::text[], '3M5KE9', false, '2026-11-13T00:00:00.000Z'),
  ('660daed4-3f1c-4987-8043-724d00aa7dd6', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Gabriela Silva', 'gabriela.silva98@industriasdelta.com', 'Talento Humano', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], 'JZ5WAT', true, '2026-11-13T00:00:00.000Z'),
  ('d90ba258-03c2-4e37-80c1-e931b0e6c8c0', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Carolina Gutiérrez', 'carolina.gutierrez111@industriasdelta.com', 'Tecnología', array['Deporte','Celebraciones','Voluntariado','Familia']::text[], 'SVM97L', true, '2026-11-13T00:00:00.000Z'),
  ('39d57dce-b203-4523-8b14-4ab3b2ed56b5', '4741c47e-0356-432a-833c-7d66624f912c', 'José Rojas', 'jose.rojas4@industriasdelta.com', 'Producción', array['Deporte','Formación','Voluntariado']::text[], 'BNP2SC', false, '2026-11-20T00:00:00.000Z'),
  ('66725f4c-6097-4afa-8859-2b6d6decab16', '4741c47e-0356-432a-833c-7d66624f912c', 'Carolina Díaz', 'carolina.diaz5@industriasdelta.com', 'Producción', array['Voluntariado','Arte y cultura','Familia']::text[], '9QTK8P', false, '2026-11-20T00:00:00.000Z'),
  ('d3bb7bca-75c5-4a68-8f75-b56a3878283d', '4741c47e-0356-432a-833c-7d66624f912c', 'Carlos Castillo', 'carlos.castillo6@industriasdelta.com', 'Producción', array['Bienestar','Familia']::text[], 'CN8KF3', false, '2026-11-20T00:00:00.000Z'),
  ('b265acd8-a41f-4837-84f7-510de8bffb3c', '4741c47e-0356-432a-833c-7d66624f912c', 'Miguel Rodríguez', 'miguel.rodriguez7@industriasdelta.com', 'Producción', array['Celebraciones','Voluntariado']::text[], 'HZZLYP', false, '2026-11-20T00:00:00.000Z'),
  ('1edc74a5-3f84-4343-8f50-be3d3619d2a4', '4741c47e-0356-432a-833c-7d66624f912c', 'Mariana Silva', 'mariana.silva9@industriasdelta.com', 'Producción', array['Celebraciones','Arte y cultura','Familia']::text[], '4BF2YH', false, '2026-11-20T00:00:00.000Z'),
  ('1e262ac4-a90e-47a9-8c0e-9da59dec9e47', '4741c47e-0356-432a-833c-7d66624f912c', 'Carlos Rojas', 'carlos.rojas10@industriasdelta.com', 'Producción', array['Deporte','Celebraciones']::text[], 'SX4B2H', false, '2026-11-20T00:00:00.000Z'),
  ('78c49e66-a463-4bab-8f5b-c1206d7a0cd9', '4741c47e-0356-432a-833c-7d66624f912c', 'Sofía Vargas', 'sofia.vargas11@industriasdelta.com', 'Producción', array['Voluntariado']::text[], 'RAW5AX', false, '2026-11-20T00:00:00.000Z'),
  ('1cc75648-8b4f-4ddd-88e9-f70cbf684927', '4741c47e-0356-432a-833c-7d66624f912c', 'Mariana Ramírez', 'mariana.ramirez14@industriasdelta.com', 'Producción', array['Bienestar','Formación']::text[], 'LJQRFA', false, '2026-11-20T00:00:00.000Z'),
  ('3ee7d517-1bf5-4690-831a-471ecc922c19', '4741c47e-0356-432a-833c-7d66624f912c', 'Alejandro Ramírez', 'alejandro.ramirez15@industriasdelta.com', 'Producción', array['Deporte','Voluntariado']::text[], 'SLRAJE', false, '2026-11-20T00:00:00.000Z'),
  ('3d5ff0b4-feec-4a7f-8f40-edbc4d7f2221', '4741c47e-0356-432a-833c-7d66624f912c', 'Rosa Silva', 'rosa.silva17@industriasdelta.com', 'Producción', array['Deporte','Formación','Celebraciones','Voluntariado','Arte y cultura']::text[], '3KTEZJ', false, '2026-11-20T00:00:00.000Z'),
  ('369f89b2-579a-453f-876c-227958060651', '4741c47e-0356-432a-833c-7d66624f912c', 'Mariana Rodríguez', 'mariana.rodriguez18@industriasdelta.com', 'Producción', array['Bienestar','Celebraciones']::text[], '4RHXPM', false, '2026-11-20T00:00:00.000Z'),
  ('00c364d3-4f44-4690-870d-5073c7a00b7c', '4741c47e-0356-432a-833c-7d66624f912c', 'Sofía Romero', 'sofia.romero19@industriasdelta.com', 'Producción', array['Voluntariado']::text[], 'PGVA4U', false, '2026-11-20T00:00:00.000Z'),
  ('e0be7d41-0a97-473e-82a2-1c6450428b67', '4741c47e-0356-432a-833c-7d66624f912c', 'Héctor Martínez', 'hector.martinez21@industriasdelta.com', 'Producción', array['Deporte','Bienestar','Formación','Familia']::text[], 'RQSQP3', false, '2026-11-20T00:00:00.000Z'),
  ('576f9d79-e0d4-483d-882a-af52b71e0c0d', '4741c47e-0356-432a-833c-7d66624f912c', 'Eduardo Ramírez', 'eduardo.ramirez22@industriasdelta.com', 'Producción', array['Bienestar','Voluntariado','Arte y cultura']::text[], 'HLJDM3', false, '2026-11-20T00:00:00.000Z'),
  ('bd8bc943-afa4-416a-81d6-b2a03e330d4a', '4741c47e-0356-432a-833c-7d66624f912c', 'Carlos Rodríguez', 'carlos.rodriguez23@industriasdelta.com', 'Producción', array['Deporte','Celebraciones','Voluntariado','Familia']::text[], 'YRLESX', false, '2026-11-20T00:00:00.000Z'),
  ('61c5c56e-b94b-45d1-84dc-8b3be4442d40', '4741c47e-0356-432a-833c-7d66624f912c', 'Mariana Rodríguez', 'mariana.rodriguez25@industriasdelta.com', 'Producción', array['Deporte','Formación']::text[], 'U5FQVF', false, '2026-11-20T00:00:00.000Z'),
  ('778fcd58-d223-4be1-8fe0-79a2abf0eff4', '4741c47e-0356-432a-833c-7d66624f912c', 'Adriana Silva', 'adriana.silva27@industriasdelta.com', 'Producción', array['Deporte','Familia']::text[], '5YE9FU', false, '2026-11-20T00:00:00.000Z'),
  ('d968dfe6-142c-4197-844c-c443742a4cda', '4741c47e-0356-432a-833c-7d66624f912c', 'Lucía Romero', 'lucia.romero29@industriasdelta.com', 'Producción', array['Deporte','Formación','Arte y cultura']::text[], 'NP8L34', false, '2026-11-20T00:00:00.000Z'),
  ('7e220b48-a9be-4e46-8c3a-91b76a0dad68', '4741c47e-0356-432a-833c-7d66624f912c', 'Carolina Martínez', 'carolina.martinez30@industriasdelta.com', 'Producción', array['Familia']::text[], '9982MA', false, '2026-11-20T00:00:00.000Z'),
  ('a1fe508e-3a95-4871-8661-a5f3a329035e', '4741c47e-0356-432a-833c-7d66624f912c', 'Alejandro Ramírez', 'alejandro.ramirez31@industriasdelta.com', 'Producción', array['Formación','Familia']::text[], '6QS72J', false, '2026-11-20T00:00:00.000Z'),
  ('7763295b-c497-461f-8a41-084d40d765af', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Mariana Martínez', 'mariana.martinez2@industriasdelta.com', 'Producción', array['Formación','Familia']::text[], 'BK4ZNJ', false, '2026-11-25T00:00:00.000Z'),
  ('bd5cf9d8-63d4-4245-8409-84a92ebef4ca', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'José Rojas', 'jose.rojas4@industriasdelta.com', 'Producción', array['Deporte','Formación','Voluntariado']::text[], 'ZQJVYH', false, '2026-11-25T00:00:00.000Z'),
  ('78175e32-b8ba-4845-824c-a41c0c52b5f1', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Carlos Castillo', 'carlos.castillo6@industriasdelta.com', 'Producción', array['Bienestar','Familia']::text[], 'EBGKRZ', false, '2026-11-25T00:00:00.000Z'),
  ('780da7c1-81bf-44c3-80a3-d03142567638', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Miguel Rodríguez', 'miguel.rodriguez7@industriasdelta.com', 'Producción', array['Celebraciones','Voluntariado']::text[], 'CEY5U7', false, '2026-11-25T00:00:00.000Z'),
  ('223d175d-000b-45a9-8fb8-f80927ea35d7', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Carlos Rojas', 'carlos.rojas10@industriasdelta.com', 'Producción', array['Deporte','Celebraciones']::text[], '57ZX7A', false, '2026-11-25T00:00:00.000Z'),
  ('8d5c48ee-752b-469a-8da8-eefdcb6a272c', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Mariana Ramírez', 'mariana.ramirez14@industriasdelta.com', 'Producción', array['Bienestar','Formación']::text[], '6YUXUC', false, '2026-11-25T00:00:00.000Z'),
  ('84e60329-222d-4b97-878d-f7de903ba40d', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Mariana Mendoza', 'mariana.mendoza16@industriasdelta.com', 'Producción', array['Bienestar','Voluntariado']::text[], 'ETQTC3', false, '2026-11-25T00:00:00.000Z'),
  ('c2db8498-2e88-4089-889e-832fec1f1430', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Mariana Rodríguez', 'mariana.rodriguez18@industriasdelta.com', 'Producción', array['Bienestar','Celebraciones']::text[], 'PYFWZ7', false, '2026-11-25T00:00:00.000Z'),
  ('2f339751-becc-483a-8dd7-b34b9ab9a3af', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Sofía Romero', 'sofia.romero19@industriasdelta.com', 'Producción', array['Voluntariado']::text[], 'UYNA6J', false, '2026-11-25T00:00:00.000Z'),
  ('f2bd2e01-1323-4dfe-8b0d-6cd250102b07', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Carlos Rodríguez', 'carlos.rodriguez23@industriasdelta.com', 'Producción', array['Deporte','Celebraciones','Voluntariado','Familia']::text[], 'QM6TRK', false, '2026-11-25T00:00:00.000Z'),
  ('611b13e6-62da-4206-8e01-9e28e74afb22', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Adriana Silva', 'adriana.silva27@industriasdelta.com', 'Producción', array['Deporte','Familia']::text[], 'HLXKQV', false, '2026-11-25T00:00:00.000Z'),
  ('3a75bb03-27a4-434e-83a1-50c57363f483', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Daniela Díaz', 'daniela.diaz28@industriasdelta.com', 'Producción', array['Deporte','Voluntariado']::text[], 'HFLWXK', false, '2026-11-25T00:00:00.000Z'),
  ('09680436-5215-470c-8dc2-797c6f1e10a1', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Elena Mendoza', 'elena.mendoza33@industriasdelta.com', 'Producción', array['Formación','Celebraciones','Familia']::text[], 'WNTD9J', false, '2026-11-25T00:00:00.000Z'),
  ('db6b2c5c-1a01-4eb5-8365-b4c320930cc0', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Rosa González', 'rosa.gonzalez35@industriasdelta.com', 'Mantenimiento', array['Formación']::text[], 'NNWH88', false, '2026-11-25T00:00:00.000Z'),
  ('7a00e289-700a-4c0c-8b8d-06d7d5db3e59', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Carolina González', 'carolina.gonzalez36@industriasdelta.com', 'Mantenimiento', array['Bienestar','Formación','Celebraciones','Voluntariado','Familia']::text[], 'L7KUME', false, '2026-11-25T00:00:00.000Z'),
  ('651c08c0-fb41-451d-8b0b-70005ba09c23', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Manuel Vargas', 'manuel.vargas37@industriasdelta.com', 'Mantenimiento', array['Deporte','Bienestar','Formación','Voluntariado']::text[], '6R5DVX', false, '2026-11-25T00:00:00.000Z'),
  ('686a0d10-1df5-4de3-8579-ba761a82015c', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Gustavo Medina', 'gustavo.medina38@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Voluntariado','Arte y cultura']::text[], 'J8SS5D', false, '2026-11-25T00:00:00.000Z'),
  ('f7f1cbcd-040c-4d4e-8bb0-0356f44ba01d', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Carolina Rodríguez', 'carolina.rodriguez39@industriasdelta.com', 'Mantenimiento', array['Celebraciones']::text[], 'HAS5AH', false, '2026-11-25T00:00:00.000Z'),
  ('1e8f9c84-0291-41d5-88ce-029f89669e32', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Héctor Medina', 'hector.medina40@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], '2N9E5K', false, '2026-11-25T00:00:00.000Z'),
  ('80efde27-60cc-4363-85e2-539779703152', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Valentina Hernández', 'valentina.hernandez41@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Familia']::text[], 'VQJ6J2', false, '2026-11-25T00:00:00.000Z'),
  ('dc4b3a03-9dd9-4e59-8cd3-63ef8bd3af97', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'María Ramírez', 'maria.ramirez42@industriasdelta.com', 'Mantenimiento', array['Formación','Familia']::text[], 'XQXZ4Z', false, '2026-11-25T00:00:00.000Z'),
  ('42b0456b-25d7-4a7a-832f-664c3df4959d', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Alejandro Hernández', 'alejandro.hernandez44@industriasdelta.com', 'Mantenimiento', array['Deporte','Bienestar','Formación','Voluntariado']::text[], 'S2NX45', false, '2026-11-25T00:00:00.000Z'),
  ('472494ec-9abd-437f-8888-4a9791e03294', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Diego Martínez', 'diego.martinez47@industriasdelta.com', 'Mantenimiento', array['Deporte','Celebraciones','Arte y cultura','Familia']::text[], 'MLSEZT', false, '2026-11-25T00:00:00.000Z'),
  ('3a8177ad-e80b-4f60-8655-102e3c16c8b8', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Diego González', 'diego.gonzalez51@industriasdelta.com', 'Logística', array['Bienestar','Celebraciones','Voluntariado','Familia']::text[], 'W2DC87', false, '2026-11-25T00:00:00.000Z'),
  ('81bf9187-550e-46c2-89cf-731e663d449f', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Ángel Vargas', 'angel.vargas56@industriasdelta.com', 'Logística', array['Formación','Celebraciones','Voluntariado']::text[], 'P25NDM', false, '2026-11-25T00:00:00.000Z'),
  ('210570c1-7d12-44ae-89b1-894be6ead458', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Natalia García', 'natalia.garcia58@industriasdelta.com', 'Logística', array['Deporte','Formación','Celebraciones','Voluntariado']::text[], 'ZLFHEM', false, '2026-11-25T00:00:00.000Z'),
  ('0002ac60-19d3-4b05-8a51-792e2c81b1a5', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Carolina Romero', 'carolina.romero60@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Celebraciones','Voluntariado']::text[], 'AQZS5Q', false, '2026-11-25T00:00:00.000Z'),
  ('dfc62c8c-19a5-40ab-8cf1-27c8dfc812dc', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Carolina Ramírez', 'carolina.ramirez67@industriasdelta.com', 'Administración', array['Deporte','Familia']::text[], '8ZVRFK', false, '2026-11-25T00:00:00.000Z'),
  ('8ffaa38a-dd79-47ab-8cd1-533128427200', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Mariana Romero', 'mariana.romero69@industriasdelta.com', 'Administración', array['Bienestar','Formación']::text[], 'KNT46Q', false, '2026-11-25T00:00:00.000Z'),
  ('eaa0558c-ddcd-4e41-8ec5-24088fa511b7', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Sofía Rojas', 'sofia.rojas70@industriasdelta.com', 'Administración', array['Deporte','Arte y cultura']::text[], '7KV6KK', false, '2026-11-25T00:00:00.000Z'),
  ('b887372d-6220-41bd-801f-28c1ac4875aa', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Luis González', 'luis.gonzalez71@industriasdelta.com', 'Administración', array['Deporte','Voluntariado','Familia']::text[], 'ZD3YQY', false, '2026-11-25T00:00:00.000Z'),
  ('d2d65967-5172-4d4c-8c8d-ba29cf3e9987', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Mariana Rodríguez', 'mariana.rodriguez72@industriasdelta.com', 'Administración', array['Celebraciones','Voluntariado']::text[], 'MFLJHX', false, '2026-11-25T00:00:00.000Z'),
  ('436cf30b-2b54-4ced-85b4-ad4b51a3afe3', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Fernando González', 'fernando.gonzalez73@industriasdelta.com', 'Administración', array['Formación']::text[], 'RPYN63', false, '2026-11-25T00:00:00.000Z'),
  ('6738b07f-110e-48bf-8800-c6ee8fb1e5c6', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Ángel Rodríguez', 'angel.rodriguez74@industriasdelta.com', 'Administración', array['Bienestar']::text[], 'S5QK3E', false, '2026-11-25T00:00:00.000Z'),
  ('a0a6cda7-9dbe-4a59-87a8-9716943ee4c2', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Verónica Silva', 'veronica.silva76@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], '9Z8JQC', false, '2026-11-25T00:00:00.000Z'),
  ('c2dff5ae-1407-418b-8409-2a006104c221', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Alejandro Morales', 'alejandro.morales78@industriasdelta.com', 'Ventas', array['Deporte','Celebraciones','Arte y cultura']::text[], 'YAJ3XV', false, '2026-11-25T00:00:00.000Z'),
  ('30c5ebdd-6e8d-4191-826e-c315def1d654', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Luis García', 'luis.garcia79@industriasdelta.com', 'Ventas', array['Voluntariado','Familia']::text[], '6UHTT2', false, '2026-11-25T00:00:00.000Z'),
  ('0ff758b5-b3f2-44f9-84fa-2b253859faec', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Rosa Medina', 'rosa.medina81@industriasdelta.com', 'Ventas', array['Celebraciones','Arte y cultura','Familia']::text[], '78UQTG', false, '2026-11-25T00:00:00.000Z'),
  ('590ccf45-d0b6-4e09-804d-a98896d0dd16', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Isabel Romero', 'isabel.romero82@industriasdelta.com', 'Ventas', array['Celebraciones','Familia']::text[], 'HZBC3P', false, '2026-11-25T00:00:00.000Z'),
  ('eda3aa2c-3a1b-450e-81c6-667991c7e037', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Javier Rodríguez', 'javier.rodriguez85@industriasdelta.com', 'Ventas', array['Bienestar','Celebraciones','Voluntariado','Arte y cultura']::text[], '5GMW6P', false, '2026-11-25T00:00:00.000Z'),
  ('eb4c211c-952c-4270-8bfc-4cec3b4bab91', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Jesús García', 'jesus.garcia89@industriasdelta.com', 'Ventas', array['Familia']::text[], 'CQCQZZ', false, '2026-11-25T00:00:00.000Z'),
  ('af8e8045-6f74-4d3a-89f6-564ff542a93e', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Adriana Castillo', 'adriana.castillo93@industriasdelta.com', 'Ventas', array['Formación','Celebraciones']::text[], 'WSCQHF', false, '2026-11-25T00:00:00.000Z'),
  ('6603dddc-d58e-4af0-88f7-333e384595d2', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Isabel Torres', 'isabel.torres99@industriasdelta.com', 'Talento Humano', array['Voluntariado']::text[], 'VHRFL5', false, '2026-11-25T00:00:00.000Z'),
  ('e2e76637-907d-43d9-870f-693e2aadcd67', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Diego Rojas', 'diego.rojas105@industriasdelta.com', 'Tecnología', array['Voluntariado','Familia']::text[], 'JCB2LV', false, '2026-11-25T00:00:00.000Z'),
  ('8af7b46b-ea72-4851-8380-39d13a7ed05b', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'Carlos Mendoza', 'carlos.mendoza108@industriasdelta.com', 'Tecnología', array['Bienestar']::text[], 'NRHGUN', false, '2026-11-25T00:00:00.000Z'),
  ('5d9462dc-ed42-4498-8419-d8e5eacef2fa', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Carolina Díaz', 'carolina.diaz5@industriasdelta.com', 'Producción', array['Voluntariado','Arte y cultura','Familia']::text[], '5CL376', false, '2026-11-28T00:00:00.000Z'),
  ('7eadf524-e4bb-412b-88c8-045a9e2c611f', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Carlos García', 'carlos.garcia8@industriasdelta.com', 'Producción', array['Celebraciones']::text[], '98SXV5', false, '2026-11-28T00:00:00.000Z'),
  ('7c6ee0b1-b2a9-4cbc-8a89-56af763a887b', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Mariana Silva', 'mariana.silva9@industriasdelta.com', 'Producción', array['Celebraciones','Arte y cultura','Familia']::text[], 'MABH7E', false, '2026-11-28T00:00:00.000Z'),
  ('86c16c73-3803-4211-8f68-e51d5bf8344d', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Mariana Silva', 'mariana.silva12@industriasdelta.com', 'Producción', array['Bienestar']::text[], '6SYDS6', false, '2026-11-28T00:00:00.000Z'),
  ('7092b4d0-ff1a-4c04-8bfd-ccee8ad90363', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Mariana Mendoza', 'mariana.mendoza16@industriasdelta.com', 'Producción', array['Bienestar','Voluntariado']::text[], 'SRU7VR', false, '2026-11-28T00:00:00.000Z'),
  ('7e1d96d9-d213-462c-8b24-d70e7f8a3d1e', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Alejandro Rodríguez', 'alejandro.rodriguez20@industriasdelta.com', 'Producción', array['Bienestar','Formación','Familia']::text[], 'G88G4U', false, '2026-11-28T00:00:00.000Z'),
  ('c87bae20-3a9a-4571-8bb7-f2e54f3e7b67', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Héctor Martínez', 'hector.martinez21@industriasdelta.com', 'Producción', array['Deporte','Bienestar','Formación','Familia']::text[], 'BD5ZKR', false, '2026-11-28T00:00:00.000Z'),
  ('367bfec3-fe7a-4870-8d8e-9e15d3aee5f1', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Eduardo Ramírez', 'eduardo.ramirez22@industriasdelta.com', 'Producción', array['Bienestar','Voluntariado','Arte y cultura']::text[], 'KJYU8L', false, '2026-11-28T00:00:00.000Z'),
  ('8c783758-4840-4ab8-8b9b-4882ff2f337c', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Carlos Rodríguez', 'carlos.rodriguez23@industriasdelta.com', 'Producción', array['Deporte','Celebraciones','Voluntariado','Familia']::text[], '2NC48C', false, '2026-11-28T00:00:00.000Z'),
  ('b856579c-6a6c-4692-82c8-6078c3614671', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Pedro Suárez', 'pedro.suarez24@industriasdelta.com', 'Producción', array['Familia']::text[], 'AAR36L', false, '2026-11-28T00:00:00.000Z'),
  ('0c2c1f94-5e78-40fc-8362-24f4e3c9ee77', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Eduardo Mendoza', 'eduardo.mendoza26@industriasdelta.com', 'Producción', array['Formación','Celebraciones','Voluntariado']::text[], 'HR83FJ', false, '2026-11-28T00:00:00.000Z'),
  ('b8adce4d-237c-460f-8d9f-7309b074f6b4', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Adriana Silva', 'adriana.silva27@industriasdelta.com', 'Producción', array['Deporte','Familia']::text[], 'M3P8CU', false, '2026-11-28T00:00:00.000Z'),
  ('1ad51f76-0202-4f4c-847f-b3ede1039d87', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Lucía Romero', 'lucia.romero29@industriasdelta.com', 'Producción', array['Deporte','Formación','Arte y cultura']::text[], 'BMHDLZ', false, '2026-11-28T00:00:00.000Z'),
  ('5f32bae3-ee9f-4747-8a69-9ca6853fb09f', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Carolina Martínez', 'carolina.martinez30@industriasdelta.com', 'Producción', array['Familia']::text[], 'R8TMAQ', false, '2026-11-28T00:00:00.000Z'),
  ('05cf375f-3d7a-48ae-8418-732e10fe7a1c', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Alejandro Ramírez', 'alejandro.ramirez31@industriasdelta.com', 'Producción', array['Formación','Familia']::text[], 'YTZZFC', false, '2026-11-28T00:00:00.000Z'),
  ('3f9619e9-19dc-4f55-8711-bb3078b93180', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Elena Mendoza', 'elena.mendoza33@industriasdelta.com', 'Producción', array['Formación','Celebraciones','Familia']::text[], 'MHHGHP', false, '2026-11-28T00:00:00.000Z'),
  ('6ff1c4d0-4fc7-4181-8e49-c18b09cb7eb0', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Laura Rodríguez', 'laura.rodriguez34@industriasdelta.com', 'Mantenimiento', array['Voluntariado']::text[], 'HWASN7', false, '2026-11-28T00:00:00.000Z'),
  ('90d73208-cd17-478e-8ba0-791bec4827f8', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Rosa González', 'rosa.gonzalez35@industriasdelta.com', 'Mantenimiento', array['Formación']::text[], 'BZMDNR', false, '2026-11-28T00:00:00.000Z'),
  ('f1ccf3e5-7371-4b88-837a-f62adf585e7b', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Carolina González', 'carolina.gonzalez36@industriasdelta.com', 'Mantenimiento', array['Bienestar','Formación','Celebraciones','Voluntariado','Familia']::text[], 'CNL6JE', false, '2026-11-28T00:00:00.000Z'),
  ('c91cd413-83c3-4727-88b0-dddd10fa54b6', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Carolina Rodríguez', 'carolina.rodriguez39@industriasdelta.com', 'Mantenimiento', array['Celebraciones']::text[], 'GR9YBJ', false, '2026-11-28T00:00:00.000Z'),
  ('cb71636b-b44e-4997-868e-baeee79ff9f0', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Héctor Medina', 'hector.medina40@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], 'SRQPAA', false, '2026-11-28T00:00:00.000Z'),
  ('58455677-be66-409b-83a2-a20567934402', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Valentina Hernández', 'valentina.hernandez41@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Familia']::text[], 'N9DY6L', false, '2026-11-28T00:00:00.000Z'),
  ('a7140faf-fbdf-4b10-878f-a15b6fcdb23a', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Rodrigo Gutiérrez', 'rodrigo.gutierrez43@industriasdelta.com', 'Mantenimiento', array['Deporte']::text[], '3ZNZUS', false, '2026-11-28T00:00:00.000Z'),
  ('04e319fc-d9b9-4e27-819f-a1f265fe88d9', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Diego Martínez', 'diego.martinez47@industriasdelta.com', 'Mantenimiento', array['Deporte','Celebraciones','Arte y cultura','Familia']::text[], 'QMCMDJ', false, '2026-11-28T00:00:00.000Z'),
  ('ad6423b2-440e-47de-89fe-d4da132acc17', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Adriana Torres', 'adriana.torres49@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Familia']::text[], 'JB6AJD', false, '2026-11-28T00:00:00.000Z'),
  ('3e62dc7d-46dd-4cee-832a-f8864b0a961e', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Diego González', 'diego.gonzalez51@industriasdelta.com', 'Logística', array['Bienestar','Celebraciones','Voluntariado','Familia']::text[], 'SVVEH4', false, '2026-11-28T00:00:00.000Z'),
  ('b5852075-de4e-4e29-82c8-1a88de99cb16', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Víctor Hernández', 'victor.hernandez52@industriasdelta.com', 'Logística', array['Familia']::text[], '9CMGFW', false, '2026-11-28T00:00:00.000Z'),
  ('444d39a9-861a-45f3-81ad-0eee08c6ff37', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Héctor García', 'hector.garcia53@industriasdelta.com', 'Logística', array['Familia']::text[], 'X3CTP4', false, '2026-11-28T00:00:00.000Z'),
  ('45618bab-2b0a-41ca-8a4a-597380b55205', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Eduardo Rodríguez', 'eduardo.rodriguez55@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Familia']::text[], 'BD247H', false, '2026-11-28T00:00:00.000Z'),
  ('dd202ebc-bd72-41fa-8650-9edfb5583d68', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Diego Ramírez', 'diego.ramirez57@industriasdelta.com', 'Logística', array['Bienestar']::text[], 'FD54NY', false, '2026-11-28T00:00:00.000Z'),
  ('8ec8df94-fe74-46be-8e4a-4c8c18d2e9e7', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Natalia García', 'natalia.garcia58@industriasdelta.com', 'Logística', array['Deporte','Formación','Celebraciones','Voluntariado']::text[], 'HPBY6M', false, '2026-11-28T00:00:00.000Z'),
  ('91415340-7266-40ff-89e1-f6c2c208023d', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Manuel López', 'manuel.lopez59@industriasdelta.com', 'Logística', array['Voluntariado','Arte y cultura']::text[], 'QZ6FY2', false, '2026-11-28T00:00:00.000Z'),
  ('5ce4c0b3-b7de-4c88-86ad-9103b9051e2c', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Carolina Romero', 'carolina.romero60@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Celebraciones','Voluntariado']::text[], 'E8PTS7', false, '2026-11-28T00:00:00.000Z'),
  ('01d5c0dc-28cb-4033-86e9-2735eac5ba04', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Javier Castillo', 'javier.castillo61@industriasdelta.com', 'Logística', array['Bienestar','Arte y cultura','Familia']::text[], 'JUXKQC', false, '2026-11-28T00:00:00.000Z'),
  ('528e66cf-f277-4527-833f-c669282ae107', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'José Gutiérrez', 'jose.gutierrez62@industriasdelta.com', 'Logística', array['Deporte','Voluntariado']::text[], 'UFY5BH', false, '2026-11-28T00:00:00.000Z'),
  ('b3be85ff-285a-483c-8ecb-139fec1e6651', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Gabriela Morales', 'gabriela.morales63@industriasdelta.com', 'Logística', array['Celebraciones']::text[], 'BW3BEC', false, '2026-11-28T00:00:00.000Z'),
  ('4390e61b-5050-4c1f-8af6-47b49b284359', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Gustavo García', 'gustavo.garcia64@industriasdelta.com', 'Administración', array['Deporte','Bienestar']::text[], 'FXLWEC', false, '2026-11-28T00:00:00.000Z'),
  ('19f39cbe-4e41-41c9-80ad-95dbf8c67417', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Manuel Silva', 'manuel.silva65@industriasdelta.com', 'Administración', array['Celebraciones','Familia']::text[], 'QZV47B', false, '2026-11-28T00:00:00.000Z'),
  ('537c80f0-4b64-44ea-80b3-fb2ce4d45bb7', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Daniela Hernández', 'daniela.hernandez66@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'BBZMU7', false, '2026-11-28T00:00:00.000Z'),
  ('2db5ada3-8f43-4d88-8299-64c954980696', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'María Torres', 'maria.torres68@industriasdelta.com', 'Administración', array['Bienestar','Voluntariado','Arte y cultura','Familia']::text[], '5T7GUL', false, '2026-11-28T00:00:00.000Z'),
  ('f4b6b3c3-717a-4e06-8dd0-83746cbedb9e', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Mariana Romero', 'mariana.romero69@industriasdelta.com', 'Administración', array['Bienestar','Formación']::text[], '2ZBXKK', false, '2026-11-28T00:00:00.000Z'),
  ('3b14568c-ef5b-4938-880c-bdd181696b60', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Sofía Rojas', 'sofia.rojas70@industriasdelta.com', 'Administración', array['Deporte','Arte y cultura']::text[], 'DEA8DU', false, '2026-11-28T00:00:00.000Z'),
  ('de79b83a-0ce6-4baf-8a19-dcdfe78a15f5', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Luis González', 'luis.gonzalez71@industriasdelta.com', 'Administración', array['Deporte','Voluntariado','Familia']::text[], '54LSHD', false, '2026-11-28T00:00:00.000Z'),
  ('1541ee6f-a747-4ada-82fe-dbffe77e06e4', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Mariana Rodríguez', 'mariana.rodriguez72@industriasdelta.com', 'Administración', array['Celebraciones','Voluntariado']::text[], 'BUX36W', false, '2026-11-28T00:00:00.000Z'),
  ('0d2f3ebb-93b1-4cc2-8337-bbef4e060bc5', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Fernando González', 'fernando.gonzalez73@industriasdelta.com', 'Administración', array['Formación']::text[], '6J9CAZ', false, '2026-11-28T00:00:00.000Z'),
  ('9d4dd66f-1ccf-41f8-8df1-efd76eb728c6', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Patricia Torres', 'patricia.torres75@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], '5PZSV2', false, '2026-11-28T00:00:00.000Z'),
  ('99d2dcef-ddc6-433d-8415-365d829036eb', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Verónica Silva', 'veronica.silva76@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'CUN5HJ', false, '2026-11-28T00:00:00.000Z'),
  ('6d425e73-28a9-402c-8af9-afaaa201ac8f', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Ángel Medina', 'angel.medina77@industriasdelta.com', 'Administración', array['Deporte','Bienestar','Celebraciones','Familia']::text[], '3TDMUQ', false, '2026-11-28T00:00:00.000Z'),
  ('6114d97d-5f9a-4997-8ce1-19b446df31a7', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Alejandro Morales', 'alejandro.morales78@industriasdelta.com', 'Ventas', array['Deporte','Celebraciones','Arte y cultura']::text[], 'EAB8Q8', false, '2026-11-28T00:00:00.000Z'),
  ('c8cee235-3db9-45dc-8666-0aea4938efb0', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Luis García', 'luis.garcia79@industriasdelta.com', 'Ventas', array['Voluntariado','Familia']::text[], '7VGFB5', false, '2026-11-28T00:00:00.000Z'),
  ('d278f042-ca8e-4eba-8344-a360db4e6f3b', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Valentina Mendoza', 'valentina.mendoza80@industriasdelta.com', 'Ventas', array['Bienestar','Familia']::text[], 'DRFDUX', false, '2026-11-28T00:00:00.000Z'),
  ('cd36ed22-a9a6-4277-86ac-0dfdce6f9b98', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Rosa Medina', 'rosa.medina81@industriasdelta.com', 'Ventas', array['Celebraciones','Arte y cultura','Familia']::text[], 'EABRHS', false, '2026-11-28T00:00:00.000Z'),
  ('9dd093e6-7fb8-4be5-8ef0-00dbbda95c03', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'María López', 'maria.lopez83@industriasdelta.com', 'Ventas', array['Arte y cultura']::text[], 'JAHU6N', false, '2026-11-28T00:00:00.000Z'),
  ('8adb75ac-bb68-4a3d-8357-49631578f5eb', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Isabel Vargas', 'isabel.vargas84@industriasdelta.com', 'Ventas', array['Familia']::text[], 'T9GJ4Z', false, '2026-11-28T00:00:00.000Z'),
  ('4f4d26f7-6f9c-4e98-816f-fa1b0f08b7d3', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Javier Rodríguez', 'javier.rodriguez85@industriasdelta.com', 'Ventas', array['Bienestar','Celebraciones','Voluntariado','Arte y cultura']::text[], 'R544MJ', false, '2026-11-28T00:00:00.000Z'),
  ('5f82b3d6-603d-4ab7-8228-fb4b46d2b4c9', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Alejandro Pérez', 'alejandro.perez86@industriasdelta.com', 'Ventas', array['Formación','Celebraciones','Familia']::text[], 'VPNF8S', false, '2026-11-28T00:00:00.000Z'),
  ('26173f55-a2fc-4f53-87e2-48c819198bf3', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Jesús Ramírez', 'jesus.ramirez88@industriasdelta.com', 'Ventas', array['Bienestar']::text[], 'ARMXYD', false, '2026-11-28T00:00:00.000Z'),
  ('64b262c5-434b-42e9-8e69-49241bd97e4f', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Jesús García', 'jesus.garcia89@industriasdelta.com', 'Ventas', array['Familia']::text[], 'S4P74Q', false, '2026-11-28T00:00:00.000Z'),
  ('0f1da2c4-e538-44b0-8516-99e4fb1b3591', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Andrea González', 'andrea.gonzalez90@industriasdelta.com', 'Ventas', array['Bienestar','Arte y cultura']::text[], 'MN5XEV', false, '2026-11-28T00:00:00.000Z'),
  ('6dd77cd7-024f-4bd4-85e6-e1344ec79f96', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Carolina García', 'carolina.garcia91@industriasdelta.com', 'Ventas', array['Deporte','Bienestar','Formación','Celebraciones','Voluntariado']::text[], 'KK8RFX', false, '2026-11-28T00:00:00.000Z'),
  ('8b76e843-5a9e-44c7-8cc7-8c1150265857', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Valentina Mendoza', 'valentina.mendoza92@industriasdelta.com', 'Ventas', array['Deporte']::text[], '4BKBNW', false, '2026-11-28T00:00:00.000Z'),
  ('7e748e15-d93e-481d-8150-c51fdda1a65a', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Adriana Castillo', 'adriana.castillo93@industriasdelta.com', 'Ventas', array['Formación','Celebraciones']::text[], 'AP3Y7M', false, '2026-11-28T00:00:00.000Z'),
  ('0005b4b9-6075-4174-8306-65c74dd22c7d', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Patricia Rodríguez', 'patricia.rodriguez94@industriasdelta.com', 'Talento Humano', array['Bienestar']::text[], '794LPJ', false, '2026-11-28T00:00:00.000Z'),
  ('76332cac-1768-4537-8b0d-3e4cf8533fbb', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Ricardo Morales', 'ricardo.morales95@industriasdelta.com', 'Talento Humano', array['Formación','Voluntariado']::text[], 'NP2T77', false, '2026-11-28T00:00:00.000Z'),
  ('9acd13e0-3fe9-4eb9-84c7-069f4f23995a', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Manuel García', 'manuel.garcia96@industriasdelta.com', 'Talento Humano', array['Deporte','Formación','Celebraciones']::text[], '868ETH', false, '2026-11-28T00:00:00.000Z'),
  ('f4a22352-2a74-4d6f-87c7-01d5577c202d', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Natalia Rojas', 'natalia.rojas97@industriasdelta.com', 'Talento Humano', array['Formación','Voluntariado']::text[], 'HXKBHX', false, '2026-11-28T00:00:00.000Z'),
  ('5238f0a2-52c9-43f7-8299-48eee6c1f832', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Gabriela Silva', 'gabriela.silva98@industriasdelta.com', 'Talento Humano', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], 'EAKXPF', false, '2026-11-28T00:00:00.000Z'),
  ('585e5f5d-6187-4b94-8fac-fdf1bdbcee56', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Isabel Torres', 'isabel.torres99@industriasdelta.com', 'Talento Humano', array['Voluntariado']::text[], 'U3X4MT', false, '2026-11-28T00:00:00.000Z'),
  ('ed3534fa-3955-4255-80d6-973fe4937ed5', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Ricardo López', 'ricardo.lopez100@industriasdelta.com', 'Talento Humano', array['Celebraciones']::text[], 'LSUXPF', false, '2026-11-28T00:00:00.000Z'),
  ('ff5ea61e-bc2f-4860-868b-8d32e707ed84', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Eduardo Castillo', 'eduardo.castillo101@industriasdelta.com', 'Talento Humano', array['Voluntariado','Arte y cultura','Familia']::text[], 'V8YXSA', false, '2026-11-28T00:00:00.000Z'),
  ('d1c36cdd-75a3-4a87-89bd-056dbb453fc4', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Natalia González', 'natalia.gonzalez103@industriasdelta.com', 'Tecnología', array['Deporte','Arte y cultura']::text[], 'MEHNBU', false, '2026-11-28T00:00:00.000Z'),
  ('f0787041-72b8-47ef-8aa0-b98cf32aec83', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Diego Rojas', 'diego.rojas105@industriasdelta.com', 'Tecnología', array['Voluntariado','Familia']::text[], '26A4E9', false, '2026-11-28T00:00:00.000Z'),
  ('9ef445e2-859f-4ed7-8acb-1e75f4c9d36d', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Pedro González', 'pedro.gonzalez107@industriasdelta.com', 'Tecnología', array['Deporte','Bienestar','Familia']::text[], 'S2HNJX', false, '2026-11-28T00:00:00.000Z'),
  ('3a758af0-b2ad-469f-877a-5ab5428c7f2e', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Carlos Mendoza', 'carlos.mendoza108@industriasdelta.com', 'Tecnología', array['Bienestar']::text[], 'PTFJP3', false, '2026-11-28T00:00:00.000Z'),
  ('ddd81889-5a23-4be1-8927-3fcb61e31553', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Mariana Ramírez', 'mariana.ramirez109@industriasdelta.com', 'Tecnología', array['Bienestar','Formación','Voluntariado','Familia']::text[], 'UQVS8K', false, '2026-11-28T00:00:00.000Z'),
  ('f0d208ba-fc36-4bc3-8502-1a3b71ffe0ea', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Natalia Silva', 'natalia.silva110@industriasdelta.com', 'Tecnología', array['Deporte','Voluntariado']::text[], 'DAEPH3', false, '2026-11-28T00:00:00.000Z'),
  ('f9d99e1a-a16f-444f-80eb-94b29bbf41ed', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'Carolina Gutiérrez', 'carolina.gutierrez111@industriasdelta.com', 'Tecnología', array['Deporte','Celebraciones','Voluntariado','Familia']::text[], '7PHSS9', false, '2026-11-28T00:00:00.000Z'),
  ('bd3fb818-b63a-4bbb-83db-70d1bb4d71d4', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Laura Pérez', 'laura.perez1@industriasdelta.com', 'Producción', array['Deporte','Formación','Familia']::text[], '4KN6AS', false, '2026-12-04T00:00:00.000Z'),
  ('814a7403-a219-4b02-8242-dc52c405c5ba', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'José Rojas', 'jose.rojas4@industriasdelta.com', 'Producción', array['Deporte','Formación','Voluntariado']::text[], 'CDN9HJ', false, '2026-12-04T00:00:00.000Z'),
  ('fd3e79f7-178e-4ef4-8745-0a3985eb47f6', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Sofía Vargas', 'sofia.vargas11@industriasdelta.com', 'Producción', array['Voluntariado']::text[], 'LXJWMA', false, '2026-12-04T00:00:00.000Z'),
  ('13b1f33d-d975-47fb-8804-399b60a6b916', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Mariana Silva', 'mariana.silva12@industriasdelta.com', 'Producción', array['Bienestar']::text[], 'GV8HNF', false, '2026-12-04T00:00:00.000Z'),
  ('7ad214ba-cc5b-44a3-823b-c252e088b515', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Óscar Morales', 'oscar.morales13@industriasdelta.com', 'Producción', array['Voluntariado']::text[], 'A8JX4Q', false, '2026-12-04T00:00:00.000Z'),
  ('ac3c1568-3e19-4428-8bbe-25202fdc07e9', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Carlos Rodríguez', 'carlos.rodriguez23@industriasdelta.com', 'Producción', array['Deporte','Celebraciones','Voluntariado','Familia']::text[], 'LLY65N', false, '2026-12-04T00:00:00.000Z'),
  ('556be0c1-3af6-4263-83a6-8ecf6c097542', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Mariana Rodríguez', 'mariana.rodriguez25@industriasdelta.com', 'Producción', array['Deporte','Formación']::text[], 'F8NLYZ', false, '2026-12-04T00:00:00.000Z'),
  ('c8f1d10b-4284-48f7-8a2e-3b88333d7617', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Daniela Díaz', 'daniela.diaz28@industriasdelta.com', 'Producción', array['Deporte','Voluntariado']::text[], 'T8ZNMM', false, '2026-12-04T00:00:00.000Z'),
  ('5e18365b-934b-4d92-8301-39e8b13ab1fb', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Laura Rodríguez', 'laura.rodriguez34@industriasdelta.com', 'Mantenimiento', array['Voluntariado']::text[], 'KJGYL4', false, '2026-12-04T00:00:00.000Z'),
  ('973f6760-ff74-46b7-845f-932fafe87d31', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Carolina González', 'carolina.gonzalez36@industriasdelta.com', 'Mantenimiento', array['Bienestar','Formación','Celebraciones','Voluntariado','Familia']::text[], 'B8Z7DR', false, '2026-12-04T00:00:00.000Z'),
  ('f18254c7-3861-4f3a-8751-dec7b85d16a6', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Héctor Medina', 'hector.medina40@industriasdelta.com', 'Mantenimiento', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], 'VE6RVL', false, '2026-12-04T00:00:00.000Z'),
  ('af1e3f46-d9c0-4c74-82ed-c40cbe71e0df', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'María Ramírez', 'maria.ramirez42@industriasdelta.com', 'Mantenimiento', array['Formación','Familia']::text[], 'V7PZMH', false, '2026-12-04T00:00:00.000Z'),
  ('a7ef80b8-9180-4227-8ba4-b65f4db90b7d', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Rodrigo Gutiérrez', 'rodrigo.gutierrez43@industriasdelta.com', 'Mantenimiento', array['Deporte']::text[], 'F56RFY', false, '2026-12-04T00:00:00.000Z'),
  ('54bb0136-e889-426b-8fa6-54f4c8a6adec', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Diego Martínez', 'diego.martinez47@industriasdelta.com', 'Mantenimiento', array['Deporte','Celebraciones','Arte y cultura','Familia']::text[], 'EGFG9T', false, '2026-12-04T00:00:00.000Z'),
  ('b0a82c57-436f-4ddd-8d2d-5c8334a1d1c9', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Víctor Hernández', 'victor.hernandez52@industriasdelta.com', 'Logística', array['Familia']::text[], 'AC6EMY', false, '2026-12-04T00:00:00.000Z'),
  ('86270649-bf48-4990-83eb-dc1cd99a3137', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Eduardo Rodríguez', 'eduardo.rodriguez55@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Familia']::text[], 'AQEKCL', false, '2026-12-04T00:00:00.000Z'),
  ('32964a6d-72fa-412b-8a11-57cc735232fa', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Natalia García', 'natalia.garcia58@industriasdelta.com', 'Logística', array['Deporte','Formación','Celebraciones','Voluntariado']::text[], 'VJX9VY', false, '2026-12-04T00:00:00.000Z'),
  ('0ccb850c-73c3-4de7-8059-b923dd2ed0a9', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Manuel López', 'manuel.lopez59@industriasdelta.com', 'Logística', array['Voluntariado','Arte y cultura']::text[], '37V45X', false, '2026-12-04T00:00:00.000Z'),
  ('2287ebef-2181-439d-8610-ab8da7ccfde9', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Carolina Romero', 'carolina.romero60@industriasdelta.com', 'Logística', array['Deporte','Bienestar','Celebraciones','Voluntariado']::text[], 'BL3FMM', false, '2026-12-04T00:00:00.000Z'),
  ('811b2204-eece-4d58-8cc0-88617dd155a8', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Javier Castillo', 'javier.castillo61@industriasdelta.com', 'Logística', array['Bienestar','Arte y cultura','Familia']::text[], '7WX2U9', false, '2026-12-04T00:00:00.000Z'),
  ('fde35ea3-713b-4f97-8da0-0a6d9ffda36d', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Gustavo García', 'gustavo.garcia64@industriasdelta.com', 'Administración', array['Deporte','Bienestar']::text[], '2BSQ7S', false, '2026-12-04T00:00:00.000Z'),
  ('60455543-f11e-4a2d-8c58-0a89474686ec', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Manuel Silva', 'manuel.silva65@industriasdelta.com', 'Administración', array['Celebraciones','Familia']::text[], '2Z7RPW', false, '2026-12-04T00:00:00.000Z'),
  ('5d916233-dbae-47a5-8a46-b9433c48c0bd', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Daniela Hernández', 'daniela.hernandez66@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'XBPS5S', false, '2026-12-04T00:00:00.000Z'),
  ('7bb3f2a6-2947-404a-8be9-e050073b30d6', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Carolina Ramírez', 'carolina.ramirez67@industriasdelta.com', 'Administración', array['Deporte','Familia']::text[], 'UKUTZ8', false, '2026-12-04T00:00:00.000Z'),
  ('a7dca3d1-66d4-45b6-8ce5-df3d77bec125', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'María Torres', 'maria.torres68@industriasdelta.com', 'Administración', array['Bienestar','Voluntariado','Arte y cultura','Familia']::text[], 'PF2J2E', false, '2026-12-04T00:00:00.000Z'),
  ('1ec6bdba-3609-4bb3-87a6-a1d28da75c66', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Mariana Romero', 'mariana.romero69@industriasdelta.com', 'Administración', array['Bienestar','Formación']::text[], '4KQFCV', false, '2026-12-04T00:00:00.000Z'),
  ('30551d4c-83ba-423f-8fa5-3c05935f766a', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Luis González', 'luis.gonzalez71@industriasdelta.com', 'Administración', array['Deporte','Voluntariado','Familia']::text[], 'EJ6XXK', false, '2026-12-04T00:00:00.000Z'),
  ('d058c9ec-d0c1-442b-80dd-00c0dcf1a646', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Mariana Rodríguez', 'mariana.rodriguez72@industriasdelta.com', 'Administración', array['Celebraciones','Voluntariado']::text[], '8MFTAD', false, '2026-12-04T00:00:00.000Z'),
  ('0ca32c1f-5b60-4c46-8ee1-984cc2f54987', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Patricia Torres', 'patricia.torres75@industriasdelta.com', 'Administración', array['Arte y cultura','Familia']::text[], 'BM6R77', false, '2026-12-04T00:00:00.000Z'),
  ('bbfd10bc-01ed-49e8-88e7-3508699af5e7', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Ángel Medina', 'angel.medina77@industriasdelta.com', 'Administración', array['Deporte','Bienestar','Celebraciones','Familia']::text[], 'Z8YP7E', false, '2026-12-04T00:00:00.000Z'),
  ('45f97f24-4815-4111-83ba-c86ffb798c50', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Luis García', 'luis.garcia79@industriasdelta.com', 'Ventas', array['Voluntariado','Familia']::text[], 'DVY7KR', false, '2026-12-04T00:00:00.000Z'),
  ('42c1ce7c-306e-40dc-8629-b6e09438cccf', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Isabel Vargas', 'isabel.vargas84@industriasdelta.com', 'Ventas', array['Familia']::text[], '2XKHNR', false, '2026-12-04T00:00:00.000Z'),
  ('3f0cbbdc-3644-4278-8ddc-1d4eb67b87a0', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Javier Rodríguez', 'javier.rodriguez85@industriasdelta.com', 'Ventas', array['Bienestar','Celebraciones','Voluntariado','Arte y cultura']::text[], 'SU7LPH', false, '2026-12-04T00:00:00.000Z'),
  ('ff6f9423-80ba-4a33-8b29-4b636d3e3c08', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Alejandro Pérez', 'alejandro.perez86@industriasdelta.com', 'Ventas', array['Formación','Celebraciones','Familia']::text[], '2U4CR4', false, '2026-12-04T00:00:00.000Z'),
  ('3f2b2043-b8db-409d-8c02-3d233468b6c2', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Ricardo Mendoza', 'ricardo.mendoza87@industriasdelta.com', 'Ventas', array['Celebraciones']::text[], 'KPQP9S', false, '2026-12-04T00:00:00.000Z'),
  ('c43de69e-808f-4cd4-8fbf-c9784d4157aa', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Jesús Ramírez', 'jesus.ramirez88@industriasdelta.com', 'Ventas', array['Bienestar']::text[], 'UVRXRG', false, '2026-12-04T00:00:00.000Z'),
  ('ca759bbe-4075-4c3e-8d2f-3faad360a823', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Andrea González', 'andrea.gonzalez90@industriasdelta.com', 'Ventas', array['Bienestar','Arte y cultura']::text[], 'VTF5H9', false, '2026-12-04T00:00:00.000Z'),
  ('8af11b5e-b1a3-4dd9-866a-c79c2194ed2f', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Carolina García', 'carolina.garcia91@industriasdelta.com', 'Ventas', array['Deporte','Bienestar','Formación','Celebraciones','Voluntariado']::text[], '2HB39F', false, '2026-12-04T00:00:00.000Z'),
  ('279558a8-dfed-4102-8b40-8a01789d503c', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Valentina Mendoza', 'valentina.mendoza92@industriasdelta.com', 'Ventas', array['Deporte']::text[], 'UQY7PX', false, '2026-12-04T00:00:00.000Z'),
  ('f780e798-0fe1-40a4-871e-13737fdaffa4', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Adriana Castillo', 'adriana.castillo93@industriasdelta.com', 'Ventas', array['Formación','Celebraciones']::text[], 'FJ2D2W', false, '2026-12-04T00:00:00.000Z'),
  ('7d0cbc99-b1e2-4a23-8bfd-43d3adb484f8', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Manuel García', 'manuel.garcia96@industriasdelta.com', 'Talento Humano', array['Deporte','Formación','Celebraciones']::text[], '2YPP27', false, '2026-12-04T00:00:00.000Z'),
  ('4daa536a-173a-47b1-8008-5cdafb2ef578', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Natalia Rojas', 'natalia.rojas97@industriasdelta.com', 'Talento Humano', array['Formación','Voluntariado']::text[], '59C7ZH', false, '2026-12-04T00:00:00.000Z'),
  ('7f0942a0-0931-4d44-870b-d4061f6e34c9', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Gabriela Silva', 'gabriela.silva98@industriasdelta.com', 'Talento Humano', array['Celebraciones','Voluntariado','Arte y cultura','Familia']::text[], 'LD658V', false, '2026-12-04T00:00:00.000Z'),
  ('51d899f5-e768-40a0-8415-f66b6477b340', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Isabel Torres', 'isabel.torres99@industriasdelta.com', 'Talento Humano', array['Voluntariado']::text[], 'VJK57L', false, '2026-12-04T00:00:00.000Z'),
  ('2d5b6ceb-5549-43ed-8949-e332d2b03cd3', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Ricardo López', 'ricardo.lopez100@industriasdelta.com', 'Talento Humano', array['Celebraciones']::text[], 'KFHUE5', false, '2026-12-04T00:00:00.000Z'),
  ('40e64ef6-b83c-47da-85ea-9262ced7df40', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Eduardo Castillo', 'eduardo.castillo101@industriasdelta.com', 'Talento Humano', array['Voluntariado','Arte y cultura','Familia']::text[], 'CJG9D3', false, '2026-12-04T00:00:00.000Z'),
  ('fc5c2d1f-ea80-497d-8aad-128dafdbfed8', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Natalia González', 'natalia.gonzalez103@industriasdelta.com', 'Tecnología', array['Deporte','Arte y cultura']::text[], 'TQKK8G', false, '2026-12-04T00:00:00.000Z'),
  ('a3d0da5a-1826-4380-8907-ff090dcbb8a0', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Carlos Castillo', 'carlos.castillo104@industriasdelta.com', 'Tecnología', array['Celebraciones','Voluntariado','Familia']::text[], 'LFXJG9', false, '2026-12-04T00:00:00.000Z'),
  ('7f97f781-4224-47f5-8845-3a01c97f69ed', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Diego Rojas', 'diego.rojas105@industriasdelta.com', 'Tecnología', array['Voluntariado','Familia']::text[], 'J364NP', false, '2026-12-04T00:00:00.000Z'),
  ('a6c816fc-932b-4601-8733-cdecf6a7bf45', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Rodrigo Rodríguez', 'rodrigo.rodriguez106@industriasdelta.com', 'Tecnología', array['Formación']::text[], 'X9GW9P', false, '2026-12-04T00:00:00.000Z'),
  ('6f100b59-dc22-4fd7-8685-0a98f5b017ca', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Pedro González', 'pedro.gonzalez107@industriasdelta.com', 'Tecnología', array['Deporte','Bienestar','Familia']::text[], 'L49839', false, '2026-12-04T00:00:00.000Z'),
  ('379d4299-18cb-42f6-8e3a-2e10f1fee727', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'Mariana Ramírez', 'mariana.ramirez109@industriasdelta.com', 'Tecnología', array['Bienestar','Formación','Voluntariado','Familia']::text[], '84VQK3', false, '2026-12-04T00:00:00.000Z');

insert into opiniones (id, actividad_id, area, puntaje, comentario, creada_en) values
  ('8090d97b-2baf-46ac-86f2-485e8d1db734', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Producción', 4, 'Interesante y entretenida.', '2026-10-09T00:00:00.000Z'),
  ('a6f3a911-0323-4ac8-820a-a37dfd9adf85', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Producción', 5, '', '2026-10-09T00:00:00.000Z'),
  ('45486595-bf4a-45a7-8824-28a1d69f65b5', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Mantenimiento', 5, 'Súper útil y motivador.', '2026-10-09T00:00:00.000Z'),
  ('3e15c06d-30c4-44d1-89a9-51a983223c4a', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Mantenimiento', 5, 'Increíble ambiente, me sentí parte del equipo.', '2026-10-09T00:00:00.000Z'),
  ('8105b1f5-0073-41f8-8987-108be0b65666', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Administración', 4, 'Interesante y entretenida.', '2026-10-09T00:00:00.000Z'),
  ('d1d84d07-43b9-44c3-8cbd-7462b3c0741e', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Administración', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-10-09T00:00:00.000Z'),
  ('8a2f30ab-7ceb-4c05-8d4b-814daae3619b', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Administración', 5, '', '2026-10-09T00:00:00.000Z'),
  ('802df688-6732-40e0-88e7-3e4b7d8263c6', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Ventas', 5, 'Increíble ambiente, me sentí parte del equipo.', '2026-10-09T00:00:00.000Z'),
  ('df8fe752-3913-4082-84c8-4bf443f8a313', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Talento Humano', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-10-09T00:00:00.000Z'),
  ('ad08253c-297f-4fc3-83f0-ff8ec18b04e9', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 4, '', '2026-10-16T00:00:00.000Z'),
  ('038eb7b7-0d90-4fd9-8fe2-a9ba74d382b9', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 3, 'Estuvo normal, nada fuera de lo común.', '2026-10-16T00:00:00.000Z'),
  ('20696e16-50b9-4e00-80b0-4e61bd235e12', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 4, 'Interesante y entretenida.', '2026-10-16T00:00:00.000Z'),
  ('ca67a9b7-39bf-49cc-8476-2c1b62169d99', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 5, 'Increíble ambiente, me sentí parte del equipo.', '2026-10-16T00:00:00.000Z'),
  ('5e832dd2-330e-43e6-8c3f-6b25159dc63f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 4, 'Interesante y entretenida.', '2026-10-16T00:00:00.000Z'),
  ('c147ef2b-10df-4fa2-8903-ff427045f12f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 4, '', '2026-10-16T00:00:00.000Z'),
  ('36b355d3-c480-43ba-8e3e-ff601caab92e', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 4, 'Buena actividad, aunque el horario podría mejorar.', '2026-10-16T00:00:00.000Z'),
  ('5aa55525-54c8-4558-8f41-59bbe017f8fb', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-10-16T00:00:00.000Z'),
  ('bf4f29de-0eec-4a1e-856d-5f01f318c5e3', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-10-16T00:00:00.000Z'),
  ('9ef97960-17ea-46b7-800a-0d20ae82d69c', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 4, 'Interesante y entretenida.', '2026-10-16T00:00:00.000Z'),
  ('f50b40c1-bede-4ce4-8081-9f8982530944', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 4, '', '2026-10-16T00:00:00.000Z'),
  ('39ad3a32-fd75-48c5-8d3a-3bb1868e2b86', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 4, 'Buena actividad, aunque el horario podría mejorar.', '2026-10-16T00:00:00.000Z'),
  ('4a94545e-a11c-4d05-8386-784b4a0755c9', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 5, '', '2026-10-16T00:00:00.000Z'),
  ('34643745-db94-457d-892a-3e002ca6e6be', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-10-16T00:00:00.000Z'),
  ('6c7ba4da-386d-4ccc-8bbe-15085aa27976', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 3, 'Estuvo bien pero empezó tarde.', '2026-10-16T00:00:00.000Z'),
  ('2f93c566-8db0-4e1b-8dc4-c7e1286f03e2', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 4, 'Buena actividad, aunque el horario podría mejorar.', '2026-10-16T00:00:00.000Z'),
  ('e802e368-2eb8-477c-83b5-15d7c2d07447', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 3, 'Estuvo bien pero empezó tarde.', '2026-10-16T00:00:00.000Z'),
  ('664e2b06-8482-4f48-833d-1149bb7d09a7', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-10-16T00:00:00.000Z'),
  ('0949eec4-74c1-493d-80e1-1c92f5fdcb0c', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Producción', 3, 'Estuvo normal, nada fuera de lo común.', '2026-10-16T00:00:00.000Z'),
  ('6318483b-6fef-4a77-8204-82d0ccb2c563', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mantenimiento', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-10-16T00:00:00.000Z'),
  ('07acc5ed-77ab-42e1-8870-3272807101ad', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mantenimiento', 3, 'Estuvo normal, nada fuera de lo común.', '2026-10-16T00:00:00.000Z'),
  ('21d077ff-7a51-4ed1-8640-999d2ebe941b', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mantenimiento', 3, 'Estuvo bien pero empezó tarde.', '2026-10-16T00:00:00.000Z'),
  ('b261b4aa-2afe-4073-84d7-7cd07f9c133a', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mantenimiento', 3, 'Estuvo bien pero empezó tarde.', '2026-10-16T00:00:00.000Z'),
  ('0d971d56-1849-44e1-8849-39aa3fa458b7', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mantenimiento', 3, 'Estuvo normal, nada fuera de lo común.', '2026-10-16T00:00:00.000Z'),
  ('d9c24898-0e03-4f17-8b83-099c1b74834e', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mantenimiento', 4, '', '2026-10-16T00:00:00.000Z'),
  ('45a6b1a7-28c8-445b-8519-3f06fce2f323', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mantenimiento', 4, 'Buena actividad, aunque el horario podría mejorar.', '2026-10-16T00:00:00.000Z'),
  ('9f0af0ae-577c-434d-8dcc-2c89c18a69d2', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Mantenimiento', 4, 'Bien organizada, solo faltó un poco más de tiempo.', '2026-10-16T00:00:00.000Z'),
  ('1e0e23f0-f47b-4155-8d99-0a6c530b94a7', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Logística', 3, 'Estuvo normal, nada fuera de lo común.', '2026-10-16T00:00:00.000Z'),
  ('c310f9a5-0cc6-497a-8a87-c4882bd1737b', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Logística', 3, '', '2026-10-16T00:00:00.000Z'),
  ('16a6f6e8-4e5a-4826-8f0f-da7170f96f71', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Logística', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-10-16T00:00:00.000Z'),
  ('06f9d946-eeb5-44a9-8d56-b59fe0fe200a', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Logística', 5, 'Excelente actividad, nos sirvió mucho para conocernos entre áreas.', '2026-10-16T00:00:00.000Z'),
  ('c1f756be-3976-437b-8dbd-0d4f1f0a39fe', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Logística', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-10-16T00:00:00.000Z'),
  ('e0b8abb1-0b37-4e2e-889d-517270b10d42', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Logística', 4, 'Interesante y entretenida.', '2026-10-16T00:00:00.000Z'),
  ('6d26fe9c-0439-49fb-81d8-63169df66274', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Administración', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-10-16T00:00:00.000Z'),
  ('8942a084-7e49-4fda-8ada-ae6b24d3fe67', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Administración', 3, 'Estuvo bien pero empezó tarde.', '2026-10-16T00:00:00.000Z'),
  ('c08aa99f-7da3-4dd9-8fb2-9ef4bb613166', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Administración', 3, 'Estuvo normal, nada fuera de lo común.', '2026-10-16T00:00:00.000Z'),
  ('73678568-a35a-44d0-80a5-6f4badbb2460', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Ventas', 5, 'Súper útil y motivador.', '2026-10-16T00:00:00.000Z'),
  ('927e6fff-c224-4d8b-843c-1943586c0f9c', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Ventas', 5, 'Súper útil y motivador.', '2026-10-16T00:00:00.000Z'),
  ('0c96ae99-9b4d-44bb-8ea7-b0ebf977770b', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Ventas', 5, 'Increíble ambiente, me sentí parte del equipo.', '2026-10-16T00:00:00.000Z'),
  ('81c6238b-d468-448c-8832-84547a251c98', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Ventas', 5, 'Muy bien organizada y divertida, gracias a Talento Humano.', '2026-10-16T00:00:00.000Z'),
  ('d3ccdbff-4448-4327-8ed9-fea5dfe4776f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Ventas', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-10-16T00:00:00.000Z'),
  ('2746a14a-5541-4bdb-8465-d201c3e3342a', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Talento Humano', 3, 'Estuvo normal, nada fuera de lo común.', '2026-10-16T00:00:00.000Z'),
  ('314ee7dd-a5f8-4f1c-85ff-b691848ae1ff', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Talento Humano', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-10-16T00:00:00.000Z'),
  ('dec88778-f03a-4d42-86a7-87006417c680', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Tecnología', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-10-16T00:00:00.000Z'),
  ('4517f24a-8039-4f05-8e4e-561d218425d5', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Tecnología', 3, '', '2026-10-16T00:00:00.000Z'),
  ('8dc890c4-9d6a-40f9-8cc6-3f0b2c2b7960', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Tecnología', 4, 'Buena actividad, aunque el horario podría mejorar.', '2026-10-16T00:00:00.000Z'),
  ('2b269de1-2de9-476f-8d4f-2857e04f576d', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Producción', 5, 'Súper útil y motivador.', '2026-10-23T00:00:00.000Z'),
  ('d4409d03-6578-4220-8576-a9260e259a15', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Producción', 4, 'Bien organizada, solo faltó un poco más de tiempo.', '2026-10-23T00:00:00.000Z'),
  ('4185b56d-326f-416d-8473-44cb833a42ef', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Producción', 5, 'Súper útil y motivador.', '2026-10-23T00:00:00.000Z'),
  ('ad6cc41f-5ddd-465a-820d-e12eadfdc5f2', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Producción', 5, 'Me encantó, ojalá se repita pronto.', '2026-10-23T00:00:00.000Z'),
  ('ba15885f-23fc-47fa-85c8-6f0c4660fdb9', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Mantenimiento', 5, 'Increíble ambiente, me sentí parte del equipo.', '2026-10-23T00:00:00.000Z'),
  ('bf9c12f0-93eb-45e8-8bf8-3ddd35068b72', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Mantenimiento', 4, 'Interesante y entretenida.', '2026-10-23T00:00:00.000Z'),
  ('6239755a-c98d-4a73-8088-567e5b72ea1c', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Mantenimiento', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-10-23T00:00:00.000Z'),
  ('5680f86b-debf-4fa9-8aa5-0d0b139f9028', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Mantenimiento', 5, 'Muy bien organizada y divertida, gracias a Talento Humano.', '2026-10-23T00:00:00.000Z'),
  ('24e3e481-2c98-436d-83fa-028b8c21f105', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Logística', 4, 'Buena actividad, aunque el horario podría mejorar.', '2026-10-23T00:00:00.000Z'),
  ('2d207acc-100d-4211-8e05-d6b191e22b2d', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Logística', 4, '', '2026-10-23T00:00:00.000Z'),
  ('6ba6e530-7011-4c7d-88d0-aece6bf0b13f', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Administración', 4, '', '2026-10-23T00:00:00.000Z'),
  ('5eba4a0f-34be-4a3f-823a-c35595ba24dc', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Administración', 5, 'Muy bien organizada y divertida, gracias a Talento Humano.', '2026-10-23T00:00:00.000Z'),
  ('58383b5f-faf0-4d89-8781-ee0e358084ee', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Ventas', 5, 'Me encantó, ojalá se repita pronto.', '2026-10-23T00:00:00.000Z'),
  ('dd218a88-36c9-4ceb-85fc-2005484de86c', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Ventas', 5, 'Excelente actividad, nos sirvió mucho para conocernos entre áreas.', '2026-10-23T00:00:00.000Z'),
  ('a2ec7826-34bb-4d41-8ee1-def0ec937956', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Ventas', 5, 'Increíble ambiente, me sentí parte del equipo.', '2026-10-23T00:00:00.000Z'),
  ('69521af4-d9cb-4a43-89f2-ff004ce3321c', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Ventas', 5, 'Excelente actividad, nos sirvió mucho para conocernos entre áreas.', '2026-10-23T00:00:00.000Z'),
  ('72115a0b-a642-4b7f-8193-f9359225da69', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Ventas', 5, 'Muy bien organizada y divertida, gracias a Talento Humano.', '2026-10-23T00:00:00.000Z'),
  ('b9ee74de-3f53-4396-8fa9-b67103a25b80', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Ventas', 5, 'Increíble ambiente, me sentí parte del equipo.', '2026-10-23T00:00:00.000Z'),
  ('8cdf677c-2f9c-4776-8fd1-cb7d8e06eda8', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Talento Humano', 4, 'Interesante y entretenida.', '2026-10-23T00:00:00.000Z'),
  ('bc6e516a-f552-4bb6-8130-c989b1894e4b', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Producción', 5, 'Súper útil y motivador.', '2026-11-05T00:00:00.000Z'),
  ('2d4c2d44-1d4e-456f-85f1-9b4b34d6061d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Producción', 4, 'Interesante y entretenida.', '2026-11-05T00:00:00.000Z'),
  ('4b6df31f-6c2e-4a92-84d5-63843f0a08fd', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Producción', 5, 'Súper útil y motivador.', '2026-11-05T00:00:00.000Z'),
  ('d6f8df8d-0ed8-45b9-8782-d0f4cfcc8c6f', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Producción', 4, 'Bien organizada, solo faltó un poco más de tiempo.', '2026-11-05T00:00:00.000Z'),
  ('c1ba83b1-6ca5-45f5-8e25-0e3c5781adee', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Producción', 5, 'Excelente actividad, nos sirvió mucho para conocernos entre áreas.', '2026-11-05T00:00:00.000Z'),
  ('10df1040-8be1-43ea-85bf-168797f84aed', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Producción', 4, '', '2026-11-05T00:00:00.000Z'),
  ('8c8264c3-db52-4b21-8cb3-36f491d10378', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Producción', 5, 'Excelente actividad, nos sirvió mucho para conocernos entre áreas.', '2026-11-05T00:00:00.000Z'),
  ('9d6d7150-0f87-4fc8-865e-759335774fb7', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Producción', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-11-05T00:00:00.000Z'),
  ('9b88ba78-f759-49fd-82f7-f544571615eb', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Producción', 5, 'Me encantó, ojalá se repita pronto.', '2026-11-05T00:00:00.000Z'),
  ('e854e1a5-d31f-4b42-8ad5-80c2d9567ab7', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Producción', 4, 'Interesante y entretenida.', '2026-11-05T00:00:00.000Z'),
  ('77eb66ad-6834-4a33-83e5-162da6fb792a', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Producción', 4, 'Interesante y entretenida.', '2026-11-05T00:00:00.000Z'),
  ('e60edb1e-6942-44c9-8837-d6b70edece4e', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Producción', 4, 'Buena actividad, aunque el horario podría mejorar.', '2026-11-05T00:00:00.000Z'),
  ('267b52c2-0a8b-4294-81c9-a6e3bfe61587', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Producción', 4, 'Interesante y entretenida.', '2026-11-05T00:00:00.000Z'),
  ('bc235e06-89f7-4aec-870e-46cd76e93799', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Producción', 3, '', '2026-11-05T00:00:00.000Z'),
  ('b50bea83-634a-4022-85a0-29bdaa426b4f', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Producción', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-11-05T00:00:00.000Z'),
  ('63379715-f7e3-4f74-8da5-c17c10a60c64', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Mantenimiento', 5, 'Increíble ambiente, me sentí parte del equipo.', '2026-11-05T00:00:00.000Z'),
  ('54e90186-e445-4246-8e5c-bb9004646ab7', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Mantenimiento', 3, '', '2026-11-05T00:00:00.000Z'),
  ('43333905-468f-4fc6-8842-1dae04b86e10', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Mantenimiento', 4, 'Interesante y entretenida.', '2026-11-05T00:00:00.000Z'),
  ('d5be8020-5e84-4b65-8c90-c903af91fb41', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Mantenimiento', 5, 'Súper útil y motivador.', '2026-11-05T00:00:00.000Z'),
  ('5beccba6-cd7e-47a5-8984-7b192e2a3f9f', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Logística', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-11-05T00:00:00.000Z'),
  ('2b44939f-68c9-4c39-88ef-9a59a119fdc4', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Logística', 5, '', '2026-11-05T00:00:00.000Z'),
  ('38c10ea9-981d-4d56-83ed-10a6dce5b407', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Logística', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-11-05T00:00:00.000Z'),
  ('845ba557-9874-4586-81f3-050e658db25d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Logística', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-11-05T00:00:00.000Z'),
  ('7638ec7f-feb6-4d2a-8a5e-a1db3dfda3f2', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Logística', 5, 'Increíble ambiente, me sentí parte del equipo.', '2026-11-05T00:00:00.000Z'),
  ('68c26dca-1e41-4512-8df2-205ec0b87ce4', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Logística', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-11-05T00:00:00.000Z'),
  ('64f38a70-bcb4-4da5-8d63-636ff15a49ab', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Administración', 5, 'Súper útil y motivador.', '2026-11-05T00:00:00.000Z'),
  ('250b9201-6375-4add-8faf-64dac9249981', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Administración', 3, 'Estuvo bien pero empezó tarde.', '2026-11-05T00:00:00.000Z'),
  ('d75c4354-dbda-4ea9-8d9b-f5334c632376', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Administración', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-11-05T00:00:00.000Z'),
  ('a5677082-4b57-42de-878a-702c31260ebb', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Administración', 5, '', '2026-11-05T00:00:00.000Z'),
  ('78646e56-068d-4733-8e0c-4a33b5f93c37', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Administración', 4, 'Bien organizada, solo faltó un poco más de tiempo.', '2026-11-05T00:00:00.000Z'),
  ('8d4230d9-8b84-4df8-87dc-76c0ac06b49b', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Administración', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-11-05T00:00:00.000Z'),
  ('9c1994f5-68f6-4d02-8804-bf7861ab27e8', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Administración', 4, '', '2026-11-05T00:00:00.000Z'),
  ('813bfaf1-f9e7-469b-8320-bfba4ee6cc88', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Administración', 4, 'Interesante y entretenida.', '2026-11-05T00:00:00.000Z'),
  ('be5cec5c-d4cc-4c29-8af1-18cb5c06d470', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Ventas', 4, 'Bien organizada, solo faltó un poco más de tiempo.', '2026-11-05T00:00:00.000Z'),
  ('c47d920e-2d78-4a71-856e-827329315812', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Ventas', 5, 'Excelente actividad, nos sirvió mucho para conocernos entre áreas.', '2026-11-05T00:00:00.000Z'),
  ('a953609a-8c97-4020-877b-87592d73d6c6', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Ventas', 4, 'Buena actividad, aunque el horario podría mejorar.', '2026-11-05T00:00:00.000Z'),
  ('39be93cf-6bf7-460f-8c76-33773ed68b92', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Ventas', 4, 'Buena actividad, aunque el horario podría mejorar.', '2026-11-05T00:00:00.000Z'),
  ('559e9042-1995-454e-8d42-266b7185997d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Ventas', 4, 'Buena actividad, aunque el horario podría mejorar.', '2026-11-05T00:00:00.000Z'),
  ('66fae6b7-9fb2-4e0f-870d-65f8f24652ff', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Ventas', 5, 'Súper útil y motivador.', '2026-11-05T00:00:00.000Z'),
  ('f76f5b58-c6e9-4bd7-806c-c21c834b038a', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Ventas', 5, 'Increíble ambiente, me sentí parte del equipo.', '2026-11-05T00:00:00.000Z'),
  ('e53b385e-b956-49fd-8d9b-4dcd97b8b647', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Ventas', 4, 'Bien organizada, solo faltó un poco más de tiempo.', '2026-11-05T00:00:00.000Z'),
  ('95a4a186-c5af-4ba2-85bf-29106c975968', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Talento Humano', 5, 'Me encantó, ojalá se repita pronto.', '2026-11-05T00:00:00.000Z'),
  ('6beea048-a205-4279-81b5-3155274a1914', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Talento Humano', 4, 'Bien organizada, solo faltó un poco más de tiempo.', '2026-11-05T00:00:00.000Z'),
  ('cc709188-671f-48c2-8a58-d5207d9380f8', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Tecnología', 5, 'Me encantó, ojalá se repita pronto.', '2026-11-05T00:00:00.000Z'),
  ('bface4fd-8ff2-49db-8de8-da0d07083167', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Tecnología', 3, 'Estuvo bien pero empezó tarde.', '2026-11-05T00:00:00.000Z'),
  ('c06212e4-646b-4de7-8310-2dd8ba38fc92', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Tecnología', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-11-05T00:00:00.000Z'),
  ('d019c6e7-a1ff-42ae-8459-00bfaa9887e1', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Tecnología', 3, 'Estuvo normal, nada fuera de lo común.', '2026-11-05T00:00:00.000Z'),
  ('1f30f1dd-ef50-43ee-8af4-5585e7345857', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Producción', 4, 'Bien organizada, solo faltó un poco más de tiempo.', '2026-11-06T00:00:00.000Z'),
  ('94faa7da-beda-4f9f-877b-3acc67ce27f5', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Mantenimiento', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-11-06T00:00:00.000Z'),
  ('7c262a27-7d93-48b9-82cb-3732a37beb8c', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Administración', 4, 'Buena actividad, aunque el horario podría mejorar.', '2026-11-06T00:00:00.000Z'),
  ('90b23e86-4ce9-4987-8126-ec8e3e932a8f', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Administración', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-11-06T00:00:00.000Z'),
  ('1afa55ee-36be-49c9-82f4-5aa98fae5fa6', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Ventas', 3, 'Estuvo normal, nada fuera de lo común.', '2026-11-06T00:00:00.000Z'),
  ('2132ebbb-e13a-44c7-84d1-3ae65b395d4c', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Ventas', 5, 'Súper útil y motivador.', '2026-11-06T00:00:00.000Z'),
  ('4d7044e9-73ca-4ced-8a7c-22cd88c7f2a5', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Tecnología', 4, 'Interesante y entretenida.', '2026-11-06T00:00:00.000Z'),
  ('c7f5a04d-356d-4059-8ab9-e00dc048c761', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Tecnología', 5, 'Increíble ambiente, me sentí parte del equipo.', '2026-11-06T00:00:00.000Z'),
  ('ce716724-572e-4784-8987-efb9c589a713', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Producción', 4, 'Bien organizada, solo faltó un poco más de tiempo.', '2026-11-14T00:00:00.000Z'),
  ('9f4e9dca-9013-4c00-8890-75b37f5ae3e1', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Producción', 4, 'Interesante y entretenida.', '2026-11-14T00:00:00.000Z'),
  ('1ed47ff8-9790-4785-8396-9ae8fd87fefe', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Producción', 5, 'Súper útil y motivador.', '2026-11-14T00:00:00.000Z'),
  ('faadee19-c9b9-4f19-8b56-353c372caf16', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Producción', 4, 'Interesante y entretenida.', '2026-11-14T00:00:00.000Z'),
  ('55a9df75-4fb2-4c9f-8f63-ae83c0359cd0', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Producción', 4, 'Bien organizada, solo faltó un poco más de tiempo.', '2026-11-14T00:00:00.000Z'),
  ('005f4567-2e2a-4240-886a-65c2eed1deed', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Producción', 5, '', '2026-11-14T00:00:00.000Z'),
  ('78055045-7994-4be7-854a-af207caef828', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Producción', 5, 'Me encantó, ojalá se repita pronto.', '2026-11-14T00:00:00.000Z'),
  ('c2e0b8e2-873e-4bb7-8545-5175b8e0ea5a', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Producción', 5, 'Súper útil y motivador.', '2026-11-14T00:00:00.000Z'),
  ('7e04ce08-d2bd-4bbe-82ba-5e73ef5909c2', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Mantenimiento', 5, 'Increíble ambiente, me sentí parte del equipo.', '2026-11-14T00:00:00.000Z'),
  ('40e8ce65-3cd6-43f0-88ed-3f24f28a9b3b', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Mantenimiento', 5, '', '2026-11-14T00:00:00.000Z'),
  ('c8bc6bb2-ebbf-4111-8ee9-ca2aa53f02c7', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Mantenimiento', 5, '', '2026-11-14T00:00:00.000Z'),
  ('ced06772-6241-471d-8bb9-36a482dc2302', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Logística', 5, 'Muy bien organizada y divertida, gracias a Talento Humano.', '2026-11-14T00:00:00.000Z'),
  ('9407a0c7-88be-430a-8631-38c04d693001', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Administración', 5, 'Me encantó, ojalá se repita pronto.', '2026-11-14T00:00:00.000Z'),
  ('d218b9c3-0d77-4f0a-821c-0fc622ad11bb', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Administración', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-11-14T00:00:00.000Z'),
  ('fb464b40-0ef3-4d79-8683-741f843bc610', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Ventas', 4, '', '2026-11-14T00:00:00.000Z'),
  ('37029e6e-f689-4bc7-87d4-f6543185652e', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Ventas', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-11-14T00:00:00.000Z'),
  ('12168bef-fdaf-4682-8498-c1f16d20a097', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Ventas', 5, 'Excelente actividad, nos sirvió mucho para conocernos entre áreas.', '2026-11-14T00:00:00.000Z'),
  ('49354ae2-0a83-41e7-8af0-8a415bc32bde', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Ventas', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-11-14T00:00:00.000Z'),
  ('8221908d-bbf4-4b31-827b-4e2e55350938', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Talento Humano', 5, '', '2026-11-14T00:00:00.000Z'),
  ('71898874-c637-4a87-8187-7ea391c24ebf', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Talento Humano', 5, 'Muy bien organizada y divertida, gracias a Talento Humano.', '2026-11-14T00:00:00.000Z'),
  ('d5bbb103-634e-4776-8fcd-a170906f3802', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Talento Humano', 5, '', '2026-11-14T00:00:00.000Z'),
  ('26ad452f-6b04-4925-8c81-62f62a7ecbf5', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Tecnología', 5, 'Me encantó, ojalá se repita pronto.', '2026-11-14T00:00:00.000Z'),
  ('1abaa11f-bfa2-4454-8fd9-f3fb4ad59683', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Tecnología', 4, 'Interesante y entretenida.', '2026-11-14T00:00:00.000Z'),
  ('207c13d1-b01d-4885-8e31-dbe5978cc8e3', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Producción', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-11-19T00:00:00.000Z'),
  ('375784df-e7dc-4896-8fa5-422a25c1761d', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Producción', 4, 'Interesante y entretenida.', '2026-11-19T00:00:00.000Z'),
  ('b8f057a4-563c-4328-8746-56f0606c0424', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Producción', 3, '', '2026-11-19T00:00:00.000Z'),
  ('f81f500e-d530-4ef5-8b5a-9d4f8742d508', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Mantenimiento', 3, 'Estuvo normal, nada fuera de lo común.', '2026-11-19T00:00:00.000Z'),
  ('2014b3b4-3b87-4346-8f4f-c92cd72cf3b9', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Mantenimiento', 3, 'Estuvo normal, nada fuera de lo común.', '2026-11-19T00:00:00.000Z'),
  ('f32f253e-49e8-4e58-8caf-bf166d73fd4b', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Logística', 4, '', '2026-11-19T00:00:00.000Z'),
  ('fb0cbad9-7397-4c5a-8754-1e14a7ccd4f0', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Administración', 4, 'Interesante y entretenida.', '2026-11-19T00:00:00.000Z'),
  ('ce0f6dbb-c58b-45a7-8217-812c57ce80aa', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Ventas', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-11-19T00:00:00.000Z'),
  ('47595e56-8ee6-4f6b-8b76-4c7aabb06c27', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Ventas', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-11-19T00:00:00.000Z'),
  ('d227a1a1-0c24-4647-83ec-01b2fb827aab', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Ventas', 4, 'Buena actividad, aunque el horario podría mejorar.', '2026-11-19T00:00:00.000Z'),
  ('c5cdcca0-7232-41db-8f1b-91d02b94a376', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Talento Humano', 3, '', '2026-11-19T00:00:00.000Z'),
  ('2c61067a-f5bc-4269-8a23-884b46be90c6', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Talento Humano', 4, 'Interesante y entretenida.', '2026-11-19T00:00:00.000Z'),
  ('60e4c56c-9578-4e69-8f56-ce1a3118b7af', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Tecnología', 3, 'Estuvo normal, nada fuera de lo común.', '2026-11-19T00:00:00.000Z'),
  ('46ccb546-41cf-40c0-8907-649f74e22b33', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Tecnología', 3, 'Estuvo bien pero empezó tarde.', '2026-11-19T00:00:00.000Z'),
  ('94deb404-36a6-4579-852d-4116e3484cec', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Tecnología', 4, 'Interesante y entretenida.', '2026-11-19T00:00:00.000Z'),
  ('378eacd4-c9b3-4bc1-84e7-45d31e3303e4', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Logística', 3, 'Estuvo bien pero empezó tarde.', '2026-11-20T00:00:00.000Z'),
  ('cb540e16-e85d-4300-80ee-f87ebb8ca4cb', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Logística', 3, 'Estuvo bien pero empezó tarde.', '2026-11-20T00:00:00.000Z'),
  ('8a26f40a-c83e-494f-808d-b74b8253c745', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Logística', 3, '', '2026-11-20T00:00:00.000Z'),
  ('1c8e690d-f755-4b14-8bc7-8ecfff6261a6', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Administración', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-11-20T00:00:00.000Z'),
  ('23e72914-644b-4831-8e08-1e88f093cd17', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Administración', 2, 'Me pareció aburrida y muy larga.', '2026-11-20T00:00:00.000Z'),
  ('e325d0fb-b718-4ca4-810c-a4bbc78dbacf', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Administración', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-11-20T00:00:00.000Z'),
  ('3a2f2bd0-3d81-4df0-8f9f-e0864ade82e8', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Ventas', 3, 'Estuvo bien pero empezó tarde.', '2026-11-20T00:00:00.000Z'),
  ('72d74d3e-9329-4126-8d7e-ef1ecae9a2d9', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Ventas', 3, 'Estuvo normal, nada fuera de lo común.', '2026-11-20T00:00:00.000Z'),
  ('d9a6231f-4adb-4be0-8925-26068710ee3d', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Ventas', 4, 'Interesante y entretenida.', '2026-11-20T00:00:00.000Z'),
  ('6e366989-7df4-4531-8a78-5c2904c6e88d', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Ventas', 3, 'Regular, la idea es buena pero se puede mejorar.', '2026-11-20T00:00:00.000Z'),
  ('fee0865a-1a72-4c2c-8fdc-6f6b97815432', '71c9aad5-76de-46b4-8c74-5912afd91040', 'Tecnología', 2, 'El lugar era incómodo y hacía mucho calor.', '2026-11-20T00:00:00.000Z'),
  ('673299bd-2f4a-434c-820a-995a35d36d2e', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Producción', 4, 'Me gustó bastante, fue agradable compartir con otros compañeros.', '2026-11-27T00:00:00.000Z'),
  ('b1537798-0a0f-44db-8f7c-feaa133f5aaf', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Producción', 5, 'Increíble ambiente, me sentí parte del equipo.', '2026-11-27T00:00:00.000Z'),
  ('ee010236-083e-4dea-8a9d-d61866c5dce2', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Mantenimiento', 4, 'Buena actividad, aunque el horario podría mejorar.', '2026-11-27T00:00:00.000Z'),
  ('849f3fb4-2faa-4940-8731-84bcf0429533', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Ventas', 5, 'Increíble ambiente, me sentí parte del equipo.', '2026-11-27T00:00:00.000Z'),
  ('96788abe-0a8f-4244-8433-c087e91be969', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'Tecnología', 5, '', '2026-11-27T00:00:00.000Z');

insert into correos (id, inscripcion_id, actividad_id, para, asunto, cuerpo, estado, detalle, creado_en) values
  ('64a1fb54-9a9b-4560-87e3-7cc77f34fae7', '4563aee3-df79-4976-8cb4-a5a69f458a33', '8b341fa5-a989-4878-8fce-f54f729797e9', 'm***@industriasdelta.com', 'Tu código de entrada: BBK7J3 · Bienvenida a los nuevos ingresos', 'Hola, Mariana Martínez:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: BBK7J3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('f787bd75-1739-4c70-868b-c1c79ba544b9', 'da7ef27d-05df-460d-893b-a5c7813c0e73', '8b341fa5-a989-4878-8fce-f54f729797e9', 'm***@industriasdelta.com', 'Tu código de entrada: DZWPVK · Bienvenida a los nuevos ingresos', 'Hola, Mariana Mendoza:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: DZWPVK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('9a3513e1-f080-47d1-8dd4-2e86bfffc503', 'dc523088-bddb-425a-8476-474640891e20', '8b341fa5-a989-4878-8fce-f54f729797e9', 'r***@industriasdelta.com', 'Tu código de entrada: LUPDGF · Bienvenida a los nuevos ingresos', 'Hola, Rosa Silva:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: LUPDGF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('8f9c6a4c-b2ad-4b4f-8040-2e726f147a8b', 'd0b5b6c1-ce4b-4dcc-87eb-11925c1b4329', '8b341fa5-a989-4878-8fce-f54f729797e9', 'e***@industriasdelta.com', 'Tu código de entrada: AXKP29 · Bienvenida a los nuevos ingresos', 'Hola, Elena Rodríguez:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: AXKP29

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('9de496d2-2616-4ce9-8ad7-d0bee5ac6985', 'bfa900d9-7222-4ecb-893c-b7359804ea23', '8b341fa5-a989-4878-8fce-f54f729797e9', 'l***@industriasdelta.com', 'Tu código de entrada: JR26HC · Bienvenida a los nuevos ingresos', 'Hola, Laura Rodríguez:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: JR26HC

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('5646070b-e663-4339-8d80-4d44ea241a51', '1309d442-78ab-4046-84ea-70534fdd146a', '8b341fa5-a989-4878-8fce-f54f729797e9', 'm***@industriasdelta.com', 'Tu código de entrada: 45J4CR · Bienvenida a los nuevos ingresos', 'Hola, Manuel Vargas:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: 45J4CR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('af3ad70f-ab1c-4a4d-8062-cad4de711977', '50c068a2-ac7f-40da-8e98-cb987d5bf402', '8b341fa5-a989-4878-8fce-f54f729797e9', 'j***@industriasdelta.com', 'Tu código de entrada: WREWYJ · Bienvenida a los nuevos ingresos', 'Hola, José Gutiérrez:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: WREWYJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('e066d114-ffcf-40b2-8a08-7ef056d8d0ba', '676cce2e-ce5b-45e4-85a0-00b0279dfd07', '8b341fa5-a989-4878-8fce-f54f729797e9', 'm***@industriasdelta.com', 'Tu código de entrada: TDLGTL · Bienvenida a los nuevos ingresos', 'Hola, Manuel Silva:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: TDLGTL

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('1fcc5fab-55b1-44c9-81f5-430080e456de', '80767ee4-5cfe-49bb-8f0c-14f873431b32', '8b341fa5-a989-4878-8fce-f54f729797e9', 'd***@industriasdelta.com', 'Tu código de entrada: CG7BN7 · Bienvenida a los nuevos ingresos', 'Hola, Daniela Hernández:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: CG7BN7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('2c3ecbe1-7cfb-42b9-84af-f45e7d8db654', '9c5de40b-11a8-4978-808f-41955da1b94f', '8b341fa5-a989-4878-8fce-f54f729797e9', 'm***@industriasdelta.com', 'Tu código de entrada: RZ5KJD · Bienvenida a los nuevos ingresos', 'Hola, Mariana Romero:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: RZ5KJD

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('ed9fdf37-c40c-4aef-8993-51a6862c9e7b', '6ecb9b62-8d50-4322-81f0-b26bb23cedf3', '8b341fa5-a989-4878-8fce-f54f729797e9', 's***@industriasdelta.com', 'Tu código de entrada: Y4DHFG · Bienvenida a los nuevos ingresos', 'Hola, Sofía Rojas:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: Y4DHFG

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('c9da82bc-c788-47c6-8cb1-9ede69675922', '326084d6-7e6f-45ef-8c32-63b1a204174b', '8b341fa5-a989-4878-8fce-f54f729797e9', 'm***@industriasdelta.com', 'Tu código de entrada: QV7LNE · Bienvenida a los nuevos ingresos', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: QV7LNE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('09632e71-3e88-4bcc-8e8c-e59a8e7a1363', '1b496f11-2b50-4104-81c5-b692c6dd1f2e', '8b341fa5-a989-4878-8fce-f54f729797e9', 'a***@industriasdelta.com', 'Tu código de entrada: WCK68M · Bienvenida a los nuevos ingresos', 'Hola, Ángel Medina:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: WCK68M

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('0b8ffcae-05ad-4e4f-846d-7beef2f594e9', 'dba36619-4e89-48e1-8dfc-b2d664e95448', '8b341fa5-a989-4878-8fce-f54f729797e9', 'r***@industriasdelta.com', 'Tu código de entrada: BKZ3Z5 · Bienvenida a los nuevos ingresos', 'Hola, Rosa Medina:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: BKZ3Z5

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('c9e25106-e713-413d-8907-970d0dc1a274', '2cefbf0a-d5ae-486a-8cd0-231059e9803f', '8b341fa5-a989-4878-8fce-f54f729797e9', 'a***@industriasdelta.com', 'Tu código de entrada: 22D3MR · Bienvenida a los nuevos ingresos', 'Hola, Alejandro Pérez:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: 22D3MR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('bbd1021d-fbc6-4a14-8586-6010306e5b85', 'e14ef294-c2a5-4097-8b69-19627be6a12a', '8b341fa5-a989-4878-8fce-f54f729797e9', 'j***@industriasdelta.com', 'Tu código de entrada: VTQX9F · Bienvenida a los nuevos ingresos', 'Hola, Jesús García:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: VTQX9F

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('94ace33f-c53f-4dfc-8ecb-9acc515607cd', '96a1693f-bb05-4f5a-825e-4276e4561e63', '8b341fa5-a989-4878-8fce-f54f729797e9', 'v***@industriasdelta.com', 'Tu código de entrada: PSEK9T · Bienvenida a los nuevos ingresos', 'Hola, Valentina Mendoza:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: PSEK9T

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('790e518a-1085-4f10-84b8-fa16fc8819e6', '4840e74b-9b83-4540-86bc-a306239319ec', '8b341fa5-a989-4878-8fce-f54f729797e9', 'a***@industriasdelta.com', 'Tu código de entrada: 7Q5XME · Bienvenida a los nuevos ingresos', 'Hola, Adriana Castillo:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: 7Q5XME

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('8576dcbe-15b3-4de6-88c1-dbd67c83482c', 'e1821615-5280-4bd4-8511-a920a0edf025', '8b341fa5-a989-4878-8fce-f54f729797e9', 'r***@industriasdelta.com', 'Tu código de entrada: AKAKNY · Bienvenida a los nuevos ingresos', 'Hola, Ricardo Morales:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: AKAKNY

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('e196c2b6-3b05-4f97-8983-4daf45702a0b', 'f73a9147-ae05-442a-8ec2-d760a290b770', '8b341fa5-a989-4878-8fce-f54f729797e9', 'n***@industriasdelta.com', 'Tu código de entrada: RS2YQD · Bienvenida a los nuevos ingresos', 'Hola, Natalia Rojas:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: RS2YQD

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('b69b83c1-1480-4df3-8a59-3bebe9e956ba', 'baec2cca-5df7-4967-8920-0e69838ba922', '8b341fa5-a989-4878-8fce-f54f729797e9', 'e***@industriasdelta.com', 'Tu código de entrada: UHLVTM · Bienvenida a los nuevos ingresos', 'Hola, Eduardo Castillo:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: UHLVTM

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('df29bd57-f24d-4d60-8b93-a354c95e15a4', 'bda80c7c-c48c-4da3-8288-aaef1eecdc93', '8b341fa5-a989-4878-8fce-f54f729797e9', 'p***@industriasdelta.com', 'Tu código de entrada: KUTQTB · Bienvenida a los nuevos ingresos', 'Hola, Pedro González:

Confirmaste tu asistencia a «Bienvenida a los nuevos ingresos».

Tu código de entrada es: KUTQTB

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-09-25T00:00:00.000Z'),
  ('e3470db9-abe4-446a-8815-d6188970fd0c', '381ac558-d524-4637-8dc0-f909bc2a7664', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: FX9CJ8 · Uso correcto de los equipos de protección personal', 'Hola, María Pérez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: FX9CJ8

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('6263ab5e-0d71-451d-87e1-7b595d7006c4', 'e86e06e0-def9-4698-89c9-0e3b5979cbfb', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'l***@industriasdelta.com', 'Tu código de entrada: UDZQBQ · Uso correcto de los equipos de protección personal', 'Hola, Laura Pérez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: UDZQBQ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('9df701ea-34ef-4774-8183-fec00a618629', '28be8d72-9a60-4992-8325-7a3aa2daa689', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: 52JTZC · Uso correcto de los equipos de protección personal', 'Hola, Mariana Martínez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 52JTZC

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('1d7a1e93-a61c-47da-87ca-ae6f8899b823', 'be4b8fb1-a693-44a9-8ef2-d9dc83eb581f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'n***@industriasdelta.com', 'Tu código de entrada: YH6RWP · Uso correcto de los equipos de protección personal', 'Hola, Natalia García:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: YH6RWP

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('d43012f1-e518-4aae-8fb5-ef5c715c4ebe', '876186ab-4450-4d2c-8acf-525846baf70b', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'c***@industriasdelta.com', 'Tu código de entrada: WKKH2D · Uso correcto de los equipos de protección personal', 'Hola, Carolina Díaz:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: WKKH2D

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('88cea3b4-1dc4-40ee-8b08-c11f5f97b816', '7c96f4ce-5bf6-4ec2-8c9a-75cd10088194', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'c***@industriasdelta.com', 'Tu código de entrada: 9524BG · Uso correcto de los equipos de protección personal', 'Hola, Carlos Castillo:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 9524BG

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('66e01929-4e5e-4120-8900-c187c75aa15a', 'a07320fc-a0c6-4b24-894c-cb6239802588', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: UZN7HE · Uso correcto de los equipos de protección personal', 'Hola, Miguel Rodríguez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: UZN7HE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('91dc3d70-608e-4349-8243-84ef1c92bce4', 'ffe2e1fb-e2f3-4ea0-8c97-636130ecdc21', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'c***@industriasdelta.com', 'Tu código de entrada: DQ6WJR · Uso correcto de los equipos de protección personal', 'Hola, Carlos García:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: DQ6WJR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('b5e6507c-1d66-4f14-8f3e-6829fe224897', 'f1a52868-189d-476e-8dd0-7f3334fdc265', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: 7KHMDL · Uso correcto de los equipos de protección personal', 'Hola, Mariana Silva:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 7KHMDL

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('048ef29d-74a2-436e-81af-e0fcf787e6bd', '62db5da5-410a-489f-8e2e-bd985666a74d', '1707dde3-a78f-40e6-8b1d-0db22a594009', 's***@industriasdelta.com', 'Tu código de entrada: TGXFVY · Uso correcto de los equipos de protección personal', 'Hola, Sofía Vargas:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: TGXFVY

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('c9177e45-82d2-44d0-865b-f867f54ee711', '23fdf16e-2e0c-4e24-86c9-757325c523c3', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: P8HMN5 · Uso correcto de los equipos de protección personal', 'Hola, Mariana Silva:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: P8HMN5

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('e3127410-d547-450c-893c-19ecc3119688', '5b4f21dc-b6ed-434c-83ff-ecb2e332eb1f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'o***@industriasdelta.com', 'Tu código de entrada: DNYETB · Uso correcto de los equipos de protección personal', 'Hola, Óscar Morales:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: DNYETB

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('f52ae012-259f-45b5-8f6b-3ac3e1eab3cc', 'fa5c69f7-3534-47e5-89ce-c900355d9e74', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: LLWAYL · Uso correcto de los equipos de protección personal', 'Hola, Mariana Ramírez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: LLWAYL

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('8d429f70-1d4e-4d46-835a-e2ce959cb4d2', '6eb8c7fe-94c9-4847-89e2-5904ce72dd48', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'a***@industriasdelta.com', 'Tu código de entrada: G8VAG3 · Uso correcto de los equipos de protección personal', 'Hola, Alejandro Ramírez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: G8VAG3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('e8f131db-ae2d-431a-8a6e-757b85d4063c', '208cd85f-ee49-4695-8f66-09dc91edfbe9', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'r***@industriasdelta.com', 'Tu código de entrada: 3SPZBF · Uso correcto de los equipos de protección personal', 'Hola, Rosa Silva:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 3SPZBF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('0a55d896-6647-440b-87cb-a0fefc8a3aa7', '237221d1-d345-4536-843a-541c32785491', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: 7BGPA9 · Uso correcto de los equipos de protección personal', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 7BGPA9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('519fb801-c414-4c5d-837d-8984eab6c26c', '663c761b-d2f8-41d4-8517-8613000547a4', '1707dde3-a78f-40e6-8b1d-0db22a594009', 's***@industriasdelta.com', 'Tu código de entrada: QATCFH · Uso correcto de los equipos de protección personal', 'Hola, Sofía Romero:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: QATCFH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('492476dc-3275-4a68-8294-31daee3a7873', '31f23dc1-5436-4d7d-8c58-7a988a2a1a48', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'a***@industriasdelta.com', 'Tu código de entrada: G8TMMD · Uso correcto de los equipos de protección personal', 'Hola, Alejandro Rodríguez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: G8TMMD

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('d0278b1d-f40d-40f4-8b78-b3c659d8c79a', 'c1dc279b-197c-4dd9-8103-4fb199ceae6c', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'h***@industriasdelta.com', 'Tu código de entrada: J22PF6 · Uso correcto de los equipos de protección personal', 'Hola, Héctor Martínez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: J22PF6

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('feacedad-c66a-42b6-86f1-50d1e2578434', 'b25ce0ae-dd73-46ed-81a6-4473748730ed', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'e***@industriasdelta.com', 'Tu código de entrada: 5689WK · Uso correcto de los equipos de protección personal', 'Hola, Eduardo Ramírez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 5689WK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('efb1d499-6747-4ffd-8ec7-1fd2e15fa8ab', '89687ddc-d85b-495d-870b-1fefb9df4567', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'c***@industriasdelta.com', 'Tu código de entrada: MG4CSY · Uso correcto de los equipos de protección personal', 'Hola, Carlos Rodríguez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: MG4CSY

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('3bd659fc-9af8-40d8-8c74-292c4635f9e9', 'ec4464b4-4e42-499e-8ecc-2ba459cd817e', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: NND3N8 · Uso correcto de los equipos de protección personal', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: NND3N8

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('eb423a9f-96a1-4603-8a40-42d29da183af', 'eb50b881-01b3-43bb-8beb-e08f36c03ed8', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'e***@industriasdelta.com', 'Tu código de entrada: RLGVGW · Uso correcto de los equipos de protección personal', 'Hola, Eduardo Mendoza:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: RLGVGW

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('398ed771-69e5-4feb-8694-c356d043e901', '6ba041ed-4b7c-479d-8df5-772f801d54d7', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'a***@industriasdelta.com', 'Tu código de entrada: VEEGCH · Uso correcto de los equipos de protección personal', 'Hola, Adriana Silva:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: VEEGCH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('256ec212-7adc-4f93-8413-77b2987dfc94', '96033af6-9943-4ed0-842a-c85ded085a38', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'l***@industriasdelta.com', 'Tu código de entrada: U644KL · Uso correcto de los equipos de protección personal', 'Hola, Lucía Romero:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: U644KL

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('2660f25b-42a2-4076-8538-a1e5230abfa3', 'bee620cb-689f-4ed0-8a67-c377367ef52b', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'c***@industriasdelta.com', 'Tu código de entrada: U4T6KD · Uso correcto de los equipos de protección personal', 'Hola, Carolina Martínez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: U4T6KD

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('35db3af5-2881-4014-8ae7-6d70a4434608', '744fc293-7e50-40fd-8557-ff6b60981f13', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'a***@industriasdelta.com', 'Tu código de entrada: S4Q3ES · Uso correcto de los equipos de protección personal', 'Hola, Alejandro Ramírez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: S4Q3ES

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('92c17980-2d4d-4b4f-8820-9e8cb2e1b50f', '7a728306-1414-4cad-8bd4-1ad90e3611a4', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'e***@industriasdelta.com', 'Tu código de entrada: 823Z4J · Uso correcto de los equipos de protección personal', 'Hola, Elena Rodríguez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 823Z4J

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('53fe5a9c-32f4-426b-8686-21aabb8ebc36', '915f2731-537e-4782-81b8-c8c66a1c94cf', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'e***@industriasdelta.com', 'Tu código de entrada: Z6ESL8 · Uso correcto de los equipos de protección personal', 'Hola, Elena Mendoza:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: Z6ESL8

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('e4274c82-6f43-4598-844c-2314c8733b9b', '11db3ff5-89ab-4ee0-8a29-81acd4d05384', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'l***@industriasdelta.com', 'Tu código de entrada: QV6U8Y · Uso correcto de los equipos de protección personal', 'Hola, Laura Rodríguez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: QV6U8Y

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('e649870b-da50-4890-8253-06c3cdb4bfd6', 'ef8cb8aa-1e7b-42b8-8c3f-b79398c449cb', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'r***@industriasdelta.com', 'Tu código de entrada: A9ELH3 · Uso correcto de los equipos de protección personal', 'Hola, Rosa González:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: A9ELH3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('ca118fd1-ea63-44f0-8e39-c37c175abcda', '6d6185fc-4f4e-4010-8557-60b10b19b39f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'c***@industriasdelta.com', 'Tu código de entrada: ZFMPA6 · Uso correcto de los equipos de protección personal', 'Hola, Carolina González:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: ZFMPA6

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('ad3a67df-4fd3-44d6-8abe-fe6e1ff9dbd9', '69252b77-a8b7-4956-8bdd-b1e47ac52dce', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: 2BWHC9 · Uso correcto de los equipos de protección personal', 'Hola, Manuel Vargas:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 2BWHC9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('70e561b0-4944-4cf2-8674-8bc4e3290eaa', '5c986ca1-234b-47ed-88c5-dbcde9f4bcbf', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'g***@industriasdelta.com', 'Tu código de entrada: YCAB67 · Uso correcto de los equipos de protección personal', 'Hola, Gustavo Medina:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: YCAB67

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('18a0c26b-2bfa-4f0d-84ad-7f98f649df69', '1b173f9a-ffe4-40f0-8701-e38f666f4954', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'h***@industriasdelta.com', 'Tu código de entrada: LUJQ3X · Uso correcto de los equipos de protección personal', 'Hola, Héctor Medina:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: LUJQ3X

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('3f11f8ad-2710-4a6d-8e45-f0cfca43ee4d', '3f56629b-a06d-439a-890b-ee8fce402cb4', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'v***@industriasdelta.com', 'Tu código de entrada: FVH94L · Uso correcto de los equipos de protección personal', 'Hola, Valentina Hernández:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: FVH94L

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('95213e4a-b3fc-43d3-8a04-812b483d5048', 'c80c8a72-4d47-4e5c-8f5c-1b868385c087', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: 7YCBA9 · Uso correcto de los equipos de protección personal', 'Hola, María Ramírez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 7YCBA9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('6bbb11a7-c633-4f57-865e-24270b21ed36', 'cf1f870c-9452-4122-8025-914f8aa74d24', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'r***@industriasdelta.com', 'Tu código de entrada: YRRLEN · Uso correcto de los equipos de protección personal', 'Hola, Rodrigo Gutiérrez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: YRRLEN

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('25075d00-5520-491e-8108-8269c03a02fb', 'cdf42468-4bb3-4a05-84e2-b6559361b4d1', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'a***@industriasdelta.com', 'Tu código de entrada: PU3LAR · Uso correcto de los equipos de protección personal', 'Hola, Alejandro Hernández:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: PU3LAR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('c5c71aba-db0d-47c0-8118-673f4d55f3d4', '2fffb287-ac25-4eba-8fe1-cfdf4f7cb039', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'l***@industriasdelta.com', 'Tu código de entrada: 6MXZP4 · Uso correcto de los equipos de protección personal', 'Hola, Luis Morales:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 6MXZP4

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('6a5f5a17-6adc-4272-8ffe-834dd801bb7f', '2e51d8e5-4bd9-420d-83b0-3e74059d7dbc', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'f***@industriasdelta.com', 'Tu código de entrada: Z7WXTP · Uso correcto de los equipos de protección personal', 'Hola, Fernanda González:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: Z7WXTP

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('00620072-9994-42cf-87ff-c4e2ae994613', '59e2d33a-159b-4350-8f06-d9216f73cb65', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'd***@industriasdelta.com', 'Tu código de entrada: Q58KML · Uso correcto de los equipos de protección personal', 'Hola, Diego Martínez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: Q58KML

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('9951fc95-2704-4e74-8f82-36b37cd29833', 'fcfcabce-c615-49df-8a99-b3fc0cfa22b8', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'a***@industriasdelta.com', 'Tu código de entrada: W5234F · Uso correcto de los equipos de protección personal', 'Hola, Adriana Torres:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: W5234F

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('aff8e556-537c-4c7a-8dd8-8c7c3e295ad2', '1af7bcb1-ad26-4006-8199-3dcac5c43e84', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'j***@industriasdelta.com', 'Tu código de entrada: 5G3FSS · Uso correcto de los equipos de protección personal', 'Hola, José Rojas:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 5G3FSS

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('9edaf359-9142-4c7f-886e-8588bbab7bfe', 'becdf902-3d05-41cb-8055-85101d439277', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'v***@industriasdelta.com', 'Tu código de entrada: 56T8ZE · Uso correcto de los equipos de protección personal', 'Hola, Víctor Hernández:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 56T8ZE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('3f872fc2-7cd0-402d-89c8-7c25e96f84a7', '1f377aab-89c3-4f9e-843e-5d1a5f5a2734', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'h***@industriasdelta.com', 'Tu código de entrada: UTCLUA · Uso correcto de los equipos de protección personal', 'Hola, Héctor García:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: UTCLUA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('bda2ea55-6bce-46bd-8599-2093b09f3536', '039af95a-afd2-4147-8de7-6b5d0c117c36', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'g***@industriasdelta.com', 'Tu código de entrada: VLWYJH · Uso correcto de los equipos de protección personal', 'Hola, Gabriela Castillo:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: VLWYJH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('96eeb2dc-1172-4e15-8db5-34040b6f9e5c', '3ba67937-d00e-4d8b-878c-ee99fa422e39', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'e***@industriasdelta.com', 'Tu código de entrada: 382Y8P · Uso correcto de los equipos de protección personal', 'Hola, Eduardo Rodríguez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 382Y8P

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('30a83ff5-1175-47cf-88e2-10211f787563', 'fc03d685-4fe5-46b6-8104-88a463e24908', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'd***@industriasdelta.com', 'Tu código de entrada: 8PX83W · Uso correcto de los equipos de protección personal', 'Hola, Diego Ramírez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 8PX83W

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('62e61374-f714-48f9-8e76-4c3a2b165a44', 'ceb04285-5c5b-47a1-8951-74e95e6c0746', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'n***@industriasdelta.com', 'Tu código de entrada: SE2E8W · Uso correcto de los equipos de protección personal', 'Hola, Natalia García:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: SE2E8W

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('5f58ceaf-ba0d-47f8-8de9-52cffb368959', '0491af8e-302a-46b6-8b08-49e2f3157a9e', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: 8NX8F3 · Uso correcto de los equipos de protección personal', 'Hola, Manuel López:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 8NX8F3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('7ca06063-ad64-4789-85c7-31c192b1bedf', 'd4baf905-bf88-42df-81cf-56a5bdda1a8e', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'c***@industriasdelta.com', 'Tu código de entrada: Z4Q76R · Uso correcto de los equipos de protección personal', 'Hola, Carolina Romero:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: Z4Q76R

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('cbb9346e-3131-43c4-8f45-e6e79cf1bf05', '1316ccc0-c605-4af1-8a56-177c8bc74169', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'j***@industriasdelta.com', 'Tu código de entrada: WUTSDG · Uso correcto de los equipos de protección personal', 'Hola, Javier Castillo:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: WUTSDG

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('7a80d3a9-75b9-4f50-85a5-e97c6bcb499d', '00bb5437-6553-40f5-8223-98a9e301ee3a', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'j***@industriasdelta.com', 'Tu código de entrada: J9VJWC · Uso correcto de los equipos de protección personal', 'Hola, José Gutiérrez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: J9VJWC

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('1582f5d3-6b1c-49e4-8709-64565bbfc9ba', '0ebe6ba4-9b59-4f5e-8f16-c24aa5e58867', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'g***@industriasdelta.com', 'Tu código de entrada: 7PM5WU · Uso correcto de los equipos de protección personal', 'Hola, Gabriela Morales:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 7PM5WU

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('cbde2ee0-cbb5-4293-882d-a760ed72a071', '105286a0-63e6-4fbf-8978-2bade95a100f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'd***@industriasdelta.com', 'Tu código de entrada: 8R2SWJ · Uso correcto de los equipos de protección personal', 'Hola, Daniela Hernández:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 8R2SWJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('bb69b868-c4fe-4720-854f-20a7577adedd', '40c95b46-9184-4076-8a64-6a2cf376acdf', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: 8ZBYWG · Uso correcto de los equipos de protección personal', 'Hola, María Torres:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 8ZBYWG

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('10820143-276e-4d96-8d48-517ff8c084c5', '035ae104-039e-4a28-8486-4144f0ad7447', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: SE6TRZ · Uso correcto de los equipos de protección personal', 'Hola, Mariana Romero:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: SE6TRZ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('a5347a01-652b-446e-891e-0e001dd04bed', 'e627b3c6-dbb1-4915-8e4d-3e0e08505184', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'l***@industriasdelta.com', 'Tu código de entrada: 9F38UQ · Uso correcto de los equipos de protección personal', 'Hola, Luis González:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 9F38UQ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('9134fcf1-693d-42c4-81c6-b0c3ee84dd20', '51b384a8-c401-4a63-8195-dfcb6b10ba00', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'a***@industriasdelta.com', 'Tu código de entrada: WBF9TK · Uso correcto de los equipos de protección personal', 'Hola, Ángel Rodríguez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: WBF9TK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('24c367aa-59a4-40ea-8cef-674863a3e2b4', '803edea1-c0aa-4f38-8dbf-88bc43889e9f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'p***@industriasdelta.com', 'Tu código de entrada: ZXMCYT · Uso correcto de los equipos de protección personal', 'Hola, Patricia Torres:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: ZXMCYT

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('a310fdd8-2e17-41da-8737-08afaf1dea1d', '15ab4f78-861d-4e9b-8c28-b4000c3dc8c9', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'v***@industriasdelta.com', 'Tu código de entrada: R8RFE3 · Uso correcto de los equipos de protección personal', 'Hola, Verónica Silva:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: R8RFE3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('800f360d-f4ac-4739-88e9-1f34bf5b715e', '505a3d60-30b7-4f4b-8433-967e0b02af2a', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'a***@industriasdelta.com', 'Tu código de entrada: VXPG7S · Uso correcto de los equipos de protección personal', 'Hola, Ángel Medina:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: VXPG7S

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('7b853995-def3-4b70-87ac-019453b5a2a0', 'c2b97dac-a84f-4488-8805-98e6deaa40e5', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'a***@industriasdelta.com', 'Tu código de entrada: Q5EQP7 · Uso correcto de los equipos de protección personal', 'Hola, Alejandro Morales:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: Q5EQP7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('933d4d30-a969-4d04-8722-656fcb022db8', '586fd937-318d-465a-8764-47293b10f41f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'v***@industriasdelta.com', 'Tu código de entrada: 9M43V4 · Uso correcto de los equipos de protección personal', 'Hola, Valentina Mendoza:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 9M43V4

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('fb6bf5ba-ea76-4054-82c1-56c7eec6477e', 'd31b7dcb-43f8-42a3-806d-bffc8e9aa04b', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'r***@industriasdelta.com', 'Tu código de entrada: DL7ZED · Uso correcto de los equipos de protección personal', 'Hola, Rosa Medina:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: DL7ZED

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('62477e3c-e5d8-47ef-83c2-edf8185e6d87', '8d7024b6-261d-4ca3-8d35-3ffeb24f94cd', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'i***@industriasdelta.com', 'Tu código de entrada: HXZQKZ · Uso correcto de los equipos de protección personal', 'Hola, Isabel Romero:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: HXZQKZ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('6f33b796-e03e-4d6c-8ed4-86d5af761783', 'b93ebf99-cec8-46d7-80cb-05e70cee599b', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: UQ53U3 · Uso correcto de los equipos de protección personal', 'Hola, María López:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: UQ53U3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('fec2adf3-61a5-43c3-85ec-179513c8a298', '0057349e-4a28-46ed-8f71-bd2b5b133222', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'i***@industriasdelta.com', 'Tu código de entrada: B9VPEX · Uso correcto de los equipos de protección personal', 'Hola, Isabel Vargas:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: B9VPEX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('c31678c3-f0a1-4d3e-8f82-fca5c4a3e103', 'ee92e0ad-13b6-4cf0-8c00-aaa858bb7301', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'r***@industriasdelta.com', 'Tu código de entrada: GCAYED · Uso correcto de los equipos de protección personal', 'Hola, Ricardo Mendoza:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: GCAYED

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('b7d4f38e-9618-4495-887b-e38c5799c29c', 'c68e493a-0dbe-427a-8df4-82fdd9e5e6b0', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'j***@industriasdelta.com', 'Tu código de entrada: QJW43P · Uso correcto de los equipos de protección personal', 'Hola, Jesús Ramírez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: QJW43P

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('87721335-5fb7-414e-81b7-30a7c543562f', 'eb4fcf94-5be0-4908-81c7-91c965811c4d', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'j***@industriasdelta.com', 'Tu código de entrada: CUBXA9 · Uso correcto de los equipos de protección personal', 'Hola, Jesús García:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: CUBXA9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('5eed2e08-0814-4942-8e65-49e0b63d8b20', 'da884201-e5fc-48ef-8359-f3253de570b3', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'a***@industriasdelta.com', 'Tu código de entrada: DGCWU3 · Uso correcto de los equipos de protección personal', 'Hola, Andrea González:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: DGCWU3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('f8c05f57-c3e1-4717-8cc4-91db9722029f', '21af316b-3cb2-43a4-8c9e-f25b7927ce2f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'c***@industriasdelta.com', 'Tu código de entrada: S5PLJE · Uso correcto de los equipos de protección personal', 'Hola, Carolina García:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: S5PLJE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('c8af6dc7-f080-4020-884f-e358df59b5e0', '61f50eec-7142-4784-80a8-7fec5c9b6cba', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'v***@industriasdelta.com', 'Tu código de entrada: JBCQ24 · Uso correcto de los equipos de protección personal', 'Hola, Valentina Mendoza:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: JBCQ24

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('ccf206e4-e703-4502-888a-c9e87d8ec034', 'c4e3dd9b-f910-40e3-835e-b7363b80e8dc', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'r***@industriasdelta.com', 'Tu código de entrada: KBEWKW · Uso correcto de los equipos de protección personal', 'Hola, Ricardo Morales:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: KBEWKW

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('fddcfd80-d7c6-4f32-815b-f48675c9969d', '07c5537f-53c8-4e92-82ff-8c568b457937', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: QAKR5K · Uso correcto de los equipos de protección personal', 'Hola, Manuel García:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: QAKR5K

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('4bfb67fa-a2dc-4506-89c9-6d60c4ba5778', '3930e3d4-ff52-4a7b-845a-5cfcdb6c1569', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'n***@industriasdelta.com', 'Tu código de entrada: Z4HRZV · Uso correcto de los equipos de protección personal', 'Hola, Natalia Rojas:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: Z4HRZV

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('e9510673-d881-48c1-8655-e76e057c1ad5', '4d7cfaf9-5f1f-4263-8cd7-d3b0bced27a0', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'g***@industriasdelta.com', 'Tu código de entrada: BD3GSV · Uso correcto de los equipos de protección personal', 'Hola, Gabriela Silva:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: BD3GSV

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('4de4e6e8-0057-4949-821e-ce2326488a88', '612ee74c-1c77-454f-8b1e-70c26a0e3423', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: SLCBB4 · Uso correcto de los equipos de protección personal', 'Hola, María Castillo:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: SLCBB4

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('54a12533-d33f-4d4b-84bd-2554ffec8c77', 'd88228d8-5728-4f54-89f9-e476930526c8', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'c***@industriasdelta.com', 'Tu código de entrada: 3VVLEW · Uso correcto de los equipos de protección personal', 'Hola, Carlos Castillo:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 3VVLEW

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('4abaf79b-6995-46c8-8c0a-91aa9cd5607e', 'e9854425-393e-406f-8264-f0a3e6205185', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'd***@industriasdelta.com', 'Tu código de entrada: FFXVJA · Uso correcto de los equipos de protección personal', 'Hola, Diego Rojas:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: FFXVJA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('ac05fe37-2ab5-45a1-817d-31d2b594f9ec', '1f22ac74-bd44-4f54-860b-7da66e803498', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'r***@industriasdelta.com', 'Tu código de entrada: Y4DW39 · Uso correcto de los equipos de protección personal', 'Hola, Rodrigo Rodríguez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: Y4DW39

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('ed31d1fc-0e51-4fcf-85b6-41455a01819a', '5d010964-23ff-4a34-833b-22088c90f1dd', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'p***@industriasdelta.com', 'Tu código de entrada: NWJWLM · Uso correcto de los equipos de protección personal', 'Hola, Pedro González:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: NWJWLM

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('28b1ed36-b39c-4a41-8ab7-2d8584a5eeed', '4c2c14e0-3a2b-4701-8ab7-959466bc0dae', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'c***@industriasdelta.com', 'Tu código de entrada: BJ8FX3 · Uso correcto de los equipos de protección personal', 'Hola, Carlos Mendoza:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: BJ8FX3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('ae85f277-df43-4eb1-8dc8-6d4a71eba242', '03f6b396-6cae-476e-818c-cf2834f2378f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'm***@industriasdelta.com', 'Tu código de entrada: 582P8A · Uso correcto de los equipos de protección personal', 'Hola, Mariana Ramírez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: 582P8A

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('9e23d1e4-4627-4937-86a0-c65c0b107c04', 'ef46ef16-4ae4-4afe-8d82-d5c4d027b896', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'n***@industriasdelta.com', 'Tu código de entrada: QWFDLC · Uso correcto de los equipos de protección personal', 'Hola, Natalia Silva:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: QWFDLC

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('ca7ce565-c97e-499c-8a8f-e78d669c3bc6', '5ea2c069-d5cb-492b-8322-c23bf6757968', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'c***@industriasdelta.com', 'Tu código de entrada: SSDKFK · Uso correcto de los equipos de protección personal', 'Hola, Carolina Gutiérrez:

Confirmaste tu asistencia a «Uso correcto de los equipos de protección personal».

Tu código de entrada es: SSDKFK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-02T00:00:00.000Z'),
  ('a0b4f9b4-041f-4f34-84b4-cd7271fa5779', '5c8cd8b4-60dc-4f1c-86f0-4b08721c198f', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'm***@industriasdelta.com', 'Tu código de entrada: VGDD26 · Torneo de bolas criollas', 'Hola, María Pérez:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: VGDD26

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('eb31f79e-1d2d-4817-8997-90dd5bedd092', 'c59648ac-c6ba-45ed-8b4a-718fb0935a10', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'c***@industriasdelta.com', 'Tu código de entrada: CPF3WF · Torneo de bolas criollas', 'Hola, Carlos Castillo:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: CPF3WF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('2201a20d-2ca4-49ac-8b74-4270bfa1186c', 'ed3df487-ba0a-41c6-8b98-597ca06dd33a', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'm***@industriasdelta.com', 'Tu código de entrada: 5JKTGS · Torneo de bolas criollas', 'Hola, Mariana Silva:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: 5JKTGS

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('014c1bb4-28c9-4b8c-81c1-3496693cea10', 'aa7a4be4-8c0b-4b79-8e06-e2e31f8d7b9b', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'm***@industriasdelta.com', 'Tu código de entrada: GXZFMU · Torneo de bolas criollas', 'Hola, Mariana Silva:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: GXZFMU

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('ac55cd0f-381b-4d49-80a2-989d1674bfe6', '606f7bbb-d197-412f-851f-55bc9209c474', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'r***@industriasdelta.com', 'Tu código de entrada: SHA8WM · Torneo de bolas criollas', 'Hola, Rosa Silva:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: SHA8WM

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('edfb6d4b-8526-4530-838c-9a518eb5dc39', '2ef68a38-c32d-4c73-8405-dc7edcc41b52', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'm***@industriasdelta.com', 'Tu código de entrada: 8BYQNS · Torneo de bolas criollas', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: 8BYQNS

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('aa603f34-2955-436f-8f13-76806a57daa1', 'a586ac58-67ea-4fa0-8f2f-55c554f531d1', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'm***@industriasdelta.com', 'Tu código de entrada: K6594M · Torneo de bolas criollas', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: K6594M

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('615154f9-d38a-4e97-86b4-4972f73f773a', '310b0685-7b38-476f-8b51-fba18753a9f5', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'a***@industriasdelta.com', 'Tu código de entrada: WUS9D3 · Torneo de bolas criollas', 'Hola, Adriana Silva:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: WUS9D3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('0593915d-15a1-462d-8cb5-0c006ceb68fd', '590ffa17-299f-429a-8dd6-54af2b471d25', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'l***@industriasdelta.com', 'Tu código de entrada: 8V6VL4 · Torneo de bolas criollas', 'Hola, Lucía Romero:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: 8V6VL4

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('fd2eb035-0619-4106-834b-f7e8fae9b6ab', '550f03b2-7d86-440b-84a5-57220d5ebad9', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'r***@industriasdelta.com', 'Tu código de entrada: Z8PCA3 · Torneo de bolas criollas', 'Hola, Rosa González:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: Z8PCA3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('979c246e-3ec8-40aa-81fe-9201fc22b88d', '38e8f0f0-4b7e-4feb-8be3-998bb07701f4', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'c***@industriasdelta.com', 'Tu código de entrada: QAQBH2 · Torneo de bolas criollas', 'Hola, Carolina González:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: QAQBH2

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('ebe11143-e807-4f05-8413-64c1fe83ba41', 'a364f7f7-71b9-4b04-820b-210a984bb7ec', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'g***@industriasdelta.com', 'Tu código de entrada: JSXBCZ · Torneo de bolas criollas', 'Hola, Gustavo Medina:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: JSXBCZ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('de3a57b8-ca00-431c-8811-409408cb9b2a', '50207a5a-2bce-42b3-8938-684164cd7ed1', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'h***@industriasdelta.com', 'Tu código de entrada: Z4T7AT · Torneo de bolas criollas', 'Hola, Héctor Medina:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: Z4T7AT

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('16a5b5f6-3ccd-45c9-8452-c5105df857aa', 'ff37ccc7-9a30-4b90-8cb4-8d6aa239f7f8', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'f***@industriasdelta.com', 'Tu código de entrada: 8R926Z · Torneo de bolas criollas', 'Hola, Fernanda González:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: 8R926Z

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('416287a6-a69d-491f-866f-aa8fca2da3b7', '07bdcae7-a83f-40c8-81dc-e71551542062', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'v***@industriasdelta.com', 'Tu código de entrada: CQMC6W · Torneo de bolas criollas', 'Hola, Víctor Hernández:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: CQMC6W

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('0a076786-8724-46a8-80b0-f992ec80537e', '81e72838-9d24-4cb0-8334-2bbae71836ce', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'e***@industriasdelta.com', 'Tu código de entrada: 5K6VWG · Torneo de bolas criollas', 'Hola, Eduardo Rodríguez:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: 5K6VWG

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('e089ca34-4ffc-4b67-81b4-00f0fa00c3da', 'fb35eda4-7467-4690-8cc6-614e602ceb86', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'g***@industriasdelta.com', 'Tu código de entrada: TU5EZP · Torneo de bolas criollas', 'Hola, Gabriela Morales:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: TU5EZP

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('5dfdad00-cec8-4b8a-8717-9eff69686d1f', 'd085f628-ac03-4182-8467-0e2935852bab', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'g***@industriasdelta.com', 'Tu código de entrada: 83CQFA · Torneo de bolas criollas', 'Hola, Gustavo García:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: 83CQFA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('9067eb8e-95f6-4c68-8cde-fc6240618d3f', '5ec8cc56-9b21-469a-8494-9242e62fa8bd', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'm***@industriasdelta.com', 'Tu código de entrada: HP9CQW · Torneo de bolas criollas', 'Hola, Mariana Romero:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: HP9CQW

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('2f2e43da-0d9e-4935-8575-010664466bc2', '895ac713-f31e-447f-8214-cfca8912f602', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'm***@industriasdelta.com', 'Tu código de entrada: AUQRDJ · Torneo de bolas criollas', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: AUQRDJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('20ccd1ea-cf8c-4564-8911-bca6ca1e0e33', 'df7f7e55-cf1a-43d9-8174-cab30aabc739', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'f***@industriasdelta.com', 'Tu código de entrada: 7RZ5CY · Torneo de bolas criollas', 'Hola, Fernando González:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: 7RZ5CY

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('7941fab0-b6ef-4166-8f82-3d9b040fac17', 'ca2de776-4027-46cf-8577-3ff9f0004e6e', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'a***@industriasdelta.com', 'Tu código de entrada: XC3EB2 · Torneo de bolas criollas', 'Hola, Ángel Medina:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: XC3EB2

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('cadf41cc-b762-4467-89c4-c469661e0c90', '0f2f0cbf-6c75-4c7a-8c57-8704f4cb80da', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'l***@industriasdelta.com', 'Tu código de entrada: R3DDBT · Torneo de bolas criollas', 'Hola, Luis García:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: R3DDBT

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('c76a086a-818c-44b1-80f9-856be1eea95a', 'adf8d551-8ac3-4d2e-867e-375ad7bd29ea', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'v***@industriasdelta.com', 'Tu código de entrada: JAPCPE · Torneo de bolas criollas', 'Hola, Valentina Mendoza:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: JAPCPE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('3a079415-5097-467c-8f5e-9f0b8f4ba538', '98e9ca12-9b94-444f-8d84-c8bd8016a24a', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'r***@industriasdelta.com', 'Tu código de entrada: KGMUGX · Torneo de bolas criollas', 'Hola, Rosa Medina:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: KGMUGX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('f5e36920-eb34-477a-8fdd-550a1661d986', '28ef2a36-e90a-4f5d-8c03-9e31a14f997d', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'm***@industriasdelta.com', 'Tu código de entrada: 2QTZDV · Torneo de bolas criollas', 'Hola, María López:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: 2QTZDV

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('1d572320-1d3c-4e1e-893b-d42b6e8cda58', '8d5932d2-a4f2-464a-811b-113f740ec234', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'r***@industriasdelta.com', 'Tu código de entrada: 58J3UB · Torneo de bolas criollas', 'Hola, Ricardo Mendoza:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: 58J3UB

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('9b6a2e57-f8c0-4c28-8e91-bf880bc39bdc', '77d9dd97-934e-4d12-8c43-9331cef5a220', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'j***@industriasdelta.com', 'Tu código de entrada: 7K3WAK · Torneo de bolas criollas', 'Hola, Jesús Ramírez:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: 7K3WAK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('01fcefa7-f07f-4da1-82ec-a1a0f932a8c8', 'fdab561f-97ed-4faa-80e8-e94a5de88e40', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'a***@industriasdelta.com', 'Tu código de entrada: 2T3W9B · Torneo de bolas criollas', 'Hola, Andrea González:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: 2T3W9B

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('25a6ed4e-5360-4bb0-8dc7-490941add230', 'fb16e80d-0b67-4475-863a-9eb3ba5b36ef', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'c***@industriasdelta.com', 'Tu código de entrada: CYY7XL · Torneo de bolas criollas', 'Hola, Carolina García:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: CYY7XL

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('c17976d1-d532-43e8-8686-078d1586882e', 'a40ea73e-b474-43ba-88db-31b07288892e', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'a***@industriasdelta.com', 'Tu código de entrada: A6PWV2 · Torneo de bolas criollas', 'Hola, Adriana Castillo:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: A6PWV2

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('539a476c-45c2-4a5d-844f-c932ec1e41d2', 'c5430a51-de55-4b82-8f8c-d4fbacf5474c', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'p***@industriasdelta.com', 'Tu código de entrada: AFNNT2 · Torneo de bolas criollas', 'Hola, Patricia Rodríguez:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: AFNNT2

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('6f608c07-acf6-4e54-81df-fb416034acf4', '5aaf8695-fd93-4443-83a8-8f954ff3d5d3', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'm***@industriasdelta.com', 'Tu código de entrada: 9MW4WD · Torneo de bolas criollas', 'Hola, Manuel García:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: 9MW4WD

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('42feaa2b-2918-4bff-8949-af532eb3df52', '399b2497-b3dd-49d0-8315-b7cdd7a0d808', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'n***@industriasdelta.com', 'Tu código de entrada: UPLZEF · Torneo de bolas criollas', 'Hola, Natalia Rojas:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: UPLZEF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('eff1faca-3fc9-41b8-855c-22f8b76cf694', 'cf770526-f56e-4d2e-8f42-6aa51cb91033', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'i***@industriasdelta.com', 'Tu código de entrada: 836MBP · Torneo de bolas criollas', 'Hola, Isabel Torres:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: 836MBP

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('023239d4-2ccb-41a7-8b9c-39c5211b8a0d', 'd9bc2ae8-f381-4150-8a99-673ce8d81d09', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'r***@industriasdelta.com', 'Tu código de entrada: FF2VCX · Torneo de bolas criollas', 'Hola, Ricardo López:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: FF2VCX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('e2abbd06-c0d5-4261-88ac-06ab89f4085f', '004469ba-1636-442c-885c-49dcc0b3bbe2', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'd***@industriasdelta.com', 'Tu código de entrada: A8MH27 · Torneo de bolas criollas', 'Hola, Diego Rojas:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: A8MH27

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('96a648ee-9436-48c0-8f9a-8a423cf7ddcd', '4df5797b-936f-4059-8db0-a8f8e97e0a24', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'c***@industriasdelta.com', 'Tu código de entrada: M2QNSP · Torneo de bolas criollas', 'Hola, Carlos Mendoza:

Confirmaste tu asistencia a «Torneo de bolas criollas».

Tu código de entrada es: M2QNSP

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-09T00:00:00.000Z'),
  ('bb473712-3273-4718-8e3d-707ffa855b7f', 'bf829848-6ee5-4edf-88b7-02202abf032b', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: 2B8SKH · Simulacro de evacuación', 'Hola, María Pérez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 2B8SKH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('3ee48086-71c8-4c0e-8ecf-ce617eb9c0e0', 'ab901347-90d1-4be2-8836-283e18559a01', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'l***@industriasdelta.com', 'Tu código de entrada: HUTNND · Simulacro de evacuación', 'Hola, Laura Pérez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: HUTNND

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('7be678bb-02f7-48be-8dd1-e637ffe65413', '4e82017c-2104-4e39-8b9c-d903e3516cfd', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: 7AZQJH · Simulacro de evacuación', 'Hola, Mariana Martínez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 7AZQJH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('b37a012a-2aa3-435f-86ab-bd202487c3df', 'bd8ace53-5102-4e39-80c3-a53057902b42', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'n***@industriasdelta.com', 'Tu código de entrada: UHVD4L · Simulacro de evacuación', 'Hola, Natalia García:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: UHVD4L

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('17e20665-08f8-4dee-8aa6-2df960799b8a', '09693cd9-2367-428f-8e85-e2121ea5641a', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'c***@industriasdelta.com', 'Tu código de entrada: MVUT7R · Simulacro de evacuación', 'Hola, Carolina Díaz:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: MVUT7R

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('4a711efc-6954-44ca-8211-c209e23e604a', 'd83a2f47-e61c-4ee8-8908-444359b55401', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'c***@industriasdelta.com', 'Tu código de entrada: 3UPXX8 · Simulacro de evacuación', 'Hola, Carlos García:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 3UPXX8

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('3be47868-dd3d-4b9e-828a-c3354226a77d', '93caa7e4-4a4d-4c38-80cc-fbbc27f019fa', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: QV8ZLE · Simulacro de evacuación', 'Hola, Mariana Silva:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: QV8ZLE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('cb44283f-207d-4740-89b3-8b25b840f69c', 'dac0d243-8a90-450d-83c5-a8da4d850d4a', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 's***@industriasdelta.com', 'Tu código de entrada: AC489W · Simulacro de evacuación', 'Hola, Sofía Vargas:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: AC489W

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('371dcb7f-9c4c-464a-874b-7e269ab2bcf8', 'dc17f86b-9560-464e-834f-d952e3e84b48', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: W42RPE · Simulacro de evacuación', 'Hola, Mariana Silva:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: W42RPE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('76d02b33-9d12-4df8-8cb4-f2cf699499ce', '3d50700f-36ec-4937-842e-fec0c7150239', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'o***@industriasdelta.com', 'Tu código de entrada: 9EUEL2 · Simulacro de evacuación', 'Hola, Óscar Morales:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 9EUEL2

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('93506fc6-ab57-4338-8f82-5e9419eacf46', '439a6117-8a6a-4d07-8382-23223a666dd3', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: 43W8AL · Simulacro de evacuación', 'Hola, Mariana Ramírez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 43W8AL

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('00530e94-aabc-49c1-8135-19ce3fd7bcd7', 'cfa92d05-33a9-476d-8e80-a107d3841425', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'a***@industriasdelta.com', 'Tu código de entrada: XRHQAD · Simulacro de evacuación', 'Hola, Alejandro Ramírez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: XRHQAD

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('8c5fb6b5-155d-4697-8aae-671402da4f6e', '072ed97d-3d2d-40a1-8eb7-a1f898dcd95e', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: FYT2H5 · Simulacro de evacuación', 'Hola, Mariana Mendoza:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: FYT2H5

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('c3f00840-93f0-44d5-833b-89d04aac03a2', '3242eeef-1ebb-41c7-8435-6694964a92a1', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'r***@industriasdelta.com', 'Tu código de entrada: DYXMT7 · Simulacro de evacuación', 'Hola, Rosa Silva:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: DYXMT7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('19aad8e9-8339-489f-81b5-39239a87d56d', '45b5c45a-852e-4484-809a-a168e2750494', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'a***@industriasdelta.com', 'Tu código de entrada: NK9NVF · Simulacro de evacuación', 'Hola, Alejandro Rodríguez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: NK9NVF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('e6619d45-e21b-4ee6-8c9a-05e7ca32896b', 'f5c22d33-fda1-4178-8c28-1ce56c99de0d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'h***@industriasdelta.com', 'Tu código de entrada: K38B6A · Simulacro de evacuación', 'Hola, Héctor Martínez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: K38B6A

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('e41d87fc-0ba3-4818-8f6d-4485095db630', '8bef0702-9b6f-4f32-8e05-076e9ec83bc3', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'e***@industriasdelta.com', 'Tu código de entrada: MBT53A · Simulacro de evacuación', 'Hola, Eduardo Ramírez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: MBT53A

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('f0eb0205-36dc-4fe6-84bc-a610d14ea953', '5a7fec31-ad7e-4ae4-8094-15d67fdb1562', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'c***@industriasdelta.com', 'Tu código de entrada: 5ZDYMW · Simulacro de evacuación', 'Hola, Carlos Rodríguez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 5ZDYMW

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('629dbc69-22f3-4f71-8658-bd9aeb21b32a', '0eb6c826-d70b-4a27-8683-0b7f63338869', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'p***@industriasdelta.com', 'Tu código de entrada: M44BQ5 · Simulacro de evacuación', 'Hola, Pedro Suárez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: M44BQ5

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('ea071e4a-e080-40ca-8ec1-014db1ab2943', 'bd4ac9f2-dcd2-489e-8fe7-213628c595b2', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: UNUCZG · Simulacro de evacuación', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: UNUCZG

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('2c6ce9d7-7c0c-46b2-86b1-f409ee0b0007', '4e809a6a-e86b-47c2-8cd3-5e7bc5c4dda6', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'e***@industriasdelta.com', 'Tu código de entrada: NNZHTZ · Simulacro de evacuación', 'Hola, Eduardo Mendoza:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: NNZHTZ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('45ab6be6-efb2-43d7-8c83-dd360ad6b182', '3d0f8314-1b53-48dd-86cc-6307e5fb83ff', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'a***@industriasdelta.com', 'Tu código de entrada: GWY9CJ · Simulacro de evacuación', 'Hola, Adriana Silva:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: GWY9CJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('840d82db-0004-474a-8df5-418140b4b131', '6453eda8-f993-471a-8537-01316a6027fb', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'd***@industriasdelta.com', 'Tu código de entrada: BT5NKY · Simulacro de evacuación', 'Hola, Daniela Díaz:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: BT5NKY

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('b2e70f48-d12d-4878-80ae-a6affa6acb00', 'b6bd7be1-faa8-4387-823a-56583a6db901', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'l***@industriasdelta.com', 'Tu código de entrada: TKBQYS · Simulacro de evacuación', 'Hola, Lucía Romero:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: TKBQYS

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('30fbeee8-4934-4446-802d-4ab8350530d2', 'cfffd201-4616-40da-82ab-fadc9a1d28f9', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'c***@industriasdelta.com', 'Tu código de entrada: QQ2785 · Simulacro de evacuación', 'Hola, Carolina Martínez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: QQ2785

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('d8ae92c6-76ab-4e94-804c-8668107a9dbd', 'd2d48ae6-361e-4ba3-8725-569759a23f65', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'a***@industriasdelta.com', 'Tu código de entrada: 9P9ZYA · Simulacro de evacuación', 'Hola, Alejandro Ramírez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 9P9ZYA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('c4d6ddb3-5592-4367-8b30-6d50f4e0340e', '84cb53f9-f196-43c8-85da-8657687b5f50', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'e***@industriasdelta.com', 'Tu código de entrada: PMGHJS · Simulacro de evacuación', 'Hola, Elena Rodríguez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: PMGHJS

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('4f3c4a4b-65ed-4549-81b3-15ab77b61244', '5d297a41-6c3f-4d80-8afe-edf63b6b9fe3', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'e***@industriasdelta.com', 'Tu código de entrada: TX5PDT · Simulacro de evacuación', 'Hola, Elena Mendoza:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: TX5PDT

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('a2a5ea3a-a9a9-43cf-8f31-ddd6a11d5eed', 'def569ff-4149-4f45-8a39-2d904ec6925d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'c***@industriasdelta.com', 'Tu código de entrada: NV8W66 · Simulacro de evacuación', 'Hola, Carolina González:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: NV8W66

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('b8822fb0-4112-427a-89b5-4c748983ac37', '47611526-ee12-457b-84af-5cc90ac5d182', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: 5TRYF9 · Simulacro de evacuación', 'Hola, Manuel Vargas:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 5TRYF9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('34ad773c-45a0-4d9c-812a-25a7a62c26b5', 'c6278bfe-8950-4b53-8cf2-e2a6be89235c', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'g***@industriasdelta.com', 'Tu código de entrada: TAW7M7 · Simulacro de evacuación', 'Hola, Gustavo Medina:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: TAW7M7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('e3537de9-d182-44c7-8513-eceb04c3ebe7', '951fa1d3-14d0-4bbb-8642-c54b916875b8', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'c***@industriasdelta.com', 'Tu código de entrada: 6KSECK · Simulacro de evacuación', 'Hola, Carolina Rodríguez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 6KSECK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('52bf348d-506f-423b-80d7-93faa0e7aabb', '6520dc24-fed0-400b-8084-8516016ca447', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'h***@industriasdelta.com', 'Tu código de entrada: 57AYAF · Simulacro de evacuación', 'Hola, Héctor Medina:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 57AYAF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('08b1cf3a-62b2-49c2-872d-07bd9a5a827c', '47b97c0d-f97a-4f07-8e12-5ee77ceacebf', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'v***@industriasdelta.com', 'Tu código de entrada: UJKEQB · Simulacro de evacuación', 'Hola, Valentina Hernández:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: UJKEQB

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('bf204a33-35ed-4048-8f33-4862bacb0ed6', '9451df97-9528-4cbf-881e-5beb2b9704b3', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: UJQGUR · Simulacro de evacuación', 'Hola, María Ramírez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: UJQGUR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('be00bada-13be-4ccc-8cde-3bbc9fdafbdd', '44e139f0-ebc2-4118-88bd-ebd8846780d8', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'r***@industriasdelta.com', 'Tu código de entrada: HFDZSN · Simulacro de evacuación', 'Hola, Rodrigo Gutiérrez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: HFDZSN

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('a572bbb9-582f-48c1-8b6e-5129887a0701', 'fc370958-2781-47c9-8b95-c87dc30cb2f7', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'a***@industriasdelta.com', 'Tu código de entrada: 65H7SK · Simulacro de evacuación', 'Hola, Alejandro Hernández:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 65H7SK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('246d0d0e-e210-4332-8f02-1d53cb523864', 'c1e4b0c8-faef-40fd-8d30-dc9f8b72ba9d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'l***@industriasdelta.com', 'Tu código de entrada: BT6D5T · Simulacro de evacuación', 'Hola, Luis Morales:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: BT6D5T

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('7e7f7e16-fb81-4b5f-8293-c9cd9f1fb445', '453d3ba7-f727-4b52-8074-0c31180a4d3e', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'f***@industriasdelta.com', 'Tu código de entrada: 4YJXNB · Simulacro de evacuación', 'Hola, Fernanda González:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 4YJXNB

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('ae3147d6-f5d9-487e-84f9-41d11f11098e', '0eee6db5-d2c3-449c-8e79-7e845b321a27', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'd***@industriasdelta.com', 'Tu código de entrada: JCAYRV · Simulacro de evacuación', 'Hola, Diego Martínez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: JCAYRV

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('54a9d262-64f3-4bf8-8cce-9e49bd755760', '8ea697d0-2c33-4a26-8da8-b02fe926342e', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'v***@industriasdelta.com', 'Tu código de entrada: UQJZM7 · Simulacro de evacuación', 'Hola, Valentina Ramírez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: UQJZM7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('755e0647-b3a3-429e-8bca-ae310b3a3f4e', 'dce8101f-b05a-49e1-8e7c-62aaa2e03ef0', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'j***@industriasdelta.com', 'Tu código de entrada: URLZUS · Simulacro de evacuación', 'Hola, José Rojas:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: URLZUS

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('5ee4853b-1e4b-401d-848a-11340aaf123c', '39b33cbf-2158-4f0f-82cc-ec0cce2f5391', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'd***@industriasdelta.com', 'Tu código de entrada: 5RN693 · Simulacro de evacuación', 'Hola, Diego González:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 5RN693

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('18bec851-aa52-438a-88af-d10a383c9a5f', '7a4326ab-7260-4276-8409-53a35ebe677c', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'h***@industriasdelta.com', 'Tu código de entrada: 98RX25 · Simulacro de evacuación', 'Hola, Héctor García:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 98RX25

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('4d667298-93bf-479c-8453-b904cdeaa2eb', '9ea24dd6-e9ca-492b-89ad-413eaca1b9d5', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'g***@industriasdelta.com', 'Tu código de entrada: 7GG8QZ · Simulacro de evacuación', 'Hola, Gabriela Castillo:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 7GG8QZ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('15ff4abc-9d31-48ca-8587-cc817d1d915f', 'fbe57f83-0efb-4748-8cb1-913508efa5a4', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'e***@industriasdelta.com', 'Tu código de entrada: XWTN7Y · Simulacro de evacuación', 'Hola, Eduardo Rodríguez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: XWTN7Y

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('4ea97f28-64b7-49a3-8f61-085de8686ffb', 'c7eecfcf-cbe4-473b-8dfb-fcf0a667e1b1', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'd***@industriasdelta.com', 'Tu código de entrada: 9GJF9J · Simulacro de evacuación', 'Hola, Diego Ramírez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 9GJF9J

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('03b879eb-e484-4794-83ce-e6e93d3e05cd', 'fe55b9f5-8d74-4ef5-886c-dd44985bb71d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'n***@industriasdelta.com', 'Tu código de entrada: J8YU3S · Simulacro de evacuación', 'Hola, Natalia García:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: J8YU3S

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('0c53daf4-0f96-448e-8ef9-f9b72a74f7c6', '76a6151d-8099-4f31-8f21-d07e7595bf6b', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: K5AUVQ · Simulacro de evacuación', 'Hola, Manuel López:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: K5AUVQ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('e9e2e1d2-e465-4e59-80d4-d1b9f2b8aa57', '0083a354-08a4-4624-88b6-7fcb02e038cd', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'c***@industriasdelta.com', 'Tu código de entrada: HJ75G8 · Simulacro de evacuación', 'Hola, Carolina Romero:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: HJ75G8

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('e1481025-4810-479e-8a92-c0458f50de43', 'f808bbbb-9c1f-4c81-889d-7e62503d6eb3', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'g***@industriasdelta.com', 'Tu código de entrada: HWL667 · Simulacro de evacuación', 'Hola, Gabriela Morales:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: HWL667

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('a4c0c550-624d-49f4-83de-53bbc808e6a3', 'f23377ab-9edc-4ff1-81eb-bad158282369', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'g***@industriasdelta.com', 'Tu código de entrada: 3S8QUC · Simulacro de evacuación', 'Hola, Gustavo García:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 3S8QUC

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('a7d4bf0f-96f4-4916-82ae-8d0e63559774', '6b4a5247-0f12-49ce-8d25-33d622ad7598', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: HKCN6M · Simulacro de evacuación', 'Hola, Manuel Silva:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: HKCN6M

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('bdb91f1f-6d2b-4e16-8ed9-5114b02e0b9b', 'f5bc31d1-9a6a-4b52-85ec-b85dd2a79909', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'd***@industriasdelta.com', 'Tu código de entrada: TCL87D · Simulacro de evacuación', 'Hola, Daniela Hernández:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: TCL87D

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('259e5dff-51c8-48f3-8757-31b5308bf344', '2b52463d-2f9a-424e-8dbd-cd65640d00b6', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'c***@industriasdelta.com', 'Tu código de entrada: A9ZER8 · Simulacro de evacuación', 'Hola, Carolina Ramírez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: A9ZER8

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('3ba1e5e6-7dcd-4b18-8ade-ae34eeb0b082', '89409ac4-b218-4fd7-8b7b-5c4086881c71', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: 86B677 · Simulacro de evacuación', 'Hola, María Torres:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 86B677

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('bf96389f-e7f5-4ed6-8c3c-972e59d5f559', '1d2693e2-a767-4899-84cd-393cde9ab5ca', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: 2FQTGE · Simulacro de evacuación', 'Hola, Mariana Romero:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 2FQTGE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('0e62a897-a732-4541-8ba5-da2bfd864ea0', '4806e7b8-f086-45a4-8e8a-d40bbe73258d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 's***@industriasdelta.com', 'Tu código de entrada: 6QQJSV · Simulacro de evacuación', 'Hola, Sofía Rojas:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 6QQJSV

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('a0706d41-0732-4d7a-89da-09141fedbbad', 'd6cf3453-5e1f-42db-8efd-af8fe6a223a8', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: EEVYWX · Simulacro de evacuación', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: EEVYWX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('f5e14654-504c-4874-8783-9ca0cdef4bf9', '9d29a5bc-c8da-4dc3-863f-981d5223fe81', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'f***@industriasdelta.com', 'Tu código de entrada: 5GPQKG · Simulacro de evacuación', 'Hola, Fernando González:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 5GPQKG

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('36563fc4-c468-4a3f-86e0-e2c83112e1d0', 'c8e61704-833a-4ad0-8f46-5c4496b2d54d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'p***@industriasdelta.com', 'Tu código de entrada: WQUP4G · Simulacro de evacuación', 'Hola, Patricia Torres:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: WQUP4G

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('8bfdb9ed-c3e0-419f-883f-e219f72d4654', 'de9165a9-19b1-4411-893b-fb95cac6ca51', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'v***@industriasdelta.com', 'Tu código de entrada: XBRD4Z · Simulacro de evacuación', 'Hola, Verónica Silva:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: XBRD4Z

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('ffcba355-22af-4d5d-8a8f-dd2bda978915', 'c70a0479-1ba7-4b7a-8122-8bd035350682', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'a***@industriasdelta.com', 'Tu código de entrada: 4BFL8V · Simulacro de evacuación', 'Hola, Ángel Medina:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 4BFL8V

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('616740db-f24a-4ad3-83fd-29cb574a480d', 'af64daae-7560-4d10-8432-35e2275fb2a7', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'a***@industriasdelta.com', 'Tu código de entrada: V4GLHP · Simulacro de evacuación', 'Hola, Alejandro Morales:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: V4GLHP

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('6f1a739e-c499-4927-86c6-ac31f0d3ef7d', 'e9a6357d-4073-4f62-89d9-6129f5a166ea', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'l***@industriasdelta.com', 'Tu código de entrada: WPR877 · Simulacro de evacuación', 'Hola, Luis García:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: WPR877

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('fa7f5927-979f-4a34-8c75-ac2a8f8edb90', 'd09cb0e7-b738-4e47-8d86-a5e741bd8436', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'v***@industriasdelta.com', 'Tu código de entrada: 952AWL · Simulacro de evacuación', 'Hola, Valentina Mendoza:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 952AWL

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('be53a4f3-b539-40c1-8dcc-c0105584b859', '91edfe4c-d314-4c3b-84ef-78b96f446815', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'r***@industriasdelta.com', 'Tu código de entrada: 8ZRNGH · Simulacro de evacuación', 'Hola, Rosa Medina:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 8ZRNGH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('b4b4b2b7-a517-49fc-8813-590dbf211feb', 'd26f27fa-2c3c-4b9b-80e7-3154d00038f9', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'i***@industriasdelta.com', 'Tu código de entrada: DK9JHA · Simulacro de evacuación', 'Hola, Isabel Romero:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: DK9JHA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('18f5fc56-a606-4b6c-8412-345e7b6160a8', '88704fe7-9760-4cad-8bae-84704d1b3ce7', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: NMBT56 · Simulacro de evacuación', 'Hola, María López:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: NMBT56

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('b5814e08-23a8-4966-835e-369e2b3b54c9', 'a0e824b6-0b3a-44af-8163-eaeb5ed6a6b0', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'i***@industriasdelta.com', 'Tu código de entrada: SBPJAV · Simulacro de evacuación', 'Hola, Isabel Vargas:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: SBPJAV

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('13cdfd4b-ab93-44aa-8ead-90e1922fb7dc', '63f4b4f5-e9d6-497c-8e9b-afa2abf4df7d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'j***@industriasdelta.com', 'Tu código de entrada: Q64BFK · Simulacro de evacuación', 'Hola, Javier Rodríguez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: Q64BFK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('dfeffa64-b95c-4f34-8171-7c5bfe02b04a', '6187578f-d853-4dc8-8485-90a82890ef72', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'a***@industriasdelta.com', 'Tu código de entrada: RCL3GH · Simulacro de evacuación', 'Hola, Alejandro Pérez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: RCL3GH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('95fb0720-9ce6-4d5f-88b8-4a443db91246', 'cefbad46-983c-4b91-833d-0d3c6f7f2a8b', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'r***@industriasdelta.com', 'Tu código de entrada: G4QJ74 · Simulacro de evacuación', 'Hola, Ricardo Mendoza:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: G4QJ74

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('d875a4e0-7e2d-472b-841a-d32ef4415b54', '50b7b5b9-dafd-4385-8496-ea55fb3f67a1', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'j***@industriasdelta.com', 'Tu código de entrada: HXCM4X · Simulacro de evacuación', 'Hola, Jesús Ramírez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: HXCM4X

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('3cd8c415-9c34-45b6-8eca-795dec3891dd', 'a74f7062-0ac2-4e93-89a7-3d618f7de2dc', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'j***@industriasdelta.com', 'Tu código de entrada: B58DT2 · Simulacro de evacuación', 'Hola, Jesús García:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: B58DT2

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('c0f178e6-5787-4cd4-8d1c-9bc8f76cd432', '269c65d6-2a25-417b-8ba4-12d3f82c6d26', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'c***@industriasdelta.com', 'Tu código de entrada: XJ8XTQ · Simulacro de evacuación', 'Hola, Carolina García:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: XJ8XTQ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('e8cb0579-8489-4c79-81d5-7ffd6eea7c8b', '6521af8b-548d-4171-8b03-9e441a9bd9f2', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'p***@industriasdelta.com', 'Tu código de entrada: XUXJVW · Simulacro de evacuación', 'Hola, Patricia Rodríguez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: XUXJVW

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('a7030dde-62bd-485e-8175-97adad5c6699', '9351dd6e-9f18-4b9c-8143-ef9dec96d0be', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'r***@industriasdelta.com', 'Tu código de entrada: 4YPWHW · Simulacro de evacuación', 'Hola, Ricardo Morales:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 4YPWHW

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('494177b1-f542-4bb2-8de2-0de74b474323', '085d760b-dd7b-4081-89f3-0811488da5e4', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: 5H3QAW · Simulacro de evacuación', 'Hola, Manuel García:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 5H3QAW

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('45a4dd38-60c4-4e80-8c1d-5269053fac8c', 'e8445a05-54e1-458c-801f-e9c1f3cbe384', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'n***@industriasdelta.com', 'Tu código de entrada: 8MPY67 · Simulacro de evacuación', 'Hola, Natalia Rojas:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 8MPY67

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('2f0ca1f6-1d06-4ea8-8e67-ea5897c3f491', '773779cd-8ac7-42aa-89ba-fe4381b3899e', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'i***@industriasdelta.com', 'Tu código de entrada: V8C4AM · Simulacro de evacuación', 'Hola, Isabel Torres:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: V8C4AM

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('066104fd-a4aa-4d1d-8a3e-e91272c1e232', '3e83790c-a32e-40c5-83bf-010f1743014c', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'e***@industriasdelta.com', 'Tu código de entrada: Q4AFF5 · Simulacro de evacuación', 'Hola, Eduardo Castillo:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: Q4AFF5

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('de54767d-b1fd-4248-8e17-9ce70edb6fc1', '7dc31316-86b7-44db-85d5-2d11c85727d0', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: X4R6UD · Simulacro de evacuación', 'Hola, María Castillo:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: X4R6UD

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('343d9c01-7d63-404a-8d5e-4cfdedfe2a07', '288c8aa9-10c7-4ab0-8baf-b1bf84a55b8e', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'd***@industriasdelta.com', 'Tu código de entrada: 3GRDK7 · Simulacro de evacuación', 'Hola, Diego Rojas:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 3GRDK7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('ae669cce-f0e8-4414-8718-90f34ede1c71', 'a26606a7-bac3-44e4-824c-a742d29be9b8', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'r***@industriasdelta.com', 'Tu código de entrada: QF4W5J · Simulacro de evacuación', 'Hola, Rodrigo Rodríguez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: QF4W5J

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('2b79b7bc-5c94-4a7f-8805-0747cc11c56b', '1b6a0956-40de-4d82-852d-355753dd21be', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'c***@industriasdelta.com', 'Tu código de entrada: EXYFHE · Simulacro de evacuación', 'Hola, Carlos Mendoza:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: EXYFHE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('8bbb0e83-837f-4687-8f9d-08dca7489b14', '6d1e7fe0-09fa-4166-8b15-478331ef65f4', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'm***@industriasdelta.com', 'Tu código de entrada: M3C4B4 · Simulacro de evacuación', 'Hola, Mariana Ramírez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: M3C4B4

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('d96184db-8dd7-4d21-8eed-e2f7a5531dba', '15ce86f3-9b73-4ef8-8da9-06e079c15f3b', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'n***@industriasdelta.com', 'Tu código de entrada: FSXDFG · Simulacro de evacuación', 'Hola, Natalia Silva:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: FSXDFG

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('642ae6c0-2be3-495e-8ace-9715c76362e4', 'c3074d44-2bb8-46f5-87a6-27917e4db6f7', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'c***@industriasdelta.com', 'Tu código de entrada: 9STJFM · Simulacro de evacuación', 'Hola, Carolina Gutiérrez:

Confirmaste tu asistencia a «Simulacro de evacuación».

Tu código de entrada es: 9STJFM

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-22T00:00:00.000Z'),
  ('ceb53e29-96f8-40a9-8acd-a8ddcc7ab54b', '46c792aa-5695-4eb7-8d2d-7ffd0990c9bf', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'c***@industriasdelta.com', 'Tu código de entrada: LFJNCK · Yoga de los viernes', 'Hola, Carlos Castillo:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: LFJNCK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('591e1f8e-e36c-41fd-84d7-2a63085c2118', '700d7fff-20bd-4f8f-86b2-43bbc86748dd', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 's***@industriasdelta.com', 'Tu código de entrada: TSK7WR · Yoga de los viernes', 'Hola, Sofía Romero:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: TSK7WR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('d61a5501-8a6a-4a32-87a7-3361be4a7346', '150e7280-8133-4388-8222-eacfe83d8ea4', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'c***@industriasdelta.com', 'Tu código de entrada: A4QD7T · Yoga de los viernes', 'Hola, Carlos Rodríguez:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: A4QD7T

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('aa4ccbf4-41be-46df-8b8b-19b46ccfaf6b', '82946d86-1773-4366-877d-7ca1cb24d3dd', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'h***@industriasdelta.com', 'Tu código de entrada: D7SF5R · Yoga de los viernes', 'Hola, Héctor Medina:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: D7SF5R

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('35773841-f2bb-45f2-8810-223046d6e23c', 'c0cf2402-8eee-49e1-891e-a789d1a58d6d', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'r***@industriasdelta.com', 'Tu código de entrada: XR5LBG · Yoga de los viernes', 'Hola, Rodrigo Gutiérrez:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: XR5LBG

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('f9943b97-242b-4a68-8882-1c0477d7f2bc', 'c7afe853-02d5-4172-8a73-97fe6a5f8aab', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'a***@industriasdelta.com', 'Tu código de entrada: 7TP4MB · Yoga de los viernes', 'Hola, Adriana Torres:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: 7TP4MB

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('ce5d1952-e522-4bd8-8b52-bdd6c8c67ab6', '93f1a7e0-9662-4f47-8bad-9767cf41226c', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'd***@industriasdelta.com', 'Tu código de entrada: JKPFWQ · Yoga de los viernes', 'Hola, Diego González:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: JKPFWQ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('180c84a3-35e2-419b-8120-bb97a2c23923', 'b071f518-76f3-4f8a-89c5-778532c07549', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'e***@industriasdelta.com', 'Tu código de entrada: GQJRK3 · Yoga de los viernes', 'Hola, Eduardo Rodríguez:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: GQJRK3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('9139b8a3-43de-4ccb-8cc0-9d8d76d2299d', '4fc4dabc-40ce-4717-8d1e-abd228d6b55e', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'j***@industriasdelta.com', 'Tu código de entrada: 9RTYTF · Yoga de los viernes', 'Hola, José Gutiérrez:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: 9RTYTF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('ebd2894a-be24-4f51-85d1-2b157a41e5e1', '2a95a007-4f11-43ab-8e0e-db00e742b9e7', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'm***@industriasdelta.com', 'Tu código de entrada: JXZH6H · Yoga de los viernes', 'Hola, Manuel Silva:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: JXZH6H

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('cece42a8-3601-4803-84c0-22a9403e3465', 'a18e4012-777a-4f94-8773-825145283237', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'c***@industriasdelta.com', 'Tu código de entrada: UXS4PB · Yoga de los viernes', 'Hola, Carolina Ramírez:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: UXS4PB

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('ad3cc94d-81d9-465d-8dd0-2f9af3ff2d5b', '5c353cbf-8691-4e51-8dd1-7ed09202eedb', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'm***@industriasdelta.com', 'Tu código de entrada: 8MY6SG · Yoga de los viernes', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: 8MY6SG

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('2ef1c700-1561-4464-8eb0-0108ea2b29d7', '5f43091d-6c94-4663-82c1-ca6ea316d140', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'p***@industriasdelta.com', 'Tu código de entrada: T2BC8Y · Yoga de los viernes', 'Hola, Patricia Torres:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: T2BC8Y

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('fb05ee81-a75f-4c1b-8f9a-d98c8104155c', '31cdeae9-c263-40db-8665-c8324217a2ce', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'v***@industriasdelta.com', 'Tu código de entrada: ZMN5QU · Yoga de los viernes', 'Hola, Verónica Silva:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: ZMN5QU

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('71f51ea6-1ca7-4796-8e09-a6181721be2c', '484b8bcd-6635-4110-81a0-87216a225839', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'l***@industriasdelta.com', 'Tu código de entrada: 94Y5WY · Yoga de los viernes', 'Hola, Luis García:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: 94Y5WY

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('1e3dd58a-d96c-43c8-843e-37857605c0e3', 'eb506914-ac78-4f37-80b2-fb0544d3b04d', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'i***@industriasdelta.com', 'Tu código de entrada: 5ZRU5Y · Yoga de los viernes', 'Hola, Isabel Vargas:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: 5ZRU5Y

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('914c3582-9709-4e67-8535-9ef29a1e8ac8', 'fb2f5fd0-45a7-4b40-8e02-744845f7928e', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'a***@industriasdelta.com', 'Tu código de entrada: BN7NEZ · Yoga de los viernes', 'Hola, Alejandro Pérez:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: BN7NEZ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('8e082c6b-7ed1-4724-8194-baf1f0df4679', 'e7d960f1-25e8-4c17-841a-dbbc74630219', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'a***@industriasdelta.com', 'Tu código de entrada: Y9C66M · Yoga de los viernes', 'Hola, Andrea González:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: Y9C66M

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('c550dc07-9c98-4d04-85a4-ae1243ccbd70', 'bb61f90b-e80c-4a7e-8edb-89fa29579cd7', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'i***@industriasdelta.com', 'Tu código de entrada: J9VCMF · Yoga de los viernes', 'Hola, Isabel Torres:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: J9VCMF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('84e27b2c-a18e-4785-8b4e-98fdf576cd45', 'b8264ae5-cf23-4833-8530-1ee6fbf0a1b4', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'n***@industriasdelta.com', 'Tu código de entrada: JVYM7Y · Yoga de los viernes', 'Hola, Natalia González:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: JVYM7Y

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('3e4d9db7-8e05-4e00-8235-0bf8ad7ef452', '4d6dbe77-6340-43bb-80d1-715709484014', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'd***@industriasdelta.com', 'Tu código de entrada: PUAZYA · Yoga de los viernes', 'Hola, Diego Rojas:

Confirmaste tu asistencia a «Yoga de los viernes».

Tu código de entrada es: PUAZYA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-23T00:00:00.000Z'),
  ('073dd3b5-1c5c-4432-89e7-8ed82eed7e5e', '6cac8e9c-2767-4b65-8488-51e5c0d5b0eb', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'l***@industriasdelta.com', 'Tu código de entrada: RXXTCM · Día de la familia Delta', 'Hola, Laura Pérez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: RXXTCM

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('a5eb4927-9b88-475f-84db-f054e0d8ff9b', '73a096da-cd0a-4d8a-8393-b2fda65e8d4e', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'j***@industriasdelta.com', 'Tu código de entrada: DEUBHE · Día de la familia Delta', 'Hola, José Rojas:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: DEUBHE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('8ce6957a-17de-40b8-8dd9-10f4130d131a', 'e8720599-8e3c-4d6e-8fcd-c825ebccf0ef', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'c***@industriasdelta.com', 'Tu código de entrada: 5KU5NX · Día de la familia Delta', 'Hola, Carlos Castillo:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 5KU5NX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('ef8d0205-d612-4639-89c0-e74dc421eb5f', '42406d8b-ff24-4506-896f-da1db54d83cf', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'c***@industriasdelta.com', 'Tu código de entrada: J2T555 · Día de la familia Delta', 'Hola, Carlos García:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: J2T555

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('963dd9fc-e5be-475d-8b48-0b6d5e1d26f1', '7e8e120b-28a1-4a9c-891b-d9b9a0af75b9', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'm***@industriasdelta.com', 'Tu código de entrada: FP2SA8 · Día de la familia Delta', 'Hola, Mariana Silva:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: FP2SA8

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('9cbf092d-643d-4853-8eee-01d4e25a05d3', 'be516658-1adc-4332-8823-42881fae67b5', 'aa00e2ab-3e05-43bd-845f-43f226368871', 's***@industriasdelta.com', 'Tu código de entrada: WMKCTD · Día de la familia Delta', 'Hola, Sofía Vargas:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: WMKCTD

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('68fba65f-5f1e-49db-8637-c00344411121', '4dd5cc2f-98a5-4883-8754-891c0f55ceed', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'o***@industriasdelta.com', 'Tu código de entrada: YND6B9 · Día de la familia Delta', 'Hola, Óscar Morales:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: YND6B9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('f91830dc-deab-49c3-821d-0d1a3d3a9f6a', '271006b6-9fac-45c2-8105-c83d27196c36', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'm***@industriasdelta.com', 'Tu código de entrada: B386EX · Día de la familia Delta', 'Hola, Mariana Ramírez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: B386EX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('9fa5c85f-890d-4845-88a4-52fad4b41b28', 'f860ae5a-ebef-4af3-8c7b-46322877ec5a', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'a***@industriasdelta.com', 'Tu código de entrada: E3NWEY · Día de la familia Delta', 'Hola, Alejandro Ramírez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: E3NWEY

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('ea0801fe-cd15-4c7a-85b3-06992869aedf', '4538cc98-dc0a-4ef3-8148-ca0fa1e66e31', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'm***@industriasdelta.com', 'Tu código de entrada: USK3V4 · Día de la familia Delta', 'Hola, Mariana Mendoza:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: USK3V4

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('9d2a9065-d060-4edc-8b12-ea26e57f8316', 'ee845302-2241-42a2-8b2f-f39077e7230a', 'aa00e2ab-3e05-43bd-845f-43f226368871', 's***@industriasdelta.com', 'Tu código de entrada: VEMUDT · Día de la familia Delta', 'Hola, Sofía Romero:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: VEMUDT

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('55d98ff8-2671-4514-814f-13031e86896f', '9d0be4a1-1fbc-4d0e-84c2-7bfe0274adcc', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'a***@industriasdelta.com', 'Tu código de entrada: PV3CZ5 · Día de la familia Delta', 'Hola, Alejandro Rodríguez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: PV3CZ5

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('38d2fc68-6be7-4964-8993-4d292b93c8cc', '8f822060-2012-46ae-82f0-789741bc06cb', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'c***@industriasdelta.com', 'Tu código de entrada: P7SLL3 · Día de la familia Delta', 'Hola, Carlos Rodríguez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: P7SLL3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('9b166f60-fa8f-457b-8223-4b351b2ad556', 'd3f442e6-cafd-445d-8af2-1e46b5269858', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'm***@industriasdelta.com', 'Tu código de entrada: PLKR5M · Día de la familia Delta', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: PLKR5M

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('6f06e399-d358-4975-8338-59c16cfad2af', 'a3a15dc9-1bfe-4d26-819d-3b5d7f55396b', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'e***@industriasdelta.com', 'Tu código de entrada: WWK87V · Día de la familia Delta', 'Hola, Eduardo Mendoza:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: WWK87V

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('b749f1e7-a63d-48a5-8ee4-28b973ad2cec', '2c8572ad-a3b8-4ece-8329-14e63a4dc408', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'r***@industriasdelta.com', 'Tu código de entrada: 5T2G3Y · Día de la familia Delta', 'Hola, Rosa González:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 5T2G3Y

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('28e02e3c-2c9d-4bb5-830f-124562d0671e', '9c04d12b-a6e2-40b3-8fbe-371b573da88b', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'g***@industriasdelta.com', 'Tu código de entrada: ASL685 · Día de la familia Delta', 'Hola, Gustavo Medina:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: ASL685

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('fc32b374-eaff-4fcd-839f-7b425ee15cdf', 'b97c264e-a37b-413b-8802-a94b0751b9bc', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'l***@industriasdelta.com', 'Tu código de entrada: 28XWML · Día de la familia Delta', 'Hola, Luis Morales:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 28XWML

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('c55f094e-7d81-483d-8842-f4d2d592497d', '54da9099-95a0-4cb4-8861-b4fd26bcd96f', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'd***@industriasdelta.com', 'Tu código de entrada: N6MKJF · Día de la familia Delta', 'Hola, Diego Martínez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: N6MKJF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('af4e9b77-ee3d-4e40-8a3a-2b0f1d4a20bb', 'f43d105a-d0c0-477b-8b26-bd94d63a9445', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'a***@industriasdelta.com', 'Tu código de entrada: LPYCD6 · Día de la familia Delta', 'Hola, Adriana Torres:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: LPYCD6

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('ae56fbde-cfed-4575-8bcd-7e9a3a626e07', '552f9b13-f2b1-4fbf-89bc-f1adfdda7493', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'j***@industriasdelta.com', 'Tu código de entrada: 4L4PYB · Día de la familia Delta', 'Hola, José Rojas:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 4L4PYB

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('1a7ae989-32c0-4c18-8b9d-05b830d5b2f9', 'cb075faa-4401-4b1c-854d-3ef26f635abe', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'd***@industriasdelta.com', 'Tu código de entrada: DAJPBP · Día de la familia Delta', 'Hola, Diego González:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: DAJPBP

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('c37a74f2-e8d9-4e34-8ffb-b302b1d82b48', '72c51bd1-d1f0-4ec3-88f7-574f77ab5ddf', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'd***@industriasdelta.com', 'Tu código de entrada: 2VYYHQ · Día de la familia Delta', 'Hola, Diego Ramírez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 2VYYHQ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('04d0521d-f032-49cf-8f18-c61823e6614f', 'b4746c28-a645-4d55-8c4f-db5811bfafc7', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'j***@industriasdelta.com', 'Tu código de entrada: ZD4JB4 · Día de la familia Delta', 'Hola, José Gutiérrez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: ZD4JB4

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('1b918ba8-fdd7-4f74-8144-4cbd96ae4a65', 'e38b8ef5-cb4c-40ce-8c26-5aeaff45973a', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'g***@industriasdelta.com', 'Tu código de entrada: JGADUE · Día de la familia Delta', 'Hola, Gustavo García:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: JGADUE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('3d6e03ae-b5af-420c-8f94-cdc47c8cdb86', '12674f5c-50df-4e9a-8110-7acfd141eeee', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'm***@industriasdelta.com', 'Tu código de entrada: S7LPSR · Día de la familia Delta', 'Hola, Manuel Silva:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: S7LPSR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('53cd3db7-0311-4be2-8bb9-3de2fc437723', '80a36f0e-5433-4b87-8499-54b3f41de2c9', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'd***@industriasdelta.com', 'Tu código de entrada: YC9PNQ · Día de la familia Delta', 'Hola, Daniela Hernández:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: YC9PNQ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('0711edd2-2924-408c-8ddc-1c7c86096e66', '5d553ce9-2100-4daf-8910-802254a58a10', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'm***@industriasdelta.com', 'Tu código de entrada: LC92K4 · Día de la familia Delta', 'Hola, Mariana Romero:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: LC92K4

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('d6afdd36-4102-439d-857e-9b34e915aea9', '4f04e229-3b75-4cf4-86ac-06093b8d095e', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'l***@industriasdelta.com', 'Tu código de entrada: SWJU8W · Día de la familia Delta', 'Hola, Luis González:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: SWJU8W

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('ca6417ec-4ae9-43a4-8b75-68a817a8895d', 'ed8bc863-b580-43c4-874f-01a23eab7a91', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'm***@industriasdelta.com', 'Tu código de entrada: YWQK6R · Día de la familia Delta', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: YWQK6R

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('b074137b-fb84-4c49-8220-2837d690f466', '609fed94-85b6-4bb3-85e2-7539684f41af', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'f***@industriasdelta.com', 'Tu código de entrada: GMZ3M5 · Día de la familia Delta', 'Hola, Fernando González:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: GMZ3M5

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('f40e887a-cffc-4584-886c-5e8ca79f12d2', '65558ae2-57bb-495e-8ca7-9ee7a6616b5c', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'p***@industriasdelta.com', 'Tu código de entrada: YQMGX4 · Día de la familia Delta', 'Hola, Patricia Torres:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: YQMGX4

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('8b6fbdaa-d57a-41cf-8476-b64d924a0029', 'db09b330-787d-4ff5-842c-55749c61b131', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'v***@industriasdelta.com', 'Tu código de entrada: F2Z4ZH · Día de la familia Delta', 'Hola, Verónica Silva:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: F2Z4ZH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('3f92c5c6-cfa2-4c8c-8b8f-ca1be0cee3de', 'e07c7319-e52d-45be-8a78-0b74d75c5121', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'a***@industriasdelta.com', 'Tu código de entrada: 2CSVYA · Día de la familia Delta', 'Hola, Ángel Medina:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 2CSVYA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('a5f5733c-e13f-4736-8dc4-195ce42be139', '31ecb01e-27cf-4d88-8e9a-78d5cabd4b98', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'a***@industriasdelta.com', 'Tu código de entrada: 57XFPQ · Día de la familia Delta', 'Hola, Alejandro Morales:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 57XFPQ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('61a0c3bd-19a7-4c19-8cee-178b9ff69231', '785fc946-0ef2-4ac8-8c40-ebb6d48c8608', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'l***@industriasdelta.com', 'Tu código de entrada: PQCHDX · Día de la familia Delta', 'Hola, Luis García:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: PQCHDX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('d8c68a33-7eeb-42ea-8ea6-4afb9891f5a8', '9a634d0f-2b8b-4c12-8ebf-d65ef7faef3a', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'v***@industriasdelta.com', 'Tu código de entrada: HJJDGE · Día de la familia Delta', 'Hola, Valentina Mendoza:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: HJJDGE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('34ae93fa-d92c-4408-8c42-1c43d01cfad0', '862530bf-c14c-4117-8538-f6d9ec5d8086', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'r***@industriasdelta.com', 'Tu código de entrada: FMJ5LF · Día de la familia Delta', 'Hola, Rosa Medina:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: FMJ5LF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('7ef15a1e-cf11-4ebf-8288-a77d4e9d9bc0', 'e1d37024-0f46-41eb-8654-065b896a78a2', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'm***@industriasdelta.com', 'Tu código de entrada: 8KSVLN · Día de la familia Delta', 'Hola, María López:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 8KSVLN

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('d5f6c0b1-5630-4115-88fb-a60c4a594e75', '5d9ffdd7-c199-4ab8-806a-c28816ec1e9d', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'j***@industriasdelta.com', 'Tu código de entrada: MUUAFA · Día de la familia Delta', 'Hola, Javier Rodríguez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: MUUAFA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('9100c06a-8cce-4a83-888e-3f493d0af629', 'c317a25b-080d-4b84-8f26-fd821c7d837b', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'a***@industriasdelta.com', 'Tu código de entrada: WKR5PA · Día de la familia Delta', 'Hola, Alejandro Pérez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: WKR5PA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('308ad77c-0c95-4bfd-8e5d-21e0663c549b', 'b5aeeeca-08e0-4629-8c2c-4932d5c8ecc3', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'r***@industriasdelta.com', 'Tu código de entrada: Z2HHB8 · Día de la familia Delta', 'Hola, Ricardo Mendoza:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: Z2HHB8

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('d9fe40c0-1841-4c9f-85bc-844070ff98d5', '8df30a82-19bb-4412-80ce-a9ff7cfceb2f', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'j***@industriasdelta.com', 'Tu código de entrada: 72VAL7 · Día de la familia Delta', 'Hola, Jesús Ramírez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 72VAL7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('153309f5-7fa3-4f6e-8b04-85a5974a9523', '6e27ea2f-51c3-4f77-8435-ad6210c82888', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'j***@industriasdelta.com', 'Tu código de entrada: 55UUVD · Día de la familia Delta', 'Hola, Jesús García:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 55UUVD

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('0a055043-25c1-40a6-8ace-14b4564c0a8a', '085746bf-725d-4b7d-8056-52d12c6d3d3d', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'a***@industriasdelta.com', 'Tu código de entrada: WGHR4F · Día de la familia Delta', 'Hola, Andrea González:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: WGHR4F

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('22879182-cb29-4959-8a6e-5bd22a43f167', 'caa57db5-b348-4596-81be-474d14e90211', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'v***@industriasdelta.com', 'Tu código de entrada: 9FTJAK · Día de la familia Delta', 'Hola, Valentina Mendoza:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 9FTJAK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('fd6800a6-9344-4a4f-85af-016cd0c0f3f3', '37e8e6a2-1428-4a42-81f9-6b034a8aad27', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'p***@industriasdelta.com', 'Tu código de entrada: 9CFYJR · Día de la familia Delta', 'Hola, Patricia Rodríguez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 9CFYJR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('45efcb1f-b553-480c-8429-43d7e007d5d5', 'f14f0f42-8805-4097-8a5e-ce779abfd698', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'r***@industriasdelta.com', 'Tu código de entrada: M4S5SV · Día de la familia Delta', 'Hola, Ricardo Morales:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: M4S5SV

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('e9c8eed2-7fe5-4ea1-8542-743294c91302', 'c92e0175-c439-4b95-827f-a381d1d8aa6f', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'm***@industriasdelta.com', 'Tu código de entrada: 62ZZ3G · Día de la familia Delta', 'Hola, Manuel García:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 62ZZ3G

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('33f70d69-56cf-400d-8676-656914abeb77', '066dd56e-f05e-452a-871c-b3f9bf1cd38d', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'n***@industriasdelta.com', 'Tu código de entrada: 7JPSXZ · Día de la familia Delta', 'Hola, Natalia Rojas:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 7JPSXZ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('143f0d53-bb90-4b26-89cd-1eeda744a44e', '4a73a207-2191-44fe-844c-81d50ddd8e4e', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'g***@industriasdelta.com', 'Tu código de entrada: 3FVGC7 · Día de la familia Delta', 'Hola, Gabriela Silva:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 3FVGC7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('2b11e552-23b3-42b0-8e24-ad2014fcc8b6', 'd9619d48-f4d9-47ee-808a-e68b7701696b', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'i***@industriasdelta.com', 'Tu código de entrada: 32R894 · Día de la familia Delta', 'Hola, Isabel Torres:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 32R894

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('deab7658-8e24-42b0-835b-fedaeab13079', 'dd0c5fdf-c6bb-47a3-8aa5-5f549f381b19', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'e***@industriasdelta.com', 'Tu código de entrada: WFQZKZ · Día de la familia Delta', 'Hola, Eduardo Castillo:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: WFQZKZ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('399a59c8-581f-4fa8-8f95-7638b052078a', '520482d6-0478-4f8a-8855-f4097ff2f15a', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'm***@industriasdelta.com', 'Tu código de entrada: 9NHLA2 · Día de la familia Delta', 'Hola, María Castillo:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 9NHLA2

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('0c07820d-e1ab-4b27-8719-a02ec72369f3', '870e9bc9-a84a-4e41-8c84-eb5bc17fba30', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'p***@industriasdelta.com', 'Tu código de entrada: 92S3MQ · Día de la familia Delta', 'Hola, Pedro González:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 92S3MQ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('0fe96c9c-5305-4f1b-8eca-e36426561cf7', '1150115c-4db3-4bbb-8534-8651d1f0a87d', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'c***@industriasdelta.com', 'Tu código de entrada: 4AJ6X5 · Día de la familia Delta', 'Hola, Carlos Mendoza:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 4AJ6X5

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('cc2124e4-e07d-49db-8504-00c5713426dd', 'c0dbc8ce-b576-4a39-8926-ee74db10c2b5', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'm***@industriasdelta.com', 'Tu código de entrada: YY4HHS · Día de la familia Delta', 'Hola, Mariana Ramírez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: YY4HHS

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('cf584eb1-9c7b-4223-8b6a-e37048aa301d', '098b1e76-235f-4a2f-88f9-9d896fba8552', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'n***@industriasdelta.com', 'Tu código de entrada: Z4TCGB · Día de la familia Delta', 'Hola, Natalia Silva:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: Z4TCGB

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('0f6d0511-54e4-44af-8fe7-5b5283a262e8', '562cf7c2-0b94-4995-89ce-b8ad28d89232', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'c***@industriasdelta.com', 'Tu código de entrada: 3MZWE7 · Día de la familia Delta', 'Hola, Carolina Gutiérrez:

Confirmaste tu asistencia a «Día de la familia Delta».

Tu código de entrada es: 3MZWE7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-10-31T00:00:00.000Z'),
  ('b57354bd-5680-49c8-80e4-d1ae96dc1a7f', 'b09bc0ab-62bf-4906-8f89-a93c8e2c1d02', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'n***@industriasdelta.com', 'Tu código de entrada: 9EPTC9 · Ergonomía en el puesto de trabajo', 'Hola, Natalia García:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: 9EPTC9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('1b3f4f04-c6e1-467c-8422-da8082ad2c66', '51c5c6c1-f810-44ef-8a15-5b92d0c808c0', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'c***@industriasdelta.com', 'Tu código de entrada: T2SBDK · Ergonomía en el puesto de trabajo', 'Hola, Carlos Castillo:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: T2SBDK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('f6bc50b1-c420-4d60-8b21-691ba2efe241', 'dfa3a301-0372-4c39-834b-81252584fd40', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'm***@industriasdelta.com', 'Tu código de entrada: HJDSTP · Ergonomía en el puesto de trabajo', 'Hola, Miguel Rodríguez:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: HJDSTP

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('3b6e91a4-81b4-4475-881c-9550aa4ca65c', 'c44c59e4-5ca5-42b6-8f82-3034d6fe4d3e', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'c***@industriasdelta.com', 'Tu código de entrada: 4HV39A · Ergonomía en el puesto de trabajo', 'Hola, Carlos Rojas:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: 4HV39A

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('37eeb193-299b-4ff0-84b3-3a76164cbc92', '4ebe3cb1-0ab0-4037-86c5-ec53773d552b', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'o***@industriasdelta.com', 'Tu código de entrada: 3BDTQ3 · Ergonomía en el puesto de trabajo', 'Hola, Óscar Morales:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: 3BDTQ3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('5918b127-90b5-4f37-86f7-63949acf4e74', 'd5b791ed-9bac-478b-8cb4-22bcbdb25328', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'm***@industriasdelta.com', 'Tu código de entrada: ASQFR3 · Ergonomía en el puesto de trabajo', 'Hola, Mariana Ramírez:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: ASQFR3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('46d73877-6c87-4823-8407-ff125919af81', 'e17fc449-28b7-45ae-8926-695c7a6cb1f3', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'c***@industriasdelta.com', 'Tu código de entrada: W9XPPK · Ergonomía en el puesto de trabajo', 'Hola, Carlos Rodríguez:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: W9XPPK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('516f7e0c-d4ad-44bc-81f3-789665376ccf', '3a86e9b7-82a6-49b9-8019-99ef8df37963', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'p***@industriasdelta.com', 'Tu código de entrada: SWZ86C · Ergonomía en el puesto de trabajo', 'Hola, Pedro Suárez:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: SWZ86C

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('aa65441e-2467-446d-8316-2856de50e98d', 'fedf7be6-b45c-44b5-84c8-00e42de85c20', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'a***@industriasdelta.com', 'Tu código de entrada: UXFYJA · Ergonomía en el puesto de trabajo', 'Hola, Adriana Silva:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: UXFYJA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('7be6fa44-382f-4412-8729-cb064b28e2bd', '98433267-938e-4f20-878c-ba72f263f7f2', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'd***@industriasdelta.com', 'Tu código de entrada: B4G79U · Ergonomía en el puesto de trabajo', 'Hola, Daniela Díaz:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: B4G79U

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('b7e326b0-a7f3-4f67-8390-39b00497af3a', 'e62f2fc8-94b5-46b4-8689-94f7d6916b7c', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'e***@industriasdelta.com', 'Tu código de entrada: PTNS3N · Ergonomía en el puesto de trabajo', 'Hola, Elena Mendoza:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: PTNS3N

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('bec848ef-7070-4d48-83bb-31e48a02a6e8', '8b88320a-5fb7-4a6d-8735-5d0bc0ab61ef', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'r***@industriasdelta.com', 'Tu código de entrada: Y2DGQW · Ergonomía en el puesto de trabajo', 'Hola, Rosa González:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: Y2DGQW

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('93c6acd2-4d68-4cbe-8a0b-870e5c71f99a', '8dc23c75-5984-486e-8b5f-4beda336af04', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'm***@industriasdelta.com', 'Tu código de entrada: 9DQUGK · Ergonomía en el puesto de trabajo', 'Hola, Manuel Vargas:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: 9DQUGK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('e475aff4-d920-4d16-8ac1-b2457a8a5715', '773c0957-2644-4388-8a17-d1f3f30211d4', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'h***@industriasdelta.com', 'Tu código de entrada: 428ELR · Ergonomía en el puesto de trabajo', 'Hola, Héctor Medina:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: 428ELR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('924185b3-7f99-4ef8-882d-6ff6e25a65bf', 'fd2e0565-156f-4377-8e9f-2bd530ddde59', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'v***@industriasdelta.com', 'Tu código de entrada: 9K6F5W · Ergonomía en el puesto de trabajo', 'Hola, Valentina Hernández:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: 9K6F5W

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('0d822556-198f-461a-8362-b995664ae52d', '86045674-ebcb-466b-8989-b1f16315997d', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'l***@industriasdelta.com', 'Tu código de entrada: 8QMBWG · Ergonomía en el puesto de trabajo', 'Hola, Luis Morales:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: 8QMBWG

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('b28d5d15-f9cb-4b88-861e-9ba04face7b2', '4e6db70b-bfe1-4cf7-877a-ebfb924fa740', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'd***@industriasdelta.com', 'Tu código de entrada: ZG9YGM · Ergonomía en el puesto de trabajo', 'Hola, Diego Martínez:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: ZG9YGM

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('b110cab9-3d4a-48d1-8d4c-96987b468136', 'ffd80d81-b6cb-4002-8615-66a6eb4e86a6', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'v***@industriasdelta.com', 'Tu código de entrada: U8DKF6 · Ergonomía en el puesto de trabajo', 'Hola, Valentina Ramírez:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: U8DKF6

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('c9456dff-6838-475b-8723-1d14225d9c08', 'f11b6f84-6716-42fb-8e9e-b25270ede143', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'd***@industriasdelta.com', 'Tu código de entrada: ANTCGR · Ergonomía en el puesto de trabajo', 'Hola, Diego González:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: ANTCGR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('5e76d082-ded8-44bd-809e-a2355a4eb1f0', 'e7c2faeb-7c11-4792-8cf3-42af5d61de6b', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'd***@industriasdelta.com', 'Tu código de entrada: ZGUDHH · Ergonomía en el puesto de trabajo', 'Hola, Diego Ramírez:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: ZGUDHH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('560a938c-5f41-49b0-84c1-37d2057c339c', '58d1a522-cc98-469a-863e-1ac6811b95aa', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'j***@industriasdelta.com', 'Tu código de entrada: 8JQ8WJ · Ergonomía en el puesto de trabajo', 'Hola, Javier Castillo:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: 8JQ8WJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('9c98023d-9616-45ad-80a1-ea654bf08473', 'e1cbab18-6451-482c-8832-b509e9cfd01a', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'j***@industriasdelta.com', 'Tu código de entrada: YAWPLW · Ergonomía en el puesto de trabajo', 'Hola, José Gutiérrez:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: YAWPLW

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('fe144dbd-f10f-4d27-80de-e6fa9c076b14', 'b525256d-814c-429f-8f61-a68a84140450', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'g***@industriasdelta.com', 'Tu código de entrada: Z8ZG65 · Ergonomía en el puesto de trabajo', 'Hola, Gabriela Morales:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: Z8ZG65

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('e5ded8de-32cf-40c2-8054-b6f7bf2d74c0', 'a606491c-3d55-4307-8fdc-f56fe7a41649', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'g***@industriasdelta.com', 'Tu código de entrada: G5TCFL · Ergonomía en el puesto de trabajo', 'Hola, Gustavo García:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: G5TCFL

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('3f79fd65-0387-4f6c-8354-fb709f421c5d', '6d71a62b-6e15-4e79-878a-00d4e6f2d01b', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'm***@industriasdelta.com', 'Tu código de entrada: BXV2KY · Ergonomía en el puesto de trabajo', 'Hola, Manuel Silva:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: BXV2KY

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('7ce19505-10a0-4514-898e-5865f007ab58', 'd45117f8-ca3f-4695-88e7-34e34979fa8d', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'm***@industriasdelta.com', 'Tu código de entrada: Z3E2KD · Ergonomía en el puesto de trabajo', 'Hola, María Torres:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: Z3E2KD

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('d00088c8-9abc-4971-84db-6caa47f2123e', 'f49603eb-63c0-4cd9-8a21-f8e22c3a90f4', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'm***@industriasdelta.com', 'Tu código de entrada: XWTQLM · Ergonomía en el puesto de trabajo', 'Hola, Mariana Romero:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: XWTQLM

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('728ece4a-f538-4850-8816-2ead7c3c2b01', 'c931ec0f-f9d0-4593-8ba0-6d0a76b7fae1', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'l***@industriasdelta.com', 'Tu código de entrada: 87VLZ4 · Ergonomía en el puesto de trabajo', 'Hola, Luis González:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: 87VLZ4

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('4dc9564d-e029-4154-843e-480986b85a1a', 'c13e7dac-7f8a-413d-8dff-8e9c14afed4c', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'v***@industriasdelta.com', 'Tu código de entrada: YJGNDH · Ergonomía en el puesto de trabajo', 'Hola, Verónica Silva:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: YJGNDH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('ab877cab-07db-4e8a-815c-646cd24ecbca', 'b5660d16-7691-40f0-86e3-c17c0812abf4', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'r***@industriasdelta.com', 'Tu código de entrada: EM5C96 · Ergonomía en el puesto de trabajo', 'Hola, Rosa Medina:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: EM5C96

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('3747a769-1088-40db-8de4-7d4f06311fca', 'f1519fa4-6fbc-408a-8f91-5215778f9253', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'm***@industriasdelta.com', 'Tu código de entrada: V2BK73 · Ergonomía en el puesto de trabajo', 'Hola, María López:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: V2BK73

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('20d2c559-4ce9-4423-8398-f01156744f68', 'd5b95bf0-2b9a-406c-806d-ba03ba287fab', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'i***@industriasdelta.com', 'Tu código de entrada: R4PD36 · Ergonomía en el puesto de trabajo', 'Hola, Isabel Vargas:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: R4PD36

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('7b453760-b273-48cd-88c9-a4affc88b776', '05462823-1a64-4bb7-8351-f60ac8c36d20', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'v***@industriasdelta.com', 'Tu código de entrada: 9WHX2P · Ergonomía en el puesto de trabajo', 'Hola, Valentina Mendoza:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: 9WHX2P

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('595e2a88-21e6-438f-8fc0-a661e790a4bf', 'a2428c2e-784e-416e-807d-b476edfe01c0', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'a***@industriasdelta.com', 'Tu código de entrada: AWHDUF · Ergonomía en el puesto de trabajo', 'Hola, Adriana Castillo:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: AWHDUF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('92584427-a248-4078-885c-a4628764b8e7', '081eaf0f-c00c-4956-8b01-46a6da7a6836', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'p***@industriasdelta.com', 'Tu código de entrada: 9DKDW9 · Ergonomía en el puesto de trabajo', 'Hola, Patricia Rodríguez:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: 9DKDW9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('faf0bb16-eb9d-4c4a-830b-8b135b04addb', 'eb3dd6d4-992c-4886-83d5-d27a4fa63290', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'r***@industriasdelta.com', 'Tu código de entrada: B2WXSS · Ergonomía en el puesto de trabajo', 'Hola, Ricardo Morales:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: B2WXSS

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('79d62dce-123d-4060-8d36-4c779c472042', '986261a3-0105-4a9e-86ad-116513b12e37', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'n***@industriasdelta.com', 'Tu código de entrada: 7ECBMF · Ergonomía en el puesto de trabajo', 'Hola, Natalia Rojas:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: 7ECBMF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('edb07f29-e02a-43ac-87e8-6982ade3df66', '42f9666c-8d66-40e3-81c2-907df0707bea', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'g***@industriasdelta.com', 'Tu código de entrada: PBLCG2 · Ergonomía en el puesto de trabajo', 'Hola, Gabriela Silva:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: PBLCG2

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('8d4912c3-7470-4f65-8852-e322b7f88f21', '1df4607f-524f-490a-83ba-362e468f2857', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'r***@industriasdelta.com', 'Tu código de entrada: U8RNXS · Ergonomía en el puesto de trabajo', 'Hola, Ricardo López:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: U8RNXS

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('8db0eb4d-5cd0-4e5a-8444-210945c1a84c', 'c80f0ca8-db26-4f9f-8e79-9ac6cb45f039', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'c***@industriasdelta.com', 'Tu código de entrada: TLNZAW · Ergonomía en el puesto de trabajo', 'Hola, Carlos Castillo:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: TLNZAW

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('f0aff644-11b5-4618-8535-dfa9a0f3264c', '9cd5320b-819a-469f-87e9-2aafa6744158', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'r***@industriasdelta.com', 'Tu código de entrada: W4REE2 · Ergonomía en el puesto de trabajo', 'Hola, Rodrigo Rodríguez:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: W4REE2

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('a5d7f165-6669-4f9e-8add-2247f8d8693c', '66bf5977-3025-4020-8965-bbb68601f46f', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'p***@industriasdelta.com', 'Tu código de entrada: 8JFPM7 · Ergonomía en el puesto de trabajo', 'Hola, Pedro González:

Confirmaste tu asistencia a «Ergonomía en el puesto de trabajo».

Tu código de entrada es: 8JFPM7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-05T00:00:00.000Z'),
  ('057cd32c-ebba-45e1-8022-4a981c541e02', '128a1174-6dad-4b4c-88d4-1ab74ae5df4c', '71c9aad5-76de-46b4-8c74-5912afd91040', 'j***@industriasdelta.com', 'Tu código de entrada: CXPZS3 · Taller de finanzas personales', 'Hola, José Rojas:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: CXPZS3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('182656a8-f35f-4561-84c4-ae3f58f8be5a', 'fbf568a8-6239-49a2-8e80-3863ee3dc87c', '71c9aad5-76de-46b4-8c74-5912afd91040', 'h***@industriasdelta.com', 'Tu código de entrada: 9MEALE · Taller de finanzas personales', 'Hola, Héctor Martínez:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: 9MEALE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('688f9108-be9e-462a-8ce0-9c0740eaec1e', 'e49c154c-f996-4b06-882f-134900b5b687', '71c9aad5-76de-46b4-8c74-5912afd91040', 'p***@industriasdelta.com', 'Tu código de entrada: RW6ACP · Taller de finanzas personales', 'Hola, Pedro Suárez:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: RW6ACP

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('4e10337c-3ff5-45db-8ed7-63ae86c54b1f', '8c620699-a4c7-4976-8622-78fa8cdf82ed', '71c9aad5-76de-46b4-8c74-5912afd91040', 'l***@industriasdelta.com', 'Tu código de entrada: 95VVPB · Taller de finanzas personales', 'Hola, Lucía Romero:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: 95VVPB

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('28d9fd77-6ca7-41ee-89c6-602822965a3c', '3c09f29d-a506-48c4-853a-d00a172c1db1', '71c9aad5-76de-46b4-8c74-5912afd91040', 'c***@industriasdelta.com', 'Tu código de entrada: NBY6SE · Taller de finanzas personales', 'Hola, Carolina González:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: NBY6SE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('20b79200-8d68-4226-831f-f769ecbd436e', '380c4c52-adf0-49da-80c9-ada0ba91f0d4', '71c9aad5-76de-46b4-8c74-5912afd91040', 'h***@industriasdelta.com', 'Tu código de entrada: U2B3LG · Taller de finanzas personales', 'Hola, Héctor Medina:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: U2B3LG

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('26c651b0-3537-4b96-85e2-268671a7f3c9', '76303f1d-73fb-43b4-8a84-86513e60b14b', '71c9aad5-76de-46b4-8c74-5912afd91040', 'v***@industriasdelta.com', 'Tu código de entrada: 7SHAJQ · Taller de finanzas personales', 'Hola, Valentina Hernández:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: 7SHAJQ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('92f41f73-b1e7-4544-8955-0d8bb3a05d39', '1f6217d0-6e18-4d35-8991-9bae55267cc0', '71c9aad5-76de-46b4-8c74-5912afd91040', 'a***@industriasdelta.com', 'Tu código de entrada: VEHDEV · Taller de finanzas personales', 'Hola, Alejandro Hernández:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: VEHDEV

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('d75c686e-76b1-4603-8523-901dd296ac32', 'aa030c38-524e-4a3d-8a66-0a71cb6c1ef8', '71c9aad5-76de-46b4-8c74-5912afd91040', 'd***@industriasdelta.com', 'Tu código de entrada: 5EDLQ2 · Taller de finanzas personales', 'Hola, Diego Martínez:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: 5EDLQ2

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('719c44c9-429a-4663-8318-d211ef280f84', 'e2b5d627-ab4b-4bf6-8a5e-51283a2744ae', '71c9aad5-76de-46b4-8c74-5912afd91040', 'j***@industriasdelta.com', 'Tu código de entrada: 2J7J3B · Taller de finanzas personales', 'Hola, José Rojas:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: 2J7J3B

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('95bf7a05-e38b-40ae-82f3-fb64acf7aefb', '7ec45b06-d83d-448b-8036-cc6d45883cae', '71c9aad5-76de-46b4-8c74-5912afd91040', 'd***@industriasdelta.com', 'Tu código de entrada: T3H5G3 · Taller de finanzas personales', 'Hola, Diego González:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: T3H5G3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('03e46461-1f78-446d-88d0-818c08247ccf', 'bb89d377-e84c-4e18-8256-e10b63540a08', '71c9aad5-76de-46b4-8c74-5912afd91040', 'v***@industriasdelta.com', 'Tu código de entrada: K9PGNH · Taller de finanzas personales', 'Hola, Víctor Hernández:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: K9PGNH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('0c31e902-a724-49ef-84d1-7ac8678d613c', '96e06f49-8583-4691-8804-c8301a855f13', '71c9aad5-76de-46b4-8c74-5912afd91040', 'g***@industriasdelta.com', 'Tu código de entrada: BEA6G8 · Taller de finanzas personales', 'Hola, Gabriela Castillo:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: BEA6G8

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('5ef0dd2c-a7ee-4da2-823f-0b62c4c9f65e', '3416a3aa-d825-45b5-8cfe-93866657406e', '71c9aad5-76de-46b4-8c74-5912afd91040', 'j***@industriasdelta.com', 'Tu código de entrada: JGAM8H · Taller de finanzas personales', 'Hola, José Gutiérrez:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: JGAM8H

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('79613e16-b035-42db-88b4-d5e6e7dcacd3', '5f4bee3e-3625-457e-8aee-3cab7f196986', '71c9aad5-76de-46b4-8c74-5912afd91040', 'g***@industriasdelta.com', 'Tu código de entrada: 5BFF62 · Taller de finanzas personales', 'Hola, Gabriela Morales:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: 5BFF62

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('da7c3b35-b38a-45ad-8c8b-4b2049a325fb', 'cfb7ac47-9963-4f53-8c21-03d0f5203b77', '71c9aad5-76de-46b4-8c74-5912afd91040', 'm***@industriasdelta.com', 'Tu código de entrada: HJUP2F · Taller de finanzas personales', 'Hola, Manuel Silva:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: HJUP2F

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('09d6d050-3fe8-4c89-83d1-e2b38e77ea60', 'f76d2539-6acb-4e3a-8403-1b492ba89255', '71c9aad5-76de-46b4-8c74-5912afd91040', 'd***@industriasdelta.com', 'Tu código de entrada: C5Q9QC · Taller de finanzas personales', 'Hola, Daniela Hernández:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: C5Q9QC

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('2fee36e9-a17d-463c-860e-67806cb50a6d', '53b7a388-1401-48a5-84a9-cb4df1bdcfac', '71c9aad5-76de-46b4-8c74-5912afd91040', 'm***@industriasdelta.com', 'Tu código de entrada: XGWN4X · Taller de finanzas personales', 'Hola, María Torres:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: XGWN4X

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('0d92f604-ae23-40b7-8f0e-b8082a6d9215', '7cf7d941-b299-4082-8f4b-75f994cbddca', '71c9aad5-76de-46b4-8c74-5912afd91040', 'm***@industriasdelta.com', 'Tu código de entrada: XZEVU7 · Taller de finanzas personales', 'Hola, Mariana Romero:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: XZEVU7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('78f96b69-1acb-432d-8def-196dd279618a', '796c2767-ca3b-488b-8832-30bfe8103612', '71c9aad5-76de-46b4-8c74-5912afd91040', 's***@industriasdelta.com', 'Tu código de entrada: TBDFX2 · Taller de finanzas personales', 'Hola, Sofía Rojas:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: TBDFX2

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('d8e00c73-a177-4748-83d2-06a977302aba', '32cefa11-151a-4853-8b5a-55a4d1615f49', '71c9aad5-76de-46b4-8c74-5912afd91040', 'm***@industriasdelta.com', 'Tu código de entrada: FMSTUP · Taller de finanzas personales', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: FMSTUP

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('e967e95f-5f86-43ca-8fe2-a1aeb140d11b', '3b21fa7b-2742-454c-8d6f-66943ce7d85e', '71c9aad5-76de-46b4-8c74-5912afd91040', 'f***@industriasdelta.com', 'Tu código de entrada: QPVBKQ · Taller de finanzas personales', 'Hola, Fernando González:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: QPVBKQ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('5c81a45f-1686-4453-8fe9-810b0e30d206', '232eab57-9e04-4849-8568-326df931def2', '71c9aad5-76de-46b4-8c74-5912afd91040', 'a***@industriasdelta.com', 'Tu código de entrada: NTHWAA · Taller de finanzas personales', 'Hola, Ángel Rodríguez:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: NTHWAA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('efe37e86-9b91-42c7-8988-53d9781841f7', '9e48ffbe-6e9f-43ba-8891-5fe44b455e69', '71c9aad5-76de-46b4-8c74-5912afd91040', 'a***@industriasdelta.com', 'Tu código de entrada: VSCYTJ · Taller de finanzas personales', 'Hola, Alejandro Morales:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: VSCYTJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('4e8db001-a171-4501-8621-43d58e6d1a5e', 'de4d73f9-6097-45eb-80ce-b816f9e1ea77', '71c9aad5-76de-46b4-8c74-5912afd91040', 'v***@industriasdelta.com', 'Tu código de entrada: DBEW5E · Taller de finanzas personales', 'Hola, Valentina Mendoza:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: DBEW5E

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('258e9e88-c2a0-45ff-8f28-ca7eec76250c', '7c44f903-a290-4a5f-8d0d-4bb547a11bf2', '71c9aad5-76de-46b4-8c74-5912afd91040', 'r***@industriasdelta.com', 'Tu código de entrada: PCJ5E9 · Taller de finanzas personales', 'Hola, Rosa Medina:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: PCJ5E9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('aec5270d-0672-4181-8026-a5161b97f1d6', '3f9058a6-1d43-4bf8-8cbd-7d0c707fa579', '71c9aad5-76de-46b4-8c74-5912afd91040', 'a***@industriasdelta.com', 'Tu código de entrada: 3R46SF · Taller de finanzas personales', 'Hola, Andrea González:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: 3R46SF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('23f5fdef-ab4b-4485-8629-eefe46509067', '16e93b23-cd91-477a-8f2c-83e61bb76865', '71c9aad5-76de-46b4-8c74-5912afd91040', 'v***@industriasdelta.com', 'Tu código de entrada: PCL46D · Taller de finanzas personales', 'Hola, Valentina Mendoza:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: PCL46D

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('ae8ce392-ec5b-43b9-83b4-5b48f6ec5571', '1258e552-03d7-422c-8fa9-fb82347ebad1', '71c9aad5-76de-46b4-8c74-5912afd91040', 'n***@industriasdelta.com', 'Tu código de entrada: VX3L77 · Taller de finanzas personales', 'Hola, Natalia Rojas:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: VX3L77

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('95966457-2aa6-4d22-82f8-5023576cfc17', '1865ac04-1fae-43cb-822a-577ddddc39b1', '71c9aad5-76de-46b4-8c74-5912afd91040', 'g***@industriasdelta.com', 'Tu código de entrada: TFFD64 · Taller de finanzas personales', 'Hola, Gabriela Silva:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: TFFD64

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('1b927edf-5e28-4141-8b50-45559678f1dc', '3e68a6b5-c12b-44e7-8f46-2342800d07dc', '71c9aad5-76de-46b4-8c74-5912afd91040', 'd***@industriasdelta.com', 'Tu código de entrada: V8Q6GB · Taller de finanzas personales', 'Hola, Diego Rojas:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: V8Q6GB

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('d3269902-4dfe-4b17-8001-69cda5f928c4', 'd14c5532-575a-4cb5-8646-427e1ae46b6d', '71c9aad5-76de-46b4-8c74-5912afd91040', 'r***@industriasdelta.com', 'Tu código de entrada: PPXJLF · Taller de finanzas personales', 'Hola, Rodrigo Rodríguez:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: PPXJLF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('31ad0e20-f49d-490c-8796-85c8de2e58fe', '6b9f609f-791b-40b8-8377-01f5dd15e4d6', '71c9aad5-76de-46b4-8c74-5912afd91040', 'c***@industriasdelta.com', 'Tu código de entrada: MCEF49 · Taller de finanzas personales', 'Hola, Carlos Mendoza:

Confirmaste tu asistencia a «Taller de finanzas personales».

Tu código de entrada es: MCEF49

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-06T00:00:00.000Z'),
  ('e434baa2-10e3-4638-86fd-627b8d28853d', '01efc617-0730-4027-8cc3-bccac77a36ff', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'c***@industriasdelta.com', 'Tu código de entrada: GUFREX · Siembra en el parque', 'Hola, Carlos Castillo:

Confirmaste tu asistencia a «Siembra en el parque».

Tu código de entrada es: GUFREX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-13T00:00:00.000Z'),
  ('a14d7e43-9a7d-4239-8460-d371e73db779', '5d82cc8b-f2d7-4ad4-8c50-e49886d1b0f8', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'm***@industriasdelta.com', 'Tu código de entrada: H4VKJP · Siembra en el parque', 'Hola, Miguel Rodríguez:

Confirmaste tu asistencia a «Siembra en el parque».

Tu código de entrada es: H4VKJP

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-13T00:00:00.000Z'),
  ('9b246dc8-7322-4a01-86bd-fd8993a532ac', 'bbc319c7-6a9e-4a3a-82fc-c3dc26d5c11a', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'h***@industriasdelta.com', 'Tu código de entrada: HDRWX9 · Siembra en el parque', 'Hola, Héctor Martínez:

Confirmaste tu asistencia a «Siembra en el parque».

Tu código de entrada es: HDRWX9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-13T00:00:00.000Z'),
  ('71f36790-8e8b-4194-8a02-c8080117c17b', '553c1c19-89d4-424b-8b21-87a3598484fc', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'p***@industriasdelta.com', 'Tu código de entrada: X9KBN8 · Siembra en el parque', 'Hola, Pedro Suárez:

Confirmaste tu asistencia a «Siembra en el parque».

Tu código de entrada es: X9KBN8

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-13T00:00:00.000Z'),
  ('9ff05ea9-116d-4acf-8723-eb6889189e3b', '4ad7adaa-dc45-4474-88ca-08a380dd37e7', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'v***@industriasdelta.com', 'Tu código de entrada: LQ3ALH · Siembra en el parque', 'Hola, Valentina Hernández:

Confirmaste tu asistencia a «Siembra en el parque».

Tu código de entrada es: LQ3ALH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-13T00:00:00.000Z'),
  ('8d204064-34ac-4732-8df6-7bdb8d965e1b', 'a76065cc-b9ed-4b86-86cb-7af400409bf6', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'c***@industriasdelta.com', 'Tu código de entrada: QZL9FB · Siembra en el parque', 'Hola, Carolina Romero:

Confirmaste tu asistencia a «Siembra en el parque».

Tu código de entrada es: QZL9FB

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-13T00:00:00.000Z'),
  ('06a37684-0571-4f93-8e37-e789b8d292ef', '0d9a02a8-39ab-4684-8413-0079c02e5ef7', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'm***@industriasdelta.com', 'Tu código de entrada: RH7CYM · Siembra en el parque', 'Hola, María Torres:

Confirmaste tu asistencia a «Siembra en el parque».

Tu código de entrada es: RH7CYM

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-13T00:00:00.000Z'),
  ('022aaab0-e9fe-4f58-8390-25201a4e6eec', '48b3cbf4-994e-4262-8f26-f512bcb57559', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'a***@industriasdelta.com', 'Tu código de entrada: MQE66C · Siembra en el parque', 'Hola, Ángel Rodríguez:

Confirmaste tu asistencia a «Siembra en el parque».

Tu código de entrada es: MQE66C

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-13T00:00:00.000Z'),
  ('e848a128-9447-4469-8360-b948cb1435d1', '559db846-08e4-4ab9-8983-550cfd5e5727', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'r***@industriasdelta.com', 'Tu código de entrada: S7SRL7 · Siembra en el parque', 'Hola, Rosa Medina:

Confirmaste tu asistencia a «Siembra en el parque».

Tu código de entrada es: S7SRL7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-13T00:00:00.000Z'),
  ('f31603a6-27cd-49d8-811b-9a6dd29ab31d', 'be87fdd0-8c9d-43a5-81d4-56f392f8b3a3', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'i***@industriasdelta.com', 'Tu código de entrada: TUVS3K · Siembra en el parque', 'Hola, Isabel Vargas:

Confirmaste tu asistencia a «Siembra en el parque».

Tu código de entrada es: TUVS3K

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-13T00:00:00.000Z'),
  ('289123db-1c85-450a-83dc-8ac79129e26b', '9c45879c-2e5c-4f6e-8645-886a96dfee6d', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'j***@industriasdelta.com', 'Tu código de entrada: 9D9NAQ · Siembra en el parque', 'Hola, Javier Rodríguez:

Confirmaste tu asistencia a «Siembra en el parque».

Tu código de entrada es: 9D9NAQ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-13T00:00:00.000Z'),
  ('5f2c9d5b-b925-4b7c-89fc-f20a7eb8a7bd', 'abab74b5-453e-40ea-87b7-d11d086d9c5d', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'a***@industriasdelta.com', 'Tu código de entrada: LLRVJJ · Siembra en el parque', 'Hola, Andrea González:

Confirmaste tu asistencia a «Siembra en el parque».

Tu código de entrada es: LLRVJJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-13T00:00:00.000Z'),
  ('e75fdeed-d705-4e8c-859a-22f6e4e39ba9', 'dab02157-bf53-4d6f-8c89-ccb40b3c713a', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'c***@industriasdelta.com', 'Tu código de entrada: 3M5KE9 · Siembra en el parque', 'Hola, Carolina García:

Confirmaste tu asistencia a «Siembra en el parque».

Tu código de entrada es: 3M5KE9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-13T00:00:00.000Z'),
  ('ac29570f-a46f-48d6-815f-adbc8a8c1b80', '660daed4-3f1c-4987-8043-724d00aa7dd6', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'g***@industriasdelta.com', 'Tu código de entrada: JZ5WAT · Siembra en el parque', 'Hola, Gabriela Silva:

Confirmaste tu asistencia a «Siembra en el parque».

Tu código de entrada es: JZ5WAT

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-13T00:00:00.000Z'),
  ('7df48b7e-c610-4dd7-8cdb-e923d6e896ca', 'd90ba258-03c2-4e37-80c1-e931b0e6c8c0', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'c***@industriasdelta.com', 'Tu código de entrada: SVM97L · Siembra en el parque', 'Hola, Carolina Gutiérrez:

Confirmaste tu asistencia a «Siembra en el parque».

Tu código de entrada es: SVM97L

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-13T00:00:00.000Z'),
  ('0277af8c-a2e9-4af6-8851-485c74c7c6bf', '39d57dce-b203-4523-8b14-4ab3b2ed56b5', '4741c47e-0356-432a-833c-7d66624f912c', 'j***@industriasdelta.com', 'Tu código de entrada: BNP2SC · Pausa activa en planta', 'Hola, José Rojas:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: BNP2SC

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('833a2e3e-d6eb-489c-8b56-090c4650b057', '66725f4c-6097-4afa-8859-2b6d6decab16', '4741c47e-0356-432a-833c-7d66624f912c', 'c***@industriasdelta.com', 'Tu código de entrada: 9QTK8P · Pausa activa en planta', 'Hola, Carolina Díaz:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: 9QTK8P

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('c5a945ea-d6a8-4e96-803c-9ef61e1bad8b', 'd3bb7bca-75c5-4a68-8f75-b56a3878283d', '4741c47e-0356-432a-833c-7d66624f912c', 'c***@industriasdelta.com', 'Tu código de entrada: CN8KF3 · Pausa activa en planta', 'Hola, Carlos Castillo:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: CN8KF3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('58c22e3e-2970-4377-87d5-c5d5d9c8939b', 'b265acd8-a41f-4837-84f7-510de8bffb3c', '4741c47e-0356-432a-833c-7d66624f912c', 'm***@industriasdelta.com', 'Tu código de entrada: HZZLYP · Pausa activa en planta', 'Hola, Miguel Rodríguez:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: HZZLYP

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('3a00def1-054b-47c2-8128-8b699fc5386e', '1edc74a5-3f84-4343-8f50-be3d3619d2a4', '4741c47e-0356-432a-833c-7d66624f912c', 'm***@industriasdelta.com', 'Tu código de entrada: 4BF2YH · Pausa activa en planta', 'Hola, Mariana Silva:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: 4BF2YH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('ae6a434c-a468-4d31-804d-59cd37003ebf', '1e262ac4-a90e-47a9-8c0e-9da59dec9e47', '4741c47e-0356-432a-833c-7d66624f912c', 'c***@industriasdelta.com', 'Tu código de entrada: SX4B2H · Pausa activa en planta', 'Hola, Carlos Rojas:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: SX4B2H

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('af92ef30-7e86-4293-87f5-c570656b2c29', '78c49e66-a463-4bab-8f5b-c1206d7a0cd9', '4741c47e-0356-432a-833c-7d66624f912c', 's***@industriasdelta.com', 'Tu código de entrada: RAW5AX · Pausa activa en planta', 'Hola, Sofía Vargas:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: RAW5AX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('613d7c39-c1f4-4c5b-8902-9afdcca650b4', '1cc75648-8b4f-4ddd-88e9-f70cbf684927', '4741c47e-0356-432a-833c-7d66624f912c', 'm***@industriasdelta.com', 'Tu código de entrada: LJQRFA · Pausa activa en planta', 'Hola, Mariana Ramírez:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: LJQRFA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('cc959867-cf2c-48a5-80dc-a1f580666fab', '3ee7d517-1bf5-4690-831a-471ecc922c19', '4741c47e-0356-432a-833c-7d66624f912c', 'a***@industriasdelta.com', 'Tu código de entrada: SLRAJE · Pausa activa en planta', 'Hola, Alejandro Ramírez:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: SLRAJE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('5ad097d3-05f3-450e-89d3-95b3cf716f0b', '3d5ff0b4-feec-4a7f-8f40-edbc4d7f2221', '4741c47e-0356-432a-833c-7d66624f912c', 'r***@industriasdelta.com', 'Tu código de entrada: 3KTEZJ · Pausa activa en planta', 'Hola, Rosa Silva:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: 3KTEZJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('d14f5e94-c52f-4ee8-8919-ab7bbd66c793', '369f89b2-579a-453f-876c-227958060651', '4741c47e-0356-432a-833c-7d66624f912c', 'm***@industriasdelta.com', 'Tu código de entrada: 4RHXPM · Pausa activa en planta', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: 4RHXPM

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('4dd482d0-fecd-4d7d-85bf-4c047545b014', '00c364d3-4f44-4690-870d-5073c7a00b7c', '4741c47e-0356-432a-833c-7d66624f912c', 's***@industriasdelta.com', 'Tu código de entrada: PGVA4U · Pausa activa en planta', 'Hola, Sofía Romero:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: PGVA4U

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('e5a88204-10f8-4dd6-84b4-33b4f8cad566', 'e0be7d41-0a97-473e-82a2-1c6450428b67', '4741c47e-0356-432a-833c-7d66624f912c', 'h***@industriasdelta.com', 'Tu código de entrada: RQSQP3 · Pausa activa en planta', 'Hola, Héctor Martínez:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: RQSQP3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('0f04e7f6-425d-4fbb-8e66-61e4c111141a', '576f9d79-e0d4-483d-882a-af52b71e0c0d', '4741c47e-0356-432a-833c-7d66624f912c', 'e***@industriasdelta.com', 'Tu código de entrada: HLJDM3 · Pausa activa en planta', 'Hola, Eduardo Ramírez:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: HLJDM3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('b7878591-7bab-4455-81ad-c4cc39fdfa9d', 'bd8bc943-afa4-416a-81d6-b2a03e330d4a', '4741c47e-0356-432a-833c-7d66624f912c', 'c***@industriasdelta.com', 'Tu código de entrada: YRLESX · Pausa activa en planta', 'Hola, Carlos Rodríguez:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: YRLESX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('9686f3d9-8846-44be-8558-ad9b6d18f1ea', '61c5c56e-b94b-45d1-84dc-8b3be4442d40', '4741c47e-0356-432a-833c-7d66624f912c', 'm***@industriasdelta.com', 'Tu código de entrada: U5FQVF · Pausa activa en planta', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: U5FQVF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('a3fb5ec0-792b-4fb2-8e90-735540f6feb4', '778fcd58-d223-4be1-8fe0-79a2abf0eff4', '4741c47e-0356-432a-833c-7d66624f912c', 'a***@industriasdelta.com', 'Tu código de entrada: 5YE9FU · Pausa activa en planta', 'Hola, Adriana Silva:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: 5YE9FU

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('c921d26d-b298-4712-8bc1-2705e480e3c7', 'd968dfe6-142c-4197-844c-c443742a4cda', '4741c47e-0356-432a-833c-7d66624f912c', 'l***@industriasdelta.com', 'Tu código de entrada: NP8L34 · Pausa activa en planta', 'Hola, Lucía Romero:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: NP8L34

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('0a7056e3-66e6-451e-80a4-aecc773b2f87', '7e220b48-a9be-4e46-8c3a-91b76a0dad68', '4741c47e-0356-432a-833c-7d66624f912c', 'c***@industriasdelta.com', 'Tu código de entrada: 9982MA · Pausa activa en planta', 'Hola, Carolina Martínez:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: 9982MA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('092383d2-dee2-49fd-8976-51ff2534e276', 'a1fe508e-3a95-4871-8661-a5f3a329035e', '4741c47e-0356-432a-833c-7d66624f912c', 'a***@industriasdelta.com', 'Tu código de entrada: 6QS72J · Pausa activa en planta', 'Hola, Alejandro Ramírez:

Confirmaste tu asistencia a «Pausa activa en planta».

Tu código de entrada es: 6QS72J

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-20T00:00:00.000Z'),
  ('10b33d49-a642-4f15-87fe-ae5cad16baf6', '7763295b-c497-461f-8a41-084d40d765af', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'm***@industriasdelta.com', 'Tu código de entrada: BK4ZNJ · Primeros auxilios básicos', 'Hola, Mariana Martínez:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: BK4ZNJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('e9b554a3-d744-4e34-8500-996eda71076a', 'bd5cf9d8-63d4-4245-8409-84a92ebef4ca', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'j***@industriasdelta.com', 'Tu código de entrada: ZQJVYH · Primeros auxilios básicos', 'Hola, José Rojas:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: ZQJVYH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('5a1076e1-0ef1-47f7-8a47-c369572dc3cf', '78175e32-b8ba-4845-824c-a41c0c52b5f1', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'c***@industriasdelta.com', 'Tu código de entrada: EBGKRZ · Primeros auxilios básicos', 'Hola, Carlos Castillo:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: EBGKRZ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('cb642c3d-fee4-4597-8da0-f6d11886d709', '780da7c1-81bf-44c3-80a3-d03142567638', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'm***@industriasdelta.com', 'Tu código de entrada: CEY5U7 · Primeros auxilios básicos', 'Hola, Miguel Rodríguez:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: CEY5U7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('68444236-dc89-4385-84d2-44e4000b6176', '223d175d-000b-45a9-8fb8-f80927ea35d7', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'c***@industriasdelta.com', 'Tu código de entrada: 57ZX7A · Primeros auxilios básicos', 'Hola, Carlos Rojas:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: 57ZX7A

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('1a6d60b5-ebff-44cc-8912-86168b2fad2d', '8d5c48ee-752b-469a-8da8-eefdcb6a272c', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'm***@industriasdelta.com', 'Tu código de entrada: 6YUXUC · Primeros auxilios básicos', 'Hola, Mariana Ramírez:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: 6YUXUC

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('c3bbd8be-f5e3-43b2-89c6-96f2cab85454', '84e60329-222d-4b97-878d-f7de903ba40d', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'm***@industriasdelta.com', 'Tu código de entrada: ETQTC3 · Primeros auxilios básicos', 'Hola, Mariana Mendoza:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: ETQTC3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('56b892f8-c12d-46b0-8ed2-796eef390e1d', 'c2db8498-2e88-4089-889e-832fec1f1430', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'm***@industriasdelta.com', 'Tu código de entrada: PYFWZ7 · Primeros auxilios básicos', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: PYFWZ7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('2f0759f2-7a0c-4e09-88d0-621a0c783db6', '2f339751-becc-483a-8dd7-b34b9ab9a3af', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 's***@industriasdelta.com', 'Tu código de entrada: UYNA6J · Primeros auxilios básicos', 'Hola, Sofía Romero:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: UYNA6J

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('1e26e4e9-ee6f-42a7-8516-c39e4fad3984', 'f2bd2e01-1323-4dfe-8b0d-6cd250102b07', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'c***@industriasdelta.com', 'Tu código de entrada: QM6TRK · Primeros auxilios básicos', 'Hola, Carlos Rodríguez:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: QM6TRK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('9d436b0d-9839-466a-84c8-c82f68994000', '611b13e6-62da-4206-8e01-9e28e74afb22', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'a***@industriasdelta.com', 'Tu código de entrada: HLXKQV · Primeros auxilios básicos', 'Hola, Adriana Silva:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: HLXKQV

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('1036efa9-2cf4-4863-821b-7ab9f88ceaa3', '3a75bb03-27a4-434e-83a1-50c57363f483', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'd***@industriasdelta.com', 'Tu código de entrada: HFLWXK · Primeros auxilios básicos', 'Hola, Daniela Díaz:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: HFLWXK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('5ba4b88b-a36a-4a64-8326-31a25a0c442d', '09680436-5215-470c-8dc2-797c6f1e10a1', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'e***@industriasdelta.com', 'Tu código de entrada: WNTD9J · Primeros auxilios básicos', 'Hola, Elena Mendoza:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: WNTD9J

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('42db2ac2-c907-4766-8693-e78a3c364f21', 'db6b2c5c-1a01-4eb5-8365-b4c320930cc0', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'r***@industriasdelta.com', 'Tu código de entrada: NNWH88 · Primeros auxilios básicos', 'Hola, Rosa González:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: NNWH88

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('4d68906b-f6c3-44a8-8e09-557ab0ba5b71', '7a00e289-700a-4c0c-8b8d-06d7d5db3e59', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'c***@industriasdelta.com', 'Tu código de entrada: L7KUME · Primeros auxilios básicos', 'Hola, Carolina González:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: L7KUME

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('84a2221d-663c-4c8e-8e4a-a227577e20d2', '651c08c0-fb41-451d-8b0b-70005ba09c23', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'm***@industriasdelta.com', 'Tu código de entrada: 6R5DVX · Primeros auxilios básicos', 'Hola, Manuel Vargas:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: 6R5DVX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('0a048f39-350d-4506-8f1b-0d6f9856657c', '686a0d10-1df5-4de3-8579-ba761a82015c', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'g***@industriasdelta.com', 'Tu código de entrada: J8SS5D · Primeros auxilios básicos', 'Hola, Gustavo Medina:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: J8SS5D

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('3a9ce779-385e-4249-8556-1277adb4a035', 'f7f1cbcd-040c-4d4e-8bb0-0356f44ba01d', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'c***@industriasdelta.com', 'Tu código de entrada: HAS5AH · Primeros auxilios básicos', 'Hola, Carolina Rodríguez:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: HAS5AH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('ef1882ff-1c76-40ed-8504-d4f1e0c798f0', '1e8f9c84-0291-41d5-88ce-029f89669e32', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'h***@industriasdelta.com', 'Tu código de entrada: 2N9E5K · Primeros auxilios básicos', 'Hola, Héctor Medina:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: 2N9E5K

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('a5ad7b1f-6527-41d6-8bf8-2726ba0e63f0', '80efde27-60cc-4363-85e2-539779703152', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'v***@industriasdelta.com', 'Tu código de entrada: VQJ6J2 · Primeros auxilios básicos', 'Hola, Valentina Hernández:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: VQJ6J2

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('326e4496-6210-4820-83df-8f62fe1d4155', 'dc4b3a03-9dd9-4e59-8cd3-63ef8bd3af97', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'm***@industriasdelta.com', 'Tu código de entrada: XQXZ4Z · Primeros auxilios básicos', 'Hola, María Ramírez:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: XQXZ4Z

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('48c44c43-f590-4345-86cf-44798c1a0156', '42b0456b-25d7-4a7a-832f-664c3df4959d', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'a***@industriasdelta.com', 'Tu código de entrada: S2NX45 · Primeros auxilios básicos', 'Hola, Alejandro Hernández:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: S2NX45

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('50c884ee-716c-48ac-8dc5-c8d4ed32bcf5', '472494ec-9abd-437f-8888-4a9791e03294', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'd***@industriasdelta.com', 'Tu código de entrada: MLSEZT · Primeros auxilios básicos', 'Hola, Diego Martínez:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: MLSEZT

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('92829c92-1788-4d42-89e3-32423dd3855e', '3a8177ad-e80b-4f60-8655-102e3c16c8b8', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'd***@industriasdelta.com', 'Tu código de entrada: W2DC87 · Primeros auxilios básicos', 'Hola, Diego González:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: W2DC87

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('94d8076b-9ead-4c9a-801f-9a0c127b365c', '81bf9187-550e-46c2-89cf-731e663d449f', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'a***@industriasdelta.com', 'Tu código de entrada: P25NDM · Primeros auxilios básicos', 'Hola, Ángel Vargas:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: P25NDM

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('70418619-dd5c-46a0-8b69-0721fdfaef34', '210570c1-7d12-44ae-89b1-894be6ead458', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'n***@industriasdelta.com', 'Tu código de entrada: ZLFHEM · Primeros auxilios básicos', 'Hola, Natalia García:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: ZLFHEM

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('243c4873-3e4b-45e1-89d7-ed7783a16057', '0002ac60-19d3-4b05-8a51-792e2c81b1a5', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'c***@industriasdelta.com', 'Tu código de entrada: AQZS5Q · Primeros auxilios básicos', 'Hola, Carolina Romero:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: AQZS5Q

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('d1feb1ee-05fb-4ba4-8a9a-6e46cdf51c83', 'dfc62c8c-19a5-40ab-8cf1-27c8dfc812dc', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'c***@industriasdelta.com', 'Tu código de entrada: 8ZVRFK · Primeros auxilios básicos', 'Hola, Carolina Ramírez:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: 8ZVRFK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('0521a185-3219-4100-8045-c086d03f8853', '8ffaa38a-dd79-47ab-8cd1-533128427200', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'm***@industriasdelta.com', 'Tu código de entrada: KNT46Q · Primeros auxilios básicos', 'Hola, Mariana Romero:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: KNT46Q

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('677d5d99-491d-42a6-8be2-d872b9430f97', 'eaa0558c-ddcd-4e41-8ec5-24088fa511b7', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 's***@industriasdelta.com', 'Tu código de entrada: 7KV6KK · Primeros auxilios básicos', 'Hola, Sofía Rojas:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: 7KV6KK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('78da9170-c800-49e2-8ee9-b5f989066b47', 'b887372d-6220-41bd-801f-28c1ac4875aa', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'l***@industriasdelta.com', 'Tu código de entrada: ZD3YQY · Primeros auxilios básicos', 'Hola, Luis González:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: ZD3YQY

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('1ae74fe8-abd4-4175-8277-c28cd4e1257c', 'd2d65967-5172-4d4c-8c8d-ba29cf3e9987', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'm***@industriasdelta.com', 'Tu código de entrada: MFLJHX · Primeros auxilios básicos', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: MFLJHX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('e9740df2-f71e-428f-830b-2f5d69236a9e', '436cf30b-2b54-4ced-85b4-ad4b51a3afe3', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'f***@industriasdelta.com', 'Tu código de entrada: RPYN63 · Primeros auxilios básicos', 'Hola, Fernando González:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: RPYN63

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('e3c2b182-1416-4f09-878e-379eece01218', '6738b07f-110e-48bf-8800-c6ee8fb1e5c6', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'a***@industriasdelta.com', 'Tu código de entrada: S5QK3E · Primeros auxilios básicos', 'Hola, Ángel Rodríguez:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: S5QK3E

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('4141a75c-1d51-4be6-89e6-cc5bd721901f', 'a0a6cda7-9dbe-4a59-87a8-9716943ee4c2', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'v***@industriasdelta.com', 'Tu código de entrada: 9Z8JQC · Primeros auxilios básicos', 'Hola, Verónica Silva:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: 9Z8JQC

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('c2d4a228-5991-467b-8a96-2115c878b99b', 'c2dff5ae-1407-418b-8409-2a006104c221', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'a***@industriasdelta.com', 'Tu código de entrada: YAJ3XV · Primeros auxilios básicos', 'Hola, Alejandro Morales:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: YAJ3XV

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('f980b045-cc36-42e9-8184-c6480ba55a70', '30c5ebdd-6e8d-4191-826e-c315def1d654', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'l***@industriasdelta.com', 'Tu código de entrada: 6UHTT2 · Primeros auxilios básicos', 'Hola, Luis García:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: 6UHTT2

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('e1003fc5-85e5-40fd-810b-b93bd2862621', '0ff758b5-b3f2-44f9-84fa-2b253859faec', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'r***@industriasdelta.com', 'Tu código de entrada: 78UQTG · Primeros auxilios básicos', 'Hola, Rosa Medina:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: 78UQTG

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('6d50e5e1-9841-4fe5-89f7-80781bfaa645', '590ccf45-d0b6-4e09-804d-a98896d0dd16', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'i***@industriasdelta.com', 'Tu código de entrada: HZBC3P · Primeros auxilios básicos', 'Hola, Isabel Romero:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: HZBC3P

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('fc9766ab-8763-4601-8937-07e94fb061e1', 'eda3aa2c-3a1b-450e-81c6-667991c7e037', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'j***@industriasdelta.com', 'Tu código de entrada: 5GMW6P · Primeros auxilios básicos', 'Hola, Javier Rodríguez:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: 5GMW6P

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('d6386052-a52a-4155-8f45-23a760ef54ac', 'eb4c211c-952c-4270-8bfc-4cec3b4bab91', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'j***@industriasdelta.com', 'Tu código de entrada: CQCQZZ · Primeros auxilios básicos', 'Hola, Jesús García:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: CQCQZZ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('d4b82928-20b9-4c21-8286-a867794dba49', 'af8e8045-6f74-4d3a-89f6-564ff542a93e', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'a***@industriasdelta.com', 'Tu código de entrada: WSCQHF · Primeros auxilios básicos', 'Hola, Adriana Castillo:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: WSCQHF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('b6868142-7dcc-41c8-8ea4-e001756e7842', '6603dddc-d58e-4af0-88f7-333e384595d2', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'i***@industriasdelta.com', 'Tu código de entrada: VHRFL5 · Primeros auxilios básicos', 'Hola, Isabel Torres:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: VHRFL5

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('c16103d2-cf0a-4a16-876d-8a622a8c62a8', 'e2e76637-907d-43d9-870f-693e2aadcd67', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'd***@industriasdelta.com', 'Tu código de entrada: JCB2LV · Primeros auxilios básicos', 'Hola, Diego Rojas:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: JCB2LV

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('cb3201df-2347-4974-8a92-731877a334b1', '8af7b46b-ea72-4851-8380-39d13a7ed05b', '4959500a-ea24-4e92-89c6-08e28a7c37fe', 'c***@industriasdelta.com', 'Tu código de entrada: NRHGUN · Primeros auxilios básicos', 'Hola, Carlos Mendoza:

Confirmaste tu asistencia a «Primeros auxilios básicos».

Tu código de entrada es: NRHGUN

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-25T00:00:00.000Z'),
  ('527be591-c4b9-4ee2-87a1-07d887b219a3', '5d9462dc-ed42-4498-8419-d8e5eacef2fa', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'c***@industriasdelta.com', 'Tu código de entrada: 5CL376 · Fiesta de fin de año Delta 2026', 'Hola, Carolina Díaz:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 5CL376

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('92cd4a37-b1c4-4de5-82ef-ae829467fde0', '7eadf524-e4bb-412b-88c8-045a9e2c611f', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'c***@industriasdelta.com', 'Tu código de entrada: 98SXV5 · Fiesta de fin de año Delta 2026', 'Hola, Carlos García:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 98SXV5

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('98790c7d-77b7-40aa-89cd-0dfa3ef73c67', '7c6ee0b1-b2a9-4cbc-8a89-56af763a887b', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'm***@industriasdelta.com', 'Tu código de entrada: MABH7E · Fiesta de fin de año Delta 2026', 'Hola, Mariana Silva:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: MABH7E

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('672febb4-8029-47e3-8627-e4eefdabf0dd', '86c16c73-3803-4211-8f68-e51d5bf8344d', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'm***@industriasdelta.com', 'Tu código de entrada: 6SYDS6 · Fiesta de fin de año Delta 2026', 'Hola, Mariana Silva:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 6SYDS6

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('7bd42fa5-888b-4839-840f-30f62edcc6e3', '7092b4d0-ff1a-4c04-8bfd-ccee8ad90363', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'm***@industriasdelta.com', 'Tu código de entrada: SRU7VR · Fiesta de fin de año Delta 2026', 'Hola, Mariana Mendoza:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: SRU7VR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('fbc847b9-74ab-4dc2-8f4f-86b5b0527ff0', '7e1d96d9-d213-462c-8b24-d70e7f8a3d1e', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'a***@industriasdelta.com', 'Tu código de entrada: G88G4U · Fiesta de fin de año Delta 2026', 'Hola, Alejandro Rodríguez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: G88G4U

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('c7d843ba-9973-44d4-8e69-4a0040475fab', 'c87bae20-3a9a-4571-8bb7-f2e54f3e7b67', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'h***@industriasdelta.com', 'Tu código de entrada: BD5ZKR · Fiesta de fin de año Delta 2026', 'Hola, Héctor Martínez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: BD5ZKR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('dbe85e2d-001a-4b92-80f0-a1343b869e28', '367bfec3-fe7a-4870-8d8e-9e15d3aee5f1', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'e***@industriasdelta.com', 'Tu código de entrada: KJYU8L · Fiesta de fin de año Delta 2026', 'Hola, Eduardo Ramírez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: KJYU8L

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('d3aa722a-09f6-4ec8-8be5-617b11dcd2c2', '8c783758-4840-4ab8-8b9b-4882ff2f337c', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'c***@industriasdelta.com', 'Tu código de entrada: 2NC48C · Fiesta de fin de año Delta 2026', 'Hola, Carlos Rodríguez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 2NC48C

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('cc3dc0a7-5174-4406-8149-d9b35dcd00bb', 'b856579c-6a6c-4692-82c8-6078c3614671', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'p***@industriasdelta.com', 'Tu código de entrada: AAR36L · Fiesta de fin de año Delta 2026', 'Hola, Pedro Suárez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: AAR36L

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('bb86da33-aaca-4827-8d51-843d16a1954a', '0c2c1f94-5e78-40fc-8362-24f4e3c9ee77', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'e***@industriasdelta.com', 'Tu código de entrada: HR83FJ · Fiesta de fin de año Delta 2026', 'Hola, Eduardo Mendoza:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: HR83FJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('4fbdb16d-39d4-4f57-8ff4-1207dd4ef4a0', 'b8adce4d-237c-460f-8d9f-7309b074f6b4', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'a***@industriasdelta.com', 'Tu código de entrada: M3P8CU · Fiesta de fin de año Delta 2026', 'Hola, Adriana Silva:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: M3P8CU

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('14c896e4-786a-47f0-83ed-28649b7870d7', '1ad51f76-0202-4f4c-847f-b3ede1039d87', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'l***@industriasdelta.com', 'Tu código de entrada: BMHDLZ · Fiesta de fin de año Delta 2026', 'Hola, Lucía Romero:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: BMHDLZ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('967127a1-c26b-4efb-88ae-8432a3296921', '5f32bae3-ee9f-4747-8a69-9ca6853fb09f', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'c***@industriasdelta.com', 'Tu código de entrada: R8TMAQ · Fiesta de fin de año Delta 2026', 'Hola, Carolina Martínez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: R8TMAQ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('cdb69967-d41e-4272-83e1-437747c6e3ed', '05cf375f-3d7a-48ae-8418-732e10fe7a1c', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'a***@industriasdelta.com', 'Tu código de entrada: YTZZFC · Fiesta de fin de año Delta 2026', 'Hola, Alejandro Ramírez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: YTZZFC

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('285c16fe-4c7e-4c59-8a01-7ff50d521f0b', '3f9619e9-19dc-4f55-8711-bb3078b93180', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'e***@industriasdelta.com', 'Tu código de entrada: MHHGHP · Fiesta de fin de año Delta 2026', 'Hola, Elena Mendoza:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: MHHGHP

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('fdee103e-2684-46bf-8364-b5995cd65a7c', '6ff1c4d0-4fc7-4181-8e49-c18b09cb7eb0', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'l***@industriasdelta.com', 'Tu código de entrada: HWASN7 · Fiesta de fin de año Delta 2026', 'Hola, Laura Rodríguez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: HWASN7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('0035fbb4-7e42-4b50-84c2-c1efbad7c71e', '90d73208-cd17-478e-8ba0-791bec4827f8', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'r***@industriasdelta.com', 'Tu código de entrada: BZMDNR · Fiesta de fin de año Delta 2026', 'Hola, Rosa González:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: BZMDNR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('665c4d7a-aa99-4765-8069-b8f09c2046e0', 'f1ccf3e5-7371-4b88-837a-f62adf585e7b', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'c***@industriasdelta.com', 'Tu código de entrada: CNL6JE · Fiesta de fin de año Delta 2026', 'Hola, Carolina González:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: CNL6JE

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('27b0ba4f-e7a6-4395-81ce-d939dc2f5c43', 'c91cd413-83c3-4727-88b0-dddd10fa54b6', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'c***@industriasdelta.com', 'Tu código de entrada: GR9YBJ · Fiesta de fin de año Delta 2026', 'Hola, Carolina Rodríguez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: GR9YBJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('a437faf0-5100-44e7-8ca8-405de5007794', 'cb71636b-b44e-4997-868e-baeee79ff9f0', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'h***@industriasdelta.com', 'Tu código de entrada: SRQPAA · Fiesta de fin de año Delta 2026', 'Hola, Héctor Medina:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: SRQPAA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('2bb1b80e-003c-4333-8e26-5504489bf9aa', '58455677-be66-409b-83a2-a20567934402', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'v***@industriasdelta.com', 'Tu código de entrada: N9DY6L · Fiesta de fin de año Delta 2026', 'Hola, Valentina Hernández:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: N9DY6L

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('5fc0faf0-620c-4760-8f21-c1ed1dcb37cf', 'a7140faf-fbdf-4b10-878f-a15b6fcdb23a', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'r***@industriasdelta.com', 'Tu código de entrada: 3ZNZUS · Fiesta de fin de año Delta 2026', 'Hola, Rodrigo Gutiérrez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 3ZNZUS

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('5909a999-4c17-4326-8486-aa5aba5a4fc0', '04e319fc-d9b9-4e27-819f-a1f265fe88d9', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'd***@industriasdelta.com', 'Tu código de entrada: QMCMDJ · Fiesta de fin de año Delta 2026', 'Hola, Diego Martínez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: QMCMDJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('8c7d1fe5-11b2-49af-8d2b-299cb5cea3cb', 'ad6423b2-440e-47de-89fe-d4da132acc17', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'a***@industriasdelta.com', 'Tu código de entrada: JB6AJD · Fiesta de fin de año Delta 2026', 'Hola, Adriana Torres:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: JB6AJD

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('8ce86af4-542c-443f-81c5-709c8f2b11c8', '3e62dc7d-46dd-4cee-832a-f8864b0a961e', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'd***@industriasdelta.com', 'Tu código de entrada: SVVEH4 · Fiesta de fin de año Delta 2026', 'Hola, Diego González:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: SVVEH4

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('cfdf5bfa-2d8e-4c90-89af-6116344cbb14', 'b5852075-de4e-4e29-82c8-1a88de99cb16', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'v***@industriasdelta.com', 'Tu código de entrada: 9CMGFW · Fiesta de fin de año Delta 2026', 'Hola, Víctor Hernández:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 9CMGFW

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('44692a2d-3511-4514-8195-c3834f769306', '444d39a9-861a-45f3-81ad-0eee08c6ff37', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'h***@industriasdelta.com', 'Tu código de entrada: X3CTP4 · Fiesta de fin de año Delta 2026', 'Hola, Héctor García:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: X3CTP4

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('5e982f29-43b6-46cb-8d13-c3e63c4d6a24', '45618bab-2b0a-41ca-8a4a-597380b55205', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'e***@industriasdelta.com', 'Tu código de entrada: BD247H · Fiesta de fin de año Delta 2026', 'Hola, Eduardo Rodríguez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: BD247H

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('77de4325-8794-4687-8deb-f4291c88f268', 'dd202ebc-bd72-41fa-8650-9edfb5583d68', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'd***@industriasdelta.com', 'Tu código de entrada: FD54NY · Fiesta de fin de año Delta 2026', 'Hola, Diego Ramírez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: FD54NY

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('c3daba7a-e83e-4839-8ad6-e61435f4a30e', '8ec8df94-fe74-46be-8e4a-4c8c18d2e9e7', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'n***@industriasdelta.com', 'Tu código de entrada: HPBY6M · Fiesta de fin de año Delta 2026', 'Hola, Natalia García:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: HPBY6M

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('3a48d350-6ba2-4528-8509-1b61a54fabf6', '91415340-7266-40ff-89e1-f6c2c208023d', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'm***@industriasdelta.com', 'Tu código de entrada: QZ6FY2 · Fiesta de fin de año Delta 2026', 'Hola, Manuel López:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: QZ6FY2

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('e0fb7eab-721f-4e9f-859d-b4d6b15697b6', '5ce4c0b3-b7de-4c88-86ad-9103b9051e2c', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'c***@industriasdelta.com', 'Tu código de entrada: E8PTS7 · Fiesta de fin de año Delta 2026', 'Hola, Carolina Romero:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: E8PTS7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('04c83712-2e1f-498d-8a88-8e4d92b5f868', '01d5c0dc-28cb-4033-86e9-2735eac5ba04', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'j***@industriasdelta.com', 'Tu código de entrada: JUXKQC · Fiesta de fin de año Delta 2026', 'Hola, Javier Castillo:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: JUXKQC

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('5661b4fa-17cf-467a-8f12-780975fefc97', '528e66cf-f277-4527-833f-c669282ae107', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'j***@industriasdelta.com', 'Tu código de entrada: UFY5BH · Fiesta de fin de año Delta 2026', 'Hola, José Gutiérrez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: UFY5BH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('a549fc50-6540-4b7e-860a-d75f6f909cbe', 'b3be85ff-285a-483c-8ecb-139fec1e6651', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'g***@industriasdelta.com', 'Tu código de entrada: BW3BEC · Fiesta de fin de año Delta 2026', 'Hola, Gabriela Morales:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: BW3BEC

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('945b87a2-3a67-475b-836d-65cb05d15211', '4390e61b-5050-4c1f-8af6-47b49b284359', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'g***@industriasdelta.com', 'Tu código de entrada: FXLWEC · Fiesta de fin de año Delta 2026', 'Hola, Gustavo García:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: FXLWEC

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('c6b83ef2-7fae-4e1a-8236-d5372b4f4fc2', '19f39cbe-4e41-41c9-80ad-95dbf8c67417', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'm***@industriasdelta.com', 'Tu código de entrada: QZV47B · Fiesta de fin de año Delta 2026', 'Hola, Manuel Silva:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: QZV47B

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('17b7c500-a9a8-4a68-8595-478def9e3f46', '537c80f0-4b64-44ea-80b3-fb2ce4d45bb7', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'd***@industriasdelta.com', 'Tu código de entrada: BBZMU7 · Fiesta de fin de año Delta 2026', 'Hola, Daniela Hernández:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: BBZMU7

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('55499500-6766-4930-8e28-5fa31dd767f4', '2db5ada3-8f43-4d88-8299-64c954980696', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'm***@industriasdelta.com', 'Tu código de entrada: 5T7GUL · Fiesta de fin de año Delta 2026', 'Hola, María Torres:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 5T7GUL

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('56c5463d-cad5-46ec-825e-0dc59d431057', 'f4b6b3c3-717a-4e06-8dd0-83746cbedb9e', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'm***@industriasdelta.com', 'Tu código de entrada: 2ZBXKK · Fiesta de fin de año Delta 2026', 'Hola, Mariana Romero:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 2ZBXKK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('eabb6bc1-f1e8-4a67-81c5-f0ccc01d36c7', '3b14568c-ef5b-4938-880c-bdd181696b60', '6b673535-86e9-43c7-86cc-4e093f1116d2', 's***@industriasdelta.com', 'Tu código de entrada: DEA8DU · Fiesta de fin de año Delta 2026', 'Hola, Sofía Rojas:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: DEA8DU

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('867d41d2-9fe5-4473-8dda-76ec8b7ade41', 'de79b83a-0ce6-4baf-8a19-dcdfe78a15f5', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'l***@industriasdelta.com', 'Tu código de entrada: 54LSHD · Fiesta de fin de año Delta 2026', 'Hola, Luis González:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 54LSHD

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('e0f932d5-064a-4c62-8d98-41a219b4a214', '1541ee6f-a747-4ada-82fe-dbffe77e06e4', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'm***@industriasdelta.com', 'Tu código de entrada: BUX36W · Fiesta de fin de año Delta 2026', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: BUX36W

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('1a48b2ef-d253-4bdd-8305-ee188e3e306a', '0d2f3ebb-93b1-4cc2-8337-bbef4e060bc5', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'f***@industriasdelta.com', 'Tu código de entrada: 6J9CAZ · Fiesta de fin de año Delta 2026', 'Hola, Fernando González:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 6J9CAZ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('b57bb8cb-6492-4ba9-8815-a20d2b2e902a', '9d4dd66f-1ccf-41f8-8df1-efd76eb728c6', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'p***@industriasdelta.com', 'Tu código de entrada: 5PZSV2 · Fiesta de fin de año Delta 2026', 'Hola, Patricia Torres:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 5PZSV2

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('c64ea8cf-6cc2-41e2-88ae-342ee0c3f566', '99d2dcef-ddc6-433d-8415-365d829036eb', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'v***@industriasdelta.com', 'Tu código de entrada: CUN5HJ · Fiesta de fin de año Delta 2026', 'Hola, Verónica Silva:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: CUN5HJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('3fb0f1fa-1866-4133-8051-b462bc39b461', '6d425e73-28a9-402c-8af9-afaaa201ac8f', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'a***@industriasdelta.com', 'Tu código de entrada: 3TDMUQ · Fiesta de fin de año Delta 2026', 'Hola, Ángel Medina:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 3TDMUQ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('937d5396-22f5-437c-816f-35958503838d', '6114d97d-5f9a-4997-8ce1-19b446df31a7', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'a***@industriasdelta.com', 'Tu código de entrada: EAB8Q8 · Fiesta de fin de año Delta 2026', 'Hola, Alejandro Morales:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: EAB8Q8

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('1ddb32ad-a73a-4d3a-8724-02080b37c463', 'c8cee235-3db9-45dc-8666-0aea4938efb0', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'l***@industriasdelta.com', 'Tu código de entrada: 7VGFB5 · Fiesta de fin de año Delta 2026', 'Hola, Luis García:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 7VGFB5

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('e7d4a05e-b137-430d-861b-ee30aff79937', 'd278f042-ca8e-4eba-8344-a360db4e6f3b', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'v***@industriasdelta.com', 'Tu código de entrada: DRFDUX · Fiesta de fin de año Delta 2026', 'Hola, Valentina Mendoza:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: DRFDUX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('475a7c36-f394-40dc-8c0f-72a2df212d7f', 'cd36ed22-a9a6-4277-86ac-0dfdce6f9b98', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'r***@industriasdelta.com', 'Tu código de entrada: EABRHS · Fiesta de fin de año Delta 2026', 'Hola, Rosa Medina:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: EABRHS

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('9957b508-7da4-48f8-859c-84255c740471', '9dd093e6-7fb8-4be5-8ef0-00dbbda95c03', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'm***@industriasdelta.com', 'Tu código de entrada: JAHU6N · Fiesta de fin de año Delta 2026', 'Hola, María López:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: JAHU6N

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('4681d384-ca46-4757-8db0-b5073bea8341', '8adb75ac-bb68-4a3d-8357-49631578f5eb', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'i***@industriasdelta.com', 'Tu código de entrada: T9GJ4Z · Fiesta de fin de año Delta 2026', 'Hola, Isabel Vargas:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: T9GJ4Z

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('de3c0cd6-9eff-422a-8aad-455472f58430', '4f4d26f7-6f9c-4e98-816f-fa1b0f08b7d3', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'j***@industriasdelta.com', 'Tu código de entrada: R544MJ · Fiesta de fin de año Delta 2026', 'Hola, Javier Rodríguez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: R544MJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('121ff82f-4177-4144-8e0b-327f0e6a6d7f', '5f82b3d6-603d-4ab7-8228-fb4b46d2b4c9', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'a***@industriasdelta.com', 'Tu código de entrada: VPNF8S · Fiesta de fin de año Delta 2026', 'Hola, Alejandro Pérez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: VPNF8S

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('5d4136e2-6312-41bb-81ca-be515fac6b0d', '26173f55-a2fc-4f53-87e2-48c819198bf3', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'j***@industriasdelta.com', 'Tu código de entrada: ARMXYD · Fiesta de fin de año Delta 2026', 'Hola, Jesús Ramírez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: ARMXYD

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('30accc05-0c6e-4eef-85ab-833d236d33eb', '64b262c5-434b-42e9-8e69-49241bd97e4f', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'j***@industriasdelta.com', 'Tu código de entrada: S4P74Q · Fiesta de fin de año Delta 2026', 'Hola, Jesús García:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: S4P74Q

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('e647a03f-9309-4186-8417-b80672d4f32a', '0f1da2c4-e538-44b0-8516-99e4fb1b3591', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'a***@industriasdelta.com', 'Tu código de entrada: MN5XEV · Fiesta de fin de año Delta 2026', 'Hola, Andrea González:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: MN5XEV

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('4a675277-5ac9-445c-832c-02f6afc8b4c2', '6dd77cd7-024f-4bd4-85e6-e1344ec79f96', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'c***@industriasdelta.com', 'Tu código de entrada: KK8RFX · Fiesta de fin de año Delta 2026', 'Hola, Carolina García:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: KK8RFX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('f5b1a85c-237c-4849-8ff8-77b0a38adce5', '8b76e843-5a9e-44c7-8cc7-8c1150265857', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'v***@industriasdelta.com', 'Tu código de entrada: 4BKBNW · Fiesta de fin de año Delta 2026', 'Hola, Valentina Mendoza:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 4BKBNW

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('8099413e-2e61-437f-85ab-46c0d7eb81bc', '7e748e15-d93e-481d-8150-c51fdda1a65a', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'a***@industriasdelta.com', 'Tu código de entrada: AP3Y7M · Fiesta de fin de año Delta 2026', 'Hola, Adriana Castillo:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: AP3Y7M

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('bc391806-190c-4c1a-8dff-a3d53c59565f', '0005b4b9-6075-4174-8306-65c74dd22c7d', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'p***@industriasdelta.com', 'Tu código de entrada: 794LPJ · Fiesta de fin de año Delta 2026', 'Hola, Patricia Rodríguez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 794LPJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('0653bef8-d5d3-41b9-8022-8877e2d6e27a', '76332cac-1768-4537-8b0d-3e4cf8533fbb', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'r***@industriasdelta.com', 'Tu código de entrada: NP2T77 · Fiesta de fin de año Delta 2026', 'Hola, Ricardo Morales:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: NP2T77

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('5b7d2763-d68a-4a2e-89ca-9cdb9af4a689', '9acd13e0-3fe9-4eb9-84c7-069f4f23995a', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'm***@industriasdelta.com', 'Tu código de entrada: 868ETH · Fiesta de fin de año Delta 2026', 'Hola, Manuel García:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 868ETH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('f8a06056-7599-4bd0-88e5-3c2fc527f88a', 'f4a22352-2a74-4d6f-87c7-01d5577c202d', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'n***@industriasdelta.com', 'Tu código de entrada: HXKBHX · Fiesta de fin de año Delta 2026', 'Hola, Natalia Rojas:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: HXKBHX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('e3d25474-5373-48bf-8f22-c98175850de0', '5238f0a2-52c9-43f7-8299-48eee6c1f832', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'g***@industriasdelta.com', 'Tu código de entrada: EAKXPF · Fiesta de fin de año Delta 2026', 'Hola, Gabriela Silva:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: EAKXPF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('3c2c041e-ac55-4f30-82b8-a77d03661180', '585e5f5d-6187-4b94-8fac-fdf1bdbcee56', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'i***@industriasdelta.com', 'Tu código de entrada: U3X4MT · Fiesta de fin de año Delta 2026', 'Hola, Isabel Torres:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: U3X4MT

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('2a6fefa9-447d-4b5c-80d8-6cbad7cd8bae', 'ed3534fa-3955-4255-80d6-973fe4937ed5', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'r***@industriasdelta.com', 'Tu código de entrada: LSUXPF · Fiesta de fin de año Delta 2026', 'Hola, Ricardo López:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: LSUXPF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('c9469c50-084d-4bfe-809a-0036ea07a771', 'ff5ea61e-bc2f-4860-868b-8d32e707ed84', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'e***@industriasdelta.com', 'Tu código de entrada: V8YXSA · Fiesta de fin de año Delta 2026', 'Hola, Eduardo Castillo:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: V8YXSA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('3787303a-2f98-4fc9-8924-c6c23b815f69', 'd1c36cdd-75a3-4a87-89bd-056dbb453fc4', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'n***@industriasdelta.com', 'Tu código de entrada: MEHNBU · Fiesta de fin de año Delta 2026', 'Hola, Natalia González:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: MEHNBU

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('63f90d18-a578-4e94-85b4-e62f9f8b331b', 'f0787041-72b8-47ef-8aa0-b98cf32aec83', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'd***@industriasdelta.com', 'Tu código de entrada: 26A4E9 · Fiesta de fin de año Delta 2026', 'Hola, Diego Rojas:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 26A4E9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('4bef0656-5705-401b-8c9c-2b9c4550fd30', '9ef445e2-859f-4ed7-8acb-1e75f4c9d36d', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'p***@industriasdelta.com', 'Tu código de entrada: S2HNJX · Fiesta de fin de año Delta 2026', 'Hola, Pedro González:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: S2HNJX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('e594f5a0-2f9b-47a1-8bdd-42298e7c1461', '3a758af0-b2ad-469f-877a-5ab5428c7f2e', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'c***@industriasdelta.com', 'Tu código de entrada: PTFJP3 · Fiesta de fin de año Delta 2026', 'Hola, Carlos Mendoza:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: PTFJP3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('34553bd5-d09d-4ddf-8d54-567a9c4b6011', 'ddd81889-5a23-4be1-8927-3fcb61e31553', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'm***@industriasdelta.com', 'Tu código de entrada: UQVS8K · Fiesta de fin de año Delta 2026', 'Hola, Mariana Ramírez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: UQVS8K

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('73865fd3-50ef-4a73-8a73-144ee59131bf', 'f0d208ba-fc36-4bc3-8502-1a3b71ffe0ea', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'n***@industriasdelta.com', 'Tu código de entrada: DAEPH3 · Fiesta de fin de año Delta 2026', 'Hola, Natalia Silva:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: DAEPH3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('f4b4d7c5-f279-40bf-8d47-a61feb33b9c5', 'f9d99e1a-a16f-444f-80eb-94b29bbf41ed', '6b673535-86e9-43c7-86cc-4e093f1116d2', 'c***@industriasdelta.com', 'Tu código de entrada: 7PHSS9 · Fiesta de fin de año Delta 2026', 'Hola, Carolina Gutiérrez:

Confirmaste tu asistencia a «Fiesta de fin de año Delta 2026».

Tu código de entrada es: 7PHSS9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-11-28T00:00:00.000Z'),
  ('7e94b484-b6cb-4d46-8692-b14c92bdc2f3', 'bd3fb818-b63a-4bbb-83db-70d1bb4d71d4', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'l***@industriasdelta.com', 'Tu código de entrada: 4KN6AS · Intercambio de regalos por área', 'Hola, Laura Pérez:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: 4KN6AS

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('8d680bc6-568e-4514-8753-6e8cc47944b2', '814a7403-a219-4b02-8242-dc52c405c5ba', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'j***@industriasdelta.com', 'Tu código de entrada: CDN9HJ · Intercambio de regalos por área', 'Hola, José Rojas:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: CDN9HJ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('a1e3ecbe-2b80-4786-8817-fae0f3c6f83c', 'fd3e79f7-178e-4ef4-8745-0a3985eb47f6', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 's***@industriasdelta.com', 'Tu código de entrada: LXJWMA · Intercambio de regalos por área', 'Hola, Sofía Vargas:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: LXJWMA

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('f177632e-57fb-4021-8a70-eea52ba962f0', '13b1f33d-d975-47fb-8804-399b60a6b916', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'm***@industriasdelta.com', 'Tu código de entrada: GV8HNF · Intercambio de regalos por área', 'Hola, Mariana Silva:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: GV8HNF

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('6f2b9a8e-a8b8-4471-8519-d9e3a2065613', '7ad214ba-cc5b-44a3-823b-c252e088b515', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'o***@industriasdelta.com', 'Tu código de entrada: A8JX4Q · Intercambio de regalos por área', 'Hola, Óscar Morales:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: A8JX4Q

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('ddd2be7e-e8ea-42b0-8baf-35957144d10c', 'ac3c1568-3e19-4428-8bbe-25202fdc07e9', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'c***@industriasdelta.com', 'Tu código de entrada: LLY65N · Intercambio de regalos por área', 'Hola, Carlos Rodríguez:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: LLY65N

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('cd56acd4-1a17-4c7f-80fb-006d8274dd9d', '556be0c1-3af6-4263-83a6-8ecf6c097542', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'm***@industriasdelta.com', 'Tu código de entrada: F8NLYZ · Intercambio de regalos por área', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: F8NLYZ

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('229cfc0b-89b8-486d-89fe-d514cd5f1896', 'c8f1d10b-4284-48f7-8a2e-3b88333d7617', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'd***@industriasdelta.com', 'Tu código de entrada: T8ZNMM · Intercambio de regalos por área', 'Hola, Daniela Díaz:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: T8ZNMM

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('0349669e-7077-400f-8170-243e439f3a0c', '5e18365b-934b-4d92-8301-39e8b13ab1fb', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'l***@industriasdelta.com', 'Tu código de entrada: KJGYL4 · Intercambio de regalos por área', 'Hola, Laura Rodríguez:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: KJGYL4

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('097036fc-9366-4171-8cea-6ea9a88f187f', '973f6760-ff74-46b7-845f-932fafe87d31', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'c***@industriasdelta.com', 'Tu código de entrada: B8Z7DR · Intercambio de regalos por área', 'Hola, Carolina González:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: B8Z7DR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('4e56d728-05e1-495c-825a-f44e1b6a44ed', 'f18254c7-3861-4f3a-8751-dec7b85d16a6', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'h***@industriasdelta.com', 'Tu código de entrada: VE6RVL · Intercambio de regalos por área', 'Hola, Héctor Medina:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: VE6RVL

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('db300dc1-7414-4f7d-858f-b6d64e3dd96d', 'af1e3f46-d9c0-4c74-82ed-c40cbe71e0df', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'm***@industriasdelta.com', 'Tu código de entrada: V7PZMH · Intercambio de regalos por área', 'Hola, María Ramírez:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: V7PZMH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('9d19c272-7ad5-4a2c-8e28-175e2b220c1f', 'a7ef80b8-9180-4227-8ba4-b65f4db90b7d', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'r***@industriasdelta.com', 'Tu código de entrada: F56RFY · Intercambio de regalos por área', 'Hola, Rodrigo Gutiérrez:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: F56RFY

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('7ef985f9-0fd4-4201-86cd-8f0f028f62db', '54bb0136-e889-426b-8fa6-54f4c8a6adec', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'd***@industriasdelta.com', 'Tu código de entrada: EGFG9T · Intercambio de regalos por área', 'Hola, Diego Martínez:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: EGFG9T

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('3165f978-892d-468a-808c-f4599da3b50e', 'b0a82c57-436f-4ddd-8d2d-5c8334a1d1c9', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'v***@industriasdelta.com', 'Tu código de entrada: AC6EMY · Intercambio de regalos por área', 'Hola, Víctor Hernández:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: AC6EMY

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('451ebd98-cc56-44c5-82b6-4ce0e006a46f', '86270649-bf48-4990-83eb-dc1cd99a3137', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'e***@industriasdelta.com', 'Tu código de entrada: AQEKCL · Intercambio de regalos por área', 'Hola, Eduardo Rodríguez:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: AQEKCL

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('e93b9e6d-2c39-4c8e-8d65-2b3579be1ef7', '32964a6d-72fa-412b-8a11-57cc735232fa', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'n***@industriasdelta.com', 'Tu código de entrada: VJX9VY · Intercambio de regalos por área', 'Hola, Natalia García:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: VJX9VY

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('464ba670-04e7-4369-8766-17e250518758', '0ccb850c-73c3-4de7-8059-b923dd2ed0a9', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'm***@industriasdelta.com', 'Tu código de entrada: 37V45X · Intercambio de regalos por área', 'Hola, Manuel López:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: 37V45X

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('a10343f7-4f91-4691-8bfb-5d7740718510', '2287ebef-2181-439d-8610-ab8da7ccfde9', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'c***@industriasdelta.com', 'Tu código de entrada: BL3FMM · Intercambio de regalos por área', 'Hola, Carolina Romero:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: BL3FMM

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('47597563-e48e-4ba3-81df-713f45b63381', '811b2204-eece-4d58-8cc0-88617dd155a8', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'j***@industriasdelta.com', 'Tu código de entrada: 7WX2U9 · Intercambio de regalos por área', 'Hola, Javier Castillo:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: 7WX2U9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('570e045d-264d-4aa6-8239-36f38bd8f93c', 'fde35ea3-713b-4f97-8da0-0a6d9ffda36d', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'g***@industriasdelta.com', 'Tu código de entrada: 2BSQ7S · Intercambio de regalos por área', 'Hola, Gustavo García:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: 2BSQ7S

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('866c6c1d-6f47-438e-8847-2ad6bec22e38', '60455543-f11e-4a2d-8c58-0a89474686ec', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'm***@industriasdelta.com', 'Tu código de entrada: 2Z7RPW · Intercambio de regalos por área', 'Hola, Manuel Silva:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: 2Z7RPW

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('f9178733-4c72-47c4-8278-8338e2919af8', '5d916233-dbae-47a5-8a46-b9433c48c0bd', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'd***@industriasdelta.com', 'Tu código de entrada: XBPS5S · Intercambio de regalos por área', 'Hola, Daniela Hernández:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: XBPS5S

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('b7d25d02-d3bc-451e-8a1e-60aa779d8b6a', '7bb3f2a6-2947-404a-8be9-e050073b30d6', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'c***@industriasdelta.com', 'Tu código de entrada: UKUTZ8 · Intercambio de regalos por área', 'Hola, Carolina Ramírez:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: UKUTZ8

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('7d1209df-6279-40ad-8b62-9a94dc66ab1e', 'a7dca3d1-66d4-45b6-8ce5-df3d77bec125', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'm***@industriasdelta.com', 'Tu código de entrada: PF2J2E · Intercambio de regalos por área', 'Hola, María Torres:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: PF2J2E

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('ffa91cb6-de69-4251-83c0-94170eb552dd', '1ec6bdba-3609-4bb3-87a6-a1d28da75c66', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'm***@industriasdelta.com', 'Tu código de entrada: 4KQFCV · Intercambio de regalos por área', 'Hola, Mariana Romero:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: 4KQFCV

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('2ab70dd1-fef7-4b79-8336-067a01518af7', '30551d4c-83ba-423f-8fa5-3c05935f766a', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'l***@industriasdelta.com', 'Tu código de entrada: EJ6XXK · Intercambio de regalos por área', 'Hola, Luis González:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: EJ6XXK

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('550466d1-d1be-4525-8940-2274e0282cee', 'd058c9ec-d0c1-442b-80dd-00c0dcf1a646', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'm***@industriasdelta.com', 'Tu código de entrada: 8MFTAD · Intercambio de regalos por área', 'Hola, Mariana Rodríguez:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: 8MFTAD

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('0a71409f-e0a7-4bab-834a-79f8f5399603', '0ca32c1f-5b60-4c46-8ee1-984cc2f54987', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'p***@industriasdelta.com', 'Tu código de entrada: BM6R77 · Intercambio de regalos por área', 'Hola, Patricia Torres:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: BM6R77

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('1c720213-ddcb-422b-8347-d0484c779e7a', 'bbfd10bc-01ed-49e8-88e7-3508699af5e7', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'a***@industriasdelta.com', 'Tu código de entrada: Z8YP7E · Intercambio de regalos por área', 'Hola, Ángel Medina:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: Z8YP7E

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('58be31b7-c6fa-4899-8a60-c94068c0ccba', '45f97f24-4815-4111-83ba-c86ffb798c50', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'l***@industriasdelta.com', 'Tu código de entrada: DVY7KR · Intercambio de regalos por área', 'Hola, Luis García:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: DVY7KR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('7b631676-fe3f-4860-865d-236d3d82ebf9', '42c1ce7c-306e-40dc-8629-b6e09438cccf', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'i***@industriasdelta.com', 'Tu código de entrada: 2XKHNR · Intercambio de regalos por área', 'Hola, Isabel Vargas:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: 2XKHNR

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('d16867e4-9d03-4a94-8382-2367f426f041', '3f0cbbdc-3644-4278-8ddc-1d4eb67b87a0', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'j***@industriasdelta.com', 'Tu código de entrada: SU7LPH · Intercambio de regalos por área', 'Hola, Javier Rodríguez:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: SU7LPH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('e609576e-7100-4c4a-8ed7-340860b9e7c9', 'ff6f9423-80ba-4a33-8b29-4b636d3e3c08', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'a***@industriasdelta.com', 'Tu código de entrada: 2U4CR4 · Intercambio de regalos por área', 'Hola, Alejandro Pérez:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: 2U4CR4

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('fa8ed1a4-6e92-4670-8d4b-0cc7115b737b', '3f2b2043-b8db-409d-8c02-3d233468b6c2', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'r***@industriasdelta.com', 'Tu código de entrada: KPQP9S · Intercambio de regalos por área', 'Hola, Ricardo Mendoza:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: KPQP9S

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('c45fef99-e544-4775-8647-ed8d7bf94074', 'c43de69e-808f-4cd4-8fbf-c9784d4157aa', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'j***@industriasdelta.com', 'Tu código de entrada: UVRXRG · Intercambio de regalos por área', 'Hola, Jesús Ramírez:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: UVRXRG

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('d7ba5afc-3903-4b80-8dde-be512948641d', 'ca759bbe-4075-4c3e-8d2f-3faad360a823', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'a***@industriasdelta.com', 'Tu código de entrada: VTF5H9 · Intercambio de regalos por área', 'Hola, Andrea González:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: VTF5H9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('8a30fe36-ca2e-4336-8a7a-ef7bb993e76c', '8af11b5e-b1a3-4dd9-866a-c79c2194ed2f', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'c***@industriasdelta.com', 'Tu código de entrada: 2HB39F · Intercambio de regalos por área', 'Hola, Carolina García:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: 2HB39F

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('bc1ce9a8-7040-4bad-8de4-b0a44795a28a', '279558a8-dfed-4102-8b40-8a01789d503c', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'v***@industriasdelta.com', 'Tu código de entrada: UQY7PX · Intercambio de regalos por área', 'Hola, Valentina Mendoza:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: UQY7PX

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('43d0ef7f-ba34-48ba-8384-8a2c57baf81e', 'f780e798-0fe1-40a4-871e-13737fdaffa4', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'a***@industriasdelta.com', 'Tu código de entrada: FJ2D2W · Intercambio de regalos por área', 'Hola, Adriana Castillo:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: FJ2D2W

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('16811351-7ed8-4c3a-8966-5fb6988f2b34', '7d0cbc99-b1e2-4a23-8bfd-43d3adb484f8', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'm***@industriasdelta.com', 'Tu código de entrada: 2YPP27 · Intercambio de regalos por área', 'Hola, Manuel García:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: 2YPP27

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('d41617fb-4da1-4870-8bad-346f9f67bf90', '4daa536a-173a-47b1-8008-5cdafb2ef578', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'n***@industriasdelta.com', 'Tu código de entrada: 59C7ZH · Intercambio de regalos por área', 'Hola, Natalia Rojas:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: 59C7ZH

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('ffa4ca1c-d638-4fdf-8720-bba54a4488a9', '7f0942a0-0931-4d44-870b-d4061f6e34c9', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'g***@industriasdelta.com', 'Tu código de entrada: LD658V · Intercambio de regalos por área', 'Hola, Gabriela Silva:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: LD658V

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('f07f50e8-be0c-4e36-862a-a2cc44afbb75', '51d899f5-e768-40a0-8415-f66b6477b340', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'i***@industriasdelta.com', 'Tu código de entrada: VJK57L · Intercambio de regalos por área', 'Hola, Isabel Torres:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: VJK57L

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('2be03bdf-ebc4-4bce-893d-d0871cf382e8', '2d5b6ceb-5549-43ed-8949-e332d2b03cd3', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'r***@industriasdelta.com', 'Tu código de entrada: KFHUE5 · Intercambio de regalos por área', 'Hola, Ricardo López:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: KFHUE5

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('0540b31b-09f2-41af-8123-a09a23ca8932', '40e64ef6-b83c-47da-85ea-9262ced7df40', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'e***@industriasdelta.com', 'Tu código de entrada: CJG9D3 · Intercambio de regalos por área', 'Hola, Eduardo Castillo:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: CJG9D3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('73a722ae-6abd-4c2c-85cd-f34ca74df820', 'fc5c2d1f-ea80-497d-8aad-128dafdbfed8', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'n***@industriasdelta.com', 'Tu código de entrada: TQKK8G · Intercambio de regalos por área', 'Hola, Natalia González:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: TQKK8G

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('40217907-92d2-4d9b-8650-fe7698160ccd', 'a3d0da5a-1826-4380-8907-ff090dcbb8a0', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'c***@industriasdelta.com', 'Tu código de entrada: LFXJG9 · Intercambio de regalos por área', 'Hola, Carlos Castillo:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: LFXJG9

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('db7a70c1-6233-4706-81de-6f38265bb2ea', '7f97f781-4224-47f5-8845-3a01c97f69ed', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'd***@industriasdelta.com', 'Tu código de entrada: J364NP · Intercambio de regalos por área', 'Hola, Diego Rojas:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: J364NP

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('7f4fe1d4-a3c3-401c-814b-cffa4be6782b', 'a6c816fc-932b-4601-8733-cdecf6a7bf45', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'r***@industriasdelta.com', 'Tu código de entrada: X9GW9P · Intercambio de regalos por área', 'Hola, Rodrigo Rodríguez:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: X9GW9P

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('d03d88e0-adab-4e92-8da4-61d2459f570f', '6f100b59-dc22-4fd7-8685-0a98f5b017ca', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'p***@industriasdelta.com', 'Tu código de entrada: L49839 · Intercambio de regalos por área', 'Hola, Pedro González:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: L49839

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z'),
  ('cc3a3597-1615-4c49-8ea6-5ac1f8c6a572', '379d4299-18cb-42f6-8e3a-2e10f1fee727', '0b7518bb-1702-4419-8bf8-11741a4d58d3', 'm***@industriasdelta.com', 'Tu código de entrada: 84VQK3 · Intercambio de regalos por área', 'Hola, Mariana Ramírez:

Confirmaste tu asistencia a «Intercambio de regalos por área».

Tu código de entrada es: 84VQK3

Muéstralo en la entrada para que Talento Humano registre tu asistencia.

Kult Equipos · Talento Humano', 'simulado', 'Dato de ejemplo (Industrias Delta).', '2026-12-04T00:00:00.000Z');

insert into validaciones (id, actividad_id, codigo, resultado, nombre, area, creada_en) values
  ('1e9f94b9-f25c-44d8-81ec-4c8369c43fa7', '8b341fa5-a989-4878-8fce-f54f729797e9', 'BBK7J3', 'valido', 'Mariana Martínez', 'Producción', '2026-10-09T12:50:00.000Z'),
  ('de01913d-e0b4-4b22-80f2-d78d213e72a6', '8b341fa5-a989-4878-8fce-f54f729797e9', 'DZWPVK', 'valido', 'Mariana Mendoza', 'Producción', '2026-10-09T12:51:00.000Z'),
  ('ea7c4f5a-7412-4ceb-8fb3-b2b3a7ba56e0', '8b341fa5-a989-4878-8fce-f54f729797e9', 'LUPDGF', 'valido', 'Rosa Silva', 'Producción', '2026-10-09T12:53:00.000Z'),
  ('596b196e-4539-49b7-86f0-a4e70fb6f1bb', '8b341fa5-a989-4878-8fce-f54f729797e9', 'AXKP29', 'valido', 'Elena Rodríguez', 'Producción', '2026-10-09T12:55:00.000Z'),
  ('a2de3fad-31a8-4cd9-8de7-6bba033a863d', '8b341fa5-a989-4878-8fce-f54f729797e9', 'AXKP29', 'repetido', 'Elena Rodríguez', 'Producción', '2026-10-09T13:30:00.000Z'),
  ('6ac3f327-d977-45dc-8588-d13b64420eb2', '8b341fa5-a989-4878-8fce-f54f729797e9', 'JR26HC', 'valido', 'Laura Rodríguez', 'Mantenimiento', '2026-10-09T12:57:00.000Z'),
  ('f68400da-fcdd-43f0-8a43-93a9e53d4b42', '8b341fa5-a989-4878-8fce-f54f729797e9', '45J4CR', 'valido', 'Manuel Vargas', 'Mantenimiento', '2026-10-09T12:58:00.000Z'),
  ('96442dff-b04f-423a-8244-bd383b247733', '8b341fa5-a989-4878-8fce-f54f729797e9', 'WREWYJ', 'valido', 'José Gutiérrez', 'Logística', '2026-10-09T13:00:00.000Z'),
  ('eb3b715b-9a56-4bc0-8e09-43dab346fa6d', '8b341fa5-a989-4878-8fce-f54f729797e9', 'TDLGTL', 'valido', 'Manuel Silva', 'Administración', '2026-10-09T13:02:00.000Z'),
  ('b71d895a-38ad-477a-872f-d709f26411a1', '8b341fa5-a989-4878-8fce-f54f729797e9', 'CG7BN7', 'valido', 'Daniela Hernández', 'Administración', '2026-10-09T13:04:00.000Z'),
  ('26021729-19d3-46e4-857f-b1915baece84', '8b341fa5-a989-4878-8fce-f54f729797e9', 'RZ5KJD', 'valido', 'Mariana Romero', 'Administración', '2026-10-09T13:05:00.000Z'),
  ('b8b0b735-743e-48bf-8636-4a6bf4bce937', '8b341fa5-a989-4878-8fce-f54f729797e9', 'Y4DHFG', 'valido', 'Sofía Rojas', 'Administración', '2026-10-09T13:07:00.000Z'),
  ('41e90227-12ae-4a74-85d3-eb397eee7f2d', '8b341fa5-a989-4878-8fce-f54f729797e9', 'QV7LNE', 'valido', 'Mariana Rodríguez', 'Administración', '2026-10-09T13:09:00.000Z'),
  ('196d52de-fe46-4bfc-8447-695b559859a6', '8b341fa5-a989-4878-8fce-f54f729797e9', 'WCK68M', 'valido', 'Ángel Medina', 'Administración', '2026-10-09T13:11:00.000Z'),
  ('19c0d149-fd71-4b44-8c47-cd80b372107c', '8b341fa5-a989-4878-8fce-f54f729797e9', 'BKZ3Z5', 'valido', 'Rosa Medina', 'Ventas', '2026-10-09T13:12:00.000Z'),
  ('20e9dd0d-6dc3-4644-8eda-5203c87a6bca', '8b341fa5-a989-4878-8fce-f54f729797e9', '22D3MR', 'valido', 'Alejandro Pérez', 'Ventas', '2026-10-09T13:14:00.000Z'),
  ('7c9e3eb3-1673-4fe0-8325-ab5b1c536bd5', '8b341fa5-a989-4878-8fce-f54f729797e9', 'PSEK9T', 'valido', 'Valentina Mendoza', 'Ventas', '2026-10-09T13:16:00.000Z'),
  ('c4ea30f9-d8c6-4b6b-8226-74a3455a0a7a', '8b341fa5-a989-4878-8fce-f54f729797e9', '7Q5XME', 'valido', 'Adriana Castillo', 'Ventas', '2026-10-09T13:18:00.000Z'),
  ('301a2645-6bc7-48d6-8a5f-21a5a568f65b', '8b341fa5-a989-4878-8fce-f54f729797e9', 'AKAKNY', 'valido', 'Ricardo Morales', 'Talento Humano', '2026-10-09T13:19:00.000Z'),
  ('f323e01b-9a56-4ec6-8f4a-0eb33e317c4a', '8b341fa5-a989-4878-8fce-f54f729797e9', 'RS2YQD', 'valido', 'Natalia Rojas', 'Talento Humano', '2026-10-09T13:21:00.000Z'),
  ('6a58d006-73ec-4e1e-8816-28c045c49968', '8b341fa5-a989-4878-8fce-f54f729797e9', 'UHLVTM', 'valido', 'Eduardo Castillo', 'Talento Humano', '2026-10-09T13:23:00.000Z'),
  ('84fe8380-f835-4979-803e-d05d80bf39dd', '8b341fa5-a989-4878-8fce-f54f729797e9', 'UHLVTM', 'repetido', 'Eduardo Castillo', 'Talento Humano', '2026-10-09T13:30:00.000Z'),
  ('b9056584-676e-486d-894b-65b339035f7a', '8b341fa5-a989-4878-8fce-f54f729797e9', 'JVKV4Y', 'invalido', '', '', '2026-10-09T13:15:00.000Z'),
  ('cc5912c3-b372-4e9a-85aa-481738850602', '8b341fa5-a989-4878-8fce-f54f729797e9', 'CXYRHE', 'invalido', '', '', '2026-10-09T13:18:00.000Z'),
  ('95146502-c090-4873-8802-b643d1bd3e1f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'FX9CJ8', 'valido', 'María Pérez', 'Producción', '2026-10-16T11:50:00.000Z'),
  ('4fc1049a-20a9-4117-86c2-18866634078c', '1707dde3-a78f-40e6-8b1d-0db22a594009', '52JTZC', 'valido', 'Mariana Martínez', 'Producción', '2026-10-16T11:50:00.000Z'),
  ('cfe965c8-eaeb-4705-84f8-9ca1520be5bf', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'YH6RWP', 'valido', 'Natalia García', 'Producción', '2026-10-16T11:50:00.000Z'),
  ('0c6f6cf6-2cc3-4a4c-8ebf-8d0463430289', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'WKKH2D', 'valido', 'Carolina Díaz', 'Producción', '2026-10-16T11:51:00.000Z'),
  ('e47242c2-23fc-408c-8fd0-eda10760ffb7', '1707dde3-a78f-40e6-8b1d-0db22a594009', '9524BG', 'valido', 'Carlos Castillo', 'Producción', '2026-10-16T11:51:00.000Z'),
  ('bb79db82-50bb-474c-8ba5-78d3b938cb1e', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'UZN7HE', 'valido', 'Miguel Rodríguez', 'Producción', '2026-10-16T11:52:00.000Z'),
  ('bc18c889-2633-499f-8ca2-b04eaaf16aa1', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'DQ6WJR', 'valido', 'Carlos García', 'Producción', '2026-10-16T11:52:00.000Z'),
  ('e3ff630e-182b-4d8d-875e-a1605fd67228', '1707dde3-a78f-40e6-8b1d-0db22a594009', '7KHMDL', 'valido', 'Mariana Silva', 'Producción', '2026-10-16T11:53:00.000Z'),
  ('8d76f55d-e048-4694-83a9-5310358d2f4a', '1707dde3-a78f-40e6-8b1d-0db22a594009', '7KHMDL', 'repetido', 'Mariana Silva', 'Producción', '2026-10-16T12:30:00.000Z'),
  ('8ad8b980-90b6-4538-80f6-6363b6954076', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'TGXFVY', 'valido', 'Sofía Vargas', 'Producción', '2026-10-16T11:53:00.000Z'),
  ('54035730-c5e5-49e9-8a2b-0e96e3ccf894', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'P8HMN5', 'valido', 'Mariana Silva', 'Producción', '2026-10-16T11:54:00.000Z'),
  ('3362b1ce-5e6a-40a1-8c93-dcf1cfbcbef9', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'DNYETB', 'valido', 'Óscar Morales', 'Producción', '2026-10-16T11:54:00.000Z'),
  ('5bb5403c-1d44-455a-8198-5df1e3c8b277', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'LLWAYL', 'valido', 'Mariana Ramírez', 'Producción', '2026-10-16T11:55:00.000Z'),
  ('f8cdf263-7a71-4f4f-80ad-f0febf637b6a', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'G8VAG3', 'valido', 'Alejandro Ramírez', 'Producción', '2026-10-16T11:55:00.000Z'),
  ('5495f6d8-593a-405f-8f04-c6d7e364a8fc', '1707dde3-a78f-40e6-8b1d-0db22a594009', '3SPZBF', 'valido', 'Rosa Silva', 'Producción', '2026-10-16T11:56:00.000Z'),
  ('18146687-bc79-4883-81d3-bcd766e20a28', '1707dde3-a78f-40e6-8b1d-0db22a594009', '7BGPA9', 'valido', 'Mariana Rodríguez', 'Producción', '2026-10-16T11:56:00.000Z'),
  ('6ee0c5e4-c839-4060-887a-c085af89d581', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'QATCFH', 'valido', 'Sofía Romero', 'Producción', '2026-10-16T11:57:00.000Z'),
  ('1321a3e9-bb94-4242-88de-83b46a0da4ff', '1707dde3-a78f-40e6-8b1d-0db22a594009', '5689WK', 'valido', 'Eduardo Ramírez', 'Producción', '2026-10-16T11:57:00.000Z'),
  ('b524a2e4-5268-49e9-87d4-a51c6cbce700', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'MG4CSY', 'valido', 'Carlos Rodríguez', 'Producción', '2026-10-16T11:58:00.000Z'),
  ('dc69727b-1462-49ff-8b03-25a622552a15', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'NND3N8', 'valido', 'Mariana Rodríguez', 'Producción', '2026-10-16T11:58:00.000Z'),
  ('582b3bcd-7562-4b0e-8498-01d274cedac6', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'RLGVGW', 'valido', 'Eduardo Mendoza', 'Producción', '2026-10-16T11:58:00.000Z'),
  ('621007a0-3383-4905-8ff1-e7738a6e29e8', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'VEEGCH', 'valido', 'Adriana Silva', 'Producción', '2026-10-16T11:59:00.000Z'),
  ('21ec309e-1a8b-4997-8aa8-810d9ff52ca7', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'U644KL', 'valido', 'Lucía Romero', 'Producción', '2026-10-16T11:59:00.000Z'),
  ('682f5484-99d0-4fad-8560-9324d5d585e5', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'S4Q3ES', 'valido', 'Alejandro Ramírez', 'Producción', '2026-10-16T12:00:00.000Z'),
  ('cad406c0-6fb5-4154-8eb4-ae599ca3eab4', '1707dde3-a78f-40e6-8b1d-0db22a594009', '823Z4J', 'valido', 'Elena Rodríguez', 'Producción', '2026-10-16T12:00:00.000Z'),
  ('8821857b-17b9-428e-85a0-8011758f9abc', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Z6ESL8', 'valido', 'Elena Mendoza', 'Producción', '2026-10-16T12:01:00.000Z'),
  ('b72099a3-8745-41e2-8f44-f7f18503a547', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'QV6U8Y', 'valido', 'Laura Rodríguez', 'Mantenimiento', '2026-10-16T12:01:00.000Z'),
  ('80baa6fc-06b0-458e-816f-2071ca7560cb', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'A9ELH3', 'valido', 'Rosa González', 'Mantenimiento', '2026-10-16T12:02:00.000Z'),
  ('1ae1b65a-5154-4c32-82f8-c310fcbd3c6c', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'ZFMPA6', 'valido', 'Carolina González', 'Mantenimiento', '2026-10-16T12:02:00.000Z'),
  ('910a92c9-faec-4e2f-88d9-d17ee5cdf9a2', '1707dde3-a78f-40e6-8b1d-0db22a594009', '2BWHC9', 'valido', 'Manuel Vargas', 'Mantenimiento', '2026-10-16T12:03:00.000Z'),
  ('34d8a29e-acee-40ef-87ee-64bdd909c79a', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'YCAB67', 'valido', 'Gustavo Medina', 'Mantenimiento', '2026-10-16T12:03:00.000Z'),
  ('b05c6731-3623-40a2-8657-a2ef7396ee57', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'LUJQ3X', 'valido', 'Héctor Medina', 'Mantenimiento', '2026-10-16T12:04:00.000Z'),
  ('daefb507-bf03-4c7a-8ee1-d4925880ade2', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'FVH94L', 'valido', 'Valentina Hernández', 'Mantenimiento', '2026-10-16T12:04:00.000Z'),
  ('454f86d2-8485-4e61-80b3-27e37fc3f44e', '1707dde3-a78f-40e6-8b1d-0db22a594009', '7YCBA9', 'valido', 'María Ramírez', 'Mantenimiento', '2026-10-16T12:05:00.000Z'),
  ('28f77dcb-49bf-403d-858a-9e9fb58a6498', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'YRRLEN', 'valido', 'Rodrigo Gutiérrez', 'Mantenimiento', '2026-10-16T12:05:00.000Z'),
  ('f0d16a06-644f-47ad-815f-5c217d5c5634', '1707dde3-a78f-40e6-8b1d-0db22a594009', '6MXZP4', 'valido', 'Luis Morales', 'Mantenimiento', '2026-10-16T12:06:00.000Z'),
  ('c751d3fa-e716-45b9-8b97-eab8d8d168d7', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Z7WXTP', 'valido', 'Fernanda González', 'Mantenimiento', '2026-10-16T12:06:00.000Z'),
  ('6e829701-8b1c-4355-870c-4683b8a91b99', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Q58KML', 'valido', 'Diego Martínez', 'Mantenimiento', '2026-10-16T12:07:00.000Z'),
  ('620280df-44af-4bef-85ac-a9a35f5e0895', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'W5234F', 'valido', 'Adriana Torres', 'Logística', '2026-10-16T12:07:00.000Z'),
  ('1fbd521d-bb31-4320-8429-d56219b866e2', '1707dde3-a78f-40e6-8b1d-0db22a594009', '5G3FSS', 'valido', 'José Rojas', 'Logística', '2026-10-16T12:07:00.000Z'),
  ('19f70163-2908-454b-8a80-931f1ba863a7', '1707dde3-a78f-40e6-8b1d-0db22a594009', '5G3FSS', 'repetido', 'José Rojas', 'Logística', '2026-10-16T12:30:00.000Z'),
  ('c03b00d5-7f6c-4c81-843c-c4b4d6ca0348', '1707dde3-a78f-40e6-8b1d-0db22a594009', '56T8ZE', 'valido', 'Víctor Hernández', 'Logística', '2026-10-16T12:08:00.000Z'),
  ('cfa6e1e6-04b1-4e16-85d0-246dbcfa6976', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'UTCLUA', 'valido', 'Héctor García', 'Logística', '2026-10-16T12:08:00.000Z'),
  ('ba371439-f6da-458a-876f-c19c568bbad3', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'VLWYJH', 'valido', 'Gabriela Castillo', 'Logística', '2026-10-16T12:09:00.000Z'),
  ('e0106f25-323a-423a-8827-cf190877f1c9', '1707dde3-a78f-40e6-8b1d-0db22a594009', '382Y8P', 'valido', 'Eduardo Rodríguez', 'Logística', '2026-10-16T12:09:00.000Z'),
  ('3bf52cb2-4e48-4aee-8dc6-9a85a2a8078b', '1707dde3-a78f-40e6-8b1d-0db22a594009', '8PX83W', 'valido', 'Diego Ramírez', 'Logística', '2026-10-16T12:10:00.000Z'),
  ('1863d0f3-35a0-4e1e-8ca8-0ba22663e649', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'SE2E8W', 'valido', 'Natalia García', 'Logística', '2026-10-16T12:10:00.000Z'),
  ('882b7260-c424-4c98-845c-33a3d54227e9', '1707dde3-a78f-40e6-8b1d-0db22a594009', '8NX8F3', 'valido', 'Manuel López', 'Logística', '2026-10-16T12:11:00.000Z'),
  ('8bf3d871-3924-465c-8003-37e1ff3cdc97', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'WUTSDG', 'valido', 'Javier Castillo', 'Logística', '2026-10-16T12:11:00.000Z'),
  ('427ca935-7e55-4f2d-8958-3e6464508913', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'J9VJWC', 'valido', 'José Gutiérrez', 'Logística', '2026-10-16T12:12:00.000Z'),
  ('322ea736-f97a-4a33-8037-70239ba0fc12', '1707dde3-a78f-40e6-8b1d-0db22a594009', '7PM5WU', 'valido', 'Gabriela Morales', 'Logística', '2026-10-16T12:12:00.000Z'),
  ('688235f3-e31c-4987-8649-43e0ed522b5e', '1707dde3-a78f-40e6-8b1d-0db22a594009', '8R2SWJ', 'valido', 'Daniela Hernández', 'Administración', '2026-10-16T12:13:00.000Z'),
  ('f198da89-65fa-4eae-8ffa-c267bdc2debc', '1707dde3-a78f-40e6-8b1d-0db22a594009', '8ZBYWG', 'valido', 'María Torres', 'Administración', '2026-10-16T12:13:00.000Z'),
  ('a2b6a565-d910-4253-8d89-cb9329b83824', '1707dde3-a78f-40e6-8b1d-0db22a594009', '9F38UQ', 'valido', 'Luis González', 'Administración', '2026-10-16T12:14:00.000Z'),
  ('9a57b6b8-693f-4343-8c32-a35fddd50cd2', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'WBF9TK', 'valido', 'Ángel Rodríguez', 'Administración', '2026-10-16T12:14:00.000Z'),
  ('f75fd1cd-71c5-48f3-8c76-675f9df9934e', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'ZXMCYT', 'valido', 'Patricia Torres', 'Administración', '2026-10-16T12:15:00.000Z'),
  ('5eebf575-89a9-470e-8ba5-1acac016a694', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'R8RFE3', 'valido', 'Verónica Silva', 'Administración', '2026-10-16T12:15:00.000Z'),
  ('d29932d7-be20-44f3-8b0c-240ead1d4ccc', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'VXPG7S', 'valido', 'Ángel Medina', 'Administración', '2026-10-16T12:16:00.000Z'),
  ('c1648efe-d3f8-48db-8ac0-3a8e18b091e9', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Q5EQP7', 'valido', 'Alejandro Morales', 'Ventas', '2026-10-16T12:16:00.000Z'),
  ('a81d2c44-00f7-4a31-8e86-b336c69b165a', '1707dde3-a78f-40e6-8b1d-0db22a594009', '9M43V4', 'valido', 'Valentina Mendoza', 'Ventas', '2026-10-16T12:16:00.000Z'),
  ('aaa043ed-3f08-4f24-83f9-9a805eeadd54', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'HXZQKZ', 'valido', 'Isabel Romero', 'Ventas', '2026-10-16T12:17:00.000Z'),
  ('a89380fa-07a1-445a-855e-f8017e4a47ce', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'HXZQKZ', 'repetido', 'Isabel Romero', 'Ventas', '2026-10-16T12:30:00.000Z'),
  ('4ec0ad5c-c034-439e-8662-4e7a4eeb7e36', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'B9VPEX', 'valido', 'Isabel Vargas', 'Ventas', '2026-10-16T12:17:00.000Z'),
  ('434be955-5f1d-4c89-83d8-fc9074ddf1a8', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'GCAYED', 'valido', 'Ricardo Mendoza', 'Ventas', '2026-10-16T12:18:00.000Z'),
  ('3fcde44d-a00c-442a-8499-ba77d4bfc091', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'QJW43P', 'valido', 'Jesús Ramírez', 'Ventas', '2026-10-16T12:18:00.000Z'),
  ('33e5ab51-4c65-43c9-8914-3207699e9a4f', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'CUBXA9', 'valido', 'Jesús García', 'Ventas', '2026-10-16T12:19:00.000Z'),
  ('d5043bef-fb25-402f-8f25-0091eba965eb', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'JBCQ24', 'valido', 'Valentina Mendoza', 'Ventas', '2026-10-16T12:19:00.000Z'),
  ('ab636bfd-58b0-43d7-8aaf-e5c8f8519fc2', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'KBEWKW', 'valido', 'Ricardo Morales', 'Talento Humano', '2026-10-16T12:20:00.000Z'),
  ('6abc0745-49a3-4bcc-8c85-dacd4bc503c5', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'QAKR5K', 'valido', 'Manuel García', 'Talento Humano', '2026-10-16T12:20:00.000Z'),
  ('54467058-0858-410a-8c3e-61689df1748b', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Z4HRZV', 'valido', 'Natalia Rojas', 'Talento Humano', '2026-10-16T12:21:00.000Z'),
  ('65ba641f-c798-490e-8a80-ef20750ecfde', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'BD3GSV', 'valido', 'Gabriela Silva', 'Talento Humano', '2026-10-16T12:21:00.000Z'),
  ('01eb886c-25cd-4517-84df-c8225a769203', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'BD3GSV', 'repetido', 'Gabriela Silva', 'Talento Humano', '2026-10-16T12:30:00.000Z'),
  ('aa8d2456-5d67-48b5-8ca5-a9376b3df9c4', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'SLCBB4', 'valido', 'María Castillo', 'Tecnología', '2026-10-16T12:22:00.000Z'),
  ('d8dae55f-dd0c-4e14-8e0f-e2b400129bf1', '1707dde3-a78f-40e6-8b1d-0db22a594009', '3VVLEW', 'valido', 'Carlos Castillo', 'Tecnología', '2026-10-16T12:22:00.000Z'),
  ('079491b2-1bcc-4f0e-87fb-572739c6921b', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'Y4DW39', 'valido', 'Rodrigo Rodríguez', 'Tecnología', '2026-10-16T12:23:00.000Z'),
  ('996a481a-388a-4b34-8902-90cf8a226f6a', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'NWJWLM', 'valido', 'Pedro González', 'Tecnología', '2026-10-16T12:23:00.000Z'),
  ('db623471-c37c-4fd6-86aa-15045e134752', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'BJ8FX3', 'valido', 'Carlos Mendoza', 'Tecnología', '2026-10-16T12:24:00.000Z'),
  ('ecad0664-1413-4624-888d-7c48e8a555f1', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'SSDKFK', 'valido', 'Carolina Gutiérrez', 'Tecnología', '2026-10-16T12:24:00.000Z'),
  ('579ce876-e5b6-4c0a-8eaf-e2bddce7afa0', '1707dde3-a78f-40e6-8b1d-0db22a594009', 'TG38PS', 'invalido', '', '', '2026-10-16T12:13:00.000Z'),
  ('7588f2c9-1978-4759-8d82-b922108873f6', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'CPF3WF', 'valido', 'Carlos Castillo', 'Producción', '2026-10-23T19:50:00.000Z'),
  ('b1eb6e8a-f14f-4d9d-898b-216c20dd2b18', 'dd3285ff-d2c4-4042-8930-243ef9189309', '5JKTGS', 'valido', 'Mariana Silva', 'Producción', '2026-10-23T19:51:00.000Z'),
  ('aa3408e6-d3c9-4dea-8ef7-a78a128ef4eb', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'GXZFMU', 'valido', 'Mariana Silva', 'Producción', '2026-10-23T19:52:00.000Z'),
  ('ee4b3150-6d5f-45cd-8455-6f3b50833506', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'SHA8WM', 'valido', 'Rosa Silva', 'Producción', '2026-10-23T19:53:00.000Z'),
  ('353102ad-2991-4922-8da5-353b90e1ebf0', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'K6594M', 'valido', 'Mariana Rodríguez', 'Producción', '2026-10-23T19:54:00.000Z'),
  ('3cddfc63-ba84-4813-8692-cd90233b9db5', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'WUS9D3', 'valido', 'Adriana Silva', 'Producción', '2026-10-23T19:55:00.000Z'),
  ('9d64b03f-afc9-465b-8ec5-9720af57cf40', 'dd3285ff-d2c4-4042-8930-243ef9189309', '8V6VL4', 'valido', 'Lucía Romero', 'Producción', '2026-10-23T19:56:00.000Z'),
  ('f0fc000f-c451-4565-8d0b-efbdc866551a', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'QAQBH2', 'valido', 'Carolina González', 'Mantenimiento', '2026-10-23T19:57:00.000Z'),
  ('bae9e359-5661-4bee-8dbd-cb162d28b174', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'JSXBCZ', 'valido', 'Gustavo Medina', 'Mantenimiento', '2026-10-23T19:58:00.000Z'),
  ('2b775149-1b56-4a26-8954-969210c0d787', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'Z4T7AT', 'valido', 'Héctor Medina', 'Mantenimiento', '2026-10-23T19:59:00.000Z'),
  ('47ecc14a-0aaa-4281-8eae-71f785840ab8', 'dd3285ff-d2c4-4042-8930-243ef9189309', '8R926Z', 'valido', 'Fernanda González', 'Mantenimiento', '2026-10-23T20:00:00.000Z'),
  ('761da3a6-44f3-42df-8b24-25568f0df01f', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'CQMC6W', 'valido', 'Víctor Hernández', 'Logística', '2026-10-23T20:01:00.000Z'),
  ('112780a6-ee35-4173-8166-1d2322abf122', 'dd3285ff-d2c4-4042-8930-243ef9189309', '5K6VWG', 'valido', 'Eduardo Rodríguez', 'Logística', '2026-10-23T20:02:00.000Z'),
  ('bc401bf5-8724-4604-8939-391c55319a7b', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'TU5EZP', 'valido', 'Gabriela Morales', 'Logística', '2026-10-23T20:03:00.000Z'),
  ('cc520dad-0cd5-4b16-8d72-2c994c15fe38', 'dd3285ff-d2c4-4042-8930-243ef9189309', '83CQFA', 'valido', 'Gustavo García', 'Administración', '2026-10-23T20:04:00.000Z'),
  ('4685f754-1211-46da-8c62-aea7d28219f0', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'HP9CQW', 'valido', 'Mariana Romero', 'Administración', '2026-10-23T20:05:00.000Z'),
  ('604d2557-6ba6-4d91-88dd-c8dbfcaadcb0', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'AUQRDJ', 'valido', 'Mariana Rodríguez', 'Administración', '2026-10-23T20:06:00.000Z'),
  ('0b8eee59-c1cc-450a-88fd-fb59fbf3cbd0', 'dd3285ff-d2c4-4042-8930-243ef9189309', '7RZ5CY', 'valido', 'Fernando González', 'Administración', '2026-10-23T20:07:00.000Z'),
  ('a701fbf8-ef4c-43b0-815a-316c61124779', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'XC3EB2', 'valido', 'Ángel Medina', 'Administración', '2026-10-23T20:08:00.000Z'),
  ('3154e1a2-aa8b-464b-83b0-3945459b390c', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'R3DDBT', 'valido', 'Luis García', 'Ventas', '2026-10-23T20:09:00.000Z'),
  ('1c869ae6-6b85-4127-8895-02278799d65c', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'JAPCPE', 'valido', 'Valentina Mendoza', 'Ventas', '2026-10-23T20:10:00.000Z'),
  ('175724c6-4ade-47c5-8e5f-79807495fe90', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'KGMUGX', 'valido', 'Rosa Medina', 'Ventas', '2026-10-23T20:11:00.000Z'),
  ('9ae53276-b075-442e-831b-8310d11946e5', 'dd3285ff-d2c4-4042-8930-243ef9189309', '2QTZDV', 'valido', 'María López', 'Ventas', '2026-10-23T20:12:00.000Z'),
  ('990488dd-92dc-419b-8e9d-294491516d73', 'dd3285ff-d2c4-4042-8930-243ef9189309', '58J3UB', 'valido', 'Ricardo Mendoza', 'Ventas', '2026-10-23T20:13:00.000Z'),
  ('9123b0c7-ceb6-40ad-8828-917b586b4951', 'dd3285ff-d2c4-4042-8930-243ef9189309', '7K3WAK', 'valido', 'Jesús Ramírez', 'Ventas', '2026-10-23T20:14:00.000Z'),
  ('2d14b1c6-0dc4-4bbb-8380-1577c64a04d9', 'dd3285ff-d2c4-4042-8930-243ef9189309', '2T3W9B', 'valido', 'Andrea González', 'Ventas', '2026-10-23T20:15:00.000Z'),
  ('4fa71d56-435c-4c49-82de-4d0916f51a78', 'dd3285ff-d2c4-4042-8930-243ef9189309', '2T3W9B', 'repetido', 'Andrea González', 'Ventas', '2026-10-23T20:30:00.000Z'),
  ('1b302f2d-5865-45b2-8bf6-eb2807d9048c', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'CYY7XL', 'valido', 'Carolina García', 'Ventas', '2026-10-23T20:16:00.000Z'),
  ('dd038620-947c-45e4-855d-a9c766125bc3', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'A6PWV2', 'valido', 'Adriana Castillo', 'Ventas', '2026-10-23T20:17:00.000Z'),
  ('0c8d7b4f-435e-4db2-844c-361af89cddb7', 'dd3285ff-d2c4-4042-8930-243ef9189309', '9MW4WD', 'valido', 'Manuel García', 'Talento Humano', '2026-10-23T20:18:00.000Z'),
  ('34884b3a-e34d-46bf-8e11-c5d6bd821ab9', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'UPLZEF', 'valido', 'Natalia Rojas', 'Talento Humano', '2026-10-23T20:19:00.000Z'),
  ('6d30d712-d077-4033-87df-5f1c89e4e2ce', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'UPLZEF', 'repetido', 'Natalia Rojas', 'Talento Humano', '2026-10-23T20:30:00.000Z'),
  ('0549ce11-13e3-46b8-853e-c92f03e0e621', 'dd3285ff-d2c4-4042-8930-243ef9189309', '836MBP', 'valido', 'Isabel Torres', 'Talento Humano', '2026-10-23T20:20:00.000Z'),
  ('62a39ddd-57c6-4c6d-8800-7b68b23fe2b5', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'FF2VCX', 'valido', 'Ricardo López', 'Talento Humano', '2026-10-23T20:21:00.000Z'),
  ('d40070f9-6c2e-4fcc-8246-b0d9dc3fac8e', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'A8MH27', 'valido', 'Diego Rojas', 'Tecnología', '2026-10-23T20:22:00.000Z'),
  ('7d0aadeb-816f-4bea-8b2c-c52c13920f49', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'M2QNSP', 'valido', 'Carlos Mendoza', 'Tecnología', '2026-10-23T20:23:00.000Z'),
  ('4df24fbc-33a7-40cf-8822-f1f2da717c5e', 'dd3285ff-d2c4-4042-8930-243ef9189309', '35EQRA', 'invalido', '', '', '2026-10-23T20:06:00.000Z'),
  ('7edb02a8-7c82-4222-8e50-e627f59e5bca', 'dd3285ff-d2c4-4042-8930-243ef9189309', 'A5BWS6', 'invalido', '', '', '2026-10-23T20:14:00.000Z'),
  ('8b450e44-c79c-4972-87d1-ffd4af402689', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '2B8SKH', 'valido', 'María Pérez', 'Producción', '2026-11-05T13:50:00.000Z'),
  ('31ca7e22-58d8-4a60-8b6e-37b4012f23a1', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'HUTNND', 'valido', 'Laura Pérez', 'Producción', '2026-11-05T13:50:00.000Z'),
  ('b3b4805e-aba7-4539-8219-df6205c75c25', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'UHVD4L', 'valido', 'Natalia García', 'Producción', '2026-11-05T13:50:00.000Z'),
  ('397ed807-f244-4959-8c55-0bc559d9a9bf', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'UHVD4L', 'repetido', 'Natalia García', 'Producción', '2026-11-05T14:30:00.000Z'),
  ('7d250054-bbf8-4f05-8d20-f1ab1b4800a2', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'MVUT7R', 'valido', 'Carolina Díaz', 'Producción', '2026-11-05T13:51:00.000Z'),
  ('cfc9db5d-60ed-4970-8705-39c690de4ace', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '3UPXX8', 'valido', 'Carlos García', 'Producción', '2026-11-05T13:51:00.000Z'),
  ('e1d847dc-39b6-4fec-88fa-ab9d2142aa82', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'QV8ZLE', 'valido', 'Mariana Silva', 'Producción', '2026-11-05T13:52:00.000Z'),
  ('3cb001ba-e928-43f6-861c-82365bacd760', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'AC489W', 'valido', 'Sofía Vargas', 'Producción', '2026-11-05T13:52:00.000Z'),
  ('22e8de9c-37ee-48b4-887e-b7ed684fef37', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'W42RPE', 'valido', 'Mariana Silva', 'Producción', '2026-11-05T13:52:00.000Z'),
  ('80422731-51a9-4d55-85cd-b37442fbbfbd', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '9EUEL2', 'valido', 'Óscar Morales', 'Producción', '2026-11-05T13:53:00.000Z'),
  ('259b3dd0-0954-429c-8586-cc94e35f724d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '43W8AL', 'valido', 'Mariana Ramírez', 'Producción', '2026-11-05T13:53:00.000Z'),
  ('1a17e410-83ba-4319-8a13-8fe57628e96a', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'XRHQAD', 'valido', 'Alejandro Ramírez', 'Producción', '2026-11-05T13:54:00.000Z'),
  ('562440cf-1c72-421b-8c3b-11df18efed1b', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'DYXMT7', 'valido', 'Rosa Silva', 'Producción', '2026-11-05T13:54:00.000Z'),
  ('1aa307c4-4185-4672-8165-c77d94a86892', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'NK9NVF', 'valido', 'Alejandro Rodríguez', 'Producción', '2026-11-05T13:55:00.000Z'),
  ('5ad0982d-3491-4a3d-8f27-a3b1c5ad486f', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'K38B6A', 'valido', 'Héctor Martínez', 'Producción', '2026-11-05T13:55:00.000Z'),
  ('5c20b4d2-1d32-467a-80ee-93e8bbf0a63b', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'MBT53A', 'valido', 'Eduardo Ramírez', 'Producción', '2026-11-05T13:55:00.000Z'),
  ('73b3afca-ed7c-40fc-8beb-6b504e31e70d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'M44BQ5', 'valido', 'Pedro Suárez', 'Producción', '2026-11-05T13:56:00.000Z'),
  ('e82a18d0-0a9d-41ac-8b38-a4a56ff81add', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'UNUCZG', 'valido', 'Mariana Rodríguez', 'Producción', '2026-11-05T13:56:00.000Z'),
  ('0c46f86e-442b-434d-8645-8a3fbf18f4b7', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'NNZHTZ', 'valido', 'Eduardo Mendoza', 'Producción', '2026-11-05T13:57:00.000Z'),
  ('f49e9c99-5fa2-4e8b-8cdc-0cfde6411927', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'GWY9CJ', 'valido', 'Adriana Silva', 'Producción', '2026-11-05T13:57:00.000Z'),
  ('e6a97f85-792a-4fae-8a7e-658e2f22b83a', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'BT5NKY', 'valido', 'Daniela Díaz', 'Producción', '2026-11-05T13:58:00.000Z'),
  ('40318906-3a5a-4936-81a0-7cb7d72032d7', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'TKBQYS', 'valido', 'Lucía Romero', 'Producción', '2026-11-05T13:58:00.000Z'),
  ('982a6a3d-bd09-4be5-8376-720267c34086', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'QQ2785', 'valido', 'Carolina Martínez', 'Producción', '2026-11-05T13:58:00.000Z'),
  ('65993412-8b6c-4fd4-8e89-0ca53b152f71', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '9P9ZYA', 'valido', 'Alejandro Ramírez', 'Producción', '2026-11-05T13:59:00.000Z'),
  ('7591e90b-1276-4f91-85a3-e910526a8f46', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'PMGHJS', 'valido', 'Elena Rodríguez', 'Producción', '2026-11-05T13:59:00.000Z'),
  ('c6754d7b-d2f1-41fe-8c31-9bfcf490afa1', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'TX5PDT', 'valido', 'Elena Mendoza', 'Producción', '2026-11-05T14:00:00.000Z'),
  ('50d4e300-7b08-4a0b-859a-43a7df246d64', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'NV8W66', 'valido', 'Carolina González', 'Mantenimiento', '2026-11-05T14:00:00.000Z'),
  ('9358bf4b-e65a-493b-8ab2-17bb9a38928f', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '5TRYF9', 'valido', 'Manuel Vargas', 'Mantenimiento', '2026-11-05T14:01:00.000Z'),
  ('be7bf5af-f1c4-4d1a-8327-8f394e2d7d65', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'TAW7M7', 'valido', 'Gustavo Medina', 'Mantenimiento', '2026-11-05T14:01:00.000Z'),
  ('a9109dc1-6b89-42ff-8201-7ae2a14f099f', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '6KSECK', 'valido', 'Carolina Rodríguez', 'Mantenimiento', '2026-11-05T14:01:00.000Z'),
  ('df739697-e13d-45a0-85e4-a1b2aeb436fd', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '57AYAF', 'valido', 'Héctor Medina', 'Mantenimiento', '2026-11-05T14:02:00.000Z'),
  ('5f9671c7-0a6c-4900-8217-361e86a3932a', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'UJKEQB', 'valido', 'Valentina Hernández', 'Mantenimiento', '2026-11-05T14:02:00.000Z'),
  ('b9e69a00-a5ae-4185-8f0d-ddaf0eec0e3e', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'UJQGUR', 'valido', 'María Ramírez', 'Mantenimiento', '2026-11-05T14:03:00.000Z'),
  ('61024301-65e0-45d8-89f8-ef335bed841b', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'HFDZSN', 'valido', 'Rodrigo Gutiérrez', 'Mantenimiento', '2026-11-05T14:03:00.000Z'),
  ('37b8c0f8-46df-4a13-8bf3-083dca811578', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '65H7SK', 'valido', 'Alejandro Hernández', 'Mantenimiento', '2026-11-05T14:04:00.000Z'),
  ('111d47bc-4e01-4566-8b7b-8abf7efbdcc6', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'BT6D5T', 'valido', 'Luis Morales', 'Mantenimiento', '2026-11-05T14:04:00.000Z'),
  ('5e960fac-b602-44ad-8c60-6e007e4ea01f', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '4YJXNB', 'valido', 'Fernanda González', 'Mantenimiento', '2026-11-05T14:04:00.000Z'),
  ('4a593bfb-c38e-4b74-873c-4a7017274d6c', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'JCAYRV', 'valido', 'Diego Martínez', 'Mantenimiento', '2026-11-05T14:05:00.000Z'),
  ('657405d2-afec-40a8-8581-3a2f4c101e0d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'UQJZM7', 'valido', 'Valentina Ramírez', 'Logística', '2026-11-05T14:05:00.000Z'),
  ('563161ba-46b6-4c72-802a-b972c1992bf6', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'UQJZM7', 'repetido', 'Valentina Ramírez', 'Logística', '2026-11-05T14:30:00.000Z'),
  ('327819c8-0ab3-44e8-84cd-07f86b5e5c38', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'URLZUS', 'valido', 'José Rojas', 'Logística', '2026-11-05T14:06:00.000Z'),
  ('b66634e1-7636-44f7-81a6-bd557f967c88', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '98RX25', 'valido', 'Héctor García', 'Logística', '2026-11-05T14:06:00.000Z'),
  ('e5e445a1-fee5-4f65-8f0a-00e4a2d43b80', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '7GG8QZ', 'valido', 'Gabriela Castillo', 'Logística', '2026-11-05T14:07:00.000Z'),
  ('5bb14a8e-9baf-4a57-8f76-92f8555ee57b', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'XWTN7Y', 'valido', 'Eduardo Rodríguez', 'Logística', '2026-11-05T14:07:00.000Z'),
  ('3813d810-d382-49c2-8392-236214f963c9', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '9GJF9J', 'valido', 'Diego Ramírez', 'Logística', '2026-11-05T14:07:00.000Z'),
  ('74ce4928-01fa-46ce-8091-8a52b27bab7c', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '9GJF9J', 'repetido', 'Diego Ramírez', 'Logística', '2026-11-05T14:30:00.000Z'),
  ('cd190765-8df9-48cf-86b2-3d1edc4a8689', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'J8YU3S', 'valido', 'Natalia García', 'Logística', '2026-11-05T14:08:00.000Z'),
  ('db845834-3a60-4565-858f-9cff8fbab13f', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'K5AUVQ', 'valido', 'Manuel López', 'Logística', '2026-11-05T14:08:00.000Z'),
  ('6659ebe9-2fbb-40d0-8714-0d41e5cc3f7c', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'HJ75G8', 'valido', 'Carolina Romero', 'Logística', '2026-11-05T14:09:00.000Z'),
  ('a0768113-6c31-4c57-8c1a-9d3dccd91cac', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'HWL667', 'valido', 'Gabriela Morales', 'Logística', '2026-11-05T14:09:00.000Z'),
  ('b077a2a6-786b-42ba-8777-21a53e6f7d44', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '3S8QUC', 'valido', 'Gustavo García', 'Administración', '2026-11-05T14:10:00.000Z'),
  ('8162b0f5-7ec9-4497-8a98-a72e04f6c26d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'HKCN6M', 'valido', 'Manuel Silva', 'Administración', '2026-11-05T14:10:00.000Z'),
  ('d26a25cc-8f86-4e06-82e7-1051768900b6', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'TCL87D', 'valido', 'Daniela Hernández', 'Administración', '2026-11-05T14:10:00.000Z'),
  ('3e811f7d-7960-4ef1-8ceb-e6a28cdb029c', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'A9ZER8', 'valido', 'Carolina Ramírez', 'Administración', '2026-11-05T14:11:00.000Z'),
  ('423dc668-8bfa-4af4-80d4-f4660f3f5643', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '86B677', 'valido', 'María Torres', 'Administración', '2026-11-05T14:11:00.000Z'),
  ('6fd4c381-8762-4d26-8426-e684c116fe8c', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '2FQTGE', 'valido', 'Mariana Romero', 'Administración', '2026-11-05T14:12:00.000Z'),
  ('40f5120f-3f9f-4d01-83cb-71397ceee32e', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '6QQJSV', 'valido', 'Sofía Rojas', 'Administración', '2026-11-05T14:12:00.000Z'),
  ('57c56dd9-0bb8-4dc4-88f3-e2e928875c8e', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'EEVYWX', 'valido', 'Mariana Rodríguez', 'Administración', '2026-11-05T14:13:00.000Z'),
  ('f200ce7c-3ecc-48dd-8c27-59fdd8286909', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '5GPQKG', 'valido', 'Fernando González', 'Administración', '2026-11-05T14:13:00.000Z'),
  ('3e4d531a-7ecd-42ca-8c16-5c4d002113af', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'WQUP4G', 'valido', 'Patricia Torres', 'Administración', '2026-11-05T14:13:00.000Z'),
  ('7b76d14b-bd71-427d-829f-71d45656791d', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'XBRD4Z', 'valido', 'Verónica Silva', 'Administración', '2026-11-05T14:14:00.000Z'),
  ('af85e60f-668c-42a4-888c-39cf1d70280c', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '4BFL8V', 'valido', 'Ángel Medina', 'Administración', '2026-11-05T14:14:00.000Z'),
  ('6ec7e41c-2883-483c-8450-a33a0283e698', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'V4GLHP', 'valido', 'Alejandro Morales', 'Ventas', '2026-11-05T14:15:00.000Z'),
  ('baa84283-e42b-4e2a-8e5e-f8b88d773154', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'WPR877', 'valido', 'Luis García', 'Ventas', '2026-11-05T14:15:00.000Z'),
  ('e7fbb431-e576-4c83-84fc-6dc0f6c75912', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '952AWL', 'valido', 'Valentina Mendoza', 'Ventas', '2026-11-05T14:16:00.000Z'),
  ('f95b19b0-903a-4b88-8d7c-522bd0a0fb10', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '8ZRNGH', 'valido', 'Rosa Medina', 'Ventas', '2026-11-05T14:16:00.000Z'),
  ('c0332eb4-1352-4ed0-8cb7-1ee68764d3b4', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'DK9JHA', 'valido', 'Isabel Romero', 'Ventas', '2026-11-05T14:16:00.000Z'),
  ('43b3e3ab-638c-4352-84d2-63eea2f51486', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'NMBT56', 'valido', 'María López', 'Ventas', '2026-11-05T14:17:00.000Z'),
  ('1bb2055a-2320-4efd-8180-a95e23a3a0bb', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'SBPJAV', 'valido', 'Isabel Vargas', 'Ventas', '2026-11-05T14:17:00.000Z'),
  ('89b140ac-3dd7-4ad7-89d6-3e1a1155ea65', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'Q64BFK', 'valido', 'Javier Rodríguez', 'Ventas', '2026-11-05T14:18:00.000Z'),
  ('4ea4c6e8-608d-42f6-8e9e-adc62e299c8a', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'RCL3GH', 'valido', 'Alejandro Pérez', 'Ventas', '2026-11-05T14:18:00.000Z'),
  ('9a2879e3-c6a7-4b36-834f-28a96ba97f22', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'G4QJ74', 'valido', 'Ricardo Mendoza', 'Ventas', '2026-11-05T14:19:00.000Z'),
  ('ab480da4-2d21-4b7a-82ef-fefa06bbcefb', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'B58DT2', 'valido', 'Jesús García', 'Ventas', '2026-11-05T14:19:00.000Z'),
  ('e3653db4-8954-48e9-8375-15c37df9f0cd', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'XJ8XTQ', 'valido', 'Carolina García', 'Ventas', '2026-11-05T14:19:00.000Z'),
  ('46ebd8cd-5167-4927-80f1-c346871360df', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'XUXJVW', 'valido', 'Patricia Rodríguez', 'Talento Humano', '2026-11-05T14:20:00.000Z'),
  ('03d8d813-e26a-4949-8fa5-72a8eaeaa244', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '4YPWHW', 'valido', 'Ricardo Morales', 'Talento Humano', '2026-11-05T14:20:00.000Z'),
  ('9809d789-6b4a-4712-80ad-eb6a7e69013a', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '8MPY67', 'valido', 'Natalia Rojas', 'Talento Humano', '2026-11-05T14:21:00.000Z'),
  ('75d79729-5ee6-4198-8a06-675ccaf420b7', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'V8C4AM', 'valido', 'Isabel Torres', 'Talento Humano', '2026-11-05T14:21:00.000Z'),
  ('128ee152-94f9-4bf4-87d6-2837ff834690', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'X4R6UD', 'valido', 'María Castillo', 'Tecnología', '2026-11-05T14:22:00.000Z'),
  ('9be81299-6c7c-4ac2-8473-c842cf292515', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '3GRDK7', 'valido', 'Diego Rojas', 'Tecnología', '2026-11-05T14:22:00.000Z'),
  ('4ca26fad-1bc3-416b-8c66-d12e1a603a0f', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'QF4W5J', 'valido', 'Rodrigo Rodríguez', 'Tecnología', '2026-11-05T14:22:00.000Z'),
  ('31aaa6d6-9741-4b48-833e-b928fb1ee2d3', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'EXYFHE', 'valido', 'Carlos Mendoza', 'Tecnología', '2026-11-05T14:23:00.000Z'),
  ('511d2516-8e1d-46e9-8976-5944e87ad69b', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'M3C4B4', 'valido', 'Mariana Ramírez', 'Tecnología', '2026-11-05T14:23:00.000Z'),
  ('9ff75a58-f723-4585-81f9-61d461322e93', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'FSXDFG', 'valido', 'Natalia Silva', 'Tecnología', '2026-11-05T14:24:00.000Z'),
  ('4b69903e-b5e3-4a65-8b54-67b4a860e1e1', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '9STJFM', 'valido', 'Carolina Gutiérrez', 'Tecnología', '2026-11-05T14:24:00.000Z'),
  ('806f4698-2ed0-4582-8100-6cd6716f8150', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', '3TRDSQ', 'invalido', '', '', '2026-11-05T14:08:00.000Z'),
  ('b3efbd3b-3a11-43e3-8c15-3bc92374d619', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'NQ9KJZ', 'invalido', '', '', '2026-11-05T14:05:00.000Z'),
  ('74fc9f97-9961-4508-8a18-49aa796b4f38', 'fa726f01-d0ab-450d-8275-a9edb9e4e973', 'VXLSY5', 'invalido', '', '', '2026-11-05T14:15:00.000Z'),
  ('7e143b95-0bbf-4e77-8341-499cd4b1c74d', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'TSK7WR', 'valido', 'Sofía Romero', 'Producción', '2026-11-06T20:50:00.000Z'),
  ('25fd8e68-9062-4382-87b6-1596545894bd', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'D7SF5R', 'valido', 'Héctor Medina', 'Mantenimiento', '2026-11-06T20:52:00.000Z'),
  ('8dbbe395-9069-49fb-8d77-6587960e8071', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'JKPFWQ', 'valido', 'Diego González', 'Logística', '2026-11-06T20:54:00.000Z'),
  ('b01a4ac2-0028-4721-8215-d17c5179609e', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'GQJRK3', 'valido', 'Eduardo Rodríguez', 'Logística', '2026-11-06T20:57:00.000Z'),
  ('5f637096-ee0d-4dd5-86e5-330b291c0286', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', '9RTYTF', 'valido', 'José Gutiérrez', 'Logística', '2026-11-06T20:59:00.000Z'),
  ('cf938229-ffb0-48e7-8159-5f47bc1e85cb', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'UXS4PB', 'valido', 'Carolina Ramírez', 'Administración', '2026-11-06T21:01:00.000Z'),
  ('b2164c09-41ec-492f-8b41-b990810a4a3d', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', '8MY6SG', 'valido', 'Mariana Rodríguez', 'Administración', '2026-11-06T21:04:00.000Z'),
  ('a18f82d5-01df-4710-8381-cd8d044b392f', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'T2BC8Y', 'valido', 'Patricia Torres', 'Administración', '2026-11-06T21:06:00.000Z'),
  ('e989cedb-53b0-48dd-8665-02a0f5b31d1d', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'ZMN5QU', 'valido', 'Verónica Silva', 'Administración', '2026-11-06T21:08:00.000Z'),
  ('826fcaaa-c259-459e-83f1-4de5daca2fae', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', '5ZRU5Y', 'valido', 'Isabel Vargas', 'Ventas', '2026-11-06T21:11:00.000Z'),
  ('3b964b54-71e0-4c17-8c26-ed1248a2ef77', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'BN7NEZ', 'valido', 'Alejandro Pérez', 'Ventas', '2026-11-06T21:13:00.000Z'),
  ('c0f4025a-d9ec-4d84-85c7-3f3560cb98e0', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'Y9C66M', 'valido', 'Andrea González', 'Ventas', '2026-11-06T21:15:00.000Z'),
  ('24649aad-6db2-4c9d-88f6-f501c3a7e763', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'J9VCMF', 'valido', 'Isabel Torres', 'Talento Humano', '2026-11-06T21:18:00.000Z'),
  ('716a97f0-f039-4de5-8e44-52ee13f55798', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'JVYM7Y', 'valido', 'Natalia González', 'Tecnología', '2026-11-06T21:20:00.000Z'),
  ('4f02aa94-b4a3-484b-8ef8-5c84b6a77a26', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'PUAZYA', 'valido', 'Diego Rojas', 'Tecnología', '2026-11-06T21:22:00.000Z'),
  ('7f52092d-c347-4f22-8bab-6cf92092c260', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'RMDXEV', 'invalido', '', '', '2026-11-06T21:06:00.000Z'),
  ('9ce45798-7ba9-4f75-89ea-73954a75d165', '0cf8ac32-3bcc-4a4f-83c5-5e76f3a238d0', 'MSLNZH', 'invalido', '', '', '2026-11-06T21:00:00.000Z'),
  ('3826b2f3-f9d4-4d9a-83c5-b3a9b7fcf0ff', 'aa00e2ab-3e05-43bd-845f-43f226368871', '5KU5NX', 'valido', 'Carlos Castillo', 'Producción', '2026-11-14T13:50:00.000Z'),
  ('23c6829b-7f2f-4c62-8339-865c656bd2d5', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'FP2SA8', 'valido', 'Mariana Silva', 'Producción', '2026-11-14T13:50:00.000Z'),
  ('884c6b52-963d-4268-8892-f46aaa73449a', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'WMKCTD', 'valido', 'Sofía Vargas', 'Producción', '2026-11-14T13:51:00.000Z'),
  ('e74302cd-2bbe-4c7b-85df-2351749a3879', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'YND6B9', 'valido', 'Óscar Morales', 'Producción', '2026-11-14T13:52:00.000Z'),
  ('99322532-e1a7-4661-8d8a-d71c4a460bc9', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'B386EX', 'valido', 'Mariana Ramírez', 'Producción', '2026-11-14T13:53:00.000Z'),
  ('2b519020-9d3e-472b-8357-4f5cb2bb92ec', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'USK3V4', 'valido', 'Mariana Mendoza', 'Producción', '2026-11-14T13:53:00.000Z'),
  ('d6012832-7390-49d4-8980-e26481870dcf', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'VEMUDT', 'valido', 'Sofía Romero', 'Producción', '2026-11-14T13:54:00.000Z'),
  ('14bfd923-d87b-4683-87d1-30a645182ab9', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'PV3CZ5', 'valido', 'Alejandro Rodríguez', 'Producción', '2026-11-14T13:55:00.000Z'),
  ('729a7caa-7cbc-472f-83b6-bed860357c78', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'P7SLL3', 'valido', 'Carlos Rodríguez', 'Producción', '2026-11-14T13:56:00.000Z'),
  ('d6b35a9b-d008-4a33-8f0b-28ca14745243', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'PLKR5M', 'valido', 'Mariana Rodríguez', 'Producción', '2026-11-14T13:56:00.000Z'),
  ('4a3d1a42-7d1f-4c5e-8c56-1cc9a0445fc2', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'WWK87V', 'valido', 'Eduardo Mendoza', 'Producción', '2026-11-14T13:57:00.000Z'),
  ('efb88442-84ea-4325-8a55-c97088206eb2', 'aa00e2ab-3e05-43bd-845f-43f226368871', '5T2G3Y', 'valido', 'Rosa González', 'Mantenimiento', '2026-11-14T13:58:00.000Z'),
  ('663ee621-85f5-48e7-8e78-429810840e0e', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'ASL685', 'valido', 'Gustavo Medina', 'Mantenimiento', '2026-11-14T13:59:00.000Z'),
  ('c9166936-3990-4ae8-8b1b-9988cdd64f1e', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'ASL685', 'repetido', 'Gustavo Medina', 'Mantenimiento', '2026-11-14T14:30:00.000Z'),
  ('83b68572-25b0-451b-89a8-ea3f63d349db', 'aa00e2ab-3e05-43bd-845f-43f226368871', '28XWML', 'valido', 'Luis Morales', 'Mantenimiento', '2026-11-14T13:59:00.000Z'),
  ('19a4106f-aa50-45a3-8616-72d5a6db10a1', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'N6MKJF', 'valido', 'Diego Martínez', 'Mantenimiento', '2026-11-14T14:00:00.000Z'),
  ('8bde1cd8-27f9-4818-8b10-e7091a054518', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'LPYCD6', 'valido', 'Adriana Torres', 'Logística', '2026-11-14T14:01:00.000Z'),
  ('24143aeb-e63d-4a69-8e83-004105118a8f', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'DAJPBP', 'valido', 'Diego González', 'Logística', '2026-11-14T14:02:00.000Z'),
  ('ac989d01-f5c8-4d8c-829a-45b93cf3b92d', 'aa00e2ab-3e05-43bd-845f-43f226368871', '2VYYHQ', 'valido', 'Diego Ramírez', 'Logística', '2026-11-14T14:02:00.000Z'),
  ('059a929c-29b7-4134-88a8-a7a10ef5d2d5', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'ZD4JB4', 'valido', 'José Gutiérrez', 'Logística', '2026-11-14T14:03:00.000Z'),
  ('aebbef96-0a7c-45f9-8698-403308658b4a', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'JGADUE', 'valido', 'Gustavo García', 'Administración', '2026-11-14T14:04:00.000Z'),
  ('c4e912c2-a832-4e66-8494-a91ca9c7753f', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'LC92K4', 'valido', 'Mariana Romero', 'Administración', '2026-11-14T14:05:00.000Z'),
  ('972a8218-7bca-4cd4-887f-79691aa3ef84', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'SWJU8W', 'valido', 'Luis González', 'Administración', '2026-11-14T14:05:00.000Z'),
  ('07cab015-225c-4afd-8883-60f79eb3d54b', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'YWQK6R', 'valido', 'Mariana Rodríguez', 'Administración', '2026-11-14T14:06:00.000Z'),
  ('fc3d788b-f854-406b-88d1-b00ce9c50b35', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'YQMGX4', 'valido', 'Patricia Torres', 'Administración', '2026-11-14T14:07:00.000Z'),
  ('8ac80cce-e38b-42c4-8825-b7a77e918882', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'F2Z4ZH', 'valido', 'Verónica Silva', 'Administración', '2026-11-14T14:08:00.000Z'),
  ('b1e73194-ad89-4079-82db-f6a965d49647', 'aa00e2ab-3e05-43bd-845f-43f226368871', '57XFPQ', 'valido', 'Alejandro Morales', 'Ventas', '2026-11-14T14:09:00.000Z'),
  ('42978e06-379a-4369-8e3b-caeb69eba479', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'PQCHDX', 'valido', 'Luis García', 'Ventas', '2026-11-14T14:09:00.000Z'),
  ('4ec10469-541a-4b11-8a1b-162881da2c17', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'HJJDGE', 'valido', 'Valentina Mendoza', 'Ventas', '2026-11-14T14:10:00.000Z'),
  ('70cf22ae-038a-478f-82aa-92c059167f3f', 'aa00e2ab-3e05-43bd-845f-43f226368871', '8KSVLN', 'valido', 'María López', 'Ventas', '2026-11-14T14:11:00.000Z'),
  ('1daad9ef-ecf4-498a-8b93-65b16c9e962d', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'MUUAFA', 'valido', 'Javier Rodríguez', 'Ventas', '2026-11-14T14:12:00.000Z'),
  ('0d2acd71-3190-444a-81e5-c0703f8e93ef', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'WKR5PA', 'valido', 'Alejandro Pérez', 'Ventas', '2026-11-14T14:12:00.000Z'),
  ('0ac45875-87bb-48be-8d77-9738e8bd51f4', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'Z2HHB8', 'valido', 'Ricardo Mendoza', 'Ventas', '2026-11-14T14:13:00.000Z'),
  ('8acf7486-f7b4-47bc-89a3-1ef83130836e', 'aa00e2ab-3e05-43bd-845f-43f226368871', '72VAL7', 'valido', 'Jesús Ramírez', 'Ventas', '2026-11-14T14:14:00.000Z'),
  ('97f34312-278e-4ba2-8b75-ffdc61e62315', 'aa00e2ab-3e05-43bd-845f-43f226368871', '55UUVD', 'valido', 'Jesús García', 'Ventas', '2026-11-14T14:15:00.000Z'),
  ('f7632402-e336-4dc2-84ef-d604a74ec8b4', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'WGHR4F', 'valido', 'Andrea González', 'Ventas', '2026-11-14T14:15:00.000Z'),
  ('af9c7a14-b6e2-481a-8b58-6773e8b8e03b', 'aa00e2ab-3e05-43bd-845f-43f226368871', '9FTJAK', 'valido', 'Valentina Mendoza', 'Ventas', '2026-11-14T14:16:00.000Z'),
  ('2c45742a-5e8b-43d4-8b4d-92dfcd5e97b9', 'aa00e2ab-3e05-43bd-845f-43f226368871', '9CFYJR', 'valido', 'Patricia Rodríguez', 'Talento Humano', '2026-11-14T14:17:00.000Z'),
  ('19fb0667-c247-4f01-83af-f93a0d83ea6f', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'M4S5SV', 'valido', 'Ricardo Morales', 'Talento Humano', '2026-11-14T14:18:00.000Z'),
  ('1004facb-82db-4381-848a-1b80410392de', 'aa00e2ab-3e05-43bd-845f-43f226368871', '62ZZ3G', 'valido', 'Manuel García', 'Talento Humano', '2026-11-14T14:18:00.000Z'),
  ('5c6e1f37-53a3-42df-8516-d802d7cfbef5', 'aa00e2ab-3e05-43bd-845f-43f226368871', '7JPSXZ', 'valido', 'Natalia Rojas', 'Talento Humano', '2026-11-14T14:19:00.000Z'),
  ('4c5a2145-1a6a-4ef6-8c45-d9284d1e8845', 'aa00e2ab-3e05-43bd-845f-43f226368871', '3FVGC7', 'valido', 'Gabriela Silva', 'Talento Humano', '2026-11-14T14:20:00.000Z'),
  ('c31487c7-0610-4922-899b-ac5fa77bca68', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'WFQZKZ', 'valido', 'Eduardo Castillo', 'Talento Humano', '2026-11-14T14:21:00.000Z'),
  ('7e5fc874-b567-41e4-89ad-c83d2c97bfa6', 'aa00e2ab-3e05-43bd-845f-43f226368871', '9NHLA2', 'valido', 'María Castillo', 'Tecnología', '2026-11-14T14:21:00.000Z'),
  ('04a50dc5-1171-4324-80e3-244f1b263be1', 'aa00e2ab-3e05-43bd-845f-43f226368871', '92S3MQ', 'valido', 'Pedro González', 'Tecnología', '2026-11-14T14:22:00.000Z'),
  ('a8fb865a-2bbf-484d-85f9-a2026b0a93cb', 'aa00e2ab-3e05-43bd-845f-43f226368871', '4AJ6X5', 'valido', 'Carlos Mendoza', 'Tecnología', '2026-11-14T14:23:00.000Z'),
  ('70299586-14e8-4226-8d56-d5cc05a27a3b', 'aa00e2ab-3e05-43bd-845f-43f226368871', '3MZWE7', 'valido', 'Carolina Gutiérrez', 'Tecnología', '2026-11-14T14:24:00.000Z'),
  ('829fad52-6413-4987-8f9a-7ed53597c8cc', 'aa00e2ab-3e05-43bd-845f-43f226368871', '6LAZQC', 'invalido', '', '', '2026-11-14T14:01:00.000Z'),
  ('07cdf6ed-6e8e-44ec-892a-917c13e67f8f', 'aa00e2ab-3e05-43bd-845f-43f226368871', 'FDAPXK', 'invalido', '', '', '2026-11-14T14:07:00.000Z'),
  ('f091ce02-faeb-4c9c-8a86-2b17461ea42c', '23c96214-c63c-40be-8c54-2e61fbe29c50', '9EPTC9', 'valido', 'Natalia García', 'Producción', '2026-11-19T17:50:00.000Z'),
  ('d6f694d9-c84c-4d78-88d8-daca96a38f3c', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'T2SBDK', 'valido', 'Carlos Castillo', 'Producción', '2026-11-19T17:50:00.000Z'),
  ('6ac84b6e-55ff-4521-87a8-f66ea0aca465', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'HJDSTP', 'valido', 'Miguel Rodríguez', 'Producción', '2026-11-19T17:51:00.000Z'),
  ('16b09e4f-9d9f-4d40-828c-939fdde9ea5c', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'HJDSTP', 'repetido', 'Miguel Rodríguez', 'Producción', '2026-11-19T18:30:00.000Z'),
  ('f6e102af-2d30-4036-8b8c-bd4c6e4fff03', '23c96214-c63c-40be-8c54-2e61fbe29c50', '4HV39A', 'valido', 'Carlos Rojas', 'Producción', '2026-11-19T17:52:00.000Z'),
  ('25bfe6ac-7ea2-4a7e-843a-235c2348dcb1', '23c96214-c63c-40be-8c54-2e61fbe29c50', '3BDTQ3', 'valido', 'Óscar Morales', 'Producción', '2026-11-19T17:53:00.000Z'),
  ('8f4c6569-b79d-49ac-84b6-80a4c621213b', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'ASQFR3', 'valido', 'Mariana Ramírez', 'Producción', '2026-11-19T17:54:00.000Z'),
  ('6c277714-9388-4f95-8fab-c14fe36dce29', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'W9XPPK', 'valido', 'Carlos Rodríguez', 'Producción', '2026-11-19T17:55:00.000Z'),
  ('02a0994d-2f7c-42e5-8e0b-ffa0ee1b7ff9', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'SWZ86C', 'valido', 'Pedro Suárez', 'Producción', '2026-11-19T17:56:00.000Z'),
  ('7e987f66-ce00-4f00-83e5-a9a6a2abad25', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'UXFYJA', 'valido', 'Adriana Silva', 'Producción', '2026-11-19T17:57:00.000Z'),
  ('4f8df05a-62ad-4bbf-883d-d3ef17383853', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'B4G79U', 'valido', 'Daniela Díaz', 'Producción', '2026-11-19T17:58:00.000Z'),
  ('6cc7dcf0-f435-4522-8633-4e7b560af72b', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'PTNS3N', 'valido', 'Elena Mendoza', 'Producción', '2026-11-19T17:58:00.000Z'),
  ('2d20e513-5aa3-4a8c-8dd3-3d314e269848', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Y2DGQW', 'valido', 'Rosa González', 'Mantenimiento', '2026-11-19T17:59:00.000Z'),
  ('825432b6-1452-4fd6-8bbf-69879fea635b', '23c96214-c63c-40be-8c54-2e61fbe29c50', '9DQUGK', 'valido', 'Manuel Vargas', 'Mantenimiento', '2026-11-19T18:00:00.000Z'),
  ('a50f665e-d3cf-428d-874c-52a7807b29c4', '23c96214-c63c-40be-8c54-2e61fbe29c50', '428ELR', 'valido', 'Héctor Medina', 'Mantenimiento', '2026-11-19T18:01:00.000Z'),
  ('219e092b-0a51-441b-8fbc-f2a3d28c71e4', '23c96214-c63c-40be-8c54-2e61fbe29c50', '9K6F5W', 'valido', 'Valentina Hernández', 'Mantenimiento', '2026-11-19T18:02:00.000Z'),
  ('ee75b58d-9ed3-4d0b-87b6-54543659aaad', '23c96214-c63c-40be-8c54-2e61fbe29c50', '8QMBWG', 'valido', 'Luis Morales', 'Mantenimiento', '2026-11-19T18:03:00.000Z'),
  ('2f15e58e-3b16-4026-8b97-9edb2c43ff03', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'ZG9YGM', 'valido', 'Diego Martínez', 'Mantenimiento', '2026-11-19T18:04:00.000Z'),
  ('b22e6b83-825c-43ef-87a8-5685bc49b88f', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'U8DKF6', 'valido', 'Valentina Ramírez', 'Logística', '2026-11-19T18:05:00.000Z'),
  ('88b041a4-ed6d-4dad-8acc-d7987af68be7', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'ANTCGR', 'valido', 'Diego González', 'Logística', '2026-11-19T18:06:00.000Z'),
  ('6e1462e4-81d7-4bd4-8904-75783d49f6b8', '23c96214-c63c-40be-8c54-2e61fbe29c50', '8JQ8WJ', 'valido', 'Javier Castillo', 'Logística', '2026-11-19T18:07:00.000Z'),
  ('18f56bd0-a243-4b30-86ed-2e0fd0105f4c', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'YAWPLW', 'valido', 'José Gutiérrez', 'Logística', '2026-11-19T18:07:00.000Z'),
  ('c718060a-c953-43a1-860b-84e12ea44df9', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Z8ZG65', 'valido', 'Gabriela Morales', 'Logística', '2026-11-19T18:08:00.000Z'),
  ('2b933ca9-a86c-4db1-8706-47af2eb3010a', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'G5TCFL', 'valido', 'Gustavo García', 'Administración', '2026-11-19T18:09:00.000Z'),
  ('31040b89-1f73-4702-8da7-0a95631b36c2', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'BXV2KY', 'valido', 'Manuel Silva', 'Administración', '2026-11-19T18:10:00.000Z'),
  ('bde3daff-ddee-4f62-8987-49ea738d2927', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'Z3E2KD', 'valido', 'María Torres', 'Administración', '2026-11-19T18:11:00.000Z'),
  ('0cb896c4-666b-4e53-8336-284ac0a57e1d', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'YJGNDH', 'valido', 'Verónica Silva', 'Administración', '2026-11-19T18:12:00.000Z'),
  ('f3afda96-9646-4493-8a54-ef978776e15c', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'EM5C96', 'valido', 'Rosa Medina', 'Ventas', '2026-11-19T18:13:00.000Z'),
  ('d4ede6cf-0849-49cf-862a-5f0b7ecbc9ee', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'V2BK73', 'valido', 'María López', 'Ventas', '2026-11-19T18:14:00.000Z'),
  ('b1a31278-62b6-4453-86e3-69f2ea6f9136', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'R4PD36', 'valido', 'Isabel Vargas', 'Ventas', '2026-11-19T18:15:00.000Z'),
  ('6a0006a9-c8d8-4558-8435-d7c214575e25', '23c96214-c63c-40be-8c54-2e61fbe29c50', '9WHX2P', 'valido', 'Valentina Mendoza', 'Ventas', '2026-11-19T18:16:00.000Z'),
  ('8b233eaf-7391-4375-8c31-9f5e78559947', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'AWHDUF', 'valido', 'Adriana Castillo', 'Ventas', '2026-11-19T18:16:00.000Z'),
  ('8ee8ede6-ba67-44ef-80cf-e85cbce52f92', '23c96214-c63c-40be-8c54-2e61fbe29c50', '9DKDW9', 'valido', 'Patricia Rodríguez', 'Talento Humano', '2026-11-19T18:17:00.000Z'),
  ('6986ef6d-5868-4399-8182-a4a897a6bb05', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'B2WXSS', 'valido', 'Ricardo Morales', 'Talento Humano', '2026-11-19T18:18:00.000Z'),
  ('90fba581-8d6a-4517-840a-78adef40b9e1', '23c96214-c63c-40be-8c54-2e61fbe29c50', '7ECBMF', 'valido', 'Natalia Rojas', 'Talento Humano', '2026-11-19T18:19:00.000Z'),
  ('339c7553-0209-4a85-86ad-52ad3e6d88f7', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'PBLCG2', 'valido', 'Gabriela Silva', 'Talento Humano', '2026-11-19T18:20:00.000Z'),
  ('b800d87b-9547-4d04-817e-4200e5995475', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'PBLCG2', 'repetido', 'Gabriela Silva', 'Talento Humano', '2026-11-19T18:30:00.000Z'),
  ('16878865-be42-446a-861b-288af447cf46', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'U8RNXS', 'valido', 'Ricardo López', 'Talento Humano', '2026-11-19T18:21:00.000Z'),
  ('2fa22b96-8cfb-41e9-8671-80f9a69ae170', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'TLNZAW', 'valido', 'Carlos Castillo', 'Tecnología', '2026-11-19T18:22:00.000Z'),
  ('38b28eaa-3944-45f5-8f30-0ab1dfb0da43', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'W4REE2', 'valido', 'Rodrigo Rodríguez', 'Tecnología', '2026-11-19T18:23:00.000Z'),
  ('4e7e5e6f-212c-41df-8337-5d5e63fdab15', '23c96214-c63c-40be-8c54-2e61fbe29c50', '8JFPM7', 'valido', 'Pedro González', 'Tecnología', '2026-11-19T18:24:00.000Z'),
  ('a876df13-b153-4f3e-830d-a8a95cffa043', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'QLSYBJ', 'invalido', '', '', '2026-11-19T18:03:00.000Z'),
  ('79c90772-2946-4fd5-8b2e-105650c967ab', '23c96214-c63c-40be-8c54-2e61fbe29c50', 'HAJ278', 'invalido', '', '', '2026-11-19T18:02:00.000Z'),
  ('6e605bd0-c1b8-4b32-809a-e0ada2cfca6e', '23c96214-c63c-40be-8c54-2e61fbe29c50', '236S4Z', 'invalido', '', '', '2026-11-19T18:15:00.000Z'),
  ('f7abde43-8cc5-40b4-8427-20a861ece529', '71c9aad5-76de-46b4-8c74-5912afd91040', 'CXPZS3', 'valido', 'José Rojas', 'Producción', '2026-11-20T17:50:00.000Z'),
  ('3fc57153-8058-4cb4-83db-91256d3813f3', '71c9aad5-76de-46b4-8c74-5912afd91040', '95VVPB', 'valido', 'Lucía Romero', 'Producción', '2026-11-20T17:51:00.000Z'),
  ('f3ea9f63-f851-4707-8ea1-fc68cbc50ad7', '71c9aad5-76de-46b4-8c74-5912afd91040', '7SHAJQ', 'valido', 'Valentina Hernández', 'Mantenimiento', '2026-11-20T17:53:00.000Z'),
  ('8939f225-aa44-4f0c-8eed-6cb4bbfec00d', '71c9aad5-76de-46b4-8c74-5912afd91040', '2J7J3B', 'valido', 'José Rojas', 'Logística', '2026-11-20T17:55:00.000Z'),
  ('d6badd93-7c8b-449e-85eb-a7dcf3d0a2f7', '71c9aad5-76de-46b4-8c74-5912afd91040', 'T3H5G3', 'valido', 'Diego González', 'Logística', '2026-11-20T17:57:00.000Z'),
  ('743edad6-bbd4-4f3a-82a7-427c3e1f8695', '71c9aad5-76de-46b4-8c74-5912afd91040', 'K9PGNH', 'valido', 'Víctor Hernández', 'Logística', '2026-11-20T17:59:00.000Z'),
  ('62cf1bed-5fdf-4d20-8868-171aadc222b1', '71c9aad5-76de-46b4-8c74-5912afd91040', 'K9PGNH', 'repetido', 'Víctor Hernández', 'Logística', '2026-11-20T18:30:00.000Z'),
  ('8dd17b49-fb54-4183-849a-2df73bffeafe', '71c9aad5-76de-46b4-8c74-5912afd91040', 'BEA6G8', 'valido', 'Gabriela Castillo', 'Logística', '2026-11-20T18:01:00.000Z'),
  ('8fec3132-55ab-4d54-851c-6120427c44ec', '71c9aad5-76de-46b4-8c74-5912afd91040', 'JGAM8H', 'valido', 'José Gutiérrez', 'Logística', '2026-11-20T18:02:00.000Z'),
  ('d7823a5b-ee97-4f50-88cb-d710eb454433', '71c9aad5-76de-46b4-8c74-5912afd91040', '5BFF62', 'valido', 'Gabriela Morales', 'Logística', '2026-11-20T18:04:00.000Z'),
  ('02ca67ea-4082-42a5-84f2-b307319135e7', '71c9aad5-76de-46b4-8c74-5912afd91040', 'HJUP2F', 'valido', 'Manuel Silva', 'Administración', '2026-11-20T18:06:00.000Z'),
  ('62b8642e-18a1-412f-8872-cdcc953bf379', '71c9aad5-76de-46b4-8c74-5912afd91040', 'C5Q9QC', 'valido', 'Daniela Hernández', 'Administración', '2026-11-20T18:08:00.000Z'),
  ('4a395efd-f2e9-4c5e-8ca7-8d8859946a2c', '71c9aad5-76de-46b4-8c74-5912afd91040', 'XZEVU7', 'valido', 'Mariana Romero', 'Administración', '2026-11-20T18:10:00.000Z'),
  ('b3422137-7f83-47d3-836f-811263648bf5', '71c9aad5-76de-46b4-8c74-5912afd91040', 'QPVBKQ', 'valido', 'Fernando González', 'Administración', '2026-11-20T18:12:00.000Z'),
  ('e4925044-da68-47a9-8a49-13eb11818b0a', '71c9aad5-76de-46b4-8c74-5912afd91040', 'NTHWAA', 'valido', 'Ángel Rodríguez', 'Administración', '2026-11-20T18:13:00.000Z'),
  ('0d7ae3d9-ff9f-400f-8411-b5919be82a03', '71c9aad5-76de-46b4-8c74-5912afd91040', 'VSCYTJ', 'valido', 'Alejandro Morales', 'Ventas', '2026-11-20T18:15:00.000Z'),
  ('089c7dc0-ecfe-4d42-8f4a-aeabdc582b68', '71c9aad5-76de-46b4-8c74-5912afd91040', 'PCJ5E9', 'valido', 'Rosa Medina', 'Ventas', '2026-11-20T18:17:00.000Z'),
  ('d3c29455-403c-48f1-8935-f8d2fea7a50c', '71c9aad5-76de-46b4-8c74-5912afd91040', '3R46SF', 'valido', 'Andrea González', 'Ventas', '2026-11-20T18:19:00.000Z'),
  ('8a7aafa2-a5b7-4781-82d0-68043cec31b6', '71c9aad5-76de-46b4-8c74-5912afd91040', 'PCL46D', 'valido', 'Valentina Mendoza', 'Ventas', '2026-11-20T18:21:00.000Z'),
  ('0ebf2c8b-9bdc-4791-80a7-72816a014cb7', '71c9aad5-76de-46b4-8c74-5912afd91040', 'V8Q6GB', 'valido', 'Diego Rojas', 'Tecnología', '2026-11-20T18:23:00.000Z'),
  ('8e082cb1-59dd-4a31-8213-a087df9c9f52', '71c9aad5-76de-46b4-8c74-5912afd91040', 'FD97UA', 'invalido', '', '', '2026-11-20T18:04:00.000Z'),
  ('92e05039-9754-4f07-8141-6ea19c983711', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'GUFREX', 'valido', 'Carlos Castillo', 'Producción', '2026-11-27T11:50:00.000Z'),
  ('fe585c9c-01f2-4003-8606-eebeee02443c', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'HDRWX9', 'valido', 'Héctor Martínez', 'Producción', '2026-11-27T11:54:00.000Z'),
  ('67889e15-e800-49a5-85d8-bde070dc8c54', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'X9KBN8', 'valido', 'Pedro Suárez', 'Producción', '2026-11-27T11:58:00.000Z'),
  ('c39cc726-59bc-469c-8c35-0b6d7bd07392', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'LQ3ALH', 'valido', 'Valentina Hernández', 'Mantenimiento', '2026-11-27T12:03:00.000Z'),
  ('ab4f653b-fec9-4d57-8fac-07ab79d0c8fa', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'MQE66C', 'valido', 'Ángel Rodríguez', 'Administración', '2026-11-27T12:07:00.000Z'),
  ('cdf3859f-a022-4129-8fab-d16cbece5e03', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'LLRVJJ', 'valido', 'Andrea González', 'Ventas', '2026-11-27T12:11:00.000Z'),
  ('0bba6a76-b17d-4daa-8288-28b92804d590', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'JZ5WAT', 'valido', 'Gabriela Silva', 'Talento Humano', '2026-11-27T12:16:00.000Z'),
  ('1ad1ebe6-584a-4a48-8f87-cf73386b2572', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'SVM97L', 'valido', 'Carolina Gutiérrez', 'Tecnología', '2026-11-27T12:20:00.000Z'),
  ('3035c812-fe97-4a5a-8492-9c96eee4a9c3', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'EPXUXQ', 'invalido', '', '', '2026-11-27T12:10:00.000Z'),
  ('34246dbc-d7c3-4291-8344-c58eeded0b7f', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'YGBPNY', 'invalido', '', '', '2026-11-27T12:01:00.000Z'),
  ('4af63078-ddd5-436e-89b0-3ac6d6d8c98f', '1e446ed3-c621-4edb-87e0-3d54038770ab', 'VHAT5Q', 'invalido', '', '', '2026-11-27T12:17:00.000Z');
