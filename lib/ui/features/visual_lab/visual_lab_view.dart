import 'package:flutter/material.dart';
import '../../../data/repositories/curriculum_repository.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/infographics.dart';
import '../../core/widgets/math_formula.dart';
import '../../core/widgets/motion_graphics.dart';
import '../../core/widgets/vector_diagrams.dart';

class VisualLabView extends StatefulWidget {
  const VisualLabView({super.key, required this.curriculum});

  final OfflineCurriculumRepository curriculum;

  @override
  State<VisualLabView> createState() => _VisualLabViewState();
}

class _VisualLabViewState extends State<VisualLabView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int _selectedChapterFilter = 0; // 0 = all

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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
            indicatorColor: AppTheme.primaryTeal,
            labelColor: AppTheme.primaryTeal,
            labelStyle: const TextStyle(
              fontFamily: 'NotoKufi',
              fontWeight: FontWeight.w700,
              fontSize: 12.5,
            ),
            tabs: const [
              Tab(icon: Icon(Icons.motion_photos_on_rounded, size: 20), text: 'مۆشنگرافیک (٦)'),
              Tab(icon: Icon(Icons.auto_graph_rounded, size: 20), text: 'وێنەی HD (١٨)'),
              Tab(icon: Icon(Icons.dashboard_customize_rounded, size: 20), text: 'ئێنفۆگرافیک (٦)'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildMotionTab(),
              _buildDiagramsTab(),
              _buildInfographicsTab(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMotionTab() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1080),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final twoCol = constraints.maxWidth > 860;
                final anims = widget.curriculum.animations;
                if (!twoCol) {
                  return Column(
                    children: [
                      for (final a in anims) ...[
                        MotionGraphicPlayer(
                          animationId: a.id,
                          titleKu: 'بەشی ${a.chapterId} • ${a.titleKu}',
                          subtitleKu: a.subtitleKu,
                          formulaLatex: a.formulaLatex,
                          accentColor: AppTheme.chapterColor(a.chapterId),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ],
                  );
                }
                return Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    for (final a in anims)
                      SizedBox(
                        width: (constraints.maxWidth - 16) / 2,
                        child: MotionGraphicPlayer(
                          animationId: a.id,
                          titleKu: 'بەشی ${a.chapterId} • ${a.titleKu}',
                          subtitleKu: a.subtitleKu,
                          formulaLatex: a.formulaLatex,
                          accentColor: AppTheme.chapterColor(a.chapterId),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDiagramsTab() {
    final list = _selectedChapterFilter == 0
        ? widget.curriculum.diagrams
        : widget.curriculum.diagrams
            .where((d) => d.chapterId == _selectedChapterFilter)
            .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ChoiceChip(
                        selected: _selectedChapterFilter == 0,
                        label: const Text('هەموو بەشەکان (١٨)', style: TextStyle(fontFamily: 'NotoKufi', fontSize: 12)),
                        onSelected: (_) => setState(() => _selectedChapterFilter = 0),
                      ),
                      const SizedBox(width: 8),
                      for (int ch = 1; ch <= 6; ch++) ...[
                        ChoiceChip(
                          selected: _selectedChapterFilter == ch,
                          selectedColor: AppTheme.chapterColor(ch).withValues(alpha: 0.22),
                          label: Text(
                            'بەشی $ch',
                            style: TextStyle(
                              fontFamily: 'NotoKufi',
                              fontSize: 12,
                              color: _selectedChapterFilter == ch
                                  ? AppTheme.chapterColor(ch)
                                  : null,
                            ),
                          ),
                          onSelected: (_) => setState(() => _selectedChapterFilter = ch),
                        ),
                        const SizedBox(width: 8),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cols = constraints.maxWidth > 860 ? 2 : 1;
                    if (cols == 1) {
                      return Column(
                        children: [
                          for (final d in list) ...[
                            _DiagramFullTile(d: d),
                            const SizedBox(height: 16),
                          ],
                        ],
                      );
                    }
                    return Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        for (final d in list)
                          SizedBox(
                            width: (constraints.maxWidth - 16) / 2,
                            child: _DiagramFullTile(d: d),
                          ),
                      ],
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

  Widget _buildInfographicsTab() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Column(
              children: [
                for (final info in widget.curriculum.infographics) ...[
                  MathInfographicWidget(infographicId: info.id),
                  const SizedBox(height: 16),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _DiagramFullTile extends StatelessWidget {
  const _DiagramFullTile({required this.d});
  final dynamic d;

  @override
  Widget build(BuildContext context) {
    final accent = AppTheme.chapterColor(d.chapterId as int);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MathDiagramCard(
          diagramId: d.id as String,
          titleKu: 'وانەی ${d.lessonCode} • ${d.titleKu}',
          subtitleKu: d.subtitleKu as String,
          formulaLatex: d.formulaLatex as String,
          accentColor: accent,
        ),
        const SizedBox(height: 6),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichMathText(
                  d.keyTakeawayKu as String,
                  style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 12, height: 1.65),
                ),
                const SizedBox(height: 6),
                Text(
                  '★ ${d.examNoteKu}',
                  style: const TextStyle(
                    fontFamily: 'NotoKufi',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.goldAccent,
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
