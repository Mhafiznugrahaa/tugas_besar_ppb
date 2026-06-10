<?php
class Database {
    private $host = "localhost";
    private $db_name = "itenglishlearn_db";
    private $username = "root";
    private $password = "Hafiz123";
    public $conn;

    public function getConnection() {
        $this->conn = null;
        try {
            // Menggunakan PDO untuk koneksi aman dan modern
            $this->conn = new PDO(
                "mysql:host=" . $this->host . ";dbname=" . $this->db_name . ";charset=utf8mb4",
                $this->username,
                $this->password
            );
            $this->conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
            $this->conn->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
        } catch(PDOException $exception) {
            // Kembalikan error detail jika koneksi gagal
            header('Content-Type: application/json; charset=UTF-8');
            http_response_code(500);
            echo json_encode([
                "success" => false,
                "message" => "Database connection error: " . $exception->getMessage()
            ]);
            exit;
        }
        return $this->conn;
    }
}
?>
