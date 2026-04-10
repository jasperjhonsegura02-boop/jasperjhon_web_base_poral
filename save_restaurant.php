<?php
header("Content-Type: application/json");
session_start();

try {
    $conn = new PDO("mysql:host=localhost;dbname=db_web_base_portal", 'root', '', [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);

$restaurant_id = false;
    $stmt = $conn->prepare("INSERT INTO tb_restaurant (name, description, cuisine_type, admin_id) VALUES (?, ?, ?, 1)");
$stmt->execute([$_POST['name'] ?? '', $_POST['description'] ?? '', $_POST['cuisine_type'] ?? '']);
    $restaurant_id = $conn->lastInsertId();
    
    echo json_encode(["msg"=>"ok", "restaurant_id" => $restaurant_id]);
} catch (PDOException $e) {
    echo json_encode(["error" => $e->getMessage()]);
}
?>

