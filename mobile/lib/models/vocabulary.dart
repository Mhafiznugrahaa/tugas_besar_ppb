class VocabularyItem {
  final String id;
  final String term;
  final String translation;
  final String category;
  final String example;
  final String exampleTranslation;
  final String pronunciation;

  const VocabularyItem({
    required this.id,
    required this.term,
    required this.translation,
    required this.category,
    required this.example,
    required this.exampleTranslation,
    required this.pronunciation,
  });

  // Factory untuk memetakan JSON dari PHP API ke Flutter Model
  factory VocabularyItem.fromJson(Map<String, dynamic> json) {
    return VocabularyItem(
      id: (json['id'] ?? '').toString(),
      term: json['english_term'] ?? '',
      translation: json['indonesian_meaning'] ?? '',
      category: json['category'] ?? '',
      example: json['example_usage'] ?? '',
      exampleTranslation: json['example_translation'] ?? '',
      pronunciation: json['pronunciation'] ?? '',
    );
  }

  // Mengubah Flutter Model ke format JSON yang dimengerti PHP API
  Map<String, dynamic> toJson() {
    return {
      'english_term': term,
      'indonesian_meaning': translation,
      'category': category,
      'example_usage': example,
      'example_translation': exampleTranslation,
      'pronunciation': pronunciation,
    };
  }

  // Method helper untuk meng-copy model dengan perubahan field tertentu
  VocabularyItem copyWith({
    String? id,
    String? term,
    String? translation,
    String? category,
    String? example,
    String? exampleTranslation,
    String? pronunciation,
  }) {
    return VocabularyItem(
      id: id ?? this.id,
      term: term ?? this.term,
      translation: translation ?? this.translation,
      category: category ?? this.category,
      example: example ?? this.example,
      exampleTranslation: exampleTranslation ?? this.exampleTranslation,
      pronunciation: pronunciation ?? this.pronunciation,
    );
  }
}
