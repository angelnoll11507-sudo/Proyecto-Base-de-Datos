-- Morales Montes Emmanuel
-- Proyecto: Blog (consultas clave)
USE blog;

-- 1. Lista de posts con su autor y categoría (JOIN)
SELECT p.id, p.titulo, u.nombre AS autor, c.nombre AS categoria, p.fecha
FROM posts p
JOIN usuarios u ON p.usuario_id = u.id
JOIN categorias c ON p.categoria_id = c.id
ORDER BY p.fecha DESC;

-- 2. Cantidad de posts por categoría (LEFT JOIN + GROUP BY)
SELECT c.nombre AS categoria, COUNT(p.id) AS total_posts
FROM categorias c
LEFT JOIN posts p ON p.categoria_id = c.id
GROUP BY c.id, c.nombre
ORDER BY total_posts DESC;

-- 3. Cantidad de likes por post, de mayor a menor
SELECT p.titulo, COUNT(l.id) AS total_likes
FROM posts p
LEFT JOIN likes l ON l.post_id = p.id
GROUP BY p.id, p.titulo
ORDER BY total_likes DESC;

-- 4. Posts con más likes que el promedio (subconsulta)
SELECT p.titulo, COUNT(l.id) AS total_likes
FROM posts p
JOIN likes l ON l.post_id = p.id
GROUP BY p.id, p.titulo
HAVING COUNT(l.id) > (
  SELECT COUNT(*) / (SELECT COUNT(*) FROM posts) FROM likes
);

-- 5. Usuarios que no han publicado ningún post
SELECT u.nombre, u.correo
FROM usuarios u
LEFT JOIN posts p ON p.usuario_id = u.id
WHERE p.id IS NULL;

-- 6. Posts que no tienen ningún like (NOT EXISTS)
SELECT p.titulo
FROM posts p
WHERE NOT EXISTS (SELECT 1 FROM likes l WHERE l.post_id = p.id);

-- 7. Comentarios de un post con el nombre de quien comentó
SELECT p.titulo, u.nombre AS comentarista, c.texto, c.fecha
FROM comentarios c
JOIN posts p ON c.post_id = p.id
JOIN usuarios u ON c.usuario_id = u.id
WHERE p.id = 1
ORDER BY c.fecha;

-- 8. Cantidad de comentarios escritos por cada usuario
SELECT u.nombre, COUNT(c.id) AS total_comentarios
FROM usuarios u
LEFT JOIN comentarios c ON c.usuario_id = u.id
GROUP BY u.id, u.nombre
ORDER BY total_comentarios DESC;

-- 9. Autores con más de un post publicado (HAVING)
SELECT u.nombre, COUNT(p.id) AS total_posts
FROM usuarios u
JOIN posts p ON p.usuario_id = u.id
GROUP BY u.id, u.nombre
HAVING COUNT(p.id) > 1;

-- 10. Búsqueda de posts por palabra en el título (LIKE)
SELECT p.id, p.titulo, p.fecha
FROM posts p
WHERE p.titulo LIKE '%Docker%' OR p.titulo LIKE '%Git%';