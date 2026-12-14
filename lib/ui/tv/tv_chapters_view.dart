import 'package:flutter/material.dart';
import '../../data/models/curriculum_models.dart';
import '../../data/repositories/curriculum_repository.dart';
import '../../data/repositories/progress_repository.dart';
import '../core/theme/app_theme.dart';
import '../core/widgets/infographics.dart';
import '../core/widgets/math_formula.dart';
import '../core/widgets/motion_graphics.dart';
import '../core/widgets/vector_diagrams.dart';
import 'tv_focusable.dart';

/// 10-foot Smart TV Master-Detail Cinema Whiteboard for all Chapters 1–6 (24 Lessons).
class TvChaptersView extends StatefulWidget {
  const TvChaptersView({
    super.key,
    required this.curriculum,
    required this.progress,
    this.initialChapterId,
  });

  final OfflineCurriculumRepository curriculum;
  final ProgressRepository progress;
  final int? initialChapterId;

  @override
  State<TvChaptersView> createState() => _TvChaptersViewState();
}

class _TvChaptersViewState extends State<TvChaptersView> {
  late int _selectedChapterId;
  late String _selectedLessonId;
  int _sectionIndex = 0; // 0: Summary & Formulas, 1: Steps & Tips, 2: Visuals, 3: Checkpoints
  final Set<String> _revealedCheckpoints = {};
  final ScrollController _detailScroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _selectedChapterId =
        widget.initialChapterId ?? widget.curriculum.chapters.first.id;
    _selectedLessonId = _currentChapter.lessons.first.id;
  }

  @override
  void didUpdateWidget(covariant TvChaptersView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialChapterId != null &&
        widget.initialChapterId != oldWidget.initialChapterId &&
        widget.initialChapterId != _selectedChapterId) {
      setState(() {
        _selectedChapterId = widget.initialChapterId!;
        _selectedLessonId = _currentChapter.lessons.first.id;
        _sectionIndex = 0;
      });
    }
  }

  @override
  void dispose() {
    _detailScroll.dispose();
    super.dispose();
  }

  MathChapter get _currentChapter => widget.curriculum.chapters.firstWhere(
        (c) => c.id == _selectedChapterId,
        orElse: () => widget.curriculum.chapters.first,
      );

  MathLesson get _currentLesson => _currentChapter.lessons.firstWhere(
        (l) => l.id == _selectedLessonId,
        orElse: () => _currentChapter.lessons.first,
      );

  void _selectChapter(MathChapter ch) {
    setState(() {
      _selectedChapterId = ch.id;
      _selectedLessonId = ch.lessons.first.id;
      _sectionIndex = 0;
    });
    if (_detailScroll.hasClients) _detailScroll.jumpTo(0);
  }

  void _selectLesson(MathLesson lesson) {
    setState(() {
      _selectedLessonId = lesson.id;
      _sectionIndex = 0;
    });
    if (_detailScroll.hasClients) _detailScroll.jumpTo(0);
  }

  @override
  Widget build(BuildContext context) {
    final ch = _currentChapter;
    final lesson = _currentLesson;
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isDone = widget.progress.isLessonCompleted(lesson.id);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top TV Chapter Selector Strip
        Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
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
                for (final c in widget.curriculum.chapters) ...[
                  TvActionPill(
                    label: '${c.numberKu}: ${c.titleKu}',
                    icon: c.icon,
                    accentColor: c.accentColor,
                    selected: c.id == _selectedChapterId,
                    compact: true,
                    onPressed: () => _selectChapter(c),
                  ),
                  const SizedBox(width: 10),
                ],
              ],
            ),
          ),
        ),

        // Master-Detail Cinema Split
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Right Sidebar (RTL Start): Lesson List in Selected Chapter
              SizedBox(
                width: 310,
                child: Container(
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppTheme.darkSurface.withValues(alpha: 0.65)
                        : AppTheme.lightSurface,
                    border: Border(
                      left: BorderSide(
                        color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
                      ),
                    ),
                  ),
                  child: ListView(
                    padding: const EdgeInsets.all(14),
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: ch.accentColor.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: ch.accentColor.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${ch.numberKu} — کێشی وزاری ~${ch.wizariWeightPercent}%',
                              style: TextStyle(
                                fontFamily: 'NotoKufi',
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: ch.accentColor,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              ch.examAdviceKu,
                              style: TextStyle(
                                fontFamily: 'NotoKufi',
                                fontSize: 11.5,
                                color: cs.onSurface.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      for (final l in ch.lessons) ...[
                        TvFocusable(
                          onPressed: () => _selectLesson(l),
                          focusColor: ch.accentColor,
                          selected: l.id == lesson.id,
                          borderRadius: 16,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 12),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: ch.accentColor.withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  l.code,
                                  style: TextStyle(
                                    fontFamily: 'NotoSans',
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: ch.accentColor,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  l.titleKu,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: 'NotoKufi',
                                    fontSize: 13.5,
                                    fontWeight: l.id == lesson.id
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                  ),
                                ),
                              ),
                              if (widget.progress.isLessonCompleted(l.id))
                                const Icon(
                                  Icons.check_circle_rounded,
                                  size: 20,
                                  color: AppTheme.emeraldSuccess,
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ],
                  ),
                ),
              ),

              // Main Cinema Whiteboard Panel
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Lesson Header & TV Sub-Tabs
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 5),
                                decoration: BoxDecoration(
                                  color: ch.accentColor.withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  'وانەی ${lesson.code}',
                                  style: TextStyle(
                                    fontFamily: 'NotoKufi',
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: ch.accentColor,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  lesson.titleKu,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontFamily: 'NotoKufi',
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              TvActionPill(
                                label: isDone ? 'تەواوکراوە ✓' : 'تەواوم کرد',
                                icon: isDone
                                    ? Icons.check_circle_rounded
                                    : Icons.radio_button_unchecked_rounded,
                                accentColor: AppTheme.emeraldSuccess,
                                selected: isDone,
                                compact: true,
                                onPressed: () =>
                                    widget.progress.toggleLessonCompleted(lesson.id),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 10,
                            runSpacing: 8,
                            children: [
                              TvActionPill(
                                label: 'پوختە و یاساکان (${lesson.formulas.length})',
                                icon: Icons.functions_rounded,
                                accentColor: ch.accentColor,
                                selected: _sectionIndex == 0,
                                compact: true,
                                onPressed: () => setState(() => _sectionIndex = 0),
                              ),
                              TvActionPill(
                                label: 'هەنگاو، تەکنیک و تەڵەکان',
                                icon: Icons.tips_and_updates_rounded,
                                accentColor: AppTheme.goldAccent,
                                selected: _sectionIndex == 1,
                                compact: true,
                                onPressed: () => setState(() => _sectionIndex = 1),
                              ),
                              TvActionPill(
                                label:
                                    'وێنە و مۆشن (${lesson.diagramIds.length + lesson.animationIds.length})',
                                icon: Icons.auto_graph_rounded,
                                accentColor: AppTheme.skyInfo,
                                selected: _sectionIndex == 2,
                                compact: true,
                                onPressed: () => setState(() => _sectionIndex = 2),
                              ),
                              TvActionPill(
                                label: 'پشکنینی خێرا (${lesson.checkpoints.length})',
                                icon: Icons.fact_check_rounded,
                                accentColor: AppTheme.emeraldSuccess,
                                selected: _sectionIndex == 3,
                                compact: true,
                                onPressed: () => setState(() => _sectionIndex = 3),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Scrollable Big-Screen Lesson Content
                    Expanded(
                      child: SingleChildScrollView(
                        controller: _detailScroll,
                        padding: const EdgeInsets.all(20),
                        child: switch (_sectionIndex) {
                          0 => _buildSummaryAndFormulas(lesson, ch.accentColor),
                          1 => _buildStepsAndTips(lesson, ch.accentColor),
                          2 => _buildVisuals(lesson, ch),
                          _ => _buildCheckpoints(lesson, ch.accentColor),
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryAndFormulas(MathLesson lesson, Color accent) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Key concept big card
        TvFocusable(
          focusColor: accent,
          borderRadius: 20,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.lightbulb_rounded, color: accent, size: 24),
                  const SizedBox(width: 10),
                  Text(
                    'بیرۆکەی سەرەکی وانەکە',
                    style: TextStyle(
                      fontFamily: 'NotoKufi',
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: accent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              RichMathText(
                lesson.summaryKu,
                style: const TextStyle(
                  fontFamily: 'NotoKufi',
                  fontSize: 15.5,
                  height: 1.85,
                ),
                mathFontSize: 18,
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: RichMathText(
                  lesson.keyConceptKu,
                  style: TextStyle(
                    fontFamily: 'NotoKufi',
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                    height: 1.8,
                  ),
                  mathFontSize: 18,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'یاسا و هاوکێشە سەرەکییەکان (بە گەورەیی بۆ شاشەی تەلەفزیۆن)',
          style: TextStyle(
            fontFamily: 'NotoKufi',
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        for (final f in lesson.formulas) ...[
          TvFocusable(
            focusColor: f.isWizariFavorite ? AppTheme.goldAccent : accent,
            borderRadius: 18,
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        f.titleKu,
                        style: const TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (f.isWizariFavorite)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.goldAccent.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'زۆرترین هاتنەوەی وزاری ★',
                          style: TextStyle(
                            fontFamily: 'NotoKufi',
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.goldAccent,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF0A1224)
                        : const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: MathFormula(f.latex, fontSize: 22),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                RichMathText(
                  f.noteKu,
                  style: const TextStyle(
                    fontFamily: 'NotoKufi',
                    fontSize: 14.5,
                    height: 1.75,
                  ),
                  mathFontSize: 16.5,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _buildStepsAndTips(MathLesson lesson, Color accent) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'هەنگاوەکانی شیکارکردن بە ئاسانی',
          style: TextStyle(
            fontFamily: 'NotoKufi',
            fontSize: 17.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        for (final step in lesson.steps) ...[
          TvFocusable(
            focusColor: accent,
            borderRadius: 18,
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: accent.withValues(alpha: 0.2),
                  child: Text(
                    '${step.stepNumber}',
                    style: TextStyle(
                      fontFamily: 'NotoSans',
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: accent,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step.titleKu,
                        style: const TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      RichMathText(
                        step.explanationKu,
                        style: const TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: 14.5,
                          height: 1.75,
                        ),
                        mathFontSize: 16.5,
                      ),
                      if (step.formulaLatex != null) ...[
                        const SizedBox(height: 10),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: MathFormula(step.formulaLatex!, fontSize: 19),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (lesson.goldenTips.isNotEmpty) ...[
          const SizedBox(height: 14),
          const Text(
            'تەکنیکە زێڕینەکان بۆ خێرا شیکارکردن',
            style: TextStyle(
              fontFamily: 'NotoKufi',
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppTheme.goldAccent,
            ),
          ),
          const SizedBox(height: 10),
          for (final tip in lesson.goldenTips) ...[
            TvFocusable(
              focusColor: AppTheme.goldAccent,
              borderRadius: 16,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '★ ${tip.titleKu}',
                    style: const TextStyle(
                      fontFamily: 'NotoKufi',
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.goldAccent,
                    ),
                  ),
                  const SizedBox(height: 6),
                  RichMathText(
                    tip.bodyKu,
                    style: const TextStyle(
                        fontFamily: 'NotoKufi', fontSize: 14.5, height: 1.75),
                    mathFontSize: 16.5,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
        if (lesson.commonTraps.isNotEmpty) ...[
          const SizedBox(height: 14),
          const Text(
            'تەڵە و هەڵە باوەکانی تاقیکردنەوەی وزاری',
            style: TextStyle(
              fontFamily: 'NotoKufi',
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppTheme.coralDanger,
            ),
          ),
          const SizedBox(height: 10),
          for (final trap in lesson.commonTraps) ...[
            TvFocusable(
              focusColor: AppTheme.coralDanger,
              borderRadius: 16,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '⚠ ${trap.titleKu}',
                    style: const TextStyle(
                      fontFamily: 'NotoKufi',
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.coralDanger,
                    ),
                  ),
                  const SizedBox(height: 6),
                  RichMathText(
                    trap.bodyKu,
                    style: const TextStyle(
                        fontFamily: 'NotoKufi', fontSize: 14.5, height: 1.75),
                    mathFontSize: 16.5,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ],
    );
  }

  Widget _buildVisuals(MathLesson lesson, MathChapter ch) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final animId in lesson.animationIds)
          if (widget.curriculum.animationById(animId) case final anim?) ...[
            MotionGraphicPlayer(
              animationId: anim.id,
              titleKu: anim.titleKu,
              subtitleKu: anim.subtitleKu,
              formulaLatex: anim.formulaLatex,
              accentColor: ch.accentColor,
              height: 310,
              tvMode: true,
            ),
            const SizedBox(height: 16),
          ],
        for (final diagId in lesson.diagramIds)
          if (widget.curriculum.diagramById(diagId) case final diag?) ...[
            MathDiagramCard(
              diagramId: diag.id,
              titleKu: diag.titleKu,
              subtitleKu: diag.subtitleKu,
              formulaLatex: diag.formulaLatex,
              accentColor: ch.accentColor,
              height: 310,
            ),
            const SizedBox(height: 16),
          ],
        MathInfographicWidget(infographicId: ch.keyInfographicId),
      ],
    );
  }

  Widget _buildCheckpoints(MathLesson lesson, Color accent) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'خۆت تاقی بکەوە — کلیک (OK) لەسەر هەر پرسیارێک بکە بۆ بینینی شیکارەکەی',
          style: TextStyle(
            fontFamily: 'NotoKufi',
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 14),
        for (int i = 0; i < lesson.checkpoints.length; i++) ...[
          Builder(builder: (context) {
            final cp = lesson.checkpoints[i];
            final key = '${lesson.id}_cp_$i';
            final revealed = _revealedCheckpoints.contains(key);
            return TvFocusable(
              focusColor: revealed ? AppTheme.emeraldSuccess : accent,
              selected: revealed,
              borderRadius: 18,
              padding: const EdgeInsets.all(18),
              onPressed: () {
                setState(() {
                  if (revealed) {
                    _revealedCheckpoints.remove(key);
                  } else {
                    _revealedCheckpoints.add(key);
                  }
                });
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: RichMathText(
                          cp.questionKu,
                          style: const TextStyle(
                            fontFamily: 'NotoKufi',
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            height: 1.75,
                          ),
                          mathFontSize: 18.5,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Chip(
                        label: Text(
                          revealed ? 'شاردنەوەی وەڵام' : 'پیشاندانی وەڵام (OK)',
                          style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 12.5),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  RichMathText(
                    'ئاماژە: ${cp.hintKu}',
                    style: const TextStyle(
                      fontFamily: 'NotoKufi',
                      fontSize: 14,
                      color: AppTheme.goldAccent,
                    ),
                    mathFontSize: 16,
                  ),
                  if (revealed) ...[
                    const Divider(height: 22),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppTheme.emeraldSuccess.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Text(
                            'وەڵامی کۆتایی: ',
                            style: TextStyle(
                              fontFamily: 'NotoKufi',
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.emeraldSuccess,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Flexible(
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: MathFormula(
                                cp.answerLatex,
                                fontSize: 20,
                                color: AppTheme.emeraldSuccess,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    for (final s in cp.solutionStepsKu)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: RichMathText(
                          '• $s',
                          style: const TextStyle(
                            fontFamily: 'NotoKufi',
                            fontSize: 14.5,
                            height: 1.75,
                          ),
                          mathFontSize: 16.5,
                        ),
                      ),
                  ],
                ],
              ),
            );
          }),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
