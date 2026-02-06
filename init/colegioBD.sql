DROP DATABASE IF EXISTS colegiobd;
CREATE DATABASE colegiobd;
USE colegiobd;
CREATE TABLE pais(
	id_pais INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    prefijo VARCHAR(5) NOT NULL
);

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
);

CREATE TABLE estudiante (
    id_estudiante INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    id_pais INT NOT NULL,
    codigo_estudiante VARCHAR(20) UNIQUE,
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_persona) REFERENCES persona(id_persona),
	FOREIGN KEY (id_pais) REFERENCES pais(id_pais)
);

CREATE TABLE docente (
    id_docente INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    especialidad VARCHAR(100),
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_persona) REFERENCES persona(id_persona)
);

CREATE TABLE administrativo (
    id_administrativo INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    cargo VARCHAR(100),
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_persona) REFERENCES persona(id_persona)
);

CREATE TABLE directivo (
    id_directivo INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    cargo VARCHAR(100),
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_persona) REFERENCES persona(id_persona)
);


CREATE TABLE nivel (
    id_nivel INT AUTO_INCREMENT PRIMARY KEY,
    nombre ENUM('PRIMARIA','SECUNDARIA'),
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO'
);

CREATE TABLE grado (
    id_grado INT AUTO_INCREMENT PRIMARY KEY,
    id_nivel INT NOT NULL,
    nombre VARCHAR(20), 
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_nivel) REFERENCES nivel(id_nivel)
);

CREATE TABLE plan_curricular (
    id_plan INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    id_nivel INT,
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_nivel) REFERENCES nivel(id_nivel)
);


CREATE TABLE curso (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    id_plan INT,
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_plan) REFERENCES plan_curricular(id_plan)
);

CREATE TABLE criterio_evaluacion (
    id_criterio INT AUTO_INCREMENT PRIMARY KEY,
    id_curso INT,
    nombre VARCHAR(100),
    peso DECIMAL(5,2),
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_curso) REFERENCES curso(id_curso)
);


CREATE TABLE periodo_academico (
    id_periodo INT AUTO_INCREMENT PRIMARY KEY,
    anio INT NOT NULL,
    fecha_inicio DATE,
    fecha_fin DATE,
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO'
);

CREATE TABLE ambiente (
    id_ambiente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    capacidad INT,
    tipo ENUM('AULA', 'LABORATORIO'),
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO'
);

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
);

CREATE TABLE matricula (
    id_matricula INT AUTO_INCREMENT PRIMARY KEY,
    id_estudiante INT,
    id_periodo INT,
    fecha DATE,
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_estudiante) REFERENCES estudiante(id_estudiante),
    FOREIGN KEY (id_periodo) REFERENCES periodo_academico(id_periodo)
);

CREATE TABLE matricula_detalle (
    id_matricula_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_matricula INT,
    id_programacion INT,
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_matricula) REFERENCES matricula(id_matricula),
    FOREIGN KEY (id_programacion) REFERENCES programacion_curso(id_programacion)
);

CREATE TABLE nota (
    id_nota INT AUTO_INCREMENT PRIMARY KEY,
    id_matricula_detalle INT,
    id_criterio INT,
    calificacion DECIMAL(5,2),
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (id_matricula_detalle) REFERENCES matricula_detalle(id_matricula_detalle),
    FOREIGN KEY (id_criterio) REFERENCES criterio_evaluacion(id_criterio)
);


INSERT INTO pais (nombre, prefijo) VALUES
('Perú', '+51'),
('Argentina', '+54'),
('Brasil', '+55'),
('Chile', '+56'),
('Colombia', '+57'),
('Ecuador', '+593'),
('Bolivia', '+591'),
('Paraguay', '+595'),
('Uruguay', '+598'),
('Venezuela', '+58'),
('México', '+52'),
('Estados Unidos', '+1'),
('Canadá', '+1'),
('España', '+34'),
('Portugal', '+351'),
('Francia', '+33'),
('Alemania', '+49'),
('Italia', '+39'),
('Reino Unido', '+44'),
('Irlanda', '+353'),
('Países Bajos', '+31'),
('Bélgica', '+32'),
('Suiza', '+41'),
('Austria', '+43'),
('Suecia', '+46'),
('Noruega', '+47'),
('Dinamarca', '+45'),
('Finlandia', '+358'),
('Polonia', '+48'),
('República Checa', '+420'),
('Hungría', '+36'),
('Rumania', '+40'),
('Grecia', '+30'),
('Turquía', '+90'),
('Rusia', '+7'),
('China', '+86'),
('Japón', '+81'),
('Corea del Sur', '+82'),
('India', '+91'),
('Pakistán', '+92'),
('Australia', '+61'),
('Nueva Zelanda', '+64'),
('Sudáfrica', '+27'),
('Egipto', '+20'),
('Marruecos', '+212'),
('Nigeria', '+234'),
('Kenia', '+254'),
('Arabia Saudita', '+966'),
('Emiratos Árabes Unidos', '+971');



INSERT INTO persona (dni, nombres, apellidos, fecha_nacimiento, sexo, direccion, telefono, correo)
VALUES
('12345678','Juan','Pérez Gómez','2005-04-10','M','Av. Lima 123','999111222','juan.perez@mail.com'),
('87654321','María','López Díaz','2006-08-15','F','Jr. Sol 456','988777666','maria.lopez@mail.com'),
('11223344','Carlos','Ramírez Torres','1980-02-20','M','Av. Grau 789','977444333','carlos.ramirez@mail.com'),
('55667788','Ana','Fernández Ruiz','1975-11-05','F','Calle Norte 321','966555444','ana.fernandez@mail.com'),
('99887766','Luis','Gómez Rojas','1970-01-30','M','Av. Sur 654','955222111','luis.gomez@mail.com');


INSERT INTO estudiante (id_persona, id_pais, codigo_estudiante)
VALUES
(1, 1, 'EST-001'),
(2, 1, 'EST-002');

INSERT INTO docente (id_persona, especialidad)
VALUES
(3,'Matemática'),
(4,'Comunicación');

INSERT INTO administrativo (id_persona, cargo)
VALUES
(5,'Secretario Académico');

INSERT INTO directivo (id_persona, cargo)
VALUES
(4,'Director General');

INSERT INTO nivel (nombre)
VALUES
('PRIMARIA'),
('SECUNDARIA');


INSERT INTO grado (id_nivel, nombre)
VALUES
(1,'Quinto'),
(2,'Primero');


INSERT INTO plan_curricular (nombre, id_nivel)
VALUES
('Plan Primaria 2024',1),
('Plan Secundaria 2024',2);

INSERT INTO curso (nombre, id_plan)
VALUES
('Matemática',1),
('Comunicación',1),
('Álgebra',2);

INSERT INTO criterio_evaluacion (id_curso, nombre, peso)
VALUES
(1,'Examen Parcial',40),
(1,'Examen Final',60),
(2,'Prácticas',50),
(2,'Evaluación Oral',50);

INSERT INTO periodo_academico (anio, fecha_inicio, fecha_fin)
VALUES
(2024,'2024-03-01','2024-12-20');


INSERT INTO ambiente (nombre, capacidad, tipo)
VALUES
('Aula 101',30,'AULA'),
('Laboratorio Cómputo',25,'LABORATORIO');


INSERT INTO programacion_curso (id_curso, id_docente, id_grado, id_periodo, id_ambiente)
VALUES
(1,1,1,1,1),
(2,2,1,1,1);


INSERT INTO matricula (id_estudiante, id_periodo, fecha)
VALUES
(1,1,'2024-03-05'),
(2,1,'2024-03-05');


INSERT INTO matricula_detalle (id_matricula, id_programacion)
VALUES
(1,1),
(1,2),
(2,1);

INSERT INTO nota (id_matricula_detalle, id_criterio, calificacion)
VALUES
(1,1,15.5),
(1,2,17.0),
(2,3,16.0),
(3,1,14.0);

-- PROCEDIMIENTOS ALMACENADOS PARA CRUD DE ESTUDIANTE

-- Procedimiento para registrar un nuevo estudiante
DELIMITER $$
CREATE PROCEDURE sp_registrar_estudiante(
    IN p_dni VARCHAR(8),
    IN p_nombres VARCHAR(100),
    IN p_apellidos VARCHAR(100),
    IN p_fecha_nacimiento DATE,
    IN p_sexo CHAR(1),
    IN p_direccion VARCHAR(150),
    IN p_telefono VARCHAR(20),
    IN p_correo VARCHAR(100),
    IN p_id_pais INT,
    IN p_codigo_estudiante VARCHAR(20)
)
BEGIN
    DECLARE id_persona_new INT;
    
    INSERT INTO persona (dni, nombres, apellidos, fecha_nacimiento, sexo, direccion, telefono, correo, estado)
    VALUES (p_dni, p_nombres, p_apellidos, p_fecha_nacimiento, p_sexo, p_direccion, p_telefono, p_correo, 'ACTIVO');
    
    SET id_persona_new = LAST_INSERT_ID();
    
    INSERT INTO estudiante (id_persona, id_pais, codigo_estudiante, estado)
    VALUES (id_persona_new, p_id_pais, p_codigo_estudiante, 'ACTIVO');
END$$
DELIMITER ;

-- Procedimiento para listar todos los estudiantes activos
DELIMITER $$
CREATE PROCEDURE sp_listar_estudiantes()
BEGIN
    SELECT 
        e.id_estudiante,
        e.codigo_estudiante,
        p.dni,
        p.nombres,
        p.apellidos,
        p.fecha_nacimiento,
        p.sexo,
        p.direccion,
        p.telefono,
        p.correo,
        pa.nombre AS pais,
        e.estado
    FROM estudiante e
    INNER JOIN persona p ON e.id_persona = p.id_persona
    INNER JOIN pais pa ON e.id_pais = pa.id_pais
    WHERE e.estado = 'ACTIVO'
    ORDER BY p.apellidos, p.nombres;
END$$
DELIMITER ;

-- Procedimiento para obtener un estudiante por ID
DELIMITER $$
CREATE PROCEDURE sp_obtener_estudiante(
    IN p_id_estudiante INT
)
BEGIN
    SELECT 
        e.id_estudiante,
        e.codigo_estudiante,
        p.id_persona,
        p.dni,
        p.nombres,
        p.apellidos,
        p.fecha_nacimiento,
        p.sexo,
        p.direccion,
        p.telefono,
        p.correo,
        e.id_pais,
        pa.nombre AS pais,
        e.estado
    FROM estudiante e
    INNER JOIN persona p ON e.id_persona = p.id_persona
    INNER JOIN pais pa ON e.id_pais = pa.id_pais
    WHERE e.id_estudiante = p_id_estudiante;
END$$
DELIMITER ;

-- Procedimiento para actualizar un estudiante
DELIMITER $$
CREATE PROCEDURE sp_actualizar_estudiante(
    IN p_id_estudiante INT,
    IN p_dni VARCHAR(8),
    IN p_nombres VARCHAR(100),
    IN p_apellidos VARCHAR(100),
    IN p_fecha_nacimiento DATE,
    IN p_sexo CHAR(1),
    IN p_direccion VARCHAR(150),
    IN p_telefono VARCHAR(20),
    IN p_correo VARCHAR(100),
    IN p_id_pais INT,
    IN p_codigo_estudiante VARCHAR(20)
)
BEGIN
    DECLARE id_persona INT;
    
    SELECT id_persona INTO id_persona FROM estudiante WHERE id_estudiante = p_id_estudiante;
    
    UPDATE persona SET
        dni = p_dni,
        nombres = p_nombres,
        apellidos = p_apellidos,
        fecha_nacimiento = p_fecha_nacimiento,
        sexo = p_sexo,
        direccion = p_direccion,
        telefono = p_telefono,
        correo = p_correo
    WHERE id_persona = id_persona;
    
    UPDATE estudiante SET
        id_pais = p_id_pais,
        codigo_estudiante = p_codigo_estudiante
    WHERE id_estudiante = p_id_estudiante;
END$$
DELIMITER ;

-- Procedimiento para eliminar lógicamente un estudiante
DELIMITER $$
CREATE PROCEDURE sp_eliminar_estudiante(
    IN p_id_estudiante INT
)
BEGIN
    UPDATE estudiante SET estado = 'INACTIVO' WHERE id_estudiante = p_id_estudiante;
    
    UPDATE persona SET estado = 'INACTIVO' 
    WHERE id_persona = (SELECT id_persona FROM estudiante WHERE id_estudiante = p_id_estudiante);
END$$
DELIMITER ;