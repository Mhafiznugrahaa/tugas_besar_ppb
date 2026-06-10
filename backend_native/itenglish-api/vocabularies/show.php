<?php
// Set CORS headers
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: GET, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

if ($_SERVER['REQUEST_METHOD'] == 'OPTIONS') {
    http_response_code(200);
    exit();
}

require_once '../config/database.php';

$database = new Database();
$db = $database->getConnection();

try {
    $id = isset($_GET['id']) ? trim($_GET['id']) : '';
    
    if (empty($id)) {
        http_response_code(400);
        echo json_encode([
            "success" => false,
            "message" => "ID tidak boleh kosong"
        ]);
        exit();
    }
    
    $query = "SELECT * FROM vocabularies WHERE id = :id LIMIT 0,1";
    $stmt = $db->prepare($query);
    $stmt->bindParam(':id', $id);
    $stmt->execute();
    
    if ($stmt->rowCount() > 0) {
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        $row['id'] = (string)$row['id'];
        
        http_response_code(200);
        echo json_encode([
            "success" => true,
            "data" => $row
        ]);
    } else {
        http_response_code(404);
        echo json_encode([
            "success" => false,
            "message" => "Vocabulary tidak ditemukan"
        ]);
    }
    
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode([
        "success" => false,
        "message" => "Terjadi kesalahan server: " . $e->getMessage()
    ]);
}
?>
