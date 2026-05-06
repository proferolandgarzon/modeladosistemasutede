-- =======================================================
-- SCRIPT DE CREACIÓN DE BASE DE DATOS - SISTEMA UTEDE
-- =======================================================

-- 1. TABLAS DE CATÁLOGO Y USUARIOS
-- -------------------------------------------------------

CREATE TABLE ROLES (
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre_rol VARCHAR(50) NOT NULL
);

CREATE TABLE USUARIOS (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    id_rol INT NOT NULL,
    nombre_completo VARCHAR(150) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    contrasena_hash VARCHAR(255) NOT NULL,
    FOREIGN KEY (id_rol) REFERENCES ROLES(id_rol)
);

CREATE TABLE ESTUDIANTES (
    id_usuario INT PRIMARY KEY,
    matricula VARCHAR(50) NOT NULL UNIQUE,
    programa VARCHAR(100) NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES USUARIOS(id_usuario) ON DELETE CASCADE
);

CREATE TABLE PROFESORES (
    id_usuario INT PRIMARY KEY,
    departamento VARCHAR(100) NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES USUARIOS(id_usuario) ON DELETE CASCADE
);

CREATE TABLE MONITORES (
    id_usuario INT PRIMARY KEY,
    id_turno INT NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES USUARIOS(id_usuario) ON DELETE CASCADE
);

-- 2. TABLAS DE INVENTARIO Y RECURSOS
-- -------------------------------------------------------

CREATE TABLE RECURSOS (
    id_recurso INT AUTO_INCREMENT PRIMARY KEY,
    id_placa VARCHAR(50) NOT NULL UNIQUE,
    marca VARCHAR(100) NOT NULL,
    estado VARCHAR(50) NOT NULL, -- Ej: 'Disponible', 'En Mantenimiento'
    tipo_recurso VARCHAR(50) NOT NULL -- Ej: 'Equipo', 'Laboratorio'
);

CREATE TABLE EQUIPOS_PORTATILES (
    id_recurso INT PRIMARY KEY,
    modelo VARCHAR(100) NOT NULL,
    sistema_operativo VARCHAR(50) NOT NULL,
    FOREIGN KEY (id_recurso) REFERENCES RECURSOS(id_recurso) ON DELETE CASCADE
);

CREATE TABLE LABORATORIOS (
    id_recurso INT PRIMARY KEY,
    capacidad INT NOT NULL,
    software VARCHAR(255),
    ubicacion VARCHAR(100) NOT NULL,
    FOREIGN KEY (id_recurso) REFERENCES RECURSOS(id_recurso) ON DELETE CASCADE
);

-- 3. TABLAS TRANSACCIONALES (CORE DEL NEGOCIO)
-- -------------------------------------------------------

CREATE TABLE RESERVAS (
    id_reserva INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario_solicita INT NOT NULL,
    id_recurso INT NOT NULL,
    id_monitor_aprueba INT, -- Puede ser NULL hasta que se apruebe
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NOT NULL,
    estado VARCHAR(50) NOT NULL DEFAULT 'Pendiente', -- Ej: 'Pendiente', 'Aprobada', 'Rechazada'
    proposito VARCHAR(255) NOT NULL,
    FOREIGN KEY (id_usuario_solicita) REFERENCES USUARIOS(id_usuario),
    FOREIGN KEY (id_recurso) REFERENCES RECURSOS(id_recurso),
    FOREIGN KEY (id_monitor_aprueba) REFERENCES MONITORES(id_usuario)
);

CREATE TABLE PRESTAMOS (
    id_prestamo INT AUTO_INCREMENT PRIMARY KEY,
    id_reserva INT NOT NULL UNIQUE,
    id_monitor_entrega INT NOT NULL,
    hora_entrega DATETIME NOT NULL,
    hora_devolucion DATETIME, -- Es NULL hasta que el recurso sea devuelto
    estado_recepcion VARCHAR(50), -- Ej: 'Optimo', 'Con Daños'
    FOREIGN KEY (id_reserva) REFERENCES RESERVAS(id_reserva),
    FOREIGN KEY (id_monitor_entrega) REFERENCES MONITORES(id_usuario)
);

-- 4. TABLAS DE SEGUIMIENTO Y CONTROL
-- -------------------------------------------------------

CREATE TABLE NOVEDADES (
    id_novedad INT AUTO_INCREMENT PRIMARY KEY,
    id_recurso INT NOT NULL,
    id_usuario_reporta INT NOT NULL,
    id_prestamo INT, -- Puede ser NULL si la novedad no ocurre durante un préstamo específico
    fecha_reporte DATETIME NOT NULL,
    descripcion TEXT NOT NULL,
    gravedad VARCHAR(50) NOT NULL, -- Ej: 'Baja', 'Media', 'Alta'
    estado VARCHAR(50) NOT NULL DEFAULT 'Reportada', -- Ej: 'Reportada', 'En Reparacion', 'Solucionada'
    FOREIGN KEY (id_recurso) REFERENCES RECURSOS(id_recurso),
    FOREIGN KEY (id_usuario_reporta) REFERENCES USUARIOS(id_usuario),
    FOREIGN KEY (id_prestamo) REFERENCES PRESTAMOS(id_prestamo)
);

CREATE TABLE SANCIONES (
    id_sancion INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario_estudiante INT NOT NULL,
    id_prestamo INT NOT NULL,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NOT NULL,
    motivo VARCHAR(255) NOT NULL,
    estado VARCHAR(50) NOT NULL DEFAULT 'Activa', -- Ej: 'Activa', 'Levantada'
    FOREIGN KEY (id_usuario_estudiante) REFERENCES ESTUDIANTES(id_usuario),
    FOREIGN KEY (id_prestamo) REFERENCES PRESTAMOS(id_prestamo)
);