import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthProvider extends ChangeNotifier {
  AppUser? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  AppUser? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _currentUser != null;
  String? get errorMessage => _errorMessage;

  // Dummy credentials (tetap dipertahankan)
  static const _dummyUsers = [
    {'email': 'mahasiswa@its.ac.id', 'password': '123456', 'name': 'Budi Santoso'},
    {'email': 'programmer@itlearn.com', 'password': 'password', 'name': 'Siti Rahayu'},
    {'email': 'admin@itenglish.app', 'password': 'admin123', 'name': 'Admin ITEnglish'},
  ];

  // Cek apakah ada sesi Firebase atau SharedPreferences yang masih aktif saat app dibuka ulang.
  Future<bool> checkExistingSession() async {
    // 1. Cek sesi Firebase
    final firebaseUser = _firebaseAuth.currentUser;
    if (firebaseUser != null) {
      _currentUser = AppUser(
        id: firebaseUser.uid,
        name: firebaseUser.displayName ?? 'Pengguna',
        email: firebaseUser.email ?? '',
        photoUrl: firebaseUser.photoURL,
        isGoogleUser: true,
      );
      notifyListeners();
      return true;
    }

    // 2. Cek SharedPreferences (untuk dummy login / guest)
    try {
      final prefs = await SharedPreferences.getInstance();
      final isLoggedIn = prefs.getBool('is_logged_in') ?? false;
      if (isLoggedIn) {
        final id = prefs.getString('user_id') ?? '';
        final name = prefs.getString('user_name') ?? 'Pengguna';
        final email = prefs.getString('user_email') ?? '';
        final photoUrl = prefs.getString('user_photo_url');
        final isGuest = prefs.getBool('user_is_guest') ?? false;
        final isGoogleUser = prefs.getBool('user_is_google') ?? false;

        _currentUser = AppUser(
          id: id,
          name: name,
          email: email,
          photoUrl: photoUrl,
          isGuest: isGuest,
          isGoogleUser: isGoogleUser,
        );
        notifyListeners();
        return true;
      }
    } catch (e) {
      debugPrint('[Auth] Error checking SharedPreferences session: $e');
    }
    return false;
  }

  // ─── Login dummy (tetap) ─────────────────────────────────────────────────

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 1200));

    final user = _dummyUsers.where(
      (u) => u['email'] == email.trim() && u['password'] == password,
    ).firstOrNull;

    if (user != null) {
      _currentUser = AppUser(
        id: 'user_${email.hashCode}',
        name: user['name']!,
        email: user['email']!,
      );
      await _saveSessionToPrefs(_currentUser!);
      _isLoading = false;
      notifyListeners();
      return true;
    } else {
      _errorMessage = 'Email atau password salah. Coba: mahasiswa@its.ac.id / 123456';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // ─── Register dummy (tetap) ──────────────────────────────────────────────

  Future<bool> register(String name, String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 1200));

    if (name.trim().isEmpty || email.trim().isEmpty || password.isEmpty) {
      _errorMessage = 'Semua field harus diisi.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    _currentUser = AppUser(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name.trim(),
      email: email.trim(),
    );
    await _saveSessionToPrefs(_currentUser!);
    _isLoading = false;
    notifyListeners();
    return true;
  }

  // ─── Google Sign-In (google_sign_in v7 API) ──────────────────────────────

  Future<bool> signInWithGoogle() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // 1. Gunakan API baru google_sign_in v7: authenticate()
      final googleSignIn = GoogleSignIn.instance;
      GoogleSignInAccount? googleAccount;

      if (googleSignIn.supportsAuthenticate()) {
        googleAccount = await googleSignIn.authenticate();
      } else {
        _errorMessage = 'Google Sign-In tidak didukung pada platform ini.';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // 2. Dapatkan auth credentials dari Google
      final googleAuth = await googleAccount.authentication;

      final String? idToken = googleAuth.idToken;

      if (idToken == null) {
        _errorMessage = 'Gagal mendapatkan token autentikasi dari Google.';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Buat credential Firebase menggunakan idToken
      final credential = GoogleAuthProvider.credential(
        idToken: idToken,
      );

      // 3. Login ke Firebase dengan credential Google
      final userCredential =
          await _firebaseAuth.signInWithCredential(credential);
      final firebaseUser = userCredential.user;

      if (firebaseUser == null) {
        _errorMessage = 'Gagal mendapatkan data pengguna dari Firebase.';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // 4. Simpan ke state lokal
      _currentUser = AppUser(
        id: firebaseUser.uid,
        name: firebaseUser.displayName ?? googleAccount.displayName ?? 'Pengguna',
        email: firebaseUser.email ?? googleAccount.email,
        photoUrl: firebaseUser.photoURL ?? googleAccount.photoUrl,
        isGoogleUser: true,
      );

      await _saveSessionToPrefs(_currentUser!);
      _isLoading = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      _errorMessage = _friendlyFirebaseError(e.code);
      _isLoading = false;
      notifyListeners();
      return false;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        _errorMessage = 'Login dengan Google dibatalkan.';
      } else {
        _errorMessage = 'Gagal login dengan Google: ${e.description ?? e.code.name}';
      }
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan saat login Google. Coba lagi.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // ─── Guest ───────────────────────────────────────────────────────────────

  Future<void> loginAsGuest() async {
    _currentUser = AppUser.guest();
    notifyListeners();
    await _saveSessionToPrefs(_currentUser!);
  }

  // ─── Logout ──────────────────────────────────────────────────────────────

  Future<void> logout() async {
    try {
      if (_currentUser?.isGoogleUser == true) {
        await GoogleSignIn.instance.signOut();
        await _firebaseAuth.signOut();
      }
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
    } catch (e) {
      debugPrint('[Auth] Logout error: $e');
    }
    _currentUser = null;
    _errorMessage = null;
    notifyListeners();
  }

  // ─── Helper ──────────────────────────────────────────────────────────────

  Future<void> _saveSessionToPrefs(AppUser user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('is_logged_in', true);
      await prefs.setString('user_id', user.id);
      await prefs.setString('user_name', user.name);
      await prefs.setString('user_email', user.email);
      if (user.photoUrl != null) {
        await prefs.setString('user_photo_url', user.photoUrl!);
      } else {
        await prefs.remove('user_photo_url');
      }
      await prefs.setBool('user_is_guest', user.isGuest);
      await prefs.setBool('user_is_google', user.isGoogleUser);
    } catch (e) {
      debugPrint('[Auth] Error saving session to SharedPreferences: $e');
    }
  }

  String _friendlyFirebaseError(String code) {
    switch (code) {
      case 'account-exists-with-different-credential':
        return 'Email ini sudah digunakan dengan metode login lain.';
      case 'network-request-failed':
        return 'Tidak ada koneksi internet. Periksa jaringan Anda.';
      case 'user-disabled':
        return 'Akun ini telah dinonaktifkan.';
      default:
        return 'Login gagal (kode: $code). Coba lagi.';
    }
  }
}
