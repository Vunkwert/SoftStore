<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
header("Content-Type: application/json; charset=UTF-8");

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') exit;

$host = "localhost"; $port = "5432"; $dbname = "software_showcase"; $user = "postgres"; $password = "postgres";

try {
    $pdo = new PDO("pgsql:host=$host;port=$port;dbname=$dbname", $user, $password);
    $data = json_decode(file_get_contents("php://input"));

    if (!empty($data->username) && !empty($data->password)) {
        $stmt = $pdo->prepare("SELECT * FROM admins WHERE username = ? AND password = ?");
        $stmt->execute([$data->username, $data->password]);
        $admin = $stmt->fetch();

        if ($admin) {
            echo json_encode(["status" => "success", "user" => $admin['username']]);
        } else {
            http_response_code(401);
            echo json_encode(["status" => "error", "message" => "Неверный логин или пароль"]);
        }
    }
} catch (PDOException $e) {
    echo json_encode(["error" => $e->getMessage()]);
}
?>