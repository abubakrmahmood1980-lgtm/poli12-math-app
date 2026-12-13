import 'dart:async';
import 'package:flutter/material.dart';
import '../../../data/models/curriculum_models.dart';
import '../../../data/repositories/curriculum_repository.dart';
import '../../../data/repositories/progress_repository.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/math_formula.dart';
import '../../core/widgets/vector_diagrams.dart';

class WizariBankView extends StatefulWidget {
  const WizariBankView({
    super.key,
    required this.curriculum,
    required this.progress,
  });

  final OfflineCurriculumRepository curriculum;
  final ProgressRepository progress;

  @override
  State<WizariBankView> createState() => _WizariBankViewState();
}

class _WizariBankViewState extends State<WizariBankView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int _chapterFilter = 0;
  String _sourceFilter = 'all'; // all, authentic, predicted, wrong, bookmarked
  final Map<String, int> _practiceSelections = {};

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

  List<QuizQuestion> _filteredQuestions() {
    return widget.curriculum.allQuestions.where((q) {
      if (_chapterFilter != 0 && q.chapterId != _chapterFilter) return false;
      switch (_sourceFilter) {
        case 'authentic':
          if (q.isPredicted2027) return false;
        case 'predicted':
          if (!q.isPredicted2027) return false;
        case 'wrong':
          if (!widget.progress.wrongQuestionIds.contains(q.id)) return false;
        case 'bookmarked':
          if (!widget.progress.bookmarkedQuestions.contains(q.id)) return false;
      }
      return true;
    }).toList();
  }

  void _launchExam({
    required String titleKu,
    required List<QuizQuestion> questions,
    required int durationMinutes,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TimedExamSimulatorPage(
          titleKu: titleKu,
          questions: questions,
          durationSeconds: durationMinutes * 60,
          progress: widget.progress,
        ),
      ),
    );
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
            labelStyle: const TextStyle(fontFamily: 'NotoKufi', fontWeight: FontWeight.w700, fontSize: 12.5),
            tabs: const [
              Tab(icon: Icon(Icons.library_books_rounded, size: 20), text: 'بانکی پرسیارەکان (٧٢)'),
              Tab(icon: Icon(Icons.timer_rounded, size: 20), text: 'تاقیکردنەوەی کاتژمێردار'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildPracticeBank(),
              _buildSimulatorLauncher(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPracticeBank() {
    final list = _filteredQuestions();
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Source filter row
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final (key, label) in [
                        ('all', 'هەموو (٧٢)'),
                        ('authentic', 'وزاری و کتێب (٤٨)'),
                        ('predicted', 'پێشبینی ٢٠٢٦–٢٠٢٧ (٢٤)'),
                        ('wrong', 'دەفتەری هەڵەکانم (${widget.progress.wrongQuestionIds.length})'),
                        ('bookmarked', 'پاشەکەوتکراوەکان (${widget.progress.bookmarkedQuestions.length})'),
                      ]) ...[
                        ChoiceChip(
                          selected: _sourceFilter == key,
                          label: Text(label, style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 11.5)),
                          onSelected: (_) => setState(() => _sourceFilter = key),
                        ),
                        const SizedBox(width: 8),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                // Chapter filter row
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ChoiceChip(
                        selected: _chapterFilter == 0,
                        label: const Text('هەموو بەشەکان', style: TextStyle(fontFamily: 'NotoKufi', fontSize: 11.5)),
                        onSelected: (_) => setState(() => _chapterFilter = 0),
                      ),
                      const SizedBox(width: 6),
                      for (int ch = 1; ch <= 6; ch++) ...[
                        ChoiceChip(
                          selected: _chapterFilter == ch,
                          selectedColor: AppTheme.chapterColor(ch).withValues(alpha: 0.22),
                          label: Text('بەشی $ch', style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 11.5)),
                          onSelected: (_) => setState(() => _chapterFilter = ch),
                        ),
                        const SizedBox(width: 6),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                if (list.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(28),
                      child: Center(
                        child: Text(
                          'هیچ پرسیارێک لەم بەشەدا نییە.',
                          style: TextStyle(fontFamily: 'NotoKufi', fontSize: 14),
                        ),
                      ),
                    ),
                  )
                else
                  for (int i = 0; i < list.length; i++)
                    InteractiveQuestionCard(
                      indexNumber: i + 1,
                      question: list[i],
                      selectedOption: _practiceSelections[list[i].id],
                      isBookmarked: widget.progress.isBookmarked(list[i].id),
                      onToggleBookmark: () =>
                          widget.progress.toggleBookmark(list[i].id),
                      onSelectOption: (optIdx) {
                        setState(() => _practiceSelections[list[i].id] = optIdx);
                        widget.progress.recordQuestionResult(
                          list[i].id,
                          optIdx == list[i].correctIndex,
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

  Widget _buildSimulatorLauncher() {
    final all = widget.curriculum.allQuestions;
    final predicted = widget.curriculum.predicted2027Questions;
    final authentic = widget.curriculum.authenticQuestions;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _ExamModeCard(
                  title: 'تاقیکردنەوەی پێشبینیکراوی ٢٠٢٦–٢٠٢٧ (٢٤ پرسیار)',
                  subtitle: 'هەموو ٢٤ پرسیارە ئەگەربەرزەکەی ٢٠٢٦–٢٠٢٧ لە بەشەکانی ١ تا ٦ • کات: ٧٥ خولەک',
                  icon: Icons.auto_awesome_rounded,
                  color: AppTheme.goldAccent,
                  onStart: () => _launchExam(
                    titleKu: 'تاقیکردنەوەی پێشبینیکراوی ٢٠٢٦–٢٠٢٧',
                    questions: List.of(predicted),
                    durationMinutes: 75,
                  ),
                ),
                const SizedBox(height: 12),
                _ExamModeCard(
                  title: 'تاقیکردنەوەی تەواوی وزاری (٥٠ پرسیاری تێکەڵ)',
                  subtitle: 'هاوشێوەی هۆڵی تاقیکردنەوەی وزاری (٥٠ پرسیار × ٢ نمرە = ١٠٠ نمرە) • کات: ١٨٠ خولەک',
                  icon: Icons.school_rounded,
                  color: AppTheme.primaryTeal,
                  onStart: () {
                    final pool = List<QuizQuestion>.of(all)..shuffle();
                    _launchExam(
                      titleKu: 'تاقیکردنەوەی گشتی وزاری (٥٠ پرسیار)',
                      questions: pool.take(50).toList(),
                      durationMinutes: 180,
                    );
                  },
                ),
                const SizedBox(height: 12),
                _ExamModeCard(
                  title: 'تاقیکردنەوەی خێرای وزاری ڕەسەن (٢٠ پرسیار)',
                  subtitle: '٢٠ پرسیاری هەڵبژێردراوی تاقیکردنەوە فەرمییەکانی ٢٠٢١–٢٠٢٦ • کات: ٥٠ خولەک',
                  icon: Icons.flash_on_rounded,
                  color: AppTheme.skyInfo,
                  onStart: () {
                    final pool = List<QuizQuestion>.of(authentic)..shuffle();
                    _launchExam(
                      titleKu: 'تاقیکردنەوەی خێرای وزاری',
                      questions: pool.take(20).toList(),
                      durationMinutes: 50,
                    );
                  },
                ),
                const SizedBox(height: 20),
                const Text(
                  'تاقیکردنەوەی تایبەت بە هەر بەشێک (١٢ پرسیار / ٣٥ خولەک)',
                  style: TextStyle(fontFamily: 'NotoKufi', fontSize: 14, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (final ch in widget.curriculum.chapters)
                      ActionChip(
                        avatar: Icon(ch.icon, size: 17, color: ch.accentColor),
                        label: Text(
                          'تاقیکردنەوەی ${ch.numberKu}',
                          style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 12),
                        ),
                        onPressed: () {
                          final qList = widget.curriculum.questionsForChapter(ch.id);
                          _launchExam(
                            titleKu: 'تاقیکردنەوەی ${ch.numberKu} — ${ch.titleKu}',
                            questions: qList,
                            durationMinutes: 35,
                          );
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 24),
                if (widget.progress.examHistory.isNotEmpty) ...[
                  const Text(
                    'تۆماری ئەنجامە پێشووەکانت (پاشەکەوتکراو بە ئۆفلاین)',
                    style: TextStyle(fontFamily: 'NotoKufi', fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  for (final rec in widget.progress.examHistory.take(8))
                    Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: rec.percent >= 80
                              ? AppTheme.emeraldSuccess.withValues(alpha: 0.2)
                              : AppTheme.goldAccent.withValues(alpha: 0.2),
                          child: Text(
                            '${rec.percent.round()}%',
                            style: TextStyle(
                              fontFamily: 'NotoSans',
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: rec.percent >= 80
                                  ? AppTheme.emeraldSuccess
                                  : AppTheme.goldAccent,
                            ),
                          ),
                        ),
                        title: Text(rec.titleKu, style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 13, fontWeight: FontWeight.w700)),
                        subtitle: Text(
                          '${rec.correctCount} ڕاست لە ${rec.totalCount} پرسیار • کات: ${(rec.durationSeconds ~/ 60)} خولەک',
                          style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 11.5),
                        ),
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ExamModeCard extends StatelessWidget {
  const _ExamModeCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onStart,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color, size: 26),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontFamily: 'NotoKufi', fontSize: 14, fontWeight: FontWeight.w700, color: color)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 11.5, height: 1.5)),
                ],
              ),
            ),
            const SizedBox(width: 10),
            FilledButton(
              onPressed: onStart,
              style: FilledButton.styleFrom(backgroundColor: color, foregroundColor: Colors.white),
              child: const Text('دەستپێبکە', style: TextStyle(fontFamily: 'NotoKufi', fontWeight: FontWeight.w700)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable interactive MCQ card used in both Wizari Bank and 2026–2027 Predictions Lab.
class InteractiveQuestionCard extends StatelessWidget {
  const InteractiveQuestionCard({
    super.key,
    required this.indexNumber,
    required this.question,
    required this.selectedOption,
    required this.isBookmarked,
    required this.onToggleBookmark,
    required this.onSelectOption,
  });

  final int indexNumber;
  final QuizQuestion question;
  final int? selectedOption;
  final bool isBookmarked;
  final VoidCallback onToggleBookmark;
  final ValueChanged<int> onSelectOption;

  static const _letters = ['A', 'B', 'C', 'D'];

  @override
  Widget build(BuildContext context) {
    final accent = AppTheme.chapterColor(question.chapterId);
    final answered = selectedOption != null;

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'پرسیاری $indexNumber • بەشی ${question.chapterId} (${question.lessonCode})',
                    style: TextStyle(fontFamily: 'NotoKufi', fontSize: 11, fontWeight: FontWeight.w700, color: accent),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: (question.isPredicted2027
                            ? AppTheme.goldAccent
                            : AppTheme.skyInfo)
                        .withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    question.isPredicted2027 && question.predictionConfidence != null
                        ? '★ ${question.yearTag} (${question.predictionConfidence}%)'
                        : question.yearTag,
                    style: TextStyle(
                      fontFamily: 'NotoKufi',
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: question.isPredicted2027
                          ? AppTheme.goldAccent
                          : AppTheme.skyInfo,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'پاشەکەوتکردن',
                  visualDensity: VisualDensity.compact,
                  onPressed: onToggleBookmark,
                  icon: Icon(
                    isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                    color: isBookmarked ? AppTheme.goldAccent : null,
                    size: 20,
                  ),
                ),
              ],
            ),
            if (question.predictionReasonKu != null) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: AppTheme.goldAccent.withValues(alpha: 0.09),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'هۆکاری پێشبینی: ${question.predictionReasonKu!}',
                  style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 11, height: 1.55),
                ),
              ),
            ],
            const SizedBox(height: 10),
            RichMathText(
              question.questionKu,
              style: const TextStyle(
                fontFamily: 'NotoKufi',
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                height: 1.85,
              ),
            ),
            if (question.questionLatex != null) ...[
              const SizedBox(height: 10),
              FormulaDisplayBox(
                latex: question.questionLatex!,
                accentColor: accent,
                fontSize: 18,
              ),
            ],
            if (question.diagramId != null) ...[
              const SizedBox(height: 10),
              MathDiagramCard(
                diagramId: question.diagramId!,
                showHeader: false,
                height: 185,
                accentColor: accent,
              ),
            ],
            const SizedBox(height: 12),
            for (int i = 0; i < question.options.length; i++) ...[
              _OptionTile(
                letter: _letters[i],
                text: question.options[i],
                state: !answered
                    ? _OptionState.idle
                    : (i == question.correctIndex
                        ? _OptionState.correct
                        : (i == selectedOption
                            ? _OptionState.wrong
                            : _OptionState.idle)),
                onTap: () => onSelectOption(i),
              ),
              const SizedBox(height: 8),
            ],
            if (answered) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: (selectedOption == question.correctIndex
                          ? AppTheme.emeraldSuccess
                          : AppTheme.coralDanger)
                      .withValues(alpha: 0.09),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: (selectedOption == question.correctIndex
                            ? AppTheme.emeraldSuccess
                            : AppTheme.coralDanger)
                        .withValues(alpha: 0.45),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      selectedOption == question.correctIndex
                          ? '✓ نایابە! وەڵامەکەت ڕاستە (${_letters[question.correctIndex]})'
                          : '✗ وەڵامی ڕاست بریتییە لە (${_letters[question.correctIndex]}) — شیکارەکە ببینە:',
                      style: TextStyle(
                        fontFamily: 'NotoKufi',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: selectedOption == question.correctIndex
                            ? AppTheme.emeraldSuccess
                            : AppTheme.coralDanger,
                      ),
                    ),
                    const SizedBox(height: 8),
                    for (int s = 0; s < question.solutionStepsKu.length; s++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: RichMathText(
                          '${s + 1}. ${question.solutionStepsKu[s]}',
                          style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 12.5, height: 1.75),
                        ),
                      ),
                    if (question.goldenShortcutKu != null) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppTheme.goldAccent.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: RichMathText(
                          '⚡ قەدبڕی زێڕین: ${question.goldenShortcutKu!}',
                          style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 12, fontWeight: FontWeight.w700, height: 1.65),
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
    );
  }
}

enum _OptionState { idle, selected, correct, wrong }

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.letter,
    required this.text,
    required this.state,
    required this.onTap,
  });

  final String letter;
  final String text;
  final _OptionState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final (borderColor, bgColor, badgeColor) = switch (state) {
      _OptionState.idle => (
          cs.outline.withValues(alpha: 0.25),
          cs.surface.withValues(alpha: 0.4),
          cs.onSurface.withValues(alpha: 0.65),
        ),
      _OptionState.selected => (
          AppTheme.primaryTeal,
          AppTheme.primaryTeal.withValues(alpha: 0.14),
          AppTheme.primaryTeal,
        ),
      _OptionState.correct => (
          AppTheme.emeraldSuccess,
          AppTheme.emeraldSuccess.withValues(alpha: 0.15),
          AppTheme.emeraldSuccess,
        ),
      _OptionState.wrong => (
          AppTheme.coralDanger,
          AppTheme.coralDanger.withValues(alpha: 0.15),
          AppTheme.coralDanger,
        ),
    };

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 1.3),
        ),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: badgeColor.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  letter,
                  style: TextStyle(
                    fontFamily: 'NotoSans',
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: badgeColor,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: RichMathText(
                text,
                style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 13.5, height: 1.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Full offline timed exam simulator with live countdown timer, question palette,
/// grading, chapter breakdown, and step-by-step review.
class TimedExamSimulatorPage extends StatefulWidget {
  const TimedExamSimulatorPage({
    super.key,
    required this.titleKu,
    required this.questions,
    required this.durationSeconds,
    required this.progress,
  });

  final String titleKu;
  final List<QuizQuestion> questions;
  final int durationSeconds;
  final ProgressRepository progress;

  @override
  State<TimedExamSimulatorPage> createState() => _TimedExamSimulatorPageState();
}

class _TimedExamSimulatorPageState extends State<TimedExamSimulatorPage> {
  late int _remainingSeconds;
  Timer? _timer;
  int _index = 0;
  final Map<int, int> _answers = {};
  final Set<int> _flagged = {};
  bool _submitted = false;

  static const _letters = ['A', 'B', 'C', 'D'];

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.durationSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_remainingSeconds <= 1) {
        _submitExam();
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _submitExam() async {
    if (_submitted) return;
    _timer?.cancel();
    int correct = 0;
    for (int i = 0; i < widget.questions.length; i++) {
      final q = widget.questions[i];
      final ans = _answers[i];
      final ok = ans == q.correctIndex;
      if (ok) correct++;
      if (ans != null) {
        await widget.progress.recordQuestionResult(q.id, ok);
      }
    }
    await widget.progress.saveExamAttempt(
      ExamAttemptRecord(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        titleKu: widget.titleKu,
        correctCount: correct,
        totalCount: widget.questions.length,
        timestampIso: DateTime.now().toIso8601String(),
        durationSeconds: widget.durationSeconds - _remainingSeconds,
      ),
    );
    if (!mounted) return;
    setState(() => _submitted = true);
  }

  String _formatClock(int sec) {
    final m = (sec ~/ 60).toString().padLeft(2, '0');
    final s = (sec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.titleKu, style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 14.5, fontWeight: FontWeight.w700)),
          actions: [
            if (!_submitted)
              Container(
                margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: (_remainingSeconds < 300 ? AppTheme.coralDanger : AppTheme.primaryTeal)
                      .withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.timer_outlined,
                      size: 16,
                      color: _remainingSeconds < 300 ? AppTheme.coralDanger : AppTheme.primaryTeal,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _formatClock(_remainingSeconds),
                      style: TextStyle(
                        fontFamily: 'NotoSans',
                        fontWeight: FontWeight.w700,
                        color: _remainingSeconds < 300 ? AppTheme.coralDanger : AppTheme.primaryTeal,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        body: _submitted ? _buildResultsView() : _buildActiveExamView(),
      ),
    );
  }

  Widget _buildActiveExamView() {
    final q = widget.questions[_index];
    final accent = AppTheme.chapterColor(q.chapterId);
    final selected = _answers[_index];

    return Column(
      children: [
        // Question number strip
        SizedBox(
          height: 52,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            itemCount: widget.questions.length,
            itemBuilder: (context, i) {
              final active = i == _index;
              final answered = _answers.containsKey(i);
              final flag = _flagged.contains(i);
              return Padding(
                padding: const EdgeInsets.only(left: 6),
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () => setState(() => _index = i),
                  child: Container(
                    width: 36,
                    decoration: BoxDecoration(
                      color: active
                          ? AppTheme.primaryTeal
                          : (flag
                              ? AppTheme.goldAccent.withValues(alpha: 0.25)
                              : (answered
                                  ? AppTheme.emeraldSuccess.withValues(alpha: 0.22)
                                  : Colors.transparent)),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: active ? AppTheme.primaryTeal : Theme.of(context).dividerColor,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        '${i + 1}',
                        style: TextStyle(
                          fontFamily: 'NotoSans',
                          fontWeight: FontWeight.w700,
                          fontSize: 12.5,
                          color: active ? Colors.white : null,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 820),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Text(
                                'پرسیاری ${_index + 1} لە ${widget.questions.length} • بەشی ${q.chapterId}',
                                style: TextStyle(fontFamily: 'NotoKufi', fontSize: 12.5, fontWeight: FontWeight.w700, color: accent),
                              ),
                              const Spacer(),
                              TextButton.icon(
                                onPressed: () => setState(() {
                                  if (!_flagged.add(_index)) _flagged.remove(_index);
                                }),
                                icon: Icon(
                                  _flagged.contains(_index) ? Icons.star_rounded : Icons.star_border_rounded,
                                  color: AppTheme.goldAccent,
                                ),
                                label: const Text('نیشانە بۆ گەڕی ٢', style: TextStyle(fontFamily: 'NotoKufi', fontSize: 11.5)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          RichMathText(
                            q.questionKu,
                            style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 15, fontWeight: FontWeight.w600, height: 1.85),
                          ),
                          if (q.questionLatex != null) ...[
                            const SizedBox(height: 12),
                            FormulaDisplayBox(latex: q.questionLatex!, accentColor: accent, fontSize: 18),
                          ],
                          if (q.diagramId != null) ...[
                            const SizedBox(height: 12),
                            MathDiagramCard(diagramId: q.diagramId!, showHeader: false, height: 190, accentColor: accent),
                          ],
                          const SizedBox(height: 16),
                          for (int i = 0; i < q.options.length; i++) ...[
                            _OptionTile(
                              letter: _letters[i],
                              text: q.options[i],
                              state: selected == i ? _OptionState.selected : _OptionState.idle,
                              onTap: () => setState(() => _answers[_index] = i),
                            ),
                            const SizedBox(height: 8),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                OutlinedButton.icon(
                  onPressed: _index > 0 ? () => setState(() => _index--) : null,
                  icon: const Icon(Icons.chevron_right_rounded),
                  label: const Text('پێشوو', style: TextStyle(fontFamily: 'NotoKufi')),
                ),
                const Spacer(),
                FilledButton.icon(
                  onPressed: _submitExam,
                  style: FilledButton.styleFrom(backgroundColor: AppTheme.emeraldSuccess, foregroundColor: Colors.white),
                  icon: const Icon(Icons.done_all_rounded, size: 18),
                  label: Text(
                    'تەواوکردن (${_answers.length}/${widget.questions.length})',
                    style: const TextStyle(fontFamily: 'NotoKufi', fontWeight: FontWeight.w700),
                  ),
                ),
                const Spacer(),
                OutlinedButton.icon(
                  onPressed: _index < widget.questions.length - 1
                      ? () => setState(() => _index++)
                      : null,
                  icon: const Icon(Icons.chevron_left_rounded),
                  label: const Text('داهاتوو', style: TextStyle(fontFamily: 'NotoKufi')),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultsView() {
    int correct = 0;
    for (int i = 0; i < widget.questions.length; i++) {
      if (_answers[i] == widget.questions[i].correctIndex) correct++;
    }
    final pct = (correct / widget.questions.length) * 100;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Icon(
                          pct >= 80 ? Icons.emoji_events_rounded : Icons.assessment_rounded,
                          size: 52,
                          color: pct >= 80 ? AppTheme.goldAccent : AppTheme.skyInfo,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'ئەنجامی تاقیکردنەوەکەت: ${pct.toStringAsFixed(1)}%',
                          style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 20, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '$correct وەڵامی ڕاست لە ${widget.questions.length} پرسیار (هاوتای نمرەی ${(pct).round()} لە ١٠٠)',
                          style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 13.5),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'پێداچوونەوەی هەموو پرسیارەکان و شیکاری هەنگاو بە هەنگاو',
                  style: TextStyle(fontFamily: 'NotoKufi', fontSize: 15, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                for (int i = 0; i < widget.questions.length; i++)
                  InteractiveQuestionCard(
                    indexNumber: i + 1,
                    question: widget.questions[i],
                    selectedOption: _answers[i] ?? -1,
                    isBookmarked: widget.progress.isBookmarked(widget.questions[i].id),
                    onToggleBookmark: () =>
                        widget.progress.toggleBookmark(widget.questions[i].id),
                    onSelectOption: (_) {},
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
