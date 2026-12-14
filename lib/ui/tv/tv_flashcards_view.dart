import 'package:flutter/material.dart';
import '../../data/models/curriculum_models.dart';
import '../../data/repositories/curriculum_repository.dart';
import '../../data/repositories/progress_repository.dart';
import '../core/theme/app_theme.dart';
import '../core/widgets/math_formula.dart';
import '../core/widgets/vector_diagrams.dart';
import 'tv_focusable.dart';

/// 10-foot Living-Room Smart TV Flashcard Stage (48 Active-Recall Cards).
/// Press OK on the big card to flip between question & answer, use remote buttons
/// to jump between cards and mark mastery offline.
class TvFlashcardsView extends StatefulWidget {
  const TvFlashcardsView({
    super.key,
    required this.curriculum,
    required this.progress,
  });

  final OfflineCurriculumRepository curriculum;
  final ProgressRepository progress;

  @override
  State<TvFlashcardsView> createState() => _TvFlashcardsViewState();
}

class _TvFlashcardsViewState extends State<TvFlashcardsView> {
  int _chapterFilter = 0; // 0 = All Chapters (1–6)
  int _index = 0;
  bool _showBack = false;

  List<FlashcardItem> get _cards {
    if (_chapterFilter == 0) return widget.curriculum.flashcards;
    return widget.curriculum.flashcardsForChapter(_chapterFilter);
  }

  void _setFilter(int chId) {
    setState(() {
      _chapterFilter = chId;
      _index = 0;
      _showBack = false;
    });
  }

  void _next() {
    final len = _cards.length;
    if (len == 0) return;
    setState(() {
      _index = (_index + 1) % len;
      _showBack = false;
    });
  }

  void _prev() {
    final len = _cards.length;
    if (len == 0) return;
    setState(() {
      _index = (_index - 1 + len) % len;
      _showBack = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cards = _cards;
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final card = cards[_index.clamp(0, cards.length - 1)];
    final accent = AppTheme.chapterColor(card.chapterId);
    final level = widget.progress.getFlashcardLevel(card.id);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Chapter Filter Bar
        Container(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
              ),
            ),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                TvActionPill(
                  label: 'هەمووی (${widget.curriculum.flashcards.length})',
                  icon: Icons.all_inclusive_rounded,
                  accentColor: AppTheme.primaryTeal,
                  selected: _chapterFilter == 0,
                  compact: true,
                  onPressed: () => _setFilter(0),
                ),
                const SizedBox(width: 8),
                for (final ch in widget.curriculum.chapters) ...[
                  TvActionPill(
                    label: ch.numberKu,
                    icon: ch.icon,
                    accentColor: ch.accentColor,
                    selected: _chapterFilter == ch.id,
                    compact: true,
                    onPressed: () => _setFilter(ch.id),
                  ),
                  const SizedBox(width: 8),
                ],
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.emeraldSuccess.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'شارەزا: ${widget.progress.masteredFlashcardsCount} / ${widget.curriculum.flashcards.length}',
                    style: const TextStyle(
                      fontFamily: 'NotoKufi',
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.emeraldSuccess,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Big Living-Room Card Stage
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 18, 28, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Counter Row
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(card.category.icon, size: 17, color: accent),
                          const SizedBox(width: 6),
                          Text(
                            '${card.category.labelKu} • وانەی ${card.lessonCode}',
                            style: TextStyle(
                              fontFamily: 'NotoKufi',
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: accent,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'کارتی ${_index + 1} لە ${cards.length}',
                      style: TextStyle(
                        fontFamily: 'NotoKufi',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: cs.onSurface.withValues(alpha: 0.85),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Main Flippable Cinema Card (press OK to flip!)
                Expanded(
                  child: TvFocusable(
                    onPressed: () => setState(() => _showBack = !_showBack),
                    focusColor: _showBack ? AppTheme.emeraldSuccess : accent,
                    borderRadius: 26,
                    scaleOnFocus: 1.015,
                    padding: const EdgeInsets.all(26),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 240),
                      child: _showBack
                          ? _buildCardBack(card, accent, isDark)
                          : _buildCardFront(card, accent, isDark),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Remote Action Bar
                Row(
                  children: [
                    TvActionPill(
                      label: 'کارتی پێشوو',
                      icon: Icons.arrow_back_rounded,
                      accentColor: AppTheme.skyInfo,
                      onPressed: _prev,
                    ),
                    const SizedBox(width: 12),
                    TvActionPill(
                      label: _showBack ? 'پیشاندانی پرسیار (OK)' : 'پیشاندانی وەڵام (OK)',
                      icon: Icons.flip_rounded,
                      accentColor: accent,
                      selected: true,
                      onPressed: () => setState(() => _showBack = !_showBack),
                    ),
                    const SizedBox(width: 12),
                    TvActionPill(
                      label: 'کارتی دواتر',
                      icon: Icons.arrow_forward_rounded,
                      accentColor: AppTheme.skyInfo,
                      onPressed: _next,
                    ),
                    const Spacer(),
                    TvActionPill(
                      label: 'دووبارە',
                      icon: Icons.refresh_rounded,
                      accentColor: AppTheme.coralDanger,
                      selected: level == 1,
                      compact: true,
                      onPressed: () async {
                        await widget.progress.rateFlashcard(card.id, 1);
                        _next();
                      },
                    ),
                    const SizedBox(width: 8),
                    TvActionPill(
                      label: 'باشە',
                      icon: Icons.thumb_up_alt_rounded,
                      accentColor: AppTheme.goldAccent,
                      selected: level == 2,
                      compact: true,
                      onPressed: () async {
                        await widget.progress.rateFlashcard(card.id, 2);
                        _next();
                      },
                    ),
                    const SizedBox(width: 8),
                    TvActionPill(
                      label: 'شارەزام ✓',
                      icon: Icons.verified_rounded,
                      accentColor: AppTheme.emeraldSuccess,
                      selected: level == 3,
                      compact: true,
                      onPressed: () async {
                        await widget.progress.rateFlashcard(card.id, 3);
                        _next();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCardFront(FlashcardItem card, Color accent, bool isDark) {
    return Center(
      key: ValueKey('front_${card.id}'),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'پرسیاری فلاش کارت — دوگمەی OK دابگرە بۆ بینینی وەڵام',
                style: TextStyle(
                  fontFamily: 'NotoKufi',
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: accent,
                ),
              ),
            ),
            const SizedBox(height: 22),
            RichMathText(
              card.frontKu,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'NotoKufi',
                fontSize: 22,
                fontWeight: FontWeight.w700,
                height: 1.75,
              ),
              mathFontSize: 25,
            ),
            if (card.frontLatex != null) ...[
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF0A1224) : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: MathFormula(card.frontLatex!, fontSize: 26),
                ),
              ),
            ],
            if (card.diagramId != null) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: 480,
                child: MathDiagramCard(
                  diagramId: card.diagramId!,
                  showHeader: false,
                  height: 190,
                  accentColor: accent,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCardBack(FlashcardItem card, Color accent, bool isDark) {
    return Center(
      key: ValueKey('back_${card.id}'),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.emeraldSuccess.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'وەڵام و یاسای تەواو',
                style: TextStyle(
                  fontFamily: 'NotoKufi',
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.emeraldSuccess,
                ),
              ),
            ),
            const SizedBox(height: 18),
            RichMathText(
              card.backKu,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'NotoKufi',
                fontSize: 19.5,
                fontWeight: FontWeight.w600,
                height: 1.8,
              ),
              mathFontSize: 23,
            ),
            if (card.backLatex != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                decoration: BoxDecoration(
                  color: AppTheme.emeraldSuccess.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: AppTheme.emeraldSuccess.withValues(alpha: 0.45),
                  ),
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: MathFormula(
                    card.backLatex!,
                    fontSize: 25,
                    color: AppTheme.emeraldSuccess,
                  ),
                ),
              ),
            ],
            if (card.mnemonicKu != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                decoration: BoxDecoration(
                  color: AppTheme.goldAccent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  '💡 کلیلە یادەوەری: ${card.mnemonicKu!}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'NotoKufi',
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.goldAccent,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
