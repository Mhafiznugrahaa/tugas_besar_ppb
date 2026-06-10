# ITEnglishLearn Backend REST API (PHP Native)

Backend REST API sederhana menggunakan **PHP Native** dan database **MySQL** untuk mengelola data kosakata khusus bidang IT (Vocabulary IT) yang diakses oleh aplikasi mobile Flutter **ITEnglishLearn**.

---

## Fitur Utama
- **PHP Native & PDO**: Menggunakan PHP murni dengan PDO (PHP Data Objects) untuk koneksi database yang aman dan prepared statements untuk mencegah SQL Injection.
- **RESTful Endpoints**: Operasi CRUD penuh (Create, Read, Update, Delete) yang mengembalikan data format JSON standar.
- **CORS Support**: Header Access-Control diaktifkan agar client aplikasi mobile/web lokal dapat memproses data tanpa masalah CORS.
- **Database Seeder**: Menginisialisasi basis data dan tabel, serta memuat 30 kosakata awal dengan satu kali akses.

---

## Persyaratan Sistem
1. PHP versi 7.4 atau lebih baru.
2. Laragon (direkomendasikan) atau XAMPP.
3. MySQL / MariaDB Server.

---

## Panduan Setup & Menjalankan di Laragon / XAMPP

### Menggunakan Laragon (Direkomendasikan)
1. Salin seluruh folder `backend_native` (atau buat folder `itenglishlearn-api` di dalam folder `C:\laragon\www\`).
2. Jalankan Laragon dan klik **Start All**.
3. Buka browser dan jalankan URL berikut untuk membuat database, tabel, dan melakukan seeding data secara otomatis:
   ```
   http://localhost/itenglishlearn-api/api/seed.php
   ```
   *Catatan: Sesuaikan nama folder sesuai tempat Anda menaruh folder di Laragon. Jika ditaruh langsung di `www/api/`, maka URL-nya: `http://localhost/api/seed.php`.*

### Menggunakan XAMPP
1. Salin seluruh folder `backend_native` (atau buat folder `itenglishlearn-api` di dalam folder `C:\xampp\htdocs\`).
2. Buka XAMPP Control Panel, jalankan **Apache** dan **MySQL**.
3. Buka browser dan jalankan URL seeder:
   ```
   http://localhost/itenglishlearn-api/api/seed.php
   ```

---

## Daftar Endpoints API

Semua request dan response menggunakan format **JSON** dengan header `Content-Type: application/json`.

### 1. Inisialisasi & Seeding Database
- **URL**: `GET /api/seed.php`
- **Fungsi**: Membuat database `itenglishlearn_db`, tabel `vocabularies`, mengosongkan tabel lama, dan memasukkan 30 data awal.
- **Response**:
  ```json
  {
    "success": true,
    "message": "Database dan tabel berhasil disiapkan. Seeding 30 data dummy selesai!"
  }
  ```

### 2. Mengambil Semua Vocabulary (Read List)
- **URL**: `GET /api/vocabularies/index.php`
- **Parameter Opsional**: `?search={kata_kunci}` (Mencari berdasarkan kosakata bahasa inggris, arti, atau kategori).
- **Fungsi**: Mengembalikan semua data kosakata atau hasil pencarian.
- **Contoh Request**: `/api/vocabularies/index.php?search=API`
- **Response**:
  ```json
  {
    "success": true,
    "data": [
      {
        "id": "8",
        "english_term": "API",
        "pronunciation": "/\u251c\u2524e\u251c\u2510pi\u251c\u2524\u251c\u2510a\u251c\u2524/",
        "indonesian_meaning": "Antarmuka Pemrograman Aplikasi",
        "example_usage": "Fetch data from the REST API using HTTP GET.",
        "example_translation": "Ambil data dari REST API menggunakan HTTP GET.",
        "category": "Web & Backend",
        "created_at": "2026-06-10 10:00:00",
        "updated_at": "2026-06-10 10:00:00"
      }
    ]
  }
  ```

### 3. Mengambil Detail Vocabulary (Read Single)
- **URL**: `GET /api/vocabularies/show.php?id={id_vocab}`
- **Fungsi**: Mengambil detail kosakata berdasarkan ID.
- **Contoh Request**: `/api/vocabularies/show.php?id=1`
- **Response**:
  ```json
  {
    "success": true,
    "data": {
      "id": "1",
      "english_term": "Variable",
      "pronunciation": "/\u02c8ve\u0259ri\u0259bl/",
      "indonesian_meaning": "Variabel",
      "example_usage": "Declare a variable using `int count = 0;`",
      "example_translation": "Deklarasikan variabel menggunakan `int count = 0;`",
      "category": "Basics",
      "created_at": "2026-06-10 10:00:00",
      "updated_at": "2026-06-10 10:00:00"
    }
  }
  ```

### 4. Menambah Vocabulary Baru (Create)
- **URL**: `POST /api/vocabularies/store.php`
- **Fungsi**: Menambahkan kosakata baru.
- **Request Body (JSON)**:
  ```json
  {
    "english_term": "Database",
    "pronunciation": "/ˈdeɪtəbeɪs/",
    "indonesian_meaning": "Basis data",
    "example_usage": "MySQL is a database management system.",
    "example_translation": "MySQL adalah sistem manajemen basis data.",
    "category": "Web & Backend"
  }
  ```
- **Response**:
  ```json
  {
    "success": true,
    "message": "Data berhasil ditambahkan",
    "id": "31"
  }
  ```

### 5. Mengubah Vocabulary (Update)
- **URL**: `PUT /api/vocabularies/update.php?id={id_vocab}`
- **Fungsi**: Mengubah data kosakata berdasarkan ID.
- **Request Body (JSON)**:
  ```json
  {
    "english_term": "Variable",
    "pronunciation": "/ˈveəriəbl/",
    "indonesian_meaning": "Variabel / Nilai penampung data",
    "example_usage": "Variables can hold numbers or strings.",
    "example_translation": "Variabel dapat menampung angka atau teks.",
    "category": "Basics"
  }
  ```
- **Response**:
  ```json
  {
    "success": true,
    "message": "Data berhasil diperbarui"
  }
  ```

### 6. Menghapus Vocabulary (Delete)
- **URL**: `DELETE /api/vocabularies/delete.php?id={id_vocab}`
- **Fungsi**: Menghapus data kosakata berdasarkan ID.
- **Response**:
  ```json
  {
    "success": true,
    "message": "Data berhasil dihapus"
  }
  ```

---

## Cara Menguji API Menggunakan Postman

1. **Memuat Data Dummy (Seeder)**:
   - Pilih HTTP Method: **GET**
   - Masukkan URL: `http://localhost/itenglishlearn-api/api/seed.php`
   - Klik **Send**. Anda akan melihat pesan sukses beserta status `200 OK`.

2. **Melihat Daftar Kosakata**:
   - Pilih HTTP Method: **GET**
   - Masukkan URL: `http://localhost/itenglishlearn-api/api/vocabularies/index.php`
   - Klik **Send**. Seluruh data kosakata akan tampil dalam field `"data"`.
   - Coba tambahkan parameter pencarian: `http://localhost/itenglishlearn-api/api/vocabularies/index.php?search=Variable`

3. **Menambah Data Kosakata**:
   - Pilih HTTP Method: **POST**
   - Masukkan URL: `http://localhost/itenglishlearn-api/api/vocabularies/store.php`
   - Buka tab **Body**, pilih **raw**, lalu pilih tipe format **JSON**.
   - Masukkan JSON berikut:
     ```json
     {
       "english_term": "Server",
       "pronunciation": "/ˈsɜːvə/",
       "indonesian_meaning": "Komputer pelayan",
       "example_usage": "The server hosts the web application.",
       "example_translation": "Server menampung aplikasi web.",
       "category": "Web & Backend"
     }
     ```
   - Klik **Send**. Anda akan mendapatkan status `201 Created` dan pesan sukses.

4. **Mengubah Data Kosakata**:
   - Pilih HTTP Method: **PUT**
   - Masukkan URL: `http://localhost/itenglishlearn-api/api/vocabularies/update.php?id=1` (sesuaikan ID target)
   - Buka tab **Body** -> **raw** -> **JSON**.
   - Masukkan JSON data baru.
   - Klik **Send**. Status response harus berupa `200 OK`.

5. **Menghapus Data Kosakata**:
   - Pilih HTTP Method: **DELETE**
   - Masukkan URL: `http://localhost/itenglishlearn-api/api/vocabularies/delete.php?id=1` (sesuaikan ID target)
   - Klik **Send**. Anda akan melihat status `200 OK` dan pesan keberhasilan.
