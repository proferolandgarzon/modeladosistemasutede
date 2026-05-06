-- =======================================================
-- SCRIPT DE DATOS DE PRUEBA (MOCK DATA) - SISTEMA UTEDE
-- =======================================================

-- 1. POBLAR CATÁLOGO DE ROLES
INSERT INTO ROLES (nombre_rol) VALUES 
('Estudiante'), 
('Profesor'), 
('Monitor'), 
('Infraestructura'), 
('Decanatura');

-- 2. POBLAR USUARIOS PRINCIPALES
-- Contraseñas simuladas (en producción irían encriptadas, ej. bcrypt)
INSERT INTO USUARIOS (id_rol, nombre_completo, correo, contrasena_hash) VALUES 
(1, 'Juan Pérez', 'juan.perez@utede.edu.co', 'hash123'),
(1, 'María Gómez', 'maria.gomez@utede.edu.co', 'hash123'),
(2, 'Carlos Ruiz', 'carlos.ruiz@utede.edu.co', 'hash123'),
(3, 'Ana López', 'ana.lopez@utede.edu.co', 'hash123'),
(4, 'Equipo Soporte', 'soporte@utede.edu.co', 'hash123');

-- 3. DISTRIBUIR USUARIOS EN SUS TABLAS ESPECÍFICAS
-- El ID debe coincidir con el autogenerado en la tabla USUARIOS
INSERT INTO ESTUDIANTES (id_usuario, matricula, programa) VALUES 
(1, 'EST-001', 'Ingeniería de Sistemas'),
(2, 'EST-002', 'Diseño Gráfico');

INSERT INTO PROFESORES (id_usuario, departamento) VALUES 
(3, 'Ciencias Básicas');

INSERT INTO MONITORES (id_usuario, id_turno) VALUES 
(4, 1); -- 1 = Turno Mañana

-- 4. CREAR RECURSOS (INVENTARIO BASE)
INSERT INTO RECURSOS (id_placa, marca, estado, tipo_recurso) VALUES 
('PC-001', 'Dell', 'Disponible', 'Equipo'),
('PC-002', 'HP', 'En Mantenimiento', 'Equipo'),
('LAB-101', 'Sin Marca', 'Disponible', 'Laboratorio');

-- 5. ASIGNAR DETALLES A LOS RECURSOS
INSERT INTO EQUIPOS_PORTATILES (id_recurso, modelo, sistema_operativo) VALUES 
(1, 'Latitude 3420', 'Windows 11'),
(2, 'ProBook 440', 'Windows 10');

INSERT INTO LABORATORIOS (id_recurso, capacidad, software, ubicacion) VALUES 
(3, 30, 'AutoCAD, Visual Studio, Matlab', 'Bloque A - Piso 1');

-- 6. CREAR RESERVAS (Una aprobada y una pendiente)
INSERT INTO RESERVAS (id_usuario_solicita, id_recurso, id_monitor_aprueba, fecha_inicio, fecha_fin, estado, proposito) VALUES 
(1, 1, 4, '2026-04-10 08:00:00', '2026-04-10 12:00:00', 'Aprobada', 'Clase de Programación'),
(3, 3, NULL, '2026-04-11 14:00:00', '2026-04-11 16:00:00', 'Pendiente', 'Práctica de Laboratorio Física');

-- 7. CREAR UN PRÉSTAMO (Materialización de la reserva 1)
INSERT INTO PRESTAMOS (id_reserva, id_monitor_entrega, hora_entrega, hora_devolucion, estado_recepcion) VALUES 
(1, 4, '2026-04-10 07:55:00', '2026-04-10 13:30:00', 'Con Daños'); 
-- Nota: La devolvió a la 1:30 PM (tarde) y con daños.

-- 8. REPORTAR NOVEDAD (El daño del préstamo 1)
INSERT INTO NOVEDADES (id_recurso, id_usuario_reporta, id_prestamo, fecha_reporte, descripcion, gravedad, estado) VALUES 
(1, 4, 1, '2026-04-10 13:35:00', 'El estudiante entregó el equipo con la pantalla rayada.', 'Alta', 'Reportada');

-- 9. APLICAR SANCIÓN (Por entregar tarde el préstamo 1)
INSERT INTO SANCIONES (id_usuario_estudiante, id_prestamo, fecha_inicio, fecha_fin, motivo, estado) VALUES 
(1, 1, '2026-04-10 14:00:00', '2026-04-13 14:00:00', 'Entrega fuera del horario establecido (1.5 horas de retraso)', 'Activa');