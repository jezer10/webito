USE colegiobd;
SET NAMES utf8mb4;

-- Tabla de usuarios para autenticacion (simple)
CREATE TABLE usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    correo VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    rol ENUM('ADMIN','DOCENTE','ESTUDIANTE','PERSONAL') DEFAULT 'ESTUDIANTE',
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Usuario admin por defecto (password: admin123) -> texto plano (no recomendado)
INSERT INTO usuario (correo, password_hash, rol)
VALUES ('admin@colegio.local', 'admin123', 'ADMIN');
