import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/theme.dart';
import '../../data/dummy_data.dart';
import '../../models/quiz_question.dart';
import '../../providers/progress_provider.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with TickerProviderStateMixin {
  final List<QuizQuestion> _questions = DummyData.quizQuestions;
  int _currentIndex = 0;
  final List<int> _selectedAnswers = [];
  int? _selectedOption;
  bool _answered = false;
  late AnimationController _progressAnim;
  late AnimationController _shakeAnim;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _progressAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _shakeAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 8).animate(
      CurvedAnimation(parent: _shakeAnim, curve: Curves.elasticIn),
    );
    _updateProgress();
  }

  void _updateProgress() {
    _progressAnim.animateTo(
      (_currentIndex + 1) / _questions.length,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _progressAnim.dispose();
    _shakeAnim.dispose();
    super.dispose();
  }

  void _selectOption(int index) {
    if (_answered) return;
    setState(() {
      _selectedOption = index;
      _answered = true;
    });

    final correct = _questions[_currentIndex].correctIndex;
    if (index != correct) {
      _shakeAnim.forward(from: 0);
    }
  }

  void _nextQuestion() {
    if (_selectedOption == null) return;
    _selectedAnswers.add(_selectedOption!);

    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
        _answered = false;
      });
      _updateProgress();
    } else {
      // Finish quiz
      final correct = _selectedAnswers
          .asMap()
          .entries
          .where((e) => e.value == _questions[e.key].correctIndex)
          .length;

      final result = QuizResult(
        totalQuestions: _questions.length,
        correctAnswers: correct,
        selectedAnswers: List.from(_selectedAnswers),
        completedAt: DateTime.now(),
      );

      context.read<ProgressProvider>().addQuizResult(result);
      Navigator.pushReplacementNamed(
        context,
        '/quiz-result',
        arguments: result,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_currentIndex];
    final correctIndex = q.correctIndex;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Quiz ${_currentIndex + 1} / ${_questions.length}'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4A148C), Color(0xFF6A1B9A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => _showExitDialog(),
        ),
      ),
      body: Column(
        children: [
          // Progress bar
          Container(
            color: const Color(0xFF6A1B9A),
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Soal ${_currentIndex + 1}',
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 11),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        q.category == 'vocabulary' ? '📖 Vocabulary' : '⚠️ Error',
                        style: const TextStyle(
                            color: Colors.white, fontSize: 10),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                AnimatedBuilder(
                  animation: _progressAnim,
                  builder: (_, __) => ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: _progressAnim.value,
                      backgroundColor: Colors.white30,
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(Colors.white),
                      minHeight: 6,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Question card
                  AnimatedBuilder(
                    animation: _shakeAnimation,
                    builder: (_, child) => Transform.translate(
                      offset: Offset(_shakeAnimation.value * 
                          ((_shakeAnim.value * 10).toInt().isEven ? 1 : -1), 0),
                      child: child,
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF4A148C), Color(0xFF7B1FA2)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF6A1B9A).withOpacity(0.3),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('❓', style: TextStyle(fontSize: 28)),
                          const SizedBox(height: 12),
                          Text(
                            q.question,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Pilih jawaban yang benar:',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  // Options
                  ...q.options.asMap().entries.map((entry) {
                    final i = entry.key;
                    final opt = entry.value;
                    Color cardColor = Colors.white;
                    Color borderColor = AppColors.divider;
                    Color textColor = AppColors.textPrimary;
                    Widget? trailingIcon;

                    if (_answered) {
                      if (i == correctIndex) {
                        cardColor = AppColors.success.withOpacity(0.1);
                        borderColor = AppColors.success;
                        textColor = AppColors.success;
                        trailingIcon = const Icon(Icons.check_circle,
                            color: AppColors.success, size: 22);
                      } else if (i == _selectedOption && i != correctIndex) {
                        cardColor = AppColors.error.withOpacity(0.08);
                        borderColor = AppColors.error;
                        textColor = AppColors.error;
                        trailingIcon = const Icon(Icons.cancel,
                            color: AppColors.error, size: 22);
                      }
                    } else if (_selectedOption == i) {
                      cardColor = AppColors.primary.withOpacity(0.08);
                      borderColor = AppColors.primary;
                      textColor = AppColors.primary;
                    }

                    return GestureDetector(
                      onTap: () => _selectOption(i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: borderColor, width: 1.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                color: borderColor.withOpacity(0.15),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  ['A', 'B', 'C', 'D'][i],
                                  style: TextStyle(
                                    color: textColor,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                opt,
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  height: 1.4,
                                ),
                              ),
                            ),
                            if (trailingIcon != null) trailingIcon,
                          ],
                        ),
                      ),
                    );
                  }),
                  // Explanation
                  if (_answered) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3E5F5),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: const Color(0xFF6A1B9A).withOpacity(0.25)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Text('📝', style: TextStyle(fontSize: 16)),
                              SizedBox(width: 8),
                              Text(
                                'Penjelasan',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                  color: Color(0xFF4A148C),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            q.explanation,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _nextQuestion,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6A1B9A),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                        ),
                        child: Text(
                          _currentIndex < _questions.length - 1
                              ? 'Soal Berikutnya →'
                              : 'Lihat Hasil Quiz 🏆',
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showExitDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Keluar Quiz?'),
        content: const Text(
            'Progress quiz ini tidak akan disimpan. Yakin ingin keluar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Lanjut Quiz'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }
}
