<?php

$host = "localhost";
$port = "5432";
$dbname = "software_showcase";
$user = "postgres";
$password = "postgres"; 

$dsn = "pgsql:host=$host;port=$port;dbname=$dbname;user=$user;password=$password";

header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
header("Content-Type: application/json; charset=UTF-8");

try {
    $pdo = new PDO($dsn);
    
    function getAllProducts($db) {
        $sql = "SELECT * FROM products ORDER BY id ASC";
        $stmt = $db->query($sql);
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    $products = getAllProducts($pdo);
    echo json_encode($products);

} catch (PDOException $e) {
    echo json_encode(["error" => $e->getMessage()]);
}
?>