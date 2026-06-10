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
    $search = isset($_GET['search']) ? trim($_GET['search']) : '';
    
    if (!empty($search)) {
        // Query dengan pencarian (english_term atau indonesian_meaning)
        $query = "SELECT * FROM vocabularies 
                  WHERE english_term LIKE :search 
                     OR indonesian_meaning LIKE :search 
                     OR category LIKE :search
                  ORDER BY english_term ASC";
        
        $stmt = $db->prepare($query);
        $searchParam = "%{$search}%";
        $stmt->bindParam(':search', $searchParam);
    } else {
        // Query ambil semua data
        $query = "SELECT * FROM vocabularies ORDER BY english_term ASC";
        $stmt = $db->prepare($query);
    }
    
    $stmt->execute();
    $num = $stmt->rowCount();
    
    $vocabularies_arr = array();
    
    while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
        // Konversi tipe ID ke string agar sesuai dengan client Flutter jika diperlukan
        $row['id'] = (string)$row['id'];
        array_push($vocabularies_arr, $row);
    }
    
    http_response_code(200);
    echo json_encode([
        "success" => true,
        "data" => $vocabularies_arr
    ]);
    
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode([
        "success" => false,
        "message" => "Terjadi kesalahan server: " . $e->getMessage()
    ]);
}
?>
