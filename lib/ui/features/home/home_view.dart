import 'package:flutter/material.dart';
import '../../../data/models/curriculum_models.dart';
import '../../../data/repositories/curriculum_repository.dart';
import '../../../data/repositories/progress_repository.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/infographics.dart';

class HomeView extends StatelessWidget {
  const HomeView({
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
    final totalQ = curriculum.allQuestions.length;
    final solvedQ = progress.solvedQuestionIds.length;
    final overallPct = ((doneLessons / totalLessons) * 0.4 +
            (masteredCards / totalCards) * 0.3 +
            (solvedQ / totalQ) * 0.3)
        .clamp(0.0, 1.0);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Hero Dashboard Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isDark
                          ? [const Color(0xFF132A45), const Color(0xFF1B1F4B)]
                          : [const Color(0xFF0F766E), const Color(0xFF3730A3)],
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                    ),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: AppTheme.primaryTeal.withValues(alpha: 0.35),
                    ),
                  ),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final wide = constraints.maxWidth > 620;
                      final infoCol = Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              _HeroBadge(
                                icon: Icons.offline_bolt_rounded,
                                label: '١٠٠٪ ئۆفلاین',
                                bg: AppTheme.primaryTeal.withValues(alpha: 0.22),
                                fg: const Color(0xFF5EEAD4),
                              ),
                              _HeroBadge(
                                icon: Icons.verified_rounded,
                                label: 'پڕۆگرامی ٢٠٢٦–٢٠٢٧',
                                bg: AppTheme.goldAccent.withValues(alpha: 0.22),
                                fg: const Color(0xFFFDE68A),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'بیرکاری پۆلی ١٢ی زانستی',
                            style: TextStyle(
                              fontFamily: 'NotoKufi',
                              fontSize: 23,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'هەموو بەشەکانی ١ تا ٦ بە هاوکێشەی ڕوون، ١٨ وێنەی دووبارەکێشراو، ٦ مۆشنگرافیکی زیندوو، ٤٨ فلاش کارتی زیرەک، و ٧٢ پرسیاری وزاری و پێشبینی ٢٠٢٦–٢٠٢٧.',
                            style: TextStyle(
                              fontFamily: 'NotoKufi',
                              fontSize: 12.5,
                              height: 1.7,
                              color: Colors.white.withValues(alpha: 0.88),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Wrap(
                            spacing: 10,
                            runSpacing: 8,
                            children: [
                              FilledButton.icon(
                                onPressed: () => onNavigateTab(1),
                                style: FilledButton.styleFrom(
                                  backgroundColor: AppTheme.primaryTeal,
                                  foregroundColor: const Color(0xFF04241E),
                                ),
                                icon: const Icon(Icons.menu_book_rounded, size: 18),
                                label: const Text('دەستپێکردنی وانەکان', style: TextStyle(fontFamily: 'NotoKufi', fontWeight: FontWeight.w700)),
                              ),
                              OutlinedButton.icon(
                                onPressed: () => onNavigateTab(5),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  side: BorderSide(color: Colors.white.withValues(alpha: 0.5)),
                                ),
                                icon: const Icon(Icons.auto_awesome_rounded, size: 18),
                                label: const Text('پێشبینییەکانی ٢٠٢٦–٢٠٢٧', style: TextStyle(fontFamily: 'NotoKufi', fontWeight: FontWeight.w600)),
                              ),
                            ],
                          ),
                        ],
                      );

                      final ring = Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 92,
                              height: 92,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  CircularProgressIndicator(
                                    value: overallPct,
                                    strokeWidth: 8,
                                    backgroundColor: Colors.white.withValues(alpha: 0.16),
                                    valueColor: const AlwaysStoppedAnimation(AppTheme.primaryTeal),
                                  ),
                                  Text(
                                    '${(overallPct * 100).round()}%',
                                    style: const TextStyle(
                                      fontFamily: 'NotoSans',
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'ئامادەیی وزاری',
                              style: TextStyle(
                                fontFamily: 'NotoKufi',
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      );

                      if (wide) {
                        return Row(
                          children: [
                            Expanded(child: infoCol),
                            const SizedBox(width: 20),
                            ring,
                          ],
                        );
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          infoCol,
                          const SizedBox(height: 16),
                          Center(child: ring),
                        ],
                      );
                    },
                  ),
                ),

                const SizedBox(height: 14),

                // Official Chapters 7 & 8 Exclusion Banner
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: AppTheme.coralDanger.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTheme.coralDanger.withValues(alpha: 0.4)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline_rounded, color: AppTheme.coralDanger),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'بەندی ٧ (ژمارە ئاوێتەکان) و بەندی ٨ بە تەواوی تەرک کراون — هەموو وانە، وێنە، فلاش کارت و پرسیارەکانی ئەم ئەپە تەنها لەسەر بەشەکانی ١ تا ٦ ئامادەکراون.',
                          style: TextStyle(
                            fontFamily: 'NotoKufi',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isDark ? const Color(0xFFFCA5A5) : const Color(0xFFB91C1C),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Stats Row
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _QuickStatCard(
                      label: 'وانە تەواوبووەکان',
                      value: '$doneLessons / $totalLessons',
                      icon: Icons.check_circle_outline_rounded,
                      color: AppTheme.emeraldSuccess,
                      onTap: () => onNavigateTab(1),
                    ),
                    _QuickStatCard(
                      label: 'فلاش کارتی زانراو',
                      value: '$masteredCards / $totalCards',
                      icon: Icons.style_rounded,
                      color: AppTheme.goldAccent,
                      onTap: () => onNavigateTab(3),
                    ),
                    _QuickStatCard(
                      label: 'پرسیاری شیکارکراو',
                      value: '$solvedQ / $totalQ',
                      icon: Icons.quiz_rounded,
                      color: AppTheme.skyInfo,
                      onTap: () => onNavigateTab(4),
                    ),
                    _QuickStatCard(
                      label: 'ستۆدیۆی وێنە و مۆشن',
                      value: '١٨ وێنە • ٦ مۆشن',
                      icon: Icons.motion_photos_on_rounded,
                      color: AppTheme.primaryIndigo,
                      onTap: () => onNavigateTab(2),
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                // Chapters 1-6 Grid
                Row(
                  children: [
                    const Icon(Icons.layers_rounded, size: 20, color: AppTheme.primaryTeal),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'بەشەکانی پڕۆگرامی فەرمی (بەشی ١ تا ٦)',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => onNavigateTab(1),
                      child: const Text('هەموویان ببینە', style: TextStyle(fontFamily: 'NotoKufi')),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cols = constraints.maxWidth > 900
                        ? 3
                        : (constraints.maxWidth > 580 ? 2 : 1);
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: curriculum.chapters.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: cols,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        mainAxisExtent: 174,
                      ),
                      itemBuilder: (context, idx) {
                        final ch = curriculum.chapters[idx];
                        final doneInCh = ch.lessons
                            .where((l) => progress.isLessonCompleted(l.id))
                            .length;
                        final pct = ch.lessons.isEmpty
                            ? 0.0
                            : doneInCh / ch.lessons.length;

                        return InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () => onOpenChapter(ch),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: ch.accentColor.withValues(alpha: 0.16),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Icon(ch.icon, color: ch.accentColor, size: 22),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              ch.numberKu,
                                              style: TextStyle(
                                                fontFamily: 'NotoKufi',
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w700,
                                                color: ch.accentColor,
                                              ),
                                            ),
                                            Text(
                                              ch.titleKu,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontFamily: 'NotoKufi',
                                                fontSize: 13.5,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    ch.subtitleKu,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontFamily: 'NotoKufi',
                                      fontSize: 11,
                                      height: 1.5,
                                      color: cs.onSurface.withValues(alpha: 0.68),
                                    ),
                                  ),
                                  const Spacer(),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          '${ch.lessons.length} وانە • ${ch.typicalQuestionRange}',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontFamily: 'NotoKufi',
                                            fontSize: 10.5,
                                            fontWeight: FontWeight.w600,
                                            color: ch.accentColor,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        '$doneInCh/${ch.lessons.length}',
                                        style: const TextStyle(
                                          fontFamily: 'NotoSans',
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 5),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: LinearProgressIndicator(
                                      value: pct,
                                      minHeight: 6,
                                      backgroundColor: ch.accentColor.withValues(alpha: 0.14),
                                      valueColor: AlwaysStoppedAnimation(ch.accentColor),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),

                const SizedBox(height: 22),

                // Blueprint Infographic
                const MathInfographicWidget(infographicId: 'info_wizari_blueprint'),

                const SizedBox(height: 18),

                // 3-Pass 210-Minute Exam Hall Plan
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.timer_rounded, color: AppTheme.goldAccent),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'پلانی زێڕینی ٣ گەڕ لە هۆڵی تاقیکردنەوە (٢١٠ خولەک / ٥٠ پرسیار)',
                                style: TextStyle(
                                  fontFamily: 'NotoKufi',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _StrategyPassTile(
                          pass: 'گەڕی ١ (٩٠ خولەک)',
                          title: 'کۆکردنەوەی ٥٠–٦٤ نمرەی مسۆگەر',
                          desc: 'هەموو پرسیارە ڕوونەکان شیکار بکە؛ هەر پرسیارێک زیاتر لە ٣ خولەکی ویست نیشانەی ★ لێبدە و تێپەڕە.',
                          color: AppTheme.emeraldSuccess,
                        ),
                        const SizedBox(height: 8),
                        _StrategyPassTile(
                          pass: 'گەڕی ٢ (٧٥ خولەک)',
                          title: 'پرسیارە قورس و تێهەڵکێشەکان',
                          desc: 'بگەڕێوە سەر پرسیارە نیشانەکراوەکان: Related Rates، Optimization، بەشەشکردن و ڕووبەر بێ فشاری کات.',
                          color: AppTheme.skyInfo,
                        ),
                        const SizedBox(height: 8),
                        _StrategyPassTile(
                          pass: 'گەڕی ٣ (٤٥ خولەک)',
                          title: 'پشکنینی تەڵەکان + سۆما بە بلۆکی ٥ پرسیار',
                          desc: 'هەموو نیشانەکانی −∞ و ڕاست/هەڵە بپشکنەرەوە و سۆما پڕبکەرەوە (هیچ پرسیارێک بە بەتاڵی جێمەهێڵە!).',
                          color: AppTheme.goldAccent,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroBadge extends StatelessWidget {
  const _HeroBadge({
    required this.icon,
    required this.label,
    required this.bg,
    required this.fg,
  });

  final IconData icon;
  final String label;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: fg),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'NotoKufi',
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickStatCard extends StatelessWidget {
  const _QuickStatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: SizedBox(
        width: 240,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        value,
                        style: TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: color,
                        ),
                      ),
                      Text(
                        label,
                        style: const TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StrategyPassTile extends StatelessWidget {
  const _StrategyPassTile({
    required this.pass,
    required this.title,
    required this.desc,
    required this.color,
  });

  final String pass;
  final String title;
  final String desc;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
                child: Text(
                  pass,
                  style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(fontFamily: 'NotoKufi', fontSize: 12.5, fontWeight: FontWeight.w700, color: color),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(desc, style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 11.5, height: 1.6)),
        ],
      ),
    );
  }
}
