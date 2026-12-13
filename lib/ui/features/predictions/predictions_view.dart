import 'package:flutter/material.dart';
import '../../../data/repositories/curriculum_repository.dart';
import '../../../data/repositories/progress_repository.dart';
import '../../../data/seed/wizari_predicted_2027_data.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/infographics.dart';
import '../../core/widgets/math_formula.dart';
import '../wizari_bank/wizari_bank_view.dart';

class PredictionsView extends StatefulWidget {
  const PredictionsView({
    super.key,
    required this.curriculum,
    required this.progress,
  });

  final OfflineCurriculumRepository curriculum;
  final ProgressRepository progress;

  @override
  State<PredictionsView> createState() => _PredictionsViewState();
}

class _PredictionsViewState extends State<PredictionsView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int _chapterFilter = 0;
  final Map<String, int> _selected = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      children: [
        Material(
          color: cs.surface,
          child: TabBar(
            controller: _tabController,
            indicatorColor: AppTheme.goldAccent,
            labelColor: AppTheme.goldAccent,
            labelStyle: const TextStyle(fontFamily: 'NotoKufi', fontWeight: FontWeight.w700, fontSize: 12.5),
            tabs: const [
              Tab(icon: Icon(Icons.auto_awesome_rounded, size: 20), text: 'پێشبینی ٢٠٢٦–٢٠٢٧ (٢٤)'),
              Tab(icon: Icon(Icons.shield_rounded, size: 20), text: '١٢ تەڵەی زێڕین و شیکاری'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildPredictedTab(),
              _buildTrapsAndTrendsTab(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPredictedTab() {
    final questions = widget.curriculum.predicted2027Questions
        .where((q) => _chapterFilter == 0 || q.chapterId == _chapterFilter)
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Launch 2026-2027 Predicted Mock Exam Banner
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.goldAccent.withValues(alpha: 0.22),
                        AppTheme.primaryIndigo.withValues(alpha: 0.18),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppTheme.goldAccent.withValues(alpha: 0.5)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.auto_awesome_rounded, color: AppTheme.goldAccent, size: 32),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'تاقیکردنەوەی پێشبینیکراوی ٢٠٢٦–٢٠٢٧',
                              style: TextStyle(fontFamily: 'NotoKufi', fontSize: 15, fontWeight: FontWeight.w700),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'ئەم ٢٤ پرسیارە لەسەر بنەمای شیکاریی ئاماریی ٢٠١٤–٢٠٢٦، ترێندی پرسیارە تێهەڵکێشەکان و تەڵە دووبارەکان دیزاین کراون (بێ بەشی ٧ و ٨).',
                              style: TextStyle(fontFamily: 'NotoKufi', fontSize: 11.5, height: 1.55),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      FilledButton.icon(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => TimedExamSimulatorPage(
                                titleKu: 'تاقیکردنەوەی پێشبینیکراوی ٢٠٢٦–٢٠٢٧',
                                questions: List.of(widget.curriculum.predicted2027Questions),
                                durationSeconds: 75 * 60,
                                progress: widget.progress,
                              ),
                            ),
                          );
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.goldAccent,
                          foregroundColor: const Color(0xFF1E1B08),
                        ),
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: const Text('تاقیکردنەوە', style: TextStyle(fontFamily: 'NotoKufi', fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ChoiceChip(
                        selected: _chapterFilter == 0,
                        label: const Text('هەموو (٢٤)', style: TextStyle(fontFamily: 'NotoKufi', fontSize: 11.5)),
                        onSelected: (_) => setState(() => _chapterFilter = 0),
                      ),
                      const SizedBox(width: 6),
                      for (int ch = 1; ch <= 6; ch++) ...[
                        ChoiceChip(
                          selected: _chapterFilter == ch,
                          selectedColor: AppTheme.chapterColor(ch).withValues(alpha: 0.22),
                          label: Text('بەشی $ch (٤)', style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 11.5)),
                          onSelected: (_) => setState(() => _chapterFilter = ch),
                        ),
                        const SizedBox(width: 6),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                for (int i = 0; i < questions.length; i++)
                  InteractiveQuestionCard(
                    indexNumber: i + 1,
                    question: questions[i],
                    selectedOption: _selected[questions[i].id],
                    isBookmarked: widget.progress.isBookmarked(questions[i].id),
                    onToggleBookmark: () =>
                        widget.progress.toggleBookmark(questions[i].id),
                    onSelectOption: (optIdx) {
                      setState(() => _selected[questions[i].id] = optIdx);
                      widget.progress.recordQuestionResult(
                        questions[i].id,
                        optIdx == questions[i].correctIndex,
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTrapsAndTrendsTab() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const MathInfographicWidget(infographicId: 'info_wizari_blueprint'),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.trending_up_rounded, color: AppTheme.primaryTeal),
                            SizedBox(width: 8),
                            Text(
                              'ترێندی نوێی لیژنەی وزاری (٢٠٢٤–٢٠٢٦)',
                              style: TextStyle(fontFamily: 'NotoKufi', fontSize: 14.5, fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          '• ٤٠٪–٤٤٪ هەژمارکردنی ڕاستەوخۆ (٢٠–٢٢ پرسیار)\n'
                          '• ١٦٪–٢٠٪ تێگەیشتن و ڕاست و هەڵە (٨–١٠ پرسیار)\n'
                          '• ١٢٪–١٦٪ خوێندنەوەی وێنە و گراف (٦–٨ پرسیار)\n'
                          '• ١٢٪–١٦٪ دۆزینەوەی نەزانراوەکانی a, b, k, c (٦–٨ پرسیار)\n'
                          '• ١٠٪–١٢٪ جێبەجێکردن — جووڵە، تێکڕای پەیوەستدار، Optimization، ڕووبەر و قەبارە\n'
                          '• ٦٪–١٠٪ پرسیاری تێهەڵکێش (تێکەڵکردنی دوو بەش لە یەک پرسیاردا، وەک تەواوکاری + ئامانجی سێگۆشەیی)',
                          style: TextStyle(fontFamily: 'NotoKufi', fontSize: 12.5, height: 1.85),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  '١٢ تەڵە هەرە مەترسیدارەکانی وزاری (پێش تاقیکردنەوە بیخوێنەرەوە!)',
                  style: TextStyle(fontFamily: 'NotoKufi', fontSize: 15, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                for (final trap in kMasterWizariTraps)
                  Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: AppTheme.coralDanger.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  trap.verdict,
                                  style: const TextStyle(
                                    fontFamily: 'NotoKufi',
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.coralDanger,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  trap.title,
                                  style: const TextStyle(
                                    fontFamily: 'NotoKufi',
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          RichMathText(
                            trap.detail,
                            style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 12.5, height: 1.75),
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
