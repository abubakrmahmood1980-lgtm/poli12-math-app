import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../data/models/curriculum_models.dart';
import '../../../data/repositories/curriculum_repository.dart';
import '../../../data/repositories/progress_repository.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/math_formula.dart';
import '../../core/widgets/vector_diagrams.dart';

class FlashcardsView extends StatefulWidget {
  const FlashcardsView({
    super.key,
    required this.curriculum,
    required this.progress,
  });

  final OfflineCurriculumRepository curriculum;
  final ProgressRepository progress;

  @override
  State<FlashcardsView> createState() => _FlashcardsViewState();
}

class _FlashcardsViewState extends State<FlashcardsView>
    with SingleTickerProviderStateMixin {
  int _chapterFilter = 0; // 0 = all
  FlashcardCategory? _categoryFilter;
  bool _onlyReviewNeeded = false;
  int _currentIndex = 0;
  bool _isFlipped = false;

  late final AnimationController _flipCtrl;

  @override
  void initState() {
    super.initState();
    _flipCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
  }

  @override
  void dispose() {
    _flipCtrl.dispose();
    super.dispose();
  }

  List<FlashcardItem> _filteredCards() {
    return widget.curriculum.flashcards.where((c) {
      if (_chapterFilter != 0 && c.chapterId != _chapterFilter) return false;
      if (_categoryFilter != null && c.category != _categoryFilter) return false;
      if (_onlyReviewNeeded && widget.progress.getFlashcardLevel(c.id) >= 3) {
        return false;
      }
      return true;
    }).toList();
  }

  void _toggleFlip() {
    setState(() {
      _isFlipped = !_isFlipped;
      if (_isFlipped) {
        _flipCtrl.forward();
      } else {
        _flipCtrl.reverse();
      }
    });
  }

  void _goTo(int nextIdx, int total) {
    if (total == 0) return;
    setState(() {
      _currentIndex = (nextIdx + total) % total;
      _isFlipped = false;
      _flipCtrl.value = 0;
    });
  }

  Future<void> _rate(FlashcardItem card, int level, int total) async {
    await widget.progress.rateFlashcard(card.id, level);
    if (!mounted) return;
    _goTo(_currentIndex + 1, total);
  }

  @override
  Widget build(BuildContext context) {
    final cards = _filteredCards();
    if (_currentIndex >= cards.length && cards.isNotEmpty) {
      _currentIndex = 0;
    }

    final mastered = widget.progress.masteredFlashcardsCount;
    final totalAll = widget.curriculum.flashcards.length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Mastery Progress Header
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.style_rounded, color: AppTheme.goldAccent),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Text(
                                'فلاش کارتی زیرەک — تەکنیکی بیرهێنانەوەی چالاک (Active Recall)',
                                style: TextStyle(
                                  fontFamily: 'NotoKufi',
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Text(
                              '$mastered / $totalAll زانراوە',
                              style: const TextStyle(
                                fontFamily: 'NotoKufi',
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.emeraldSuccess,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: totalAll == 0 ? 0 : mastered / totalAll,
                            minHeight: 7,
                            backgroundColor: AppTheme.emeraldSuccess.withValues(alpha: 0.14),
                            valueColor: const AlwaysStoppedAnimation(AppTheme.emeraldSuccess),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Chapter filter
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ChoiceChip(
                        selected: _chapterFilter == 0,
                        label: const Text('هەموو بەشەکان', style: TextStyle(fontFamily: 'NotoKufi', fontSize: 11.5)),
                        onSelected: (_) => setState(() {
                          _chapterFilter = 0;
                          _currentIndex = 0;
                          _isFlipped = false;
                          _flipCtrl.value = 0;
                        }),
                      ),
                      const SizedBox(width: 6),
                      for (int ch = 1; ch <= 6; ch++) ...[
                        ChoiceChip(
                          selected: _chapterFilter == ch,
                          selectedColor: AppTheme.chapterColor(ch).withValues(alpha: 0.22),
                          label: Text('بەشی $ch', style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 11.5)),
                          onSelected: (_) => setState(() {
                            _chapterFilter = ch;
                            _currentIndex = 0;
                            _isFlipped = false;
                            _flipCtrl.value = 0;
                          }),
                        ),
                        const SizedBox(width: 6),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // Category filter + Due toggle
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        selected: _onlyReviewNeeded,
                        label: const Text('تەنها پێداچوونەوە پێویستە', style: TextStyle(fontFamily: 'NotoKufi', fontSize: 11)),
                        onSelected: (v) => setState(() {
                          _onlyReviewNeeded = v;
                          _currentIndex = 0;
                          _isFlipped = false;
                          _flipCtrl.value = 0;
                        }),
                      ),
                      const SizedBox(width: 8),
                      for (final cat in FlashcardCategory.values) ...[
                        ChoiceChip(
                          selected: _categoryFilter == cat,
                          avatar: Icon(cat.icon, size: 15),
                          label: Text(cat.labelKu, style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 11)),
                          onSelected: (sel) => setState(() {
                            _categoryFilter = sel ? cat : null;
                            _currentIndex = 0;
                            _isFlipped = false;
                            _flipCtrl.value = 0;
                          }),
                        ),
                        const SizedBox(width: 6),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                if (cards.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        children: [
                          const Icon(Icons.celebration_rounded, size: 48, color: AppTheme.emeraldSuccess),
                          const SizedBox(height: 10),
                          const Text(
                            'ئافەرین! هەموو فلاش کارتەکانی ئەم فلتەرەت تەواو کردووە.',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontFamily: 'NotoKufi', fontSize: 14, fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 12),
                          FilledButton(
                            onPressed: () => setState(() {
                              _onlyReviewNeeded = false;
                              _categoryFilter = null;
                              _chapterFilter = 0;
                            }),
                            child: const Text('پیشاندانی هەموو کارتەکان', style: TextStyle(fontFamily: 'NotoKufi')),
                          ),
                        ],
                      ),
                    ),
                  )
                else ...[
                  // Card counter & nav row
                  Row(
                    children: [
                      IconButton.filledTonal(
                        onPressed: () => _goTo(_currentIndex - 1, cards.length),
                        icon: const Icon(Icons.chevron_right_rounded),
                      ),
                      Expanded(
                        child: Text(
                          'کارتی ${_currentIndex + 1} لە ${cards.length}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'NotoKufi',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      IconButton.filledTonal(
                        onPressed: () => _goTo(_currentIndex + 1, cards.length),
                        icon: const Icon(Icons.chevron_left_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // 3D Flip Card
                  GestureDetector(
                    onTap: _toggleFlip,
                    child: AnimatedBuilder(
                      animation: _flipCtrl,
                      builder: (context, _) {
                        final angle = _flipCtrl.value * math.pi;
                        final showBack = angle > math.pi / 2;
                        return Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.identity()
                            ..setEntry(3, 2, 0.0012)
                            ..rotateY(angle),
                          child: showBack
                              ? Transform(
                                  alignment: Alignment.center,
                                  transform: Matrix4.identity()..rotateY(math.pi),
                                  child: _buildBackCard(cards[_currentIndex]),
                                )
                              : _buildFrontCard(cards[_currentIndex]),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Action buttons
                  if (!_isFlipped)
                    FilledButton.icon(
                      onPressed: _toggleFlip,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      icon: const Icon(Icons.flip_rounded),
                      label: const Text(
                        'کارتەکە هەڵبدەرەوە بۆ بینینی وەڵام و تەکنیکی بیرکەوتنەوە',
                        style: TextStyle(fontFamily: 'NotoKufi', fontWeight: FontWeight.w700),
                      ),
                    )
                  else
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _rate(cards[_currentIndex], 1, cards.length),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppTheme.coralDanger,
                              side: const BorderSide(color: AppTheme.coralDanger),
                              padding: const EdgeInsets.symmetric(vertical: 13),
                            ),
                            icon: const Icon(Icons.refresh_rounded, size: 18),
                            label: const Text('دووبارە', style: TextStyle(fontFamily: 'NotoKufi', fontWeight: FontWeight.w700)),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _rate(cards[_currentIndex], 2, cards.length),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppTheme.goldAccent,
                              side: const BorderSide(color: AppTheme.goldAccent),
                              padding: const EdgeInsets.symmetric(vertical: 13),
                            ),
                            icon: const Icon(Icons.thumb_up_alt_outlined, size: 18),
                            label: const Text('باشە', style: TextStyle(fontFamily: 'NotoKufi', fontWeight: FontWeight.w700)),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () => _rate(cards[_currentIndex], 3, cards.length),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppTheme.emeraldSuccess,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 13),
                            ),
                            icon: const Icon(Icons.verified_rounded, size: 18),
                            label: const Text('تەواو زانیم', style: TextStyle(fontFamily: 'NotoKufi', fontWeight: FontWeight.w700)),
                          ),
                        ),
                      ],
                    ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFrontCard(FlashcardItem card) {
    final accent = AppTheme.chapterColor(card.chapterId);
    final level = widget.progress.getFlashcardLevel(card.id);

    return Container(
      constraints: const BoxConstraints(minHeight: 300),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: accent.withValues(alpha: 0.55), width: 1.6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'بەشی ${card.chapterId} • وانەی ${card.lessonCode}',
                  style: TextStyle(fontFamily: 'NotoKufi', fontSize: 11.5, fontWeight: FontWeight.w700, color: accent),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.goldAccent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  card.category.labelKu,
                  style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.goldAccent),
                ),
              ),
              const Spacer(),
              if (level >= 3)
                const Icon(Icons.verified_rounded, color: AppTheme.emeraldSuccess, size: 22),
            ],
          ),
          const SizedBox(height: 22),
          RichMathText(
            card.frontKu,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'NotoKufi',
              fontSize: 16.5,
              fontWeight: FontWeight.w700,
              height: 1.85,
            ),
          ),
          if (card.frontLatex != null) ...[
            const SizedBox(height: 18),
            FormulaDisplayBox(
              latex: card.frontLatex!,
              accentColor: accent,
              fontSize: 19,
            ),
          ],
          const SizedBox(height: 22),
          Center(
            child: Text(
              'کلیک بکە لەسەر کارتەکە بۆ بینینی وەڵام',
              style: TextStyle(
                fontFamily: 'NotoKufi',
                fontSize: 11.5,
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.55),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackCard(FlashcardItem card) {
    final accent = AppTheme.chapterColor(card.chapterId);
    return Container(
      constraints: const BoxConstraints(minHeight: 300),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppTheme.emeraldSuccess.withValues(alpha: 0.6), width: 1.8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Row(
            children: [
              Icon(Icons.check_circle_rounded, color: AppTheme.emeraldSuccess, size: 20),
              SizedBox(width: 8),
              Text(
                'وەڵامی ڕوون و تەواو',
                style: TextStyle(
                  fontFamily: 'NotoKufi',
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.emeraldSuccess,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          RichMathText(
            card.backKu,
            style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 14.5, height: 1.8),
          ),
          if (card.backLatex != null) ...[
            const SizedBox(height: 14),
            FormulaDisplayBox(
              latex: card.backLatex!,
              accentColor: AppTheme.emeraldSuccess,
              fontSize: 18,
            ),
          ],
          if (card.diagramId != null) ...[
            const SizedBox(height: 14),
            MathDiagramCard(
              diagramId: card.diagramId!,
              showHeader: false,
              height: 185,
              accentColor: accent,
            ),
          ],
          if (card.mnemonicKu != null) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.goldAccent.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.goldAccent.withValues(alpha: 0.45)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.psychology_rounded, color: AppTheme.goldAccent, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: RichMathText(
                      'تەکنیکی بیرکەوتنەوە: ${card.mnemonicKu!}',
                      style: const TextStyle(
                        fontFamily: 'NotoKufi',
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        height: 1.65,
                      ),
                    ),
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
