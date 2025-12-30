<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, DELETE, PUT, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
header("Content-Type: application/json; charset=UTF-8");

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') exit;

$host = "localhost"; $port = "5432"; $dbname = "software_showcase"; $user = "postgres"; 
$password = "postgres"; 

try {
    $pdo = new PDO("pgsql:host=$host;port=$port;dbname=$dbname", $user, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    $action = $_GET['action'] ?? '';

    switch($action) {
        case 'update_news':
            $d = json_decode(file_get_contents("php://input"));
            $allowed_fields = ['title', 'content', 'image_url'];
            if (in_array($d->field, $allowed_fields)) {
                $sql = "UPDATE news SET " . $d->field . " = ? WHERE id = ?";
                $pdo->prepare($sql)->execute([$d->value, $d->id]);
                echo json_encode(["status" => "news updated"]);
            }
            break;

        case 'get_about':
            $stmt = $pdo->query("SELECT * FROM site_info");
            echo json_encode($stmt->fetchAll(PDO::FETCH_ASSOC));
            break;

        case 'update_about':
            $d = json_decode(file_get_contents("php://input"));
            $pdo->prepare("UPDATE site_info SET content = ? WHERE info_key = ?")->execute([$d->content, $d->key]);
            echo json_encode(["status" => "updated"]);
            break;

        case 'delete_product':
            $id = $_GET['id'];
            $pdo->prepare("DELETE FROM products WHERE id = ?")->execute([$id]);
            echo json_encode(["status" => "deleted"]);
            break;

        case 'add_product':
            $d = json_decode(file_get_contents("php://input"));
            $sql = "INSERT INTO products (name, category, price, description, download_url) VALUES (?, ?, ?, ?, ?)";
            $pdo->prepare($sql)->execute([$d->name, $d->category, $d->price, $d->description, $d->download_url]);
            echo json_encode(["status" => "added"]);
            break;

        case 'delete_news':
            $id = $_GET['id'];
            $pdo->prepare("DELETE FROM news WHERE id = ?")->execute([$id]);
            echo json_encode(["status" => "deleted"]);
            break;

        case 'add_news':
            $d = json_decode(file_get_contents("php://input"));
            $sql = "INSERT INTO news (title, content, image_url, date_published) VALUES (?, ?, ?, CURRENT_DATE)";
            $pdo->prepare($sql)->execute([$d->title, $d->content, $d->image_url]);
            echo json_encode(["status" => "added"]);
            break;

        case 'update_product':
            $d = json_decode(file_get_contents("php://input"));
            $allowed_fields = ['name', 'description', 'price', 'download_url', 'category'];
            if (in_array($d->field, $allowed_fields)) {
                $sql = "UPDATE products SET " . $d->field . " = ? WHERE id = ?";
                $pdo->prepare($sql)->execute([$d->value, $d->id]);
                echo json_encode(["status" => "updated"]);
            }
            break;
    }
} catch (PDOException $e) {
    echo json_encode(["error" => $e->getMessage()]);
}
?>