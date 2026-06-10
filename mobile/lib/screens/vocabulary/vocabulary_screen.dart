import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/theme.dart';
import '../../models/vocabulary.dart';
import '../../providers/progress_provider.dart';
import '../../providers/vocab_provider.dart';

class VocabularyScreen extends StatefulWidget {
  const VocabularyScreen({super.key});

  @override
  State<VocabularyScreen> createState() => _VocabularyScreenState();
}

class _VocabularyScreenState extends State<VocabularyScreen> {
  String _searchQuery = '';
  String _selectedCategory = 'Semua';
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Memuat data pertama kali ketika screen dibuka
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VocabProvider>().fetchVocabularies();
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // Melakukan filtering data secara lokal setelah ditarik dari API
  List<VocabularyItem> _getFiltered(List<VocabularyItem> vocabularies) {
    return vocabularies.where((v) {
      final matchSearch = _searchQuery.isEmpty ||
          v.term.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          v.translation.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchCat =
          _selectedCategory == 'Semua' || v.category == _selectedCategory;
      return matchSearch && matchCat;
    }).toList();
  }

  void _showDetail(VocabularyItem item) {
    context.read<ProgressProvider>().markVocabViewed();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _VocabDetailSheet(item: item, parentContext: context),
    );
  }

  // Membuka Form dialog untuk Tambah / Edit data
  void _showFormDialog({VocabularyItem? item}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogCtx) => _VocabFormDialog(
        item: item,
        onSave: (newItem) async {
          final messenger = ScaffoldMessenger.of(context);
          final provider = context.read<VocabProvider>();
          
          bool success;
          if (item == null) {
            success = await provider.addVocabulary(newItem);
          } else {
            success = await provider.updateVocabulary(newItem);
          }
          
          if (success && dialogCtx.mounted) {
            Navigator.pop(dialogCtx);
            messenger.showSnackBar(
              SnackBar(
                content: Text(item == null 
                    ? 'Data berhasil ditambahkan!' 
                    : 'Data berhasil diperbarui!'),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
              ),
            );
          } else if (!success) {
            messenger.showSnackBar(
              SnackBar(
                content: Text(provider.errorMessage),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vocabProvider = context.watch<VocabProvider>();
    final categories = vocabProvider.categories;
    final filteredList = _getFiltered(vocabProvider.vocabularies);
    final isLoading = vocabProvider.isLoading;
    final errorMsg = vocabProvider.errorMessage;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Vocabulary IT'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFormDialog(),
        backgroundColor: AppColors.primary,
        tooltip: 'Tambah Kosakata',
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            color: AppColors.primary,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (v) => setState(() => _searchQuery = v),
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Cari vocabulary...',
                hintStyle: const TextStyle(color: Colors.white60),
                prefixIcon: const Icon(Icons.search, color: Colors.white70),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Colors.white70),
                        onPressed: () {
                          _searchCtrl.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white.withOpacity(0.2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Colors.white38),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          
          // Category filter
          if (!isLoading && errorMsg.isEmpty && vocabProvider.vocabularies.isNotEmpty)
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: categories.length,
                itemBuilder: (_, i) {
                  final cat = categories[i];
                  final selected = cat == _selectedCategory;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedCategory = cat),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: selected ? AppColors.primary : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: selected ? AppColors.primary : AppColors.divider,
                          ),
                          boxShadow: selected
                              ? [
                                  BoxShadow(
                                    color: AppColors.primary.withOpacity(0.3),
                                    blurRadius: 6,
                                    offset: const Offset(0, 3),
                                  )
                                ]
                              : [],
                        ),
                        child: Text(
                          cat,
                          style: TextStyle(
                            color: selected ? Colors.white : AppColors.textSecondary,
                            fontSize: 12,
                            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

          // Main body content
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => vocabProvider.fetchVocabularies(search: _searchQuery),
              color: AppColors.primary,
              child: _buildBodyContent(isLoading, errorMsg, filteredList, vocabProvider),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBodyContent(
    bool isLoading,
    String errorMsg,
    List<VocabularyItem> filteredList,
    VocabProvider provider,
  ) {
    // 1. Loading state (hanya jika data local masih kosong)
    if (isLoading && provider.vocabularies.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    // 2. Error state (koneksi terputus / IP salah)
    if (errorMsg.isNotEmpty && provider.vocabularies.isEmpty) {
      return SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(24),
        child: Container(
          height: 300,
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🔌', style: TextStyle(fontSize: 48)),
              const SizedBox(height: 16),
              Text(
                errorMsg,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () => provider.fetchVocabularies(),
                icon: const Icon(Icons.refresh, color: Colors.white),
                label: const Text('Coba Lagi', style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ),
      );
    }

    // 3. Empty state
    if (filteredList.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.2),
          const Center(
            child: Column(
              children: [
                Text('🔍', style: TextStyle(fontSize: 48)),
                SizedBox(height: 12),
                Text(
                  'Tidak ada hasil',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }

    // 4. Data list
    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 80), // Beri padding bawah agar tidak tertutup FAB
      itemCount: filteredList.length,
      itemBuilder: (_, i) {
        final item = filteredList[i];
        return _VocabCard(
          item: item,
          onTap: () => _showDetail(item),
        );
      },
    );
  }
}

// =========================================================================
// KARTU DAFTAR VOCABULARY
// =========================================================================
class _VocabCard extends StatelessWidget {
  final VocabularyItem item;
  final VoidCallback onTap;
  const _VocabCard({required this.item, required this.onTap});

  Color get _categoryColor {
    switch (item.category.trim()) {
      case 'Basics': return AppColors.primary;
      case 'OOP': return const Color(0xFF6A1B9A);
      case 'Web & Backend': return const Color(0xFF00897B);
      case 'Error Handling': return AppColors.error;
      case 'Advanced': return const Color(0xFFE65100);
      case 'Flutter': return const Color(0xFF0277BD);
      case 'Version Control': return const Color(0xFF2E7D32);
      default: return const Color(0xFF607D8B);
    }
  }

  @override
  Widget build(BuildContext context) {
    final termInitial = item.term.isNotEmpty ? item.term[0].toUpperCase() : '?';
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Letter avatar
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: _categoryColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  termInitial,
                  style: TextStyle(
                    color: _categoryColor,
                    fontWeight: FontWeight.w800,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.term,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: _categoryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          item.category,
                          style: TextStyle(
                            color: _categoryColor,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (item.pronunciation.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      item.pronunciation,
                      style: const TextStyle(color: AppColors.textHint, fontSize: 11),
                    ),
                  ],
                  const SizedBox(height: 3),
                  Text(
                    item.translation,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textHint),
          ],
        ),
      ),
    );
  }
}

// =========================================================================
// BOTTOM SHEET DETAIL VOCABULARY DENGAN AKSI EDIT & DELETE
// =========================================================================
class _VocabDetailSheet extends StatelessWidget {
  final VocabularyItem item;
  final BuildContext parentContext;

  const _VocabDetailSheet({
    required this.item,
    required this.parentContext,
  });

  void _confirmDelete(BuildContext sheetContext) {
    showDialog(
      context: sheetContext,
      builder: (dialogCtx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Hapus Kosakata', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text('Apakah Anda yakin ingin menghapus kosakata "${item.term}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: const Text('Batal', style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(parentContext);
              final provider = parentContext.read<VocabProvider>();
              
              Navigator.pop(dialogCtx); // tutup dialog konfirmasi
              Navigator.pop(sheetContext); // tutup bottom sheet
              
              final success = await provider.deleteVocabulary(item.id);
              if (success) {
                messenger.showSnackBar(
                  const SnackBar(
                    content: Text('Kosakata berhasil dihapus'),
                    backgroundColor: Colors.green,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              } else {
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(provider.errorMessage),
                    backgroundColor: Colors.red,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (_, ctrl) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SingleChildScrollView(
          controller: ctrl,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle top bar sheet
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              // Header dengan Gradasi dan tombol aksi CRUD
              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.gradientStart, AppColors.gradientEnd],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.term,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          if (item.pronunciation.isNotEmpty) ...[
                            Text(
                              item.pronunciation,
                              style: const TextStyle(color: Colors.white70, fontSize: 14),
                            ),
                          ],
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              item.category,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Tombol Edit & Hapus
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit_outlined, color: Colors.white, size: 24),
                          tooltip: 'Edit Kosakata',
                          onPressed: () {
                            Navigator.pop(context); // Tutup bottom sheet
                            // Buka form dialog menggunakan screen context
                            final state = parentContext.findAncestorStateOfType<_VocabularyScreenState>();
                            state?._showFormDialog(item: item);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.white70, size: 24),
                          tooltip: 'Hapus Kosakata',
                          onPressed: () => _confirmDelete(context),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _DetailSection(
                      icon: Icons.translate,
                      title: 'Arti Bahasa Indonesia',
                      content: item.translation,
                      color: AppColors.primary,
                    ),
                    if (item.example.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      _DetailSection(
                        icon: Icons.code,
                        title: 'Contoh dalam Programming',
                        content: item.example,
                        color: const Color(0xFF00897B),
                      ),
                    ],
                    if (item.exampleTranslation.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFF00897B).withOpacity(0.06),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFF00897B).withOpacity(0.2),
                          ),
                        ),
                        child: Text(
                          '🇮🇩  ${item.exampleTranslation}',
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;
  final Color color;
  const _DetailSection({
    required this.icon,
    required this.title,
    required this.content,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: color.withOpacity(0.06),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.2)),
          ),
          child: Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}

// =========================================================================
// DIALOG FORM TAMBAH & EDIT
// =========================================================================
class _VocabFormDialog extends StatefulWidget {
  final VocabularyItem? item;
  final Function(VocabularyItem) onSave;

  const _VocabFormDialog({this.item, required this.onSave});

  @override
  State<_VocabFormDialog> createState() => _VocabFormDialogState();
}

class _VocabFormDialogState extends State<_VocabFormDialog> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _termCtrl;
  late TextEditingController _pronCtrl;
  late TextEditingController _transCtrl;
  late TextEditingController _exCtrl;
  late TextEditingController _exTransCtrl;
  late TextEditingController _catCtrl;

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    _termCtrl = TextEditingController(text: item?.term ?? '');
    _pronCtrl = TextEditingController(text: item?.pronunciation ?? '');
    _transCtrl = TextEditingController(text: item?.translation ?? '');
    _exCtrl = TextEditingController(text: item?.example ?? '');
    _exTransCtrl = TextEditingController(text: item?.exampleTranslation ?? '');
    _catCtrl = TextEditingController(text: item?.category ?? '');
  }

  @override
  void dispose() {
    _termCtrl.dispose();
    _pronCtrl.dispose();
    _transCtrl.dispose();
    _exCtrl.dispose();
    _exTransCtrl.dispose();
    _catCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final newItem = VocabularyItem(
        id: widget.item?.id ?? '',
        term: _termCtrl.text.trim(),
        pronunciation: _pronCtrl.text.trim(),
        translation: _transCtrl.text.trim(),
        example: _exCtrl.text.trim(),
        exampleTranslation: _exTransCtrl.text.trim(),
        category: _catCtrl.text.trim(),
      );
      widget.onSave(newItem);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.item != null;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(
        isEdit ? 'Ubah Kosakata' : 'Tambah Kosakata Baru',
        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: AppColors.textPrimary),
      ),
      content: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildField(
                  label: 'English Term (Wajib)',
                  hint: 'Contoh: Interface',
                  controller: _termCtrl,
                  validator: (v) => v == null || v.trim().isEmpty ? 'Term tidak boleh kosong' : null,
                ),
                const SizedBox(height: 12),
                _buildField(
                  label: 'Pronunciation (Opsional)',
                  hint: 'Contoh: /ˈɪntəfeɪs/',
                  controller: _pronCtrl,
                ),
                const SizedBox(height: 12),
                _buildField(
                  label: 'Indonesian Meaning (Wajib)',
                  hint: 'Contoh: Antarmuka yang menghubungkan...',
                  controller: _transCtrl,
                  maxLines: 2,
                  validator: (v) => v == null || v.trim().isEmpty ? 'Arti tidak boleh kosong' : null,
                ),
                const SizedBox(height: 12),
                _buildField(
                  label: 'Category (Wajib)',
                  hint: 'Contoh: OOP, Basics, Web & Backend',
                  controller: _catCtrl,
                  validator: (v) => v == null || v.trim().isEmpty ? 'Kategori tidak boleh kosong' : null,
                ),
                const SizedBox(height: 12),
                _buildField(
                  label: 'Example Usage (Opsional)',
                  hint: 'Contoh: Implement the interface to define required methods.',
                  controller: _exCtrl,
                  maxLines: 2,
                ),
                const SizedBox(height: 12),
                _buildField(
                  label: 'Example Translation (Opsional)',
                  hint: 'Contoh: Implementasikan antarmuka untuk mendefinisikan metode...',
                  controller: _exTransCtrl,
                  maxLines: 2,
                ),
              ],
            ),
          ),
        ),
      ),
      actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal', style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold)),
        ),
        ElevatedButton(
          onPressed: _submit,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          ),
          child: Text(
            isEdit ? 'Perbarui' : 'Simpan',
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildField({
    required String label,
    required String hint,
    required TextEditingController controller,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          validator: validator,
          style: const TextStyle(fontSize: 14),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.black26, fontSize: 13),
            filled: true,
            fillColor: Colors.grey.shade100,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
            ),
            errorStyle: const TextStyle(fontSize: 11, height: 0.8),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.error, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.error, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
