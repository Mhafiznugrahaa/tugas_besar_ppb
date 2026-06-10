class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String category; // 'vocabulary' | 'error'

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.category,
  });
}

class QuizResult {
  final int totalQuestions;
  final int correctAnswers;
  final List<int> selectedAnswers;
  final DateTime completedAt;

  QuizResult({
    required this.totalQuestions,
    required this.correctAnswers,
    required this.selectedAnswers,
    required this.completedAt,
  });

  double get score => (correctAnswers / totalQuestions) * 100;

  String get badge {
    if (score >= 85) return 'Excellent';
    if (score >= 60) return 'Intermediate';
    return 'Beginner';
  }

  String get badgeEmoji {
    if (score >= 85) return '🏆';
    if (score >= 60) return '⭐';
    return '📚';
  }
}
