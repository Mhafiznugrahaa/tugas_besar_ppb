import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../data/dummy_data.dart';
import '../../models/quiz_question.dart';

class QuizResultScreen extends StatefulWidget {
  const QuizResultScreen({super.key});

  @override
  State<QuizResultScreen> createState() => _QuizResultScreenState();
}

class _QuizResultScreenState extends State<QuizResultScreen>
    with TickerProviderStateMixin {
  late AnimationController _scoreAnim;
  late AnimationController _badgeAnim;
  late Animation<double> _scoreScale;
  late Animation<double> _badgeBounce;
  bool _showReview = false;

  @override
  void initState() {
    super.initState();
    _scoreAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _badgeAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _scoreScale = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _scoreAnim, curve: Curves.elasticOut),
    );
    _badgeBounce = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _badgeAnim, curve: Curves.bounceOut),
    );
    Future.delayed(const Duration(milliseconds: 300), () {
      _scoreAnim.forward();
      Future.delayed(const Duration(milliseconds: 500), () {
        _badgeAnim.forward();
      });
    });
  }

  @override
  void dispose() {
    _scoreAnim.dispose();
    _badgeAnim.dispose();
    super.dispose();
  }

  LinearGradient _resultGradient(double score) {
    if (score >= 85) {
      return const LinearGradient(
        colors: [Color(0xFF1B5E20), Color(0xFF43A047)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else if (score >= 60) {
      return const LinearGradient(
        colors: [Color(0xFF0D47A1), Color(0xFF1E88E5)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else {
      return const LinearGradient(
        colors: [Color(0xFFE65100), Color(0xFFFB8C00)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final result = ModalRoute.of(context)!.settings.arguments as QuizResult;
    final questions = DummyData.quizQuestions;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Result header
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: _resultGradient(result.score),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(36),
                  bottomRight: Radius.circular(36),
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 36),
                  child: Column(
                    children: [
                      // Badge animation
                      ScaleTransition(
                        scale: _badgeBounce,
                        child: Text(
                          result.badgeEmoji,
                          style: const TextStyle(fontSize: 72),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        result.badge,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _getBadgeMessage(result.score),
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 13),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 28),
                      // Score circle
                      ScaleTransition(
                        scale: _scoreScale,
                        child: Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.18),
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: Colors.white38, width: 3),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${result.score.toInt()}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 48,
                                  fontWeight: FontWeight.w800,
                                  height: 1,
                                ),
                              ),
                              const Text(
                                'Poin',
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Stats row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _StatChip(
                            label: 'Benar',
                            value: '${result.correctAnswers}',
                            icon: '✅',
                          ),
                          _StatChip(
                            label: 'Salah',
                            value:
                                '${result.totalQuestions - result.correctAnswers}',
                            icon: '❌',
                          ),
                          _StatChip(
                            label: 'Total',
                            value: '${result.totalQuestions}',
                            icon: '📝',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () =>
                              Navigator.pushReplacementNamed(context, '/home'),
                          icon: const Icon(Icons.home_outlined,
                              color: AppColors.primary),
                          label: const Text(
                            'Ke Beranda',
                            style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600),
                          ),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: const BorderSide(color: AppColors.primary),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () =>
                              Navigator.pushReplacementNamed(context, '/quiz'),
                          icon: const Icon(Icons.refresh, color: Colors.white),
                          label: const Text(
                            'Ulangi Quiz',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6A1B9A),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Review toggle
                  GestureDetector(
                    onTap: () =>
                        setState(() => _showReview = !_showReview),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.divider),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            children: [
                              Text('🔍', style: TextStyle(fontSize: 18)),
                              SizedBox(width: 10),
                              Text(
                                'Lihat Review Jawaban',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                          Icon(
                            _showReview
                                ? Icons.keyboard_arrow_up_rounded
                                : Icons.keyboard_arrow_down_rounded,
                            color: AppColors.textHint,
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Review list
                  if (_showReview) ...[
                    const SizedBox(height: 12),
                    ...questions.asMap().entries.map((entry) {
                      final i = entry.key;
                      final q = entry.value;
                      final selected = i < result.selectedAnswers.length
                          ? result.selectedAnswers[i]
                          : -1;
                      final isCorrect = selected == q.correctIndex;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isCorrect
                                ? AppColors.success.withOpacity(0.4)
                                : AppColors.error.withOpacity(0.4),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(isCorrect ? '✅' : '❌',
                                    style: const TextStyle(fontSize: 16)),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Soal ${i + 1}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12,
                                      color: isCorrect
                                          ? AppColors.success
                                          : AppColors.error,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              q.question,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w600,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (!isCorrect) ...[
                              Text(
                                'Jawabanmu: ${q.options[selected]}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppColors.error,
                                ),
                              ),
                              const SizedBox(height: 2),
                            ],
                            Text(
                              'Jawaban Benar: ${q.options[q.correctIndex]}',
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.success,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getBadgeMessage(double score) {
    if (score >= 85) return 'Luar biasa! Kamu sangat menguasai materi ini! 🎉';
    if (score >= 60) return 'Bagus! Terus berlatih untuk hasil lebih baik! 💪';
    return 'Jangan menyerah! Pelajari lagi materinya ya! 📚';
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final String icon;
  const _StatChip({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(icon, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 18,
            ),
          ),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 10),
          ),
        ],
      ),
    );
  }
}
