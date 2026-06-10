import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../app/api_config.dart';
import '../models/vocabulary.dart';

class VocabProvider with ChangeNotifier {
  List<VocabularyItem> _vocabularies = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<VocabularyItem> get vocabularies => _vocabularies;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // Mendapatkan kategori unik secara dinamis dari data vocabulary yang ada
  List<String> get categories {
    final cats = _vocabularies.map((v) => v.category).toSet().toList();
    cats.sort();
    return ['Semua', ...cats];
  }

  // 1. Fetch data dari API
  Future<void> fetchVocabularies({String search = ''}) async {
    _isLoading = true;
    _errorMessage = '';
    // Kami memberitahu listener agar UI menampilkan loading indicator
    notifyListeners();

    try {
      final url = Uri.parse('${ApiConfig.baseUrl}/vocabularies/index.php?search=${Uri.encodeComponent(search)}');
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          final List<dynamic> list = data['data'];
          _vocabularies = list.map((item) => VocabularyItem.fromJson(item)).toList();
        } else {
          _errorMessage = data['message'] ?? 'Gagal memuat data dari server';
        }
      } else {
        _errorMessage = 'Server merespon dengan status: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Koneksi gagal: Pastikan server Laragon/XAMPP aktif dan IP API Config benar.';
      debugPrint('Error fetchVocabularies: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // 2. Tambah data baru via API
  Future<bool> addVocabulary(VocabularyItem item) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final url = Uri.parse('${ApiConfig.baseUrl}/vocabularies/store.php');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(item.toJson()),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          // Muat ulang data terbaru agar UI sinkron
          await fetchVocabularies();
          return true;
        } else {
          _errorMessage = data['message'] ?? 'Gagal menyimpan data';
        }
      } else {
        _errorMessage = 'Gagal menyimpan data. Status: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Koneksi gagal saat menambah data.';
      debugPrint('Error addVocabulary: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return false;
  }

  // 3. Update data via API
  Future<bool> updateVocabulary(VocabularyItem item) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final url = Uri.parse('${ApiConfig.baseUrl}/vocabularies/update.php?id=${item.id}');
      final response = await http.put(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(item.toJson()),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          // Muat ulang data terbaru
          await fetchVocabularies();
          return true;
        } else {
          _errorMessage = data['message'] ?? 'Gagal mengupdate data';
        }
      } else {
        _errorMessage = 'Gagal mengupdate data. Status: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Koneksi gagal saat mengupdate data.';
      debugPrint('Error updateVocabulary: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return false;
  }

  // 4. Hapus data via API
  Future<bool> deleteVocabulary(String id) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final url = Uri.parse('${ApiConfig.baseUrl}/vocabularies/delete.php?id=$id');
      final response = await http.delete(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          // Muat ulang data terbaru
          await fetchVocabularies();
          return true;
        } else {
          _errorMessage = data['message'] ?? 'Gagal menghapus data';
        }
      } else {
        _errorMessage = 'Gagal menghapus data. Status: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Koneksi gagal saat menghapus data.';
      debugPrint('Error deleteVocabulary: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return false;
  }
}
