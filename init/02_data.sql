USE colegiobd;
SET NAMES utf8mb4;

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
