<?php
header('Content-Type: application/json');
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $id = (int)($_POST['id'] ?? 0);
    if ($id > 0) {
        try {
            $conn = new PDO("mysql:host=localhost;dbname=db_web_base_portal", 'root', '', [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
            // Delete photos first
            $stmt_photos = $conn->prepare("DELETE FROM tb_restaurant_photos WHERE restaurant_id = ?");
            $stmt_photos->execute([$id]);
            // Delete messages
            $stmt_msgs = $conn->prepare("DELETE FROM tb_restaurant_message WHERE restaurant_id = ?");
            $stmt_msgs->execute([$id]);
            // Delete restaurant
            $stmt = $conn->prepare("DELETE FROM tb_restaurant WHERE restaurant_id = ?");
$stmt->execute([$id]);
            echo json_encode(['success' => true, 'rows' => $stmt->rowCount() > 0]);
        } catch (PDOException $e) {
            echo json_encode(['error' => 'Delete error']);
        }
    }
}
?>

