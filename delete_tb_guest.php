<?php
session_start();
header('Content-Type: application/json');
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $id = (int)($_POST['id'] ?? 0);
    if ($id > 0) {
        try {
            $conn = new PDO("mysql:host=localhost;dbname=db_web_base_portal", 'root', '', [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
            $stmt = $conn->prepare("DELETE FROM tb_guest WHERE guest_id = ?");
$stmt->execute([$id]);
            echo json_encode(['success' => true, 'rows' => $stmt->rowCount() > 0]);
        } catch (PDOException $e) {
            echo json_encode(['error' => 'Delete error']);
        }
    }
}
?>

