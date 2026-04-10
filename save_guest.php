<?php
header("Content-Type: application/json");
session_start();
try {
    $conn = new PDO("mysql:host=localhost;dbname=db_web_base_portal", 'root', '', [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);

    $stmt = $conn->prepare("INSERT INTO tb_guest (name, address, email) VALUES (?, ?, ?)");
    $stmt->execute([$_POST['name'], $_POST['address'], $_POST['email']]);
    echo json_encode(["msg"=>"ok"]);
} catch (PDOException $e) {
    echo json_encode(["error" => $e->getMessage()]);
}
?>

