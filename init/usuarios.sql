-- Tabla de usuarios para autenticacion (simple)
CREATE TABLE usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    correo VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    rol ENUM('ADMIN','DOCENTE','ESTUDIANTE','PERSONAL') DEFAULT 'ESTUDIANTE',
    estado ENUM('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Usuario admin por defecto (password: admin123) -> hash bcrypt generado previamente
INSERT INTO usuario (correo, password_hash, rol)
VALUES ('admin@colegio.local', '$2a$10$G7GmXk1L4i5u4yF9j2yK7e3s2rHk8t7H0y6y6n1w0zJwH6t5sGk2K', 'ADMIN');
