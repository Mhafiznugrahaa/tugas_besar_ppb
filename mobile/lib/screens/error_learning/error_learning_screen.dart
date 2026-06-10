import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/theme.dart';
import '../../data/dummy_data.dart';
import '../../models/error_message.dart';
import '../../providers/progress_provider.dart';

class ErrorLearningScreen extends StatefulWidget {
  const ErrorLearningScreen({super.key});

  @override
  State<ErrorLearningScreen> createState() => _ErrorLearningScreenState();
}

class _ErrorLearningScreenState extends State<ErrorLearningScreen> {
  int? _expandedIndex;

  Color _langColor(String lang) {
    if (lang.contains('Dart') || lang.contains('Flutter')) return const Color(0xFF0277BD);
    if (lang.contains('JavaScript') || lang.contains('Node')) return const Color(0xFFF9A825);
    if (lang.contains('Python')) return const Color(0xFF2E7D32);
    if (lang.contains('Java')) return const Color(0xFFE65100);
    if (lang.contains('Git')) return const Color(0xFF6D4C41);
    if (lang.contains('General')) return AppColors.textSecondary;
    return AppColors.primary;
  }

  @override
  Widget build(BuildContext context) {
    final errors = DummyData.errorMessages;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Error Message Learning'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFC62828), Color(0xFFE53935)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          // Header banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFC62828), Color(0xFFE53935)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Row(
              children: [
                const Text('⚠️', style: TextStyle(fontSize: 36)),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pelajari Error Message',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Tap kartu untuk melihat penjelasan & tips',
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${errors.length} Error',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              itemCount: errors.length,
              itemBuilder: (_, i) {
                final err = errors[i];
                final isExpanded = _expandedIndex == i;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: isExpanded
                            ? AppColors.error.withOpacity(0.12)
                            : Colors.black.withOpacity(0.05),
                        blurRadius: isExpanded ? 16 : 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    border: isExpanded
                        ? Border.all(color: AppColors.error.withOpacity(0.3))
                        : null,
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () {
                      if (!isExpanded) {
                        context.read<ProgressProvider>().markErrorLearned();
                      }
                      setState(() =>
                          _expandedIndex = isExpanded ? null : i);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header row
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: _langColor(err.language).withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  err.language,
                                  style: TextStyle(
                                    color: _langColor(err.language),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Icon(
                                isExpanded
                                    ? Icons.keyboard_arrow_up_rounded
                                    : Icons.keyboard_arrow_down_rounded,
                                color: AppColors.textHint,
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          // Error code
                          Text(
                            err.errorCode,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          // Error text in code style
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1A1A2E),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              err.errorText,
                              style: const TextStyle(
                                color: Color(0xFFFF6B6B),
                                fontSize: 11,
                                fontFamily: 'monospace',
                                height: 1.4,
                              ),
                            ),
                          ),
                          // Expanded content
                          if (isExpanded) ...[
                            const SizedBox(height: 16),
                            _ErrorSection(
                              icon: '📖',
                              title: 'Arti Error',
                              content: err.meaning,
                              bgColor: AppColors.error.withOpacity(0.06),
                              borderColor: AppColors.error.withOpacity(0.2),
                            ),
                            const SizedBox(height: 10),
                            _ErrorSection(
                              icon: '🔍',
                              title: 'Penyebab Umum',
                              content: err.cause,
                              bgColor: AppColors.warning.withOpacity(0.07),
                              borderColor: AppColors.warning.withOpacity(0.3),
                            ),
                            const SizedBox(height: 10),
                            _ErrorSection(
                              icon: '💡',
                              title: 'Tips Mengatasi',
                              content: err.tip,
                              bgColor: AppColors.success.withOpacity(0.07),
                              borderColor: AppColors.success.withOpacity(0.3),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorSection extends StatelessWidget {
  final String icon;
  final String title;
  final String content;
  final Color bgColor;
  final Color borderColor;

  const _ErrorSection({
    required this.icon,
    required this.title,
    required this.content,
    required this.bgColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$icon  $title',
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 12,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            content,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
