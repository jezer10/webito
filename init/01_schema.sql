DROP DATABASE IF EXISTS colegiobd;
CREATE DATABASE colegiobd CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE colegiobd;
CREATE TABLE pais(
	id_pais INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    prefijo VARCHAR(5) NOT NULL
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE persona (
    id_persona INT AUTO_INCREMENT PRIMARY KEY,
    dni VARCHAR(8) UNIQUE NOT NULL,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE,
    sexo CHAR(1),
    direccion VARCHAR(150),
    telefono VARCHAR(20),
    correo VARCHAR(100),
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO'
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE estudiante (
    id_estudiante INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    id_pais INT NOT NULL,
    codigo_estudiante VARCHAR(20) UNIQUE,
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_persona) REFERENCES persona(id_persona),
	FOREIGN KEY (id_pais) REFERENCES pais(id_pais)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE docente (
    id_docente INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    especialidad VARCHAR(100),
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_persona) REFERENCES persona(id_persona)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE administrativo (
    id_administrativo INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    cargo VARCHAR(100),
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_persona) REFERENCES persona(id_persona)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE directivo (
    id_directivo INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    cargo VARCHAR(100),
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_persona) REFERENCES persona(id_persona)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE nivel (
    id_nivel INT AUTO_INCREMENT PRIMARY KEY,
    nombre ENUM('PRIMARIA','SECUNDARIA'),
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO'
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE grado (
    id_grado INT AUTO_INCREMENT PRIMARY KEY,
    id_nivel INT NOT NULL,
    nombre VARCHAR(20), 
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_nivel) REFERENCES nivel(id_nivel)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE plan_curricular (
    id_plan INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    id_nivel INT,
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_nivel) REFERENCES nivel(id_nivel)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE curso (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    id_plan INT,
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_plan) REFERENCES plan_curricular(id_plan)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE criterio_evaluacion (
    id_criterio INT AUTO_INCREMENT PRIMARY KEY,
    id_curso INT,
    nombre VARCHAR(100),
    peso DECIMAL(5,2),
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_curso) REFERENCES curso(id_curso)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE periodo_academico (
    id_periodo INT AUTO_INCREMENT PRIMARY KEY,
    anio INT NOT NULL,
    fecha_inicio DATE,
    fecha_fin DATE,
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO'
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE ambiente (
    id_ambiente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    capacidad INT,
    tipo ENUM('AULA', 'LABORATORIO'),
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO'
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE programacion_curso (
    id_programacion INT AUTO_INCREMENT PRIMARY KEY,
    id_curso INT,
    id_docente INT,
    id_grado INT,
    id_periodo INT,
    id_ambiente INT,
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_curso) REFERENCES curso(id_curso),
    FOREIGN KEY (id_docente) REFERENCES docente(id_docente),
    FOREIGN KEY (id_grado) REFERENCES grado(id_grado),
    FOREIGN KEY (id_periodo) REFERENCES periodo_academico(id_periodo),
    FOREIGN KEY (id_ambiente) REFERENCES ambiente(id_ambiente)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE matricula (
    id_matricula INT AUTO_INCREMENT PRIMARY KEY,
    id_estudiante INT,
    id_periodo INT,
    fecha DATE,
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_estudiante) REFERENCES estudiante(id_estudiante),
    FOREIGN KEY (id_periodo) REFERENCES periodo_academico(id_periodo)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE matricula_detalle (
    id_matricula_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_matricula INT,
    id_programacion INT,
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_matricula) REFERENCES matricula(id_matricula),
    FOREIGN KEY (id_programacion) REFERENCES programacion_curso(id_programacion)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE nota (
    id_nota INT AUTO_INCREMENT PRIMARY KEY,
    id_matricula_detalle INT,
    id_criterio INT,
    calificacion DECIMAL(5,2),
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_matricula_detalle) REFERENCES matricula_detalle(id_matricula_detalle),
    FOREIGN KEY (id_criterio) REFERENCES criterio_evaluacion(id_criterio)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

