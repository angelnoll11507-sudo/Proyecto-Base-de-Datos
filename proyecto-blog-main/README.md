# Proyecto Blog: Base de datos y API

**Autor:** Morales Montes Emmanuel
**Materia:** Bases de datos, Universidad Tecnológica de la Mixteca

## Descripción
Base de datos relacional para un blog (usuarios, categorías, posts, comentarios y likes) con una API REST en PHP que implementa el CRUD de posts. Todo corre en contenedores con Docker Compose.

## Tecnologías
MySQL 8, PHP 8.2 + Apache, phpMyAdmin, Docker Compose.

## Estructura
```
proyecto-blog/
├── docker-compose.yml
├── api/
│   ├── Dockerfile
│   ├── conexion.php
│   └── posts.php
└── db/
    ├── init.sql        (tablas y datos de prueba)
    └── consultas.sql   (10 consultas)
```

## Cómo ejecutarlo
```bash
git clone https://github.com/Immkant2007-star/proyecto-blog.git
cd proyecto-blog
docker compose up -d --build
```
- phpMyAdmin: http://localhost:8081 (usuario `root`, contraseña `root`)
- API: http://localhost:8001/posts.php

## Modelo Entidad-Relación
```mermaid
erDiagram
    USUARIOS ||--o{ POSTS : escribe
    CATEGORIAS ||--o{ POSTS : clasifica
    POSTS ||--o{ COMENTARIOS : recibe
    USUARIOS ||--o{ COMENTARIOS : escribe
    POSTS ||--o{ LIKES : recibe
    USUARIOS ||--o{ LIKES : da

    USUARIOS {
        int id PK
        varchar nombre
        varchar correo
        date fecha_registro
    }
    CATEGORIAS {
        int id PK
        varchar nombre
    }
    POSTS {
        int id PK
        varchar titulo
        text contenido
        datetime fecha
        int usuario_id FK
        int categoria_id FK
    }
    COMENTARIOS {
        int id PK
        varchar texto
        datetime fecha
        int post_id FK
        int usuario_id FK
    }
    LIKES {
        int id PK
        int post_id FK
        int usuario_id FK
    }
```

## API (CRUD de posts)
| Método | Ruta | Acción |
|---|---|---|
| GET | `/posts.php` | Lista todos los posts |
| GET | `/posts.php?id=1` | Obtiene un post |
| POST | `/posts.php` | Crea un post (JSON) |
| PUT | `/posts.php?id=1` | Actualiza un post (JSON) |
| DELETE | `/posts.php?id=1` | Elimina un post |

## Consultas (`db/consultas.sql`)
1. **Posts con autor y categoría:** `JOIN` de tres tablas para mostrar cada post con quien lo escribió y su categoría.
2. **Posts por categoría:** `LEFT JOIN` y `GROUP BY` para contar posts por categoría, incluyendo las que tienen cero.
3. **Likes por post:** cuenta los likes de cada post y ordena de mayor a menor.
4. **Posts con likes arriba del promedio:** `HAVING` con una subconsulta que calcula el promedio de likes por post.
5. **Usuarios sin posts:** `LEFT JOIN` con `WHERE p.id IS NULL` para encontrar usuarios que no han publicado.
6. **Posts sin likes:** `NOT EXISTS` para encontrar posts que nadie ha marcado con like.
7. **Comentarios de un post:** `JOIN` para mostrar el texto de cada comentario y quién lo escribió.
8. **Comentarios por usuario:** cuenta los comentarios de cada usuario, incluso de los que no han comentado.
9. **Autores con más de un post:** `GROUP BY` con `HAVING COUNT > 1`.
10. **Búsqueda por palabra en el título:** `LIKE` con comodines `%`.
## Definición de tipos de cada tabla

### usuarios
| Campo | Tipo | Restricciones |
|---|---|---|
| id | INT | PK, AUTO_INCREMENT |
| nombre | VARCHAR(80) | NOT NULL |
| correo | VARCHAR(120) | NOT NULL, UNIQUE |
| fecha_registro | DATE | NOT NULL |

### categorias
| Campo | Tipo | Restricciones |
|---|---|---|
| id | INT | PK, AUTO_INCREMENT |
| nombre | VARCHAR(60) | NOT NULL, UNIQUE |

### posts
| Campo | Tipo | Restricciones |
|---|---|---|
| id | INT | PK, AUTO_INCREMENT |
| titulo | VARCHAR(150) | NOT NULL |
| contenido | TEXT | NOT NULL |
| fecha | DATETIME | NOT NULL |
| usuario_id | INT | NOT NULL, FK → usuarios(id), ON DELETE CASCADE |
| categoria_id | INT | NOT NULL, FK → categorias(id) |

### comentarios
| Campo | Tipo | Restricciones |
|---|---|---|
| id | INT | PK, AUTO_INCREMENT |
| texto | VARCHAR(500) | NOT NULL |
| fecha | DATETIME | NOT NULL |
| post_id | INT | NOT NULL, FK → posts(id), ON DELETE CASCADE |
| usuario_id | INT | NOT NULL, FK → usuarios(id), ON DELETE CASCADE |

### likes
| Campo | Tipo | Restricciones |
|---|---|---|
| id | INT | PK, AUTO_INCREMENT |
| post_id | INT | NOT NULL, FK → posts(id), ON DELETE CASCADE |
| usuario_id | INT | NOT NULL, FK → usuarios(id), ON DELETE CASCADE |
| (post_id, usuario_id) | | UNIQUE: un usuario no puede dar like dos veces al mismo post |
