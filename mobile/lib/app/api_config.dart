class ApiConfig {
  // =========================================================================
  // KONFIGURASI BASE URL API
  // =========================================================================
  // 
  // 1. EMULATOR ANDROID:
  //    Gunakan 'http://10.0.2.2/...' karena 'localhost' pada emulator Android
  //    mengacu pada perangkat emulator itu sendiri, bukan PC Anda.
  //    Contoh: 'http://10.0.2.2/itenglishlearn-api/api' jika ditaruh di folder
  //    C:\laragon\www\itenglishlearn-api\api
  //
  // 2. SIMULATOR IOS / EMULATOR WEB:
  //    Gunakan 'http://localhost/...'
  //
  // 3. HP FISIK (Android/iOS):
  //    Gunakan IP lokal PC Anda (contoh: 'http://192.168.1.10/...') dan pastikan
  //    HP dan PC terhubung ke jaringan Wi-Fi yang sama.
  //
  // =========================================================================
  
  // Ubah URL di bawah ini sesuai dengan konfigurasi Laragon/XAMPP Anda
  static const String baseUrl = 'http://10.0.2.2/api';
  
  // Alternatif URL jika menggunakan folder tugas_besar_ppb langsung di htdocs/www:
  // static const String baseUrl = 'http://10.0.2.2/tugas_besar_ppb/backend_native/api';
}
