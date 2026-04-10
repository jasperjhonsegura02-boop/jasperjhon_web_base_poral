<?php
header("Content-Type: application/json");
session_start();

try {
    $conn = new PDO("mysql:host=localhost;dbname=db_web_base_portal", 'root', '', [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);

$resort_id = false;
    $stmt = $conn->prepare("INSERT INTO tb_resort (name, description, price_range, admin_id) VALUES (?, ?, ?, 1)");
$stmt->execute([$_POST['name'] ?? '', $_POST['description'] ?? '', $_POST['price_range'] ?? '']);
    $resort_id = $conn->lastInsertId();
    
    echo json_encode(["msg"=>"ok", "resort_id" => $resort_id]);
} catch (PDOException $e) {
    echo json_encode(["error" => $e->getMessage()]);
}
?>

