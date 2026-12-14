import 'package:flutter/material.dart';
import '../../data/models/curriculum_models.dart';
import '../../data/repositories/curriculum_repository.dart';
import '../../data/repositories/progress_repository.dart';
import '../core/theme/app_theme.dart';
import 'tv_focusable.dart';

class TvHomeView extends StatelessWidget {
  const TvHomeView({
    super.key,
    required this.curriculum,
    required this.progress,
    required this.onOpenChapter,
    required this.onNavigateTab,
  });

  final OfflineCurriculumRepository curriculum;
  final ProgressRepository progress;
  final ValueChanged<MathChapter> onOpenChapter;
  final ValueChanged<int> onNavigateTab;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final totalLessons = curriculum.allLessons.length;
    final doneLessons = progress.completedLessons.length;
    final totalCards = curriculum.flashcards.length;
    final masteredCards = progress.masteredFlashcardsCount;
    final totalQuestions = curriculum.allQuestions.length;
    final solvedQuestions = progress.solvedQuestionIds.length;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Cinema Hero Banner
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: isDark
                    ? const [Color(0xFF132544), Color(0xFF0E3A40), Color(0xFF171E38)]
                    : const [Color(0xFFE6FFFA), Color(0xFFEEF2FF), Color(0xFFF8FAFC)],
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: AppTheme.primaryTeal.withValues(alpha: 0.45),
                width: 1.5,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryTeal.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.tv_rounded,
                        size: 32,
                        color: AppTheme.primaryTeal,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'پلاتفۆڕمی تەلەفزیۆنی زیرەک — بیرکاری پۆلی ١٢ زانستی',
                            style: TextStyle(
                              fontFamily: 'NotoKufi',
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'وانەی گەورە بۆ شاشەی تەلەفزیۆن • وێنەی HD • مۆشنگرافیکی زیندوو • فلاش کارت • وزاری و پێشبینی ٢٠٢٦–٢٠٢٧ (١٠٠٪ ئۆفلاین)',
                            style: TextStyle(
                              fontFamily: 'NotoKufi',
                              fontSize: 13.5,
                              color: cs.onSurface.withValues(alpha: 0.78),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppTheme.goldAccent.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppTheme.goldAccent.withValues(alpha: 0.55),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.info_outline_rounded,
                              size: 18, color: AppTheme.goldAccent),
                          SizedBox(width: 8),
                          Text(
                            'بەندی ٧ و ٨ تەرک کراون',
                            style: TextStyle(
                              fontFamily: 'NotoKufi',
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.goldAccent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    TvActionPill(
                      label: 'دەستپێکردن بە وانەکان',
                      icon: Icons.menu_book_rounded,
                      accentColor: AppTheme.primaryTeal,
                      selected: true,
                      onPressed: () => onNavigateTab(1),
                    ),
                    TvActionPill(
                      label: 'مۆشنگرافیک و وێنەی HD',
                      icon: Icons.auto_graph_rounded,
                      accentColor: AppTheme.skyInfo,
                      onPressed: () => onNavigateTab(2),
                    ),
                    TvActionPill(
                      label: 'فلاش کارتی تەلەفزیۆنی',
                      icon: Icons.style_rounded,
                      accentColor: AppTheme.primaryIndigo,
                      onPressed: () => onNavigateTab(3),
                    ),
                    TvActionPill(
                      label: 'تاقیکردنەوەی وزاری',
                      icon: Icons.quiz_rounded,
                      accentColor: AppTheme.emeraldSuccess,
                      onPressed: () => onNavigateTab(4),
                    ),
                    TvActionPill(
                      label: 'پێشبینی ٢٠٢٦–٢٠٢٧',
                      icon: Icons.auto_awesome_rounded,
                      accentColor: AppTheme.goldAccent,
                      onPressed: () => onNavigateTab(5),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Live TV Progress Strip
          Row(
            children: [
              Expanded(
                child: _TvStatTile(
                  icon: Icons.check_circle_outline_rounded,
                  label: 'وانە تەواوبووەکان',
                  value: '$doneLessons / $totalLessons',
                  color: AppTheme.primaryTeal,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _TvStatTile(
                  icon: Icons.style_rounded,
                  label: 'فلاش کارتی شارەزا',
                  value: '$masteredCards / $totalCards',
                  color: AppTheme.primaryIndigo,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _TvStatTile(
                  icon: Icons.quiz_rounded,
                  label: 'پرسیاری شیکارکراو',
                  value: '$solvedQuestions / $totalQuestions',
                  color: AppTheme.emeraldSuccess,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _TvStatTile(
                  icon: Icons.auto_graph_rounded,
                  label: 'وێنە، مۆشن و ئێنفۆگرافیک',
                  value:
                      '${curriculum.diagrams.length} + ${curriculum.animations.length} + ${curriculum.infographics.length}',
                  color: AppTheme.goldAccent,
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          Row(
            children: [
              const Icon(Icons.grid_view_rounded,
                  size: 22, color: AppTheme.primaryTeal),
              const SizedBox(width: 10),
              const Text(
                'بەندەکانی پرۆگرامی فەرمی (بەندی ١ تا ٦) — بە کۆنتڕۆڵ هەڵبژێرە',
                style: TextStyle(
                  fontFamily: 'NotoKufi',
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // 3-Column Cinema Chapter Grid (Chapters 1–6)
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth >= 900 ? 3 : 2;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: curriculum.chapters.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: cols,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: cols == 3 ? 1.65 : 1.75,
                ),
                itemBuilder: (context, index) {
                  final ch = curriculum.chapters[index];
                  final completedInCh = ch.lessons
                      .where((l) => progress.isLessonCompleted(l.id))
                      .length;
                  return TvFocusable(
                    onPressed: () => onOpenChapter(ch),
                    focusColor: ch.accentColor,
                    borderRadius: 20,
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: ch.accentColor.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(ch.icon, size: 24, color: ch.accentColor),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: ch.accentColor.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                ch.numberKu,
                                style: TextStyle(
                                  fontFamily: 'NotoKufi',
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: ch.accentColor,
                                ),
                              ),
                            ),
                            const Spacer(),
                            Text(
                              'وزاری ~${ch.wizariWeightPercent}%',
                              style: TextStyle(
                                fontFamily: 'NotoKufi',
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.goldAccent,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          ch.titleKu,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'NotoKufi',
                            fontSize: 16.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Expanded(
                          child: Text(
                            ch.subtitleKu,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'NotoKufi',
                              fontSize: 12.5,
                              color: cs.onSurface.withValues(alpha: 0.72),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              '${ch.lessons.length} وانە',
                              style: TextStyle(
                                fontFamily: 'NotoKufi',
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: ch.accentColor,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: LinearProgressIndicator(
                                  value: ch.lessons.isEmpty
                                      ? 0
                                      : completedInCh / ch.lessons.length,
                                  minHeight: 7,
                                  backgroundColor:
                                      ch.accentColor.withValues(alpha: 0.14),
                                  valueColor: AlwaysStoppedAnimation(ch.accentColor),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '$completedInCh/${ch.lessons.length}',
                              style: TextStyle(
                                fontFamily: 'NotoSans',
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: cs.onSurface.withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TvStatTile extends StatelessWidget {
  const _TvStatTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 22, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontFamily: 'NotoSans',
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'NotoKufi',
                    fontSize: 12,
                    color: cs.onSurface.withValues(alpha: 0.72),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
