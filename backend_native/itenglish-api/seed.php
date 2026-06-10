<?php
header('Content-Type: application/json; charset=UTF-8');
header('Access-Control-Allow-Origin: *');

$host = "localhost";
$username = "root";
$password = "Hafiz123";
$dbname = "itenglishlearn_db";

try {
    // 1. Koneksi awal tanpa nama DB untuk membuat database jika belum ada
    $pdo = new PDO("mysql:host=$host;charset=utf8mb4", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    // Buat database
    $pdo->exec("CREATE DATABASE IF NOT EXISTS `$dbname` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci");
    
    // Hubungkan ke database yang baru dibuat
    $pdo->exec("USE `$dbname`");
    
    // 2. Buat tabel vocabularies jika belum ada
    $createTableSQL = "
    CREATE TABLE IF NOT EXISTS `vocabularies` (
        `id` INT AUTO_INCREMENT PRIMARY KEY,
        `english_term` VARCHAR(100) NOT NULL,
        `pronunciation` VARCHAR(100) NULL,
        `indonesian_meaning` TEXT NOT NULL,
        `example_usage` TEXT NULL,
        `example_translation` TEXT NULL,
        `category` VARCHAR(100) NOT NULL,
        `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
    ";
    
    $pdo->exec($createTableSQL);
    
    // 3. Kosongkan tabel sebelum seeding untuk menghindari duplikasi data seeder
    $pdo->exec("TRUNCATE TABLE `vocabularies`");
    
    // 4. Data Dummy Kosakata IT (30 item dari data asli aplikasi mobile)
    $dummy_data = [
        [
            'english_term' => 'Variable',
            'pronunciation' => '/ˈveəriəbl/',
            'indonesian_meaning' => 'Variabel',
            'example_usage' => 'Declare a variable using `int count = 0;`',
            'example_translation' => 'Deklarasikan variabel menggunakan `int count = 0;`',
            'category' => 'Basics'
        ],
        [
            'english_term' => 'Function',
            'pronunciation' => '/ˈfʌŋkʃən/',
            'indonesian_meaning' => 'Fungsi',
            'example_usage' => 'A function takes input and returns output.',
            'example_translation' => 'Fungsi menerima masukan dan mengembalikan keluaran.',
            'category' => 'Basics'
        ],
        [
            'english_term' => 'Loop',
            'pronunciation' => '/luːp/',
            'indonesian_meaning' => 'Perulangan',
            'example_usage' => 'Use a loop to iterate over a list of items.',
            'example_translation' => 'Gunakan perulangan untuk mengiterasi daftar item.',
            'category' => 'Basics'
        ],
        [
            'english_term' => 'Debugging',
            'pronunciation' => '/diːˈbʌɡɪŋ/',
            'indonesian_meaning' => 'Proses mencari & memperbaiki bug',
            'example_usage' => 'Debugging helps find errors in the source code.',
            'example_translation' => 'Debugging membantu menemukan kesalahan dalam kode sumber.',
            'category' => 'Development'
        ],
        [
            'english_term' => 'Repository',
            'pronunciation' => '/rɪˈpɒzɪtri/',
            'indonesian_meaning' => 'Repositori / Tempat penyimpanan kode',
            'example_usage' => 'Push your changes to the remote repository.',
            'example_translation' => 'Dorong perubahanmu ke repositori jarak jauh.',
            'category' => 'Version Control'
        ],
        [
            'english_term' => 'Dependency',
            'pronunciation' => '/dɪˈpendənsi/',
            'indonesian_meaning' => 'Ketergantungan / Paket yang dibutuhkan',
            'example_usage' => 'Add the library as a dependency in pubspec.yaml.',
            'example_translation' => 'Tambahkan library sebagai dependency di pubspec.yaml.',
            'category' => 'Development'
        ],
        [
            'english_term' => 'Compile',
            'pronunciation' => '/kəmˈpaɪl/',
            'indonesian_meaning' => 'Mengompilasi kode',
            'example_usage' => 'Compile the source code before running the program.',
            'example_translation' => 'Kompilasi kode sumber sebelum menjalankan program.',
            'category' => 'Basics'
        ],
        [
            'english_term' => 'API',
            'pronunciation' => '/ˌeɪpiːˈaɪ/',
            'indonesian_meaning' => 'Antarmuka Pemrograman Aplikasi',
            'example_usage' => 'Fetch data from the REST API using HTTP GET.',
            'example_translation' => 'Ambil data dari REST API menggunakan HTTP GET.',
            'category' => 'Web & Backend'
        ],
        [
            'english_term' => 'Exception',
            'pronunciation' => '/ɪkˈsepʃən/',
            'indonesian_meaning' => 'Pengecualian / Error yang ditangkap',
            'example_usage' => 'Catch the exception to prevent the app from crashing.',
            'example_translation' => 'Tangkap exception untuk mencegah aplikasi crash.',
            'category' => 'Error Handling'
        ],
        [
            'english_term' => 'Refactor',
            'pronunciation' => '/ˌriːˈfæktə/',
            'indonesian_meaning' => 'Memperbaiki struktur kode tanpa mengubah fungsi',
            'example_usage' => 'Refactor the code to improve readability.',
            'example_translation' => 'Refactor kode untuk meningkatkan keterbacaan.',
            'category' => 'Development'
        ],
        [
            'english_term' => 'Iteration',
            'pronunciation' => '/ˌɪtəˈreɪʃən/',
            'indonesian_meaning' => 'Iterasi / Satu putaran perulangan',
            'example_usage' => 'Each iteration of the loop increments the counter.',
            'example_translation' => 'Setiap iterasi loop menambah nilai counter.',
            'category' => 'Basics'
        ],
        [
            'english_term' => 'Framework',
            'pronunciation' => '/ˈfreɪmwɜːk/',
            'indonesian_meaning' => 'Kerangka kerja pemrograman',
            'example_usage' => 'Flutter is a UI framework built by Google.',
            'example_translation' => 'Flutter adalah framework UI yang dibangun oleh Google.',
            'category' => 'Development'
        ],
        [
            'english_term' => 'Instance',
            'pronunciation' => '/ˈɪnstəns/',
            'indonesian_meaning' => 'Objek dari suatu kelas',
            'example_usage' => 'Create an instance of the class using the `new` keyword.',
            'example_translation' => 'Buat instance dari kelas menggunakan kata kunci `new`.',
            'category' => 'OOP'
        ],
        [
            'english_term' => 'Inheritance',
            'pronunciation' => '/ɪnˈherɪtəns/',
            'indonesian_meaning' => 'Pewarisan dalam OOP',
            'example_usage' => 'Child class inherits properties from the parent class.',
            'example_translation' => 'Kelas anak mewarisi properti dari kelas induk.',
            'category' => 'OOP'
        ],
        [
            'english_term' => 'Asynchronous',
            'pronunciation' => '/eɪˈsɪŋkrənəs/',
            'indonesian_meaning' => 'Tidak sinkron / Berjalan di latar belakang',
            'example_usage' => 'Use async/await for asynchronous operations.',
            'example_translation' => 'Gunakan async/await untuk operasi asinkron.',
            'category' => 'Advanced'
        ],
        [
            'english_term' => 'Deprecated',
            'pronunciation' => '/ˈdeprəkeɪtɪd/',
            'indonesian_meaning' => 'Tidak direkomendasikan / Akan dihapus',
            'example_usage' => 'This method is deprecated. Use the new API instead.',
            'example_translation' => 'Metode ini sudah deprecated. Gunakan API baru.',
            'category' => 'Development'
        ],
        [
            'english_term' => 'Syntax',
            'pronunciation' => '/ˈsɪntæks/',
            'indonesian_meaning' => 'Aturan penulisan kode',
            'example_usage' => 'A syntax error means your code is written incorrectly.',
            'example_translation' => 'Syntax error berarti kode kamu ditulis dengan tidak benar.',
            'category' => 'Basics'
        ],
        [
            'english_term' => 'Runtime',
            'pronunciation' => '/ˈrʌntaɪm/',
            'indonesian_meaning' => 'Saat program berjalan / Waktu eksekusi',
            'example_usage' => 'Runtime errors occur when the program is running.',
            'example_translation' => 'Error runtime terjadi saat program sedang berjalan.',
            'category' => 'Basics'
        ],
        [
            'english_term' => 'Null',
            'pronunciation' => '/nʌl/',
            'indonesian_meaning' => 'Tidak ada nilai / Kosong',
            'example_usage' => 'Check if the value is null before using it.',
            'example_translation' => 'Periksa apakah nilainya null sebelum digunakan.',
            'category' => 'Basics'
        ],
        [
            'english_term' => 'Polymorphism',
            'pronunciation' => '/ˌpɒlɪˈmɔːfɪzəm/',
            'indonesian_meaning' => 'Banyak bentuk dalam OOP',
            'example_usage' => 'Polymorphism allows the same method to behave differently.',
            'example_translation' => 'Polimorfisme memungkinkan metode yang sama berperilaku berbeda.',
            'category' => 'OOP'
        ],
        [
            'english_term' => 'Callback',
            'pronunciation' => '/ˈcɔːlbæk/',
            'indonesian_meaning' => 'Fungsi yang dipanggil setelah sesuatu selesai',
            'example_usage' => 'Pass a callback function to handle the API response.',
            'example_translation' => 'Lewatkan fungsi callback untuk menangani respons API.',
            'category' => 'Advanced'
        ],
        [
            'english_term' => 'Deploy',
            'pronunciation' => '/dɪˈplɔɪ/',
            'indonesian_meaning' => 'Menerbitkan / Mengaktifkan aplikasi ke server',
            'example_usage' => 'Deploy the app to production after testing.',
            'example_translation' => 'Deploy aplikasi ke produksi setelah pengujian.',
            'category' => 'Development'
        ],
        [
            'english_term' => 'Widget',
            'pronunciation' => '/ˈwɪdɡɪt/',
            'indonesian_meaning' => 'Komponen UI di Flutter',
            'example_usage' => 'Every UI element in Flutter is a widget.',
            'example_translation' => 'Setiap elemen UI di Flutter adalah sebuah widget.',
            'category' => 'Flutter'
        ],
        [
            'english_term' => 'State',
            'pronunciation' => '/steɪt/',
            'indonesian_meaning' => 'Kondisi/data yang bisa berubah',
            'example_usage' => 'Call setState() to rebuild the widget with new data.',
            'example_translation' => 'Panggil setState() untuk membangun ulang widget dengan data baru.',
            'category' => 'Flutter'
        ],
        [
            'english_term' => 'Boolean',
            'pronunciation' => '/ˈbuːliən/',
            'indonesian_meaning' => 'Tipe data true atau false',
            'example_usage' => 'A boolean variable stores either true or false.',
            'example_translation' => 'Variabel boolean menyimpan nilai true atau false.',
            'category' => 'Basics'
        ],
        [
            'english_term' => 'Parameter',
            'pronunciation' => '/pəˈræmɪtə/',
            'indonesian_meaning' => 'Nilai yang dikirim ke fungsi',
            'example_usage' => 'The function accepts two parameters: name and age.',
            'example_translation' => 'Fungsi menerima dua parameter: nama dan umur.',
            'category' => 'Basics'
        ],
        [
            'english_term' => 'Return',
            'pronunciation' => '/rɪˈtɜːn/',
            'indonesian_meaning' => 'Mengembalikan nilai dari fungsi',
            'example_usage' => 'The function returns the sum of two numbers.',
            'example_translation' => 'Fungsi mengembalikan jumlah dari dua angka.',
            'category' => 'Basics'
        ],
        [
            'english_term' => 'Interface',
            'pronunciation' => '/ˈɪntəfeɪs/',
            'indonesian_meaning' => 'Kontrak yang harus diimplementasikan kelas',
            'example_usage' => 'Implement the interface to define required methods.',
            'example_translation' => 'Implementasikan interface untuk mendefinisikan metode yang diperlukan.',
            'category' => 'OOP'
        ],
        [
            'english_term' => 'Documentation',
            'pronunciation' => '/ˌdɒkjʊmenˈteɪʃən/',
            'indonesian_meaning' => 'Dokumentasi / Panduan penggunaan kode',
            'example_usage' => 'Always read the official documentation before using a library.',
            'example_translation' => 'Selalu baca dokumentasi resmi sebelum menggunakan library.',
            'category' => 'Development'
        ],
        [
            'english_term' => 'Version Control',
            'pronunciation' => '/ˈvɜːʃən kənˈtrəʊl/',
            'indonesian_meaning' => 'Sistem pelacak perubahan kode',
            'example_usage' => 'Git is the most popular version control system.',
            'example_translation' => 'Git adalah sistem version control paling populer.',
            'category' => 'Version Control'
        ],
        [
            'english_term' => 'Database',
            'pronunciation' => '/ˈdeɪtəbeɪs/',
            'indonesian_meaning' => 'Basis data / Tempat menyimpan data terstruktur',
            'example_usage' => 'The application stores user accounts in a MySQL database.',
            'example_translation' => 'Aplikasi menyimpan akun pengguna dalam database MySQL.',
            'category' => 'Web & Backend'
        ]
    ];
    
    // Prepared Statement untuk memasukkan data dengan aman
    $insertSQL = "
    INSERT INTO `vocabularies` (english_term, pronunciation, indonesian_meaning, example_usage, example_translation, category) 
    VALUES (:english_term, :pronunciation, :indonesian_meaning, :example_usage, :example_translation, :category)
    ";
    
    $stmt = $pdo->prepare($insertSQL);
    
    foreach ($dummy_data as $row) {
        $stmt->execute([
            ':english_term' => $row['english_term'],
            ':pronunciation' => $row['pronunciation'],
            ':indonesian_meaning' => $row['indonesian_meaning'],
            ':example_usage' => $row['example_usage'],
            ':example_translation' => $row['example_translation'],
            ':category' => $row['category']
        ]);
    }
    
    http_response_code(200);
    echo json_encode([
        "success" => true,
        "message" => "Database dan tabel berhasil disiapkan. Seeding 30 data dummy selesai!"
    ]);
    
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode([
        "success" => false,
        "message" => "Terjadi kesalahan database: " . $e->getMessage()
    ]);
}
?>
