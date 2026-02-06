-- Stored Procedures para la base de datos colegioBD
-- Procedimientos almacenados para CRUD de Estudiantes

USE colegiobd;

-- ===== PROCEDIMIENTOS ALMACENADOS PARA CRUD DE ESTUDIANTE =====

-- 1. Procedimiento para registrar un nuevo estudiante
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
    
    -- Insertar nueva persona
    INSERT INTO persona (dni, nombres, apellidos, fecha_nacimiento, sexo, direccion, telefono, correo, estado)
    VALUES (p_dni, p_nombres, p_apellidos, p_fecha_nacimiento, p_sexo, p_direccion, p_telefono, p_correo, 'ACTIVO');
    
    -- Obtener el ID de la persona recién insertada
    SET id_persona_new = LAST_INSERT_ID();
    
    -- Insertar el estudiante
    INSERT INTO estudiante (id_persona, id_pais, codigo_estudiante, estado)
    VALUES (id_persona_new, p_id_pais, p_codigo_estudiante, 'ACTIVO');
END$$
DELIMITER ;

-- 2. Procedimiento para listar todos los estudiantes activos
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

-- 3. Procedimiento para obtener un estudiante por ID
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

-- 4. Procedimiento para actualizar un estudiante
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
    
    -- Obtener el ID de la persona asociada al estudiante
    SELECT id_persona INTO id_persona FROM estudiante WHERE id_estudiante = p_id_estudiante;
    
    -- Actualizar datos de la persona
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
    
    -- Actualizar datos del estudiante
    UPDATE estudiante SET
        id_pais = p_id_pais,
        codigo_estudiante = p_codigo_estudiante
    WHERE id_estudiante = p_id_estudiante;
END$$
DELIMITER ;

-- 5. Procedimiento para eliminar lógicamente un estudiante
DELIMITER $$
CREATE PROCEDURE sp_eliminar_estudiante(
    IN p_id_estudiante INT
)
BEGIN
    -- Cambiar estado del estudiante a INACTIVO
    UPDATE estudiante SET estado = 'INACTIVO' WHERE id_estudiante = p_id_estudiante;
    
    -- Cambiar estado de la persona asociada a INACTIVO
    UPDATE persona SET estado = 'INACTIVO' 
    WHERE id_persona = (SELECT id_persona FROM estudiante WHERE id_estudiante = p_id_estudiante);
END$$
DELIMITER ;
