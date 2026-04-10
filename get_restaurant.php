<?php
header("Content-Type: application/json");
session_start();
try {
    $conn = new PDO("mysql:host=localhost;dbname=db_web_base_portal", 'root', '', [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);

    $stmt = $conn->query("SELECT * FROM tb_restaurant");
    echo json_encode($stmt->fetchAll(PDO::FETCH_ASSOC));
} catch (PDOException $e) {
echo json_encode([]);
}
?>

