import 'package:flutter/material.dart';
import '../models/quiz_question.dart';

class ProgressProvider extends ChangeNotifier {
  int _quizCompleted = 0;
  int _totalScore = 0;
  int _vocabViewed = 0;
  int _errorLearned = 0;
  int _docsRead = 0;
  List<QuizResult> _quizHistory = [];

  int get quizCompleted => _quizCompleted;
  int get totalScore => _totalScore;
  int get vocabViewed => _vocabViewed;
  int get errorLearned => _errorLearned;
  int get docsRead => _docsRead;
  List<QuizResult> get quizHistory => _quizHistory;

  double get averageScore =>
      _quizCompleted == 0 ? 0 : _totalScore / _quizCompleted;

  double get overallProgress {
    const maxVocab = 30;
    const maxError = 12;
    const maxDocs = 3;
    final vocabP = (_vocabViewed / maxVocab).clamp(0.0, 1.0);
    final errorP = (_errorLearned / maxError).clamp(0.0, 1.0);
    final docsP = (_docsRead / maxDocs).clamp(0.0, 1.0);
    final quizP = (_quizCompleted / 5).clamp(0.0, 1.0);
    return ((vocabP + errorP + docsP + quizP) / 4);
  }

  void addQuizResult(QuizResult result) {
    _quizHistory.add(result);
    _quizCompleted++;
    _totalScore += result.score.round();
    notifyListeners();
  }

  void markVocabViewed() {
    if (_vocabViewed < 30) {
      _vocabViewed++;
      notifyListeners();
    }
  }

  void markErrorLearned() {
    if (_errorLearned < 12) {
      _errorLearned++;
      notifyListeners();
    }
  }

  void markDocRead() {
    if (_docsRead < 3) {
      _docsRead++;
      notifyListeners();
    }
  }

  void reset() {
    _quizCompleted = 0;
    _totalScore = 0;
    _vocabViewed = 0;
    _errorLearned = 0;
    _docsRead = 0;
    _quizHistory = [];
    notifyListeners();
  }
}
