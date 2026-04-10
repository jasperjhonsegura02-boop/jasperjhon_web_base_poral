<?php
session_start();
header('Content-Type: application/json');
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $id = (int)($_POST['id'] ?? 0);
    $name = trim($_POST['name'] ?? '');
    $address = trim($_POST['address'] ?? '');
    $email = trim($_POST['email'] ?? '');
    if ($id > 0) {
        try {
            $conn = new PDO("mysql:host=localhost;dbname=db_web_base_portal", 'root', '', [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
            $stmt = $conn->prepare("UPDATE tb_guest SET name = ?, address = ?, email = ? WHERE guest_id = ?");
$stmt->execute([$name, $address, $email, $id]);
            if ($stmt->rowCount() > 0 && trim($name) !== '' && trim($email) !== '') {
                echo json_encode(['success' => true]);
            } else {
                echo json_encode(['error' => 'No rows updated or invalid data']);
            }
        } catch (PDOException $e) {
            echo json_encode(['error' => 'Update error']);
        }
    }
}
?>

