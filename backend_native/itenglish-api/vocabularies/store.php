<?php
// Set CORS headers
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

if ($_SERVER['REQUEST_METHOD'] == 'OPTIONS') {
    http_response_code(200);
    exit();
}

require_once '../config/database.php';

$database = new Database();
$db = $database->getConnection();

// Ambil input JSON
$inputData = json_decode(file_get_contents("php://input"));

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode([
        "success" => false,
        "message" => "Metode request tidak didukung. Gunakan POST."
    ]);
    exit();
}

// Validasi input wajib
if (
    empty($inputData->english_term) || 
    empty($inputData->indonesian_meaning) || 
    empty($inputData->category)
) {
    http_response_code(400);
    echo json_encode([
        "success" => false,
        "message" => "Data tidak lengkap. english_term, indonesian_meaning, dan category wajib diisi."
    ]);
    exit();
}

try {
    $query = "INSERT INTO vocabularies (english_term, pronunciation, indonesian_meaning, example_usage, example_translation, category) 
              VALUES (:english_term, :pronunciation, :indonesian_meaning, :example_usage, :example_translation, :category)";
    
    $stmt = $db->prepare($query);
    
    // Bind parameter aman
    $english_term = trim($inputData->english_term);
    $pronunciation = isset($inputData->pronunciation) ? trim($inputData->pronunciation) : "";
    $indonesian_meaning = trim($inputData->indonesian_meaning);
    $example_usage = isset($inputData->example_usage) ? trim($inputData->example_usage) : "";
    $example_translation = isset($inputData->example_translation) ? trim($inputData->example_translation) : "";
    $category = trim($inputData->category);
    
    $stmt->bindParam(':english_term', $english_term);
    $stmt->bindParam(':pronunciation', $pronunciation);
    $stmt->bindParam(':indonesian_meaning', $indonesian_meaning);
    $stmt->bindParam(':example_usage', $example_usage);
    $stmt->bindParam(':example_translation', $example_translation);
    $stmt->bindParam(':category', $category);
    
    if ($stmt->execute()) {
        // Ambil ID yang baru dimasukkan
        $newId = $db->lastInsertId();
        
        http_response_code(201);
        echo json_encode([
            "success" => true,
            "message" => "Data berhasil ditambahkan",
            "id" => (string)$newId
        ]);
    } else {
        http_response_code(500);
        echo json_encode([
            "success" => false,
            "message" => "Gagal menambahkan data"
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
