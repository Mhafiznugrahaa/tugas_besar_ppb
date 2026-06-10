import '../models/vocabulary.dart';
import '../models/error_message.dart';
import '../models/documentation.dart';
import '../models/quiz_question.dart';

class DummyData {
  // ─── VOCABULARY ────────────────────────────────────────────────
  static const List<VocabularyItem> vocabularies = [
    VocabularyItem(
      id: 'v1',
      term: 'Variable',
      pronunciation: '/ˈveəriəbl/',
      translation: 'Variabel',
      category: 'Basics',
      example: 'Declare a variable using `int count = 0;`',
      exampleTranslation: 'Deklarasikan variabel menggunakan `int count = 0;`',
    ),
    VocabularyItem(
      id: 'v2',
      term: 'Function',
      pronunciation: '/ˈfʌŋkʃən/',
      translation: 'Fungsi',
      category: 'Basics',
      example: 'A function takes input and returns output.',
      exampleTranslation: 'Fungsi menerima masukan dan mengembalikan keluaran.',
    ),
    VocabularyItem(
      id: 'v3',
      term: 'Loop',
      pronunciation: '/luːp/',
      translation: 'Perulangan',
      category: 'Basics',
      example: 'Use a loop to iterate over a list of items.',
      exampleTranslation: 'Gunakan perulangan untuk mengiterasi daftar item.',
    ),
    VocabularyItem(
      id: 'v4',
      term: 'Debugging',
      pronunciation: '/diːˈbʌɡɪŋ/',
      translation: 'Proses mencari & memperbaiki bug',
      category: 'Development',
      example: 'Debugging helps find errors in the source code.',
      exampleTranslation: 'Debugging membantu menemukan kesalahan dalam kode sumber.',
    ),
    VocabularyItem(
      id: 'v5',
      term: 'Repository',
      pronunciation: '/rɪˈpɒzɪtri/',
      translation: 'Repositori / Tempat penyimpanan kode',
      category: 'Version Control',
      example: 'Push your changes to the remote repository.',
      exampleTranslation: 'Dorong perubahanmu ke repositori jarak jauh.',
    ),
    VocabularyItem(
      id: 'v6',
      term: 'Dependency',
      pronunciation: '/dɪˈpendənsi/',
      translation: 'Ketergantungan / Paket yang dibutuhkan',
      category: 'Development',
      example: 'Add the library as a dependency in pubspec.yaml.',
      exampleTranslation: 'Tambahkan library sebagai dependency di pubspec.yaml.',
    ),
    VocabularyItem(
      id: 'v7',
      term: 'Compile',
      pronunciation: '/kəmˈpaɪl/',
      translation: 'Mengompilasi kode',
      category: 'Basics',
      example: 'Compile the source code before running the program.',
      exampleTranslation: 'Kompilasi kode sumber sebelum menjalankan program.',
    ),
    VocabularyItem(
      id: 'v8',
      term: 'API',
      pronunciation: '/ˌeɪpiːˈaɪ/',
      translation: 'Antarmuka Pemrograman Aplikasi',
      category: 'Web & Backend',
      example: 'Fetch data from the REST API using HTTP GET.',
      exampleTranslation: 'Ambil data dari REST API menggunakan HTTP GET.',
    ),
    VocabularyItem(
      id: 'v9',
      term: 'Exception',
      pronunciation: '/ɪkˈsepʃən/',
      translation: 'Pengecualian / Error yang ditangkap',
      category: 'Error Handling',
      example: 'Catch the exception to prevent the app from crashing.',
      exampleTranslation: 'Tangkap exception untuk mencegah aplikasi crash.',
    ),
    VocabularyItem(
      id: 'v10',
      term: 'Refactor',
      pronunciation: '/ˌriːˈfæktə/',
      translation: 'Memperbaiki struktur kode tanpa mengubah fungsi',
      category: 'Development',
      example: 'Refactor the code to improve readability.',
      exampleTranslation: 'Refactor kode untuk meningkatkan keterbacaan.',
    ),
    VocabularyItem(
      id: 'v11',
      term: 'Iteration',
      pronunciation: '/ˌɪtəˈreɪʃən/',
      translation: 'Iterasi / Satu putaran perulangan',
      category: 'Basics',
      example: 'Each iteration of the loop increments the counter.',
      exampleTranslation: 'Setiap iterasi loop menambah nilai counter.',
    ),
    VocabularyItem(
      id: 'v12',
      term: 'Framework',
      pronunciation: '/ˈfreɪmwɜːk/',
      translation: 'Kerangka kerja pemrograman',
      category: 'Development',
      example: 'Flutter is a UI framework built by Google.',
      exampleTranslation: 'Flutter adalah framework UI yang dibangun oleh Google.',
    ),
    VocabularyItem(
      id: 'v13',
      term: 'Instance',
      pronunciation: '/ˈɪnstəns/',
      translation: 'Objek dari suatu kelas',
      category: 'OOP',
      example: 'Create an instance of the class using the `new` keyword.',
      exampleTranslation: 'Buat instance dari kelas menggunakan kata kunci `new`.',
    ),
    VocabularyItem(
      id: 'v14',
      term: 'Inheritance',
      pronunciation: '/ɪnˈherɪtəns/',
      translation: 'Pewarisan dalam OOP',
      category: 'OOP',
      example: 'Child class inherits properties from the parent class.',
      exampleTranslation: 'Kelas anak mewarisi properti dari kelas induk.',
    ),
    VocabularyItem(
      id: 'v15',
      term: 'Asynchronous',
      pronunciation: '/eɪˈsɪŋkrənəs/',
      translation: 'Tidak sinkron / Berjalan di latar belakang',
      category: 'Advanced',
      example: 'Use async/await for asynchronous operations.',
      exampleTranslation: 'Gunakan async/await untuk operasi asinkron.',
    ),
    VocabularyItem(
      id: 'v16',
      term: 'Deprecated',
      pronunciation: '/ˈdeprəkeɪtɪd/',
      translation: 'Tidak direkomendasikan / Akan dihapus',
      category: 'Development',
      example: 'This method is deprecated. Use the new API instead.',
      exampleTranslation: 'Metode ini sudah deprecated. Gunakan API baru.',
    ),
    VocabularyItem(
      id: 'v17',
      term: 'Syntax',
      pronunciation: '/ˈsɪntæks/',
      translation: 'Aturan penulisan kode',
      category: 'Basics',
      example: 'A syntax error means your code is written incorrectly.',
      exampleTranslation: 'Syntax error berarti kode kamu ditulis dengan tidak benar.',
    ),
    VocabularyItem(
      id: 'v18',
      term: 'Runtime',
      pronunciation: '/ˈrʌntaɪm/',
      translation: 'Saat program berjalan / Waktu eksekusi',
      category: 'Basics',
      example: 'Runtime errors occur when the program is running.',
      exampleTranslation: 'Error runtime terjadi saat program sedang berjalan.',
    ),
    VocabularyItem(
      id: 'v19',
      term: 'Null',
      pronunciation: '/nʌl/',
      translation: 'Tidak ada nilai / Kosong',
      category: 'Basics',
      example: 'Check if the value is null before using it.',
      exampleTranslation: 'Periksa apakah nilainya null sebelum digunakan.',
    ),
    VocabularyItem(
      id: 'v20',
      term: 'Polymorphism',
      pronunciation: '/ˌpɒlɪˈmɔːfɪzəm/',
      translation: 'Banyak bentuk dalam OOP',
      category: 'OOP',
      example: 'Polymorphism allows the same method to behave differently.',
      exampleTranslation: 'Polimorfisme memungkinkan metode yang sama berperilaku berbeda.',
    ),
    VocabularyItem(
      id: 'v21',
      term: 'Callback',
      pronunciation: '/ˈkɔːlbæk/',
      translation: 'Fungsi yang dipanggil setelah sesuatu selesai',
      category: 'Advanced',
      example: 'Pass a callback function to handle the API response.',
      exampleTranslation: 'Lewatkan fungsi callback untuk menangani respons API.',
    ),
    VocabularyItem(
      id: 'v22',
      term: 'Deploy',
      pronunciation: '/dɪˈplɔɪ/',
      translation: 'Menerbitkan / Mengaktifkan aplikasi ke server',
      category: 'Development',
      example: 'Deploy the app to production after testing.',
      exampleTranslation: 'Deploy aplikasi ke produksi setelah pengujian.',
    ),
    VocabularyItem(
      id: 'v23',
      term: 'Widget',
      pronunciation: '/ˈwɪdɡɪt/',
      translation: 'Komponen UI di Flutter',
      category: 'Flutter',
      example: 'Every UI element in Flutter is a widget.',
      exampleTranslation: 'Setiap elemen UI di Flutter adalah sebuah widget.',
    ),
    VocabularyItem(
      id: 'v24',
      term: 'State',
      pronunciation: '/steɪt/',
      translation: 'Kondisi/data yang bisa berubah',
      category: 'Flutter',
      example: 'Call setState() to rebuild the widget with new data.',
      exampleTranslation: 'Panggil setState() untuk membangun ulang widget dengan data baru.',
    ),
    VocabularyItem(
      id: 'v25',
      term: 'Boolean',
      pronunciation: '/ˈbuːliən/',
      translation: 'Tipe data true atau false',
      category: 'Basics',
      example: 'A boolean variable stores either true or false.',
      exampleTranslation: 'Variabel boolean menyimpan nilai true atau false.',
    ),
    VocabularyItem(
      id: 'v26',
      term: 'Parameter',
      pronunciation: '/pəˈræmɪtə/',
      translation: 'Nilai yang dikirim ke fungsi',
      category: 'Basics',
      example: 'The function accepts two parameters: name and age.',
      exampleTranslation: 'Fungsi menerima dua parameter: nama dan umur.',
    ),
    VocabularyItem(
      id: 'v27',
      term: 'Return',
      pronunciation: '/rɪˈtɜːn/',
      translation: 'Mengembalikan nilai dari fungsi',
      category: 'Basics',
      example: 'The function returns the sum of two numbers.',
      exampleTranslation: 'Fungsi mengembalikan jumlah dari dua angka.',
    ),
    VocabularyItem(
      id: 'v28',
      term: 'Interface',
      pronunciation: '/ˈɪntəfeɪs/',
      translation: 'Kontrak yang harus diimplementasikan kelas',
      category: 'OOP',
      example: 'Implement the interface to define required methods.',
      exampleTranslation: 'Implementasikan interface untuk mendefinisikan metode yang diperlukan.',
    ),
    VocabularyItem(
      id: 'v29',
      term: 'Documentation',
      pronunciation: '/ˌdɒkjʊmenˈteɪʃən/',
      translation: 'Dokumentasi / Panduan penggunaan kode',
      category: 'Development',
      example: 'Always read the official documentation before using a library.',
      exampleTranslation: 'Selalu baca dokumentasi resmi sebelum menggunakan library.',
    ),
    VocabularyItem(
      id: 'v30',
      term: 'Version Control',
      pronunciation: '/ˈvɜːʃən kənˈtrəʊl/',
      translation: 'Sistem pelacak perubahan kode',
      category: 'Version Control',
      example: 'Git is the most popular version control system.',
      exampleTranslation: 'Git adalah sistem version control paling populer.',
    ),
  ];

  // ─── CATEGORIES ─────────────────────────────────────────────────
  static List<String> get categories {
    final cats = vocabularies.map((v) => v.category).toSet().toList();
    cats.sort();
    return ['Semua', ...cats];
  }

  // ─── ERROR MESSAGES ─────────────────────────────────────────────
  static const List<ErrorMessage> errorMessages = [
    ErrorMessage(
      id: 'e1',
      language: 'Dart / Flutter',
      errorCode: 'NullCheckOperatorUsedOnNullValue',
      errorText: 'Null check operator used on a null value',
      meaning: 'Kamu menggunakan operator `!` pada variabel yang bernilai null.',
      cause: 'Variabel yang seharusnya memiliki nilai ternyata kosong (null) saat diakses.',
      tip: 'Pastikan variabel sudah diinisialisasi atau gunakan operator `?.` untuk akses aman.',
    ),
    ErrorMessage(
      id: 'e2',
      language: 'JavaScript',
      errorCode: 'TypeError',
      errorText: 'TypeError: Cannot read properties of undefined (reading \'map\')',
      meaning: 'Kamu mencoba memanggil method pada variabel yang bernilai `undefined`.',
      cause: 'Data belum tersedia saat kode dijalankan, seperti respons API yang belum dimuat.',
      tip: 'Tambahkan pengecekan `if (data !== undefined)` sebelum menggunakan variabel.',
    ),
    ErrorMessage(
      id: 'e3',
      language: 'Python',
      errorCode: 'IndentationError',
      errorText: 'IndentationError: unexpected indent',
      meaning: 'Ada spasi atau tab yang tidak sesuai dalam kode Python kamu.',
      cause: 'Python sensitif terhadap indentasi. Mencampur spasi dan tab menyebabkan error ini.',
      tip: 'Gunakan 4 spasi secara konsisten untuk setiap blok kode, jangan campur dengan tab.',
    ),
    ErrorMessage(
      id: 'e4',
      language: 'Java / Dart',
      errorCode: 'StackOverflowError',
      errorText: 'StackOverflowError: Stack has overflowed',
      meaning: 'Program memanggil dirinya sendiri terlalu banyak hingga memori tumpah.',
      cause: 'Fungsi rekursif tanpa kondisi berhenti yang jelas.',
      tip: 'Pastikan setiap fungsi rekursif memiliki base case yang akan menghentikan rekursi.',
    ),
    ErrorMessage(
      id: 'e5',
      language: 'Dart / Flutter',
      errorCode: 'RangeError',
      errorText: 'RangeError (index): Index out of range: index should be less than 5',
      meaning: 'Kamu mengakses elemen daftar di luar batas panjang daftar tersebut.',
      cause: 'Index yang digunakan lebih besar atau sama dengan jumlah elemen dalam list.',
      tip: 'Periksa panjang list dengan `.length` sebelum mengakses elemen dengan index.',
    ),
    ErrorMessage(
      id: 'e6',
      language: 'General / Git',
      errorCode: 'MergeConflict',
      errorText: 'CONFLICT (content): Merge conflict in lib/main.dart',
      meaning: 'Dua perubahan kode yang berbeda pada baris yang sama tidak bisa digabungkan otomatis.',
      cause: 'Dua orang mengedit baris yang sama di branch berbeda lalu mencoba merge.',
      tip: 'Buka file yang konflik, pilih perubahan mana yang ingin dipertahankan, lalu commit ulang.',
    ),
    ErrorMessage(
      id: 'e7',
      language: 'JavaScript / Node.js',
      errorCode: 'SyntaxError',
      errorText: 'SyntaxError: Unexpected token \'<\'',
      meaning: 'Parser menemukan karakter yang tidak terduga saat membaca kode.',
      cause: 'Biasanya API mengembalikan HTML (seperti halaman error 404) bukan JSON.',
      tip: 'Periksa URL endpoint API dan pastikan server mengembalikan format JSON yang benar.',
    ),
    ErrorMessage(
      id: 'e8',
      language: 'Dart / Flutter',
      errorCode: 'BuildException',
      errorText: 'Exception: Gradle build failed to produce an .apk file',
      meaning: 'Proses build Android gagal menghasilkan file APK.',
      cause: 'Konflik versi, konfigurasi gradle yang salah, atau dependency yang bermasalah.',
      tip: 'Jalankan `flutter clean` lalu `flutter pub get` dan coba build ulang.',
    ),
    ErrorMessage(
      id: 'e9',
      language: 'Python',
      errorCode: 'ModuleNotFoundError',
      errorText: 'ModuleNotFoundError: No module named \'requests\'',
      meaning: 'Python tidak bisa menemukan package/module yang kamu import.',
      cause: 'Package belum diinstall di environment Python yang aktif.',
      tip: 'Jalankan `pip install requests` di terminal untuk menginstall package yang diperlukan.',
    ),
    ErrorMessage(
      id: 'e10',
      language: 'General',
      errorCode: 'HTTP 401',
      errorText: '401 Unauthorized: Authentication credentials were not provided',
      meaning: 'Server menolak permintaan karena tidak ada atau token autentikasi tidak valid.',
      cause: 'Token JWT expired, salah, atau tidak disertakan di header request.',
      tip: 'Pastikan menyertakan header `Authorization: Bearer <token>` pada setiap request ke endpoint yang dilindungi.',
    ),
    ErrorMessage(
      id: 'e11',
      language: 'General',
      errorCode: 'HTTP 404',
      errorText: '404 Not Found: The requested URL was not found on the server',
      meaning: 'Halaman atau resource yang diminta tidak ditemukan di server.',
      cause: 'URL salah, endpoint belum dibuat, atau data yang dicari tidak ada.',
      tip: 'Periksa kembali URL yang digunakan dan pastikan endpoint ada di server atau routing sudah benar.',
    ),
    ErrorMessage(
      id: 'e12',
      language: 'Dart / Flutter',
      errorCode: 'LateInitializationError',
      errorText: 'LateInitializationError: Field has not been initialized',
      meaning: 'Variabel yang dideklarasikan dengan `late` diakses sebelum diberi nilai.',
      cause: 'Lupa menginisialisasi variabel `late` sebelum pertama kali digunakan.',
      tip: 'Pastikan variabel `late` diinisialisasi sebelum diakses, misalnya di dalam `initState()`.',
    ),
  ];

  // ─── DOCUMENTATION ──────────────────────────────────────────────
  static const List<DocumentationItem> documentations = [
    DocumentationItem(
      id: 'd1',
      title: 'Flutter: StatefulWidget',
      language: 'Dart / Flutter',
      description: 'Cara membaca dokumentasi widget di Flutter',
      content: '''A StatefulWidget is a widget that has mutable state.

State is information that can be read synchronously when the widget is built and might change during the lifetime of the widget. It is the responsibility of the widget implementer to ensure that the State is promptly notified when such state changes, using State.setState.

A StatefulWidget is useful when the part of the user interface you are describing can change dynamically, for example due to having an internal clock-driven state, or depending on some system state.

## Usage

To use a StatefulWidget, create a subclass of StatefulWidget and override createState() to return an instance of your State subclass.

```dart
class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}
''',
      highlights: [
        DocHighlight(word: 'mutable state', meaning: 'kondisi/data yang bisa berubah'),
        DocHighlight(word: 'synchronously', meaning: 'secara sinkron / bersamaan'),
        DocHighlight(word: 'widget implementer', meaning: 'pengembang yang membuat widget'),
        DocHighlight(word: 'notified', meaning: 'diberitahu / diberi tahu'),
        DocHighlight(word: 'dynamically', meaning: 'secara dinamis / bisa berubah'),
        DocHighlight(word: 'internal clock-driven state', meaning: 'kondisi yang digerakkan oleh timer internal'),
        DocHighlight(word: 'subclass', meaning: 'kelas turunan'),
        DocHighlight(word: 'instance', meaning: 'objek yang dibuat dari kelas'),
      ],
    ),
    DocumentationItem(
      id: 'd2',
      title: 'Python: requests.get()',
      language: 'Python',
      description: 'Membaca dokumentasi library requests di Python',
      content: '''requests.get(url, **kwargs)

Sends a GET request to the specified URL.

Parameters:
  url (str) – URL for the new Request object.
  **kwargs – Optional arguments that request takes.

Returns:
  Response object

Raises:
  ConnectionError – If a network problem occurs (DNS failure, refused connection, etc).
  Timeout – If the request times out.
  TooManyRedirects – If the request exceeds the configured number of maximum redirections.

Example:
  import requests
  response = requests.get("https://api.example.com/data")
  if response.status_code == 200:
      data = response.json()
''',
      highlights: [
        DocHighlight(word: 'Sends a GET request', meaning: 'Mengirimkan permintaan GET'),
        DocHighlight(word: 'specified URL', meaning: 'URL yang ditentukan'),
        DocHighlight(word: 'Optional arguments', meaning: 'Argumen opsional'),
        DocHighlight(word: 'Response object', meaning: 'Objek hasil respons dari server'),
        DocHighlight(word: 'Raises', meaning: 'Error yang mungkin dilemparkan'),
        DocHighlight(word: 'DNS failure', meaning: 'Kegagalan penerjemahan nama domain'),
        DocHighlight(word: 'refused connection', meaning: 'Koneksi yang ditolak oleh server'),
        DocHighlight(word: 'times out', meaning: 'melampaui batas waktu tunggu'),
        DocHighlight(word: 'maximum redirections', meaning: 'jumlah pengalihan maksimum'),
        DocHighlight(word: 'status_code', meaning: 'kode status HTTP (200=sukses, 404=tidak ditemukan)'),
      ],
    ),
    DocumentationItem(
      id: 'd3',
      title: 'Git: git commit',
      language: 'Git / CLI',
      description: 'Memahami perintah commit di dokumentasi Git',
      content: '''git-commit - Record changes to the repository

SYNOPSIS
  git commit [-a | --interactive | --patch] [-s] [-v] [-u<mode>] [--amend]
             [--dry-run] [(-c | -C | --squash | --fixup [-C | -r]) <commit>]
             [-F <file> | -m <msg>] [--reset-author] [--allow-empty]
             [--allow-empty-message] [--no-verify] [-e] [--author=<author>]
             [--date=<date>] [--cleanup=<mode>] [--[no-]status]
             [-i | -o] [--pathspec-from-file=<file> [--pathspec-file-nul]]
             [(--trailer <token>[(=|:)<value>])...] [-S[<keyid>]]
             [--] [<pathspec>...]

DESCRIPTION
  Create a new commit containing the current contents of the index and the given log message describing the changes.

  The -m option allows you to provide the commit message inline. If this option is not provided, Git will open the default text editor to allow you to enter the message.

  Use --amend to modify the most recent commit. This is useful if you forgot to include some changes or need to update the commit message.
''',
      highlights: [
        DocHighlight(word: 'Record changes', meaning: 'Merekam / menyimpan perubahan'),
        DocHighlight(word: 'repository', meaning: 'tempat penyimpanan kode proyek'),
        DocHighlight(word: 'SYNOPSIS', meaning: 'Ringkasan cara penggunaan perintah'),
        DocHighlight(word: '--amend', meaning: 'opsi untuk mengubah commit terakhir'),
        DocHighlight(word: '--dry-run', meaning: 'menjalankan simulasi tanpa benar-benar menyimpan'),
        DocHighlight(word: 'index', meaning: 'area staging (file yang sudah di-add)'),
        DocHighlight(word: 'log message', meaning: 'pesan yang menjelaskan perubahan'),
        DocHighlight(word: 'inline', meaning: 'langsung dalam satu baris perintah'),
        DocHighlight(word: 'default text editor', meaning: 'editor teks bawaan yang dikonfigurasi'),
        DocHighlight(word: 'most recent commit', meaning: 'commit yang paling terakhir dibuat'),
      ],
    ),
  ];

  // ─── QUIZ QUESTIONS ─────────────────────────────────────────────
  static const List<QuizQuestion> quizQuestions = [
    QuizQuestion(
      id: 'q1',
      category: 'vocabulary',
      question: 'Apa arti dari istilah "Debugging" dalam pemrograman?',
      options: [
        'Proses menulis kode baru',
        'Proses mencari dan memperbaiki bug/kesalahan dalam kode',
        'Proses menjalankan program',
        'Proses menyimpan file kode',
      ],
      correctIndex: 1,
      explanation: '"Debugging" berasal dari kata "bug" (serangga/kesalahan). Debugging adalah proses menemukan dan memperbaiki kesalahan (bug) dalam kode program.',
    ),
    QuizQuestion(
      id: 'q2',
      category: 'vocabulary',
      question: 'Apa yang dimaksud dengan "Dependency" dalam konteks programming?',
      options: [
        'Kecepatan program berjalan',
        'Kesalahan dalam kode',
        'Paket atau library yang dibutuhkan oleh program',
        'Nama variabel dalam kode',
      ],
      correctIndex: 2,
      explanation: '"Dependency" adalah paket, library, atau modul eksternal yang diperlukan agar program dapat berjalan dengan baik.',
    ),
    QuizQuestion(
      id: 'q3',
      category: 'error',
      question: 'Pesan error "NullCheckOperatorUsedOnNullValue" terjadi karena?',
      options: [
        'Kode berjalan terlalu lama',
        'Menggunakan operator `!` pada variabel yang bernilai null',
        'File tidak ditemukan',
        'Koneksi internet terputus',
      ],
      correctIndex: 1,
      explanation: 'Error ini terjadi di Dart/Flutter ketika operator `!` (null-assertion) digunakan pada variabel yang ternyata bernilai null.',
    ),
    QuizQuestion(
      id: 'q4',
      category: 'vocabulary',
      question: 'Dalam dokumentasi Flutter, kata "mutable" berarti?',
      options: [
        'Tetap / tidak bisa diubah',
        'Bisa berubah / dapat dimodifikasi',
        'Tersembunyi / tidak terlihat',
        'Hanya bisa dibaca',
      ],
      correctIndex: 1,
      explanation: '"Mutable" berarti sesuatu yang dapat diubah atau dimodifikasi. Lawan katanya adalah "immutable" yang berarti tidak dapat diubah.',
    ),
    QuizQuestion(
      id: 'q5',
      category: 'vocabulary',
      question: 'Apa arti "Asynchronous" dalam pemrograman?',
      options: [
        'Kode berjalan satu per satu secara berurutan',
        'Kode yang menghasilkan error',
        'Operasi yang berjalan di latar belakang tanpa menunggu selesai',
        'Kode yang sangat cepat',
      ],
      correctIndex: 2,
      explanation: '"Asynchronous" berarti operasi dapat berjalan di latar belakang. Program tidak perlu menunggu satu operasi selesai sebelum menjalankan operasi berikutnya.',
    ),
    QuizQuestion(
      id: 'q6',
      category: 'error',
      question: 'Error "404 Not Found" berarti?',
      options: [
        'Server sedang penuh',
        'Autentikasi gagal',
        'Halaman atau resource yang diminta tidak ada di server',
        'Request terlalu besar',
      ],
      correctIndex: 2,
      explanation: 'HTTP 404 adalah kode status yang menandakan server tidak dapat menemukan halaman atau resource yang diminta. Biasanya URL salah atau resource dihapus.',
    ),
    QuizQuestion(
      id: 'q7',
      category: 'vocabulary',
      question: 'Kata "Deprecated" dalam dokumentasi berarti?',
      options: [
        'Fitur baru yang direkomendasikan',
        'Fitur yang sudah tidak dianjurkan dan mungkin akan dihapus',
        'Fitur berbayar',
        'Fitur yang membutuhkan izin khusus',
      ],
      correctIndex: 1,
      explanation: '"Deprecated" menandakan bahwa suatu fitur, metode, atau fungsi sudah tidak direkomendasikan untuk digunakan dan akan dihapus di versi mendatang.',
    ),
    QuizQuestion(
      id: 'q8',
      category: 'error',
      question: 'Cara terbaik mengatasi "IndentationError" di Python adalah?',
      options: [
        'Menghapus semua kode dan menulis ulang',
        'Menggunakan spasi dan tab secara konsisten (pilih salah satu)',
        'Meng-install ulang Python',
        'Mengganti nama file',
      ],
      correctIndex: 1,
      explanation: 'Python sangat sensitif terhadap indentasi. Gunakan 4 spasi secara konsisten di seluruh kode. Jangan mencampur penggunaan spasi dan tab.',
    ),
    QuizQuestion(
      id: 'q9',
      category: 'vocabulary',
      question: 'Dalam konteks Git, apa itu "Repository"?',
      options: [
        'Aplikasi untuk menulis kode',
        'Tempat penyimpanan seluruh kode dan riwayat perubahan proyek',
        'Bahasa pemrograman',
        'Server untuk menjalankan program',
      ],
      correctIndex: 1,
      explanation: '"Repository" (repo) adalah tempat penyimpanan semua file kode beserta seluruh riwayat perubahannya. Bisa disimpan secara lokal atau di platform seperti GitHub.',
    ),
    QuizQuestion(
      id: 'q10',
      category: 'vocabulary',
      question: 'Apa perbedaan antara "Parameter" dan "Argument"?',
      options: [
        'Keduanya sama persis, tidak ada perbedaan',
        'Parameter adalah nama di definisi fungsi, Argument adalah nilai yang dikirim saat pemanggilan',
        'Parameter adalah nilai, Argument adalah nama variabel',
        'Parameter hanya ada di Python, Argument hanya ada di Java',
      ],
      correctIndex: 1,
      explanation: '"Parameter" adalah variabel yang didefinisikan di tanda tangan fungsi. "Argument" adalah nilai aktual yang dikirimkan saat memanggil fungsi tersebut.',
    ),
    QuizQuestion(
      id: 'q11',
      category: 'error',
      question: '"StackOverflowError" paling sering disebabkan oleh?',
      options: [
        'Koneksi database gagal',
        'File terlalu besar',
        'Fungsi rekursif yang tidak memiliki kondisi berhenti',
        'Variabel belum dideklarasikan',
      ],
      correctIndex: 2,
      explanation: 'StackOverflow terjadi saat fungsi memanggil dirinya sendiri (rekursi) tanpa batas. Setiap pemanggilan membutuhkan memori, sehingga memori habis dan terjadi overflow.',
    ),
    QuizQuestion(
      id: 'q12',
      category: 'vocabulary',
      question: 'Apa yang dilakukan perintah "git commit" dalam Git?',
      options: [
        'Menghapus semua perubahan',
        'Menyimpan snapshot perubahan ke riwayat repository',
        'Mengunduh kode dari server',
        'Membuat branch baru',
      ],
      correctIndex: 1,
      explanation: '"git commit" menyimpan perubahan yang sudah di-stage ke dalam riwayat repository sebagai sebuah snapshot. Setiap commit memiliki pesan yang menjelaskan perubahannya.',
    ),
    QuizQuestion(
      id: 'q13',
      category: 'vocabulary',
      question: 'Dalam Flutter, "Widget" adalah?',
      options: [
        'Bahasa pemrograman khusus Flutter',
        'Setiap elemen antarmuka pengguna (UI) di Flutter',
        'Nama file utama proyek Flutter',
        'Plugin tambahan yang harus diunduh',
      ],
      correctIndex: 1,
      explanation: 'Di Flutter, segalanya adalah Widget. Widget adalah blok bangunan dasar UI - mulai dari teks, tombol, hingga layout keseluruhan halaman.',
    ),
    QuizQuestion(
      id: 'q14',
      category: 'error',
      question: 'Error "401 Unauthorized" biasanya terjadi karena?',
      options: [
        'Kode program terlalu panjang',
        'Server tidak merespons',
        'Token autentikasi tidak valid atau tidak disertakan',
        'Database penuh',
      ],
      correctIndex: 2,
      explanation: 'HTTP 401 berarti request tidak memiliki kredensial autentikasi yang valid. Pastikan token JWT atau API key disertakan dengan benar di header request.',
    ),
    QuizQuestion(
      id: 'q15',
      category: 'vocabulary',
      question: 'Apa arti kata "Returns" dalam dokumentasi fungsi?',
      options: [
        'Kembali ke halaman sebelumnya',
        'Nilai yang dihasilkan dan diberikan kembali oleh fungsi',
        'Menghapus nilai variabel',
        'Membatalkan operasi',
      ],
      correctIndex: 1,
      explanation: '"Returns" menjelaskan nilai apa yang akan dihasilkan (dikembalikan) oleh fungsi setelah selesai dieksekusi. Contoh: fungsi penjumlahan "returns" hasil penjumlahan.',
    ),
  ];
}
