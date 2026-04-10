<?php
header('Content-Type: application/json');
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $id = (int)($_POST['id'] ?? 0);
    $name = trim($_POST['name'] ?? '');
    $description = trim($_POST['description'] ?? '');
    $cuisine_type = trim($_POST['cuisine_type'] ?? '');
    if ($id > 0) {
        try {
            $conn = new PDO("mysql:host=localhost;dbname=db_web_base_portal", 'root', '', [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
            $stmt = $conn->prepare("UPDATE tb_restaurant SET name = ?, description = ?, cuisine_type = ? WHERE restaurant_id = ?");
$stmt->execute([$name, $description, $cuisine_type, $id]);
            if ($stmt->rowCount() > 0 && trim($name) !== '') {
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

