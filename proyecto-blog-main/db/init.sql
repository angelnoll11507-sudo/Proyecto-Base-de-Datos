SET NAMES utf8mb4;
-- Morales Montes Emmanuel
-- Proyecto: Blog (base de datos)

USE blog;

CREATE TABLE usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(80) NOT NULL,
  correo VARCHAR(120) NOT NULL UNIQUE,
  fecha_registro DATE NOT NULL
);

CREATE TABLE categorias (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE posts (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titulo VARCHAR(150) NOT NULL,
  contenido TEXT NOT NULL,
  fecha DATETIME NOT NULL,
  usuario_id INT NOT NULL,
  categoria_id INT NOT NULL,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
  FOREIGN KEY (categoria_id) REFERENCES categorias(id)
);

CREATE TABLE comentarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  texto VARCHAR(500) NOT NULL,
  fecha DATETIME NOT NULL,
  post_id INT NOT NULL,
  usuario_id INT NOT NULL,
  FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

CREATE TABLE likes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  post_id INT NOT NULL,
  usuario_id INT NOT NULL,
  UNIQUE (post_id, usuario_id),
  FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

INSERT INTO usuarios (nombre, correo, fecha_registro) VALUES
('Ana López', 'ana@mail.com', '2026-01-10'),
('Luis Pérez', 'luis@mail.com', '2026-02-15'),
('María Cruz', 'maria@mail.com', '2026-03-05'),
('Carlos Ruiz', 'carlos@mail.com', '2026-04-20'),
('Sofía Díaz', 'sofia@mail.com', '2026-05-12');

INSERT INTO categorias (nombre) VALUES
('Tecnología'), ('Viajes'), ('Cocina'), ('Deportes');

INSERT INTO posts (titulo, contenido, fecha, usuario_id, categoria_id) VALUES
('Introducción a Docker', 'Docker permite empaquetar aplicaciones...', '2026-06-01 10:00:00', 1, 1),
('Qué es una base de datos', 'Una base de datos organiza información...', '2026-06-05 12:30:00', 1, 1),
('Mi viaje a Oaxaca', 'Visité Monte Albán y Hierve el Agua...', '2026-07-10 09:15:00', 2, 2),
('Receta de mole', 'El mole se prepara con muchos ingredientes...', '2026-08-02 18:00:00', 3, 3),
('Consejos para correr', 'Empieza con distancias cortas...', '2026-09-14 07:45:00', 4, 4),
('Git para principiantes', 'Git es un sistema de control de versiones...', '2026-10-20 16:20:00', 2, 1);

INSERT INTO comentarios (texto, fecha, post_id, usuario_id) VALUES
('Muy útil, gracias', '2026-06-02 11:00:00', 1, 2),
('Me ayudó mucho', '2026-06-03 09:30:00', 1, 3),
('Quiero visitar Oaxaca', '2026-07-11 14:00:00', 3, 4),
('Se ve delicioso', '2026-08-03 20:10:00', 4, 5),
('Buen resumen', '2026-06-06 08:00:00', 2, 5),
('Lo voy a probar', '2026-09-15 10:00:00', 5, 1),
('Excelente explicación', '2026-10-21 12:00:00', 6, 1);

INSERT INTO likes (post_id, usuario_id) VALUES
(1, 2), (1, 3), (1, 4), (2, 3), (3, 1), (3, 5), (4, 1), (6, 3), (6, 4), (6, 5);