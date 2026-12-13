import 'package:flutter/material.dart';
import '../../../data/models/curriculum_models.dart';
import '../../../data/repositories/curriculum_repository.dart';
import '../../../data/repositories/progress_repository.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/infographics.dart';
import '../../core/widgets/math_formula.dart';
import '../../core/widgets/motion_graphics.dart';
import '../../core/widgets/vector_diagrams.dart';

class LessonDetailView extends StatefulWidget {
  const LessonDetailView({
    super.key,
    required this.lesson,
    required this.curriculum,
    required this.progress,
  });

  final MathLesson lesson;
  final OfflineCurriculumRepository curriculum;
  final ProgressRepository progress;

  @override
  State<LessonDetailView> createState() => _LessonDetailViewState();
}

class _LessonDetailViewState extends State<LessonDetailView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final Set<int> _revealedHints = {};
  final Set<int> _revealedSolutions = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lesson;
    final accent = AppTheme.chapterColor(lesson.chapterId);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'وانەی ${lesson.code} — ${lesson.titleKu}',
                style: const TextStyle(
                  fontFamily: 'NotoKufi',
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                lesson.titleEn,
                style: TextStyle(
                  fontFamily: 'NotoSans',
                  fontSize: 11,
                  color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.65),
                ),
              ),
            ],
          ),
          actions: [
            ListenableBuilder(
              listenable: widget.progress,
              builder: (context, _) {
                final done = widget.progress.isLessonCompleted(lesson.id);
                return Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: FilledButton.tonalIcon(
                    onPressed: () => widget.progress.toggleLessonCompleted(lesson.id),
                    style: FilledButton.styleFrom(
                      backgroundColor: done
                          ? AppTheme.emeraldSuccess.withValues(alpha: 0.2)
                          : accent.withValues(alpha: 0.16),
                      foregroundColor: done ? AppTheme.emeraldSuccess : accent,
                    ),
                    icon: Icon(
                      done ? Icons.check_circle_rounded : Icons.check_circle_outline_rounded,
                      size: 18,
                    ),
                    label: Text(
                      done ? 'تەواوبوو' : 'تەواوکردن',
                      style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 12),
                    ),
                  ),
                );
              },
            ),
          ],
          bottom: TabBar(
            controller: _tabController,
            indicatorColor: accent,
            labelColor: accent,
            labelStyle: const TextStyle(fontFamily: 'NotoKufi', fontWeight: FontWeight.w700, fontSize: 12.5),
            tabs: const [
              Tab(text: 'شیکردنەوە'),
              Tab(text: 'هاوکێشەکان'),
              Tab(text: 'وێنە و مۆشن'),
              Tab(text: 'خاڵی چاودێری'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildExplanationTab(lesson, accent),
            _buildFormulasTab(lesson, accent),
            _buildVisualsTab(lesson, accent),
            _buildCheckpointsTab(lesson, accent),
          ],
        ),
      ),
    );
  }

  Widget _wrapBody(List<Widget> children) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 36),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExplanationTab(MathLesson lesson, Color accent) {
    return _wrapBody([
      // Core Concept Box
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: accent.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: accent.withValues(alpha: 0.45)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.lightbulb_rounded, color: accent, size: 20),
                const SizedBox(width: 8),
                Text(
                  'بیرۆکەی جەوهەری وانەکە',
                  style: TextStyle(
                    fontFamily: 'NotoKufi',
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            RichMathText(
              lesson.keyConceptKu,
              style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 14, height: 1.8),
            ),
          ],
        ),
      ),

      const SizedBox(height: 16),

      // Objectives Card
      Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ئامانجەکانی ئەم وانەیە',
                style: TextStyle(fontFamily: 'NotoKufi', fontSize: 14, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              for (final obj in lesson.objectivesKu)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.check_rounded, size: 18, color: accent),
                      const SizedBox(width: 8),
                      Expanded(
                        child: RichMathText(
                          obj,
                          style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 13, height: 1.7),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),

      const SizedBox(height: 16),

      // Step-by-step Solution Method Boxes
      const Text(
        'هەنگاوەکانی شیکار بە شێوەی زیرەک',
        style: TextStyle(fontFamily: 'NotoKufi', fontSize: 15, fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 10),
      for (final step in lesson.steps)
        Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: accent,
                      child: Text(
                        '${step.stepNumber}',
                        style: const TextStyle(
                          fontFamily: 'NotoSans',
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        step.titleKu,
                        style: TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: accent,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                RichMathText(
                  step.explanationKu,
                  style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 13, height: 1.75),
                ),
                if (step.formulaLatex != null) ...[
                  const SizedBox(height: 10),
                  FormulaDisplayBox(
                    latex: step.formulaLatex!,
                    accentColor: accent,
                    fontSize: 17,
                  ),
                ],
              ],
            ),
          ),
        ),

      // Golden Tips
      if (lesson.goldenTips.isNotEmpty) ...[
        const SizedBox(height: 8),
        for (final tip in lesson.goldenTips)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.goldAccent.withValues(alpha: 0.11),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.goldAccent.withValues(alpha: 0.45)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: AppTheme.goldAccent, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'تێبینی زێڕین: ${tip.titleKu}',
                        style: const TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.goldAccent,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                RichMathText(tip.bodyKu),
                if (tip.formulaLatex != null) ...[
                  const SizedBox(height: 8),
                  Center(child: MathFormula(tip.formulaLatex!, fontSize: 16)),
                ],
              ],
            ),
          ),
      ],

      // Wizari Traps
      if (lesson.commonTraps.isNotEmpty) ...[
        const SizedBox(height: 4),
        for (final trap in lesson.commonTraps)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.coralDanger.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.coralDanger.withValues(alpha: 0.45)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded, color: AppTheme.coralDanger, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'تەڵەی وزاری: ${trap.titleKu}',
                        style: const TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.coralDanger,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                RichMathText(trap.bodyKu),
              ],
            ),
          ),
      ],
    ]);
  }

  Widget _buildFormulasTab(MathLesson lesson, Color accent) {
    return _wrapBody([
      for (final f in lesson.formulas)
        Card(
          margin: const EdgeInsets.only(bottom: 14),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        f.titleKu,
                        style: TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: accent,
                        ),
                      ),
                    ),
                    if (f.isWizariFavorite)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppTheme.goldAccent.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          '★ گرنگ بۆ وزاری',
                          style: TextStyle(
                            fontFamily: 'NotoKufi',
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.goldAccent,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                FormulaDisplayBox(
                  latex: f.latex,
                  accentColor: accent,
                  fontSize: 19,
                ),
                const SizedBox(height: 10),
                RichMathText(
                  f.noteKu,
                  style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 12.5, height: 1.7),
                ),
              ],
            ),
          ),
        ),
    ]);
  }

  Widget _buildVisualsTab(MathLesson lesson, Color accent) {
    final diagrams = lesson.diagramIds
        .map(widget.curriculum.diagramById)
        .whereType<DiagramSpec>()
        .toList();
    final anims = lesson.animationIds
        .map(widget.curriculum.animationById)
        .whereType<AnimationSpec>()
        .toList();

    // Also include chapter's key infographic if none explicitly listed
    final infoIds = lesson.infographicIds.isNotEmpty
        ? lesson.infographicIds
        : [
            widget.curriculum.chapters
                .firstWhere((c) => c.id == lesson.chapterId)
                .keyInfographicId
          ];

    return _wrapBody([
      if (anims.isNotEmpty) ...[
        const Text(
          'مۆشنگرافیکی کارلێککەر (Interactive Motion Graphic)',
          style: TextStyle(fontFamily: 'NotoKufi', fontSize: 14.5, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        for (final a in anims) ...[
          MotionGraphicPlayer(
            animationId: a.id,
            titleKu: a.titleKu,
            subtitleKu: a.subtitleKu,
            formulaLatex: a.formulaLatex,
            accentColor: accent,
          ),
          const SizedBox(height: 16),
        ],
      ],
      if (diagrams.isNotEmpty) ...[
        const Text(
          'وێنە دووبارەکێشراوەکانی کتێب بە کوالیتی HD',
          style: TextStyle(fontFamily: 'NotoKufi', fontSize: 14.5, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        for (final d in diagrams) ...[
          MathDiagramCard(
            diagramId: d.id,
            titleKu: d.titleKu,
            subtitleKu: d.subtitleKu,
            formulaLatex: d.formulaLatex,
            accentColor: accent,
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichMathText(d.keyTakeawayKu),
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
          const SizedBox(height: 16),
        ],
      ],
      const Text(
        'ئێنفۆگرافیکی پوختەی بەش',
        style: TextStyle(fontFamily: 'NotoKufi', fontSize: 14.5, fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 10),
      for (final id in infoIds) ...[
        MathInfographicWidget(infographicId: id),
        const SizedBox(height: 14),
      ],
    ]);
  }

  Widget _buildCheckpointsTab(MathLesson lesson, Color accent) {
    return _wrapBody([
      for (int i = 0; i < lesson.checkpoints.length; i++) ...[
        Card(
          margin: const EdgeInsets.only(bottom: 14),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Icon(Icons.verified_rounded, color: accent),
                    const SizedBox(width: 8),
                    Text(
                      'خاڵی چاودێری ${i + 1}',
                      style: TextStyle(
                        fontFamily: 'NotoKufi',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: accent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                RichMathText(
                  lesson.checkpoints[i].questionKu,
                  style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 14.5, fontWeight: FontWeight.w600, height: 1.8),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => setState(() {
                        if (!_revealedHints.add(i)) _revealedHints.remove(i);
                      }),
                      icon: const Icon(Icons.tips_and_updates_outlined, size: 18),
                      label: Text(
                        _revealedHints.contains(i) ? 'شاردنەوەی ئاماژە' : 'پیشاندانی ئاماژە',
                        style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 12),
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: () => setState(() {
                        if (!_revealedSolutions.add(i)) {
                          _revealedSolutions.remove(i);
                        }
                      }),
                      style: FilledButton.styleFrom(backgroundColor: accent),
                      icon: const Icon(Icons.visibility_rounded, size: 18),
                      label: Text(
                        _revealedSolutions.contains(i) ? 'شاردنەوەی شیکار' : 'پیشاندانی شیکاری تەواو',
                        style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 12),
                      ),
                    ),
                  ],
                ),
                if (_revealedHints.contains(i)) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.goldAccent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: RichMathText(lesson.checkpoints[i].hintKu),
                  ),
                ],
                if (_revealedSolutions.contains(i)) ...[
                  const SizedBox(height: 12),
                  FormulaDisplayBox(
                    titleKu: 'وەڵامی کۆتایی',
                    latex: lesson.checkpoints[i].answerLatex,
                    accentColor: AppTheme.emeraldSuccess,
                    fontSize: 18,
                  ),
                  const SizedBox(height: 10),
                  for (int s = 0; s < lesson.checkpoints[i].solutionStepsKu.length; s++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: RichMathText(
                        '${s + 1}. ${lesson.checkpoints[i].solutionStepsKu[s]}',
                        style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 13.5, height: 1.75),
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ],
    ]);
  }
}
