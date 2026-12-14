import 'dart:async';
import 'package:flutter/material.dart';
import '../../data/models/curriculum_models.dart';
import '../../data/repositories/curriculum_repository.dart';
import '../../data/repositories/progress_repository.dart';
import '../core/theme/app_theme.dart';
import '../core/widgets/math_formula.dart';
import '../core/widgets/vector_diagrams.dart';
import 'tv_focusable.dart';

/// 10-foot Smart TV Quiz Show & 2026–2027 Prediction Briefing stage.
/// Supports both:
/// - Authentic Wizari Bank (48 questions + Timed 10-question TV Exam Mode)
/// - 2026–2027 Predicted Questions (24 high-probability questions with confidence tags)
class TvQuizView extends StatefulWidget {
  const TvQuizView({
    super.key,
    required this.curriculum,
    required this.progress,
    this.predictionsOnly = false,
  });

  final OfflineCurriculumRepository curriculum;
  final ProgressRepository progress;
  final bool predictionsOnly;

  @override
  State<TvQuizView> createState() => _TvQuizViewState();
}

class _TvQuizViewState extends State<TvQuizView> {
  static const _optionLetters = ['A', 'B', 'C', 'D'];

  int _chapterFilter = 0; // 0 = All Chapters
  int _qIndex = 0;
  final Map<String, int> _selectedAnswers = {};

  // Optional Timed TV Exam Simulator (10 questions, 15 minutes)
  bool _timedExamActive = false;
  List<QuizQuestion> _examQuestions = [];
  int _remainingSeconds = 900;
  Timer? _timer;
  bool _examFinished = false;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  List<QuizQuestion> get _pool {
    if (_timedExamActive) return _examQuestions;
    final base = widget.predictionsOnly
        ? widget.curriculum.predicted2027Questions
        : widget.curriculum.authenticQuestions;
    if (_chapterFilter == 0) return base;
    return base.where((q) => q.chapterId == _chapterFilter).toList();
  }

  void _startTimedExam() {
    _timer?.cancel();
    final source = List<QuizQuestion>.from(widget.curriculum.allQuestions);
    // Deterministic balanced 10-question spread across Chapters 1–6
    final chosen = <QuizQuestion>[];
    for (int ch = 1; ch <= 6; ch++) {
      final chList = source.where((q) => q.chapterId == ch).toList();
      if (chList.isNotEmpty) chosen.add(chList.first);
      if (chList.length > 1 && chosen.length < 10) chosen.add(chList[1]);
    }
    final selected10 = chosen.take(10).toList();
    setState(() {
      _timedExamActive = true;
      _examFinished = false;
      _examQuestions = selected10;
      _qIndex = 0;
      _remainingSeconds = 900;
      for (final q in selected10) {
        _selectedAnswers.remove(q.id);
      }
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_remainingSeconds <= 1) {
        t.cancel();
        _finishTimedExam();
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  Future<void> _finishTimedExam() async {
    _timer?.cancel();
    int correct = 0;
    for (final q in _examQuestions) {
      if (_selectedAnswers[q.id] == q.correctIndex) correct++;
    }
    final duration = 900 - _remainingSeconds;
    await widget.progress.saveExamAttempt(
      ExamAttemptRecord(
        id: 'tv_exam_${DateTime.now().millisecondsSinceEpoch}',
        titleKu: 'تاقیکردنەوەی تەلەفزیۆنی (١٠ پرسیار)',
        correctCount: correct,
        totalCount: _examQuestions.length,
        timestampIso: DateTime.now().toIso8601String(),
        durationSeconds: duration,
      ),
    );
    if (mounted) {
      setState(() => _examFinished = true);
    }
  }

  void _exitTimedExam() {
    _timer?.cancel();
    setState(() {
      _timedExamActive = false;
      _examFinished = false;
      _qIndex = 0;
    });
  }

  String _formatClock(int sec) {
    final m = (sec ~/ 60).toString().padLeft(2, '0');
    final s = (sec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Future<void> _chooseOption(QuizQuestion q, int optIndex) async {
    if (_selectedAnswers.containsKey(q.id)) return;
    setState(() {
      _selectedAnswers[q.id] = optIndex;
    });
    await widget.progress.recordQuestionResult(q.id, optIndex == q.correctIndex);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final questions = _pool;

    if (_timedExamActive && _examFinished) {
      return _buildExamSummary();
    }

    if (questions.isEmpty) {
      return const Center(
        child: Text(
          'هیچ پرسیارێک لەم فلتەرەدا نییە.',
          style: TextStyle(fontFamily: 'NotoKufi', fontSize: 18),
        ),
      );
    }

    final safeIdx = _qIndex.clamp(0, questions.length - 1);
    final q = questions[safeIdx];
    final chosen = _selectedAnswers[q.id];
    final answered = chosen != null;
    final accent = widget.predictionsOnly
        ? AppTheme.goldAccent
        : AppTheme.chapterColor(q.chapterId);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top Filter / Exam Control Bar
        Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
              ),
            ),
          ),
          child: Row(
            children: [
              if (_timedExamActive) ...[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.coralDanger.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.timer_rounded,
                          size: 20, color: AppTheme.coralDanger),
                      const SizedBox(width: 8),
                      Text(
                        'کاتی ماوە: ${_formatClock(_remainingSeconds)}',
                        style: const TextStyle(
                          fontFamily: 'NotoSans',
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.coralDanger,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                TvActionPill(
                  label: 'کۆتاییهێنان بە تاقیکردنەوە',
                  icon: Icons.flag_rounded,
                  accentColor: AppTheme.emeraldSuccess,
                  compact: true,
                  onPressed: _finishTimedExam,
                ),
                const SizedBox(width: 8),
                TvActionPill(
                  label: 'هەڵوەشاندنەوە',
                  icon: Icons.close_rounded,
                  accentColor: AppTheme.coralDanger,
                  compact: true,
                  onPressed: _exitTimedExam,
                ),
              ] else ...[
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        TvActionPill(
                          label: widget.predictionsOnly
                              ? 'هەموو پێشبینییەکان (${widget.curriculum.predicted2027Questions.length})'
                              : 'هەموو وزاری (${widget.curriculum.authenticQuestions.length})',
                          icon: widget.predictionsOnly
                              ? Icons.auto_awesome_rounded
                              : Icons.quiz_rounded,
                          accentColor: accent,
                          selected: _chapterFilter == 0,
                          compact: true,
                          onPressed: () => setState(() {
                            _chapterFilter = 0;
                            _qIndex = 0;
                          }),
                        ),
                        const SizedBox(width: 8),
                        for (final ch in widget.curriculum.chapters) ...[
                          TvActionPill(
                            label: ch.numberKu,
                            icon: ch.icon,
                            accentColor: ch.accentColor,
                            selected: _chapterFilter == ch.id,
                            compact: true,
                            onPressed: () => setState(() {
                              _chapterFilter = ch.id;
                              _qIndex = 0;
                            }),
                          ),
                          const SizedBox(width: 8),
                        ],
                      ],
                    ),
                  ),
                ),
                if (!widget.predictionsOnly) ...[
                  const SizedBox(width: 10),
                  TvActionPill(
                    label: 'تاقیکردنەوەی کاتدار (١٠ پرسیار)',
                    icon: Icons.timer_outlined,
                    accentColor: AppTheme.goldAccent,
                    compact: true,
                    onPressed: _startTimedExam,
                  ),
                ],
              ],
            ],
          ),
        ),

        // Main Big-Screen Quiz Show Body
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 16, 22, 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Question & Solution Panel (60% width)
                Expanded(
                  flex: 6,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Metadata badges
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _Badge(
                              text: 'پرسیاری ${safeIdx + 1} لە ${questions.length}',
                              color: accent,
                            ),
                            _Badge(
                              text: 'بەندی ${q.chapterId} • وانەی ${q.lessonCode}',
                              color: AppTheme.chapterColor(q.chapterId),
                            ),
                            _Badge(
                              text: q.yearTag,
                              color: AppTheme.primaryIndigo,
                            ),
                            _Badge(
                              text: q.style.labelKu,
                              color: AppTheme.skyInfo,
                            ),
                            if (q.isPredicted2027 && q.predictionConfidence != null)
                              _Badge(
                                text: 'ئەگەری هاتنەوە: ${q.predictionConfidence}%',
                                color: AppTheme.goldAccent,
                              ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // Question Card
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: accent.withValues(alpha: 0.45),
                              width: 1.4,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              RichMathText(
                                q.questionKu,
                                style: const TextStyle(
                                  fontFamily: 'NotoKufi',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  height: 1.8,
                                ),
                                mathFontSize: 21,
                              ),
                              if (q.questionLatex != null) ...[
                                const SizedBox(height: 14),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 18, vertical: 14),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color(0xFF0A1224)
                                        : const Color(0xFFF1F5F9),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Center(
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: MathFormula(q.questionLatex!, fontSize: 23),
                                    ),
                                  ),
                                ),
                              ],
                              if (q.diagramId != null) ...[
                                const SizedBox(height: 14),
                                MathDiagramCard(
                                  diagramId: q.diagramId!,
                                  showHeader: false,
                                  height: 210,
                                  accentColor: accent,
                                ),
                              ],
                            ],
                          ),
                        ),

                        // Prediction reason (for 2026–2027 briefing)
                        if (q.predictionReasonKu != null) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppTheme.goldAccent.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: AppTheme.goldAccent.withValues(alpha: 0.4),
                              ),
                            ),
                            child: Text(
                              '🎯 هۆکاری پێشبینی ٢٠٢٦–٢٠٢٧: ${q.predictionReasonKu!}',
                              style: const TextStyle(
                                fontFamily: 'NotoKufi',
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.goldAccent,
                              ),
                            ),
                          ),
                        ],

                        // Step-by-Step Solution after answering
                        if (answered) ...[
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: (chosen == q.correctIndex
                                      ? AppTheme.emeraldSuccess
                                      : AppTheme.coralDanger)
                                  .withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: (chosen == q.correctIndex
                                        ? AppTheme.emeraldSuccess
                                        : AppTheme.coralDanger)
                                    .withValues(alpha: 0.55),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  chosen == q.correctIndex
                                      ? '✓ ئافەرین! وەڵامەکەت ڕاستە (${_optionLetters[q.correctIndex]})'
                                      : '✗ وەڵامی ڕاست بریتییە لە (${_optionLetters[q.correctIndex]})',
                                  style: TextStyle(
                                    fontFamily: 'NotoKufi',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: chosen == q.correctIndex
                                        ? AppTheme.emeraldSuccess
                                        : AppTheme.coralDanger,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                for (final step in q.solutionStepsKu)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 6),
                                    child: RichMathText(
                                      '• $step',
                                      style: const TextStyle(
                                        fontFamily: 'NotoKufi',
                                        fontSize: 14.5,
                                        height: 1.75,
                                      ),
                                      mathFontSize: 17,
                                    ),
                                  ),
                                if (q.goldenShortcutKu != null) ...[
                                  const SizedBox(height: 8),
                                  Text(
                                    '⚡ تەکنیکی خێرا: ${q.goldenShortcutKu!}',
                                    style: const TextStyle(
                                      fontFamily: 'NotoKufi',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.goldAccent,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                // Big D-Pad Options Panel (40% width)
                Expanded(
                  flex: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'وەڵامێک هەڵبژێرە بە کۆنتڕۆڵ (OK):',
                        style: TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Expanded(
                        child: ListView.separated(
                          itemCount: q.options.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 12),
                          itemBuilder: (context, i) {
                            final isCorrect = i == q.correctIndex;
                            final isSelected = chosen == i;
                            Color tileColor = accent;
                            if (answered) {
                              if (isCorrect) {
                                tileColor = AppTheme.emeraldSuccess;
                              } else if (isSelected) {
                                tileColor = AppTheme.coralDanger;
                              }
                            }
                            return TvFocusable(
                              onPressed: () => _chooseOption(q, i),
                              focusColor: tileColor,
                              selected: answered && (isCorrect || isSelected),
                              borderRadius: 18,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 16),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 19,
                                    backgroundColor:
                                        tileColor.withValues(alpha: 0.2),
                                    child: Text(
                                      _optionLetters[i],
                                      style: TextStyle(
                                        fontFamily: 'NotoSans',
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: tileColor,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: RichMathText(
                                      q.options[i],
                                      style: const TextStyle(
                                        fontFamily: 'NotoKufi',
                                        fontSize: 16.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      mathFontSize: 19,
                                    ),
                                  ),
                                  if (answered && isCorrect)
                                    const Icon(Icons.check_circle_rounded,
                                        color: AppTheme.emeraldSuccess, size: 24),
                                  if (answered && isSelected && !isCorrect)
                                    const Icon(Icons.cancel_rounded,
                                        color: AppTheme.coralDanger, size: 24),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TvActionPill(
                              label: 'پرسیاری پێشوو',
                              icon: Icons.arrow_back_rounded,
                              accentColor: AppTheme.skyInfo,
                              compact: true,
                              onPressed: () => setState(() {
                                _qIndex =
                                    (safeIdx - 1 + questions.length) % questions.length;
                              }),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TvActionPill(
                              label: 'پرسیاری دواتر',
                              icon: Icons.arrow_forward_rounded,
                              accentColor: AppTheme.primaryTeal,
                              selected: answered,
                              compact: true,
                              onPressed: () => setState(() {
                                _qIndex = (safeIdx + 1) % questions.length;
                              }),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExamSummary() {
    int correct = 0;
    for (final q in _examQuestions) {
      if (_selectedAnswers[q.id] == q.correctIndex) correct++;
    }
    final pct =
        _examQuestions.isEmpty ? 0 : ((correct / _examQuestions.length) * 100).round();
    return Center(
      child: Container(
        width: 560,
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppTheme.darkCard
              : AppTheme.lightCard,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(
            color: AppTheme.emeraldSuccess.withValues(alpha: 0.55),
            width: 2,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.emoji_events_rounded,
                size: 56, color: AppTheme.goldAccent),
            const SizedBox(height: 12),
            const Text(
              'ئەنجامی تاقیکردنەوەی تەلەفزیۆنی',
              style: TextStyle(
                fontFamily: 'NotoKufi',
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              '$correct لە ${_examQuestions.length}  ($pct%)',
              style: const TextStyle(
                fontFamily: 'NotoSans',
                fontSize: 34,
                fontWeight: FontWeight.w700,
                color: AppTheme.emeraldSuccess,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TvActionPill(
                  label: 'تاقیکردنەوەیەکی نوێ',
                  icon: Icons.replay_rounded,
                  accentColor: AppTheme.primaryTeal,
                  selected: true,
                  onPressed: _startTimedExam,
                ),
                const SizedBox(width: 14),
                TvActionPill(
                  label: 'گەڕانەوە بۆ بانکی وزاری',
                  icon: Icons.arrow_back_rounded,
                  accentColor: AppTheme.skyInfo,
                  onPressed: _exitTimedExam,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'NotoKufi',
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
