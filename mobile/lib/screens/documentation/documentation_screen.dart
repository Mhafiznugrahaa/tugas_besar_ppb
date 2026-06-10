import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/theme.dart';
import '../../data/dummy_data.dart';
import '../../models/documentation.dart';
import '../../providers/progress_provider.dart';

class DocumentationScreen extends StatelessWidget {
  const DocumentationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final docs = DummyData.documentations;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Documentation Reading'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF00695C), Color(0xFF00897B)],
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
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF00695C), Color(0xFF00897B)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: const Row(
              children: [
                Text('📄', style: TextStyle(fontSize: 36)),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Latihan Baca Dokumentasi',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Tap kata yang disorot untuk melihat artinya',
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              itemCount: docs.length,
              itemBuilder: (_, i) {
                return _DocCard(doc: docs[i]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _DocCard extends StatefulWidget {
  final DocumentationItem doc;
  const _DocCard({required this.doc});

  @override
  State<_DocCard> createState() => _DocCardState();
}

class _DocCardState extends State<_DocCard> {
  bool _isExpanded = false;
  String? _selectedWord;
  String? _selectedMeaning;

  void _onWordTap(String word, String meaning) {
    setState(() {
      if (_selectedWord == word) {
        _selectedWord = null;
        _selectedMeaning = null;
      } else {
        _selectedWord = word;
        _selectedMeaning = meaning;
      }
    });
  }

  Widget _buildHighlightedContent(String content) {
    final highlights = widget.doc.highlights;
    final List<InlineSpan> spans = [];
    String remaining = content;

    while (remaining.isNotEmpty) {
      DocHighlight? foundHighlight;
      int foundIndex = remaining.length;

      for (final h in highlights) {
        final idx = remaining.toLowerCase().indexOf(h.word.toLowerCase());
        if (idx != -1 && idx < foundIndex) {
          foundIndex = idx;
          foundHighlight = h;
        }
      }

      if (foundHighlight == null) {
        spans.add(TextSpan(
          text: remaining,
          style: const TextStyle(
            color: Color(0xFFCDD3DE),
            fontSize: 12,
            height: 1.7,
            fontFamily: 'monospace',
          ),
        ));
        break;
      }

      // Text before the highlight
      if (foundIndex > 0) {
        spans.add(TextSpan(
          text: remaining.substring(0, foundIndex),
          style: const TextStyle(
            color: Color(0xFFCDD3DE),
            fontSize: 12,
            height: 1.7,
            fontFamily: 'monospace',
          ),
        ));
      }

      final isSelected = _selectedWord?.toLowerCase() ==
          foundHighlight.word.toLowerCase();
      final highlightWord =
          remaining.substring(foundIndex, foundIndex + foundHighlight.word.length);

      spans.add(WidgetSpan(
        child: GestureDetector(
          onTap: () => _onWordTap(foundHighlight!.word, foundHighlight.meaning),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
            margin: const EdgeInsets.symmetric(horizontal: 1),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFFFFF176)
                  : const Color(0xFF29B6F6).withOpacity(0.25),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFFF9A825)
                    : const Color(0xFF29B6F6).withOpacity(0.5),
                width: 1,
              ),
            ),
            child: Text(
              highlightWord,
              style: TextStyle(
                color: isSelected
                    ? const Color(0xFF795548)
                    : const Color(0xFF81D4FA),
                fontSize: 12,
                fontFamily: 'monospace',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ));

      remaining = remaining.substring(foundIndex + foundHighlight.word.length);
    }

    return RichText(text: TextSpan(children: spans));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00897B).withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Card header
          InkWell(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            onTap: () {
              if (!_isExpanded) {
                context.read<ProgressProvider>().markDocRead();
              }
              setState(() => _isExpanded = !_isExpanded);
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00897B).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text('📄', style: TextStyle(fontSize: 24)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.doc.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          widget.doc.description,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFF00897B).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            widget.doc.language,
                            style: const TextStyle(
                              color: Color(0xFF00695C),
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: AppColors.textHint,
                  ),
                ],
              ),
            ),
          ),
          // Content
          if (_isExpanded) ...[
            const Divider(height: 1, color: AppColors.divider),
            // Meaning popup
            if (_selectedWord != null)
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFDE7),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFF9A825).withOpacity(0.4)),
                ),
                child: Row(
                  children: [
                    const Text('💡', style: TextStyle(fontSize: 18)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '"$_selectedWord"',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                              color: Color(0xFF795548),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _selectedMeaning ?? '',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () => setState(() {
                        _selectedWord = null;
                        _selectedMeaning = null;
                      }),
                      child: const Icon(Icons.close,
                          size: 18, color: AppColors.textHint),
                    ),
                  ],
                ),
              ),
            // Legend
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: const Color(0xFF29B6F6).withOpacity(0.25),
                      borderRadius: BorderRadius.circular(3),
                      border: Border.all(
                          color: const Color(0xFF29B6F6).withOpacity(0.5)),
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    'Kata penting — tap untuk lihat arti',
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.textHint,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            // Docs content
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A2E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: _buildHighlightedContent(widget.doc.content),
            ),
            // Glossary
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '📚 Glosarium Kata Kunci',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: widget.doc.highlights.map((h) {
                      return GestureDetector(
                        onTap: () => _onWordTap(h.word, h.meaning),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: _selectedWord?.toLowerCase() ==
                                    h.word.toLowerCase()
                                ? const Color(0xFFFFF9C4)
                                : AppColors.accentLight.withOpacity(0.4),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: _selectedWord?.toLowerCase() ==
                                      h.word.toLowerCase()
                                  ? const Color(0xFFF9A825)
                                  : AppColors.accent.withOpacity(0.4),
                            ),
                          ),
                          child: Text(
                            h.word,
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppColors.primaryDark,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
