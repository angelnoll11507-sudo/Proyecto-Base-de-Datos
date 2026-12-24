<?php
// Morales Montes Emmanuel
// CRUD de posts

header("Content-Type: application/json; charset=utf-8");
require "conexion.php";

$metodo = $_SERVER["REQUEST_METHOD"];
$datos = json_decode(file_get_contents("php://input"), true);

switch ($metodo) {

    // READ: todos los posts o uno por id (?id=1)
    case "GET":
        $sql = "SELECT p.id, p.titulo, p.contenido, p.fecha,
                       u.nombre AS autor, c.nombre AS categoria
                FROM posts p
                JOIN usuarios u ON p.usuario_id = u.id
                JOIN categorias c ON p.categoria_id = c.id";
        if (isset($_GET["id"])) {
            $stmt = $pdo->prepare($sql . " WHERE p.id = ?");
            $stmt->execute([$_GET["id"]]);
            $res = $stmt->fetch(PDO::FETCH_ASSOC);
            if (!$res) { http_response_code(404); $res = ["error" => "Post no encontrado"]; }
        } else {
            $res = $pdo->query($sql . " ORDER BY p.fecha DESC")->fetchAll(PDO::FETCH_ASSOC);
        }
        echo json_encode($res);
        break;

    // CREATE
    case "POST":
        $stmt = $pdo->prepare("INSERT INTO posts (titulo, contenido, fecha, usuario_id, categoria_id)
                               VALUES (?, ?, NOW(), ?, ?)");
        $stmt->execute([$datos["titulo"], $datos["contenido"], $datos["usuario_id"], $datos["categoria_id"]]);
        http_response_code(201);
        echo json_encode(["mensaje" => "Post creado", "id" => $pdo->lastInsertId()]);
        break;

    // UPDATE (?id=1)
    case "PUT":
        $stmt = $pdo->prepare("UPDATE posts SET titulo = ?, contenido = ?, categoria_id = ? WHERE id = ?");
        $stmt->execute([$datos["titulo"], $datos["contenido"], $datos["categoria_id"], $_GET["id"]]);
        echo json_encode(["mensaje" => "Post actualizado"]);
        break;

    // DELETE (?id=1)
    case "DELETE":
        $stmt = $pdo->prepare("DELETE FROM posts WHERE id = ?");
        $stmt->execute([$_GET["id"]]);
        echo json_encode(["mensaje" => "Post eliminado"]);
        break;

    default:
        http_response_code(405);
        echo json_encode(["error" => "Método no permitido"]);
}