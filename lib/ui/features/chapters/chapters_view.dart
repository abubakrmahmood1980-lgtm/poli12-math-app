import 'package:flutter/material.dart';
import '../../../data/models/curriculum_models.dart';
import '../../../data/repositories/curriculum_repository.dart';
import '../../../data/repositories/progress_repository.dart';
import '../../core/theme/app_theme.dart';
import 'lesson_detail_view.dart';

class ChaptersView extends StatefulWidget {
  const ChaptersView({
    super.key,
    required this.curriculum,
    required this.progress,
    this.initialChapterId,
  });

  final OfflineCurriculumRepository curriculum;
  final ProgressRepository progress;
  final int? initialChapterId;

  @override
  State<ChaptersView> createState() => _ChaptersViewState();
}

class _ChaptersViewState extends State<ChaptersView> {
  late int _selectedChapterId;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _selectedChapterId = widget.initialChapterId ?? 1;
  }

  @override
  void didUpdateWidget(covariant ChaptersView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialChapterId != null &&
        widget.initialChapterId != oldWidget.initialChapterId) {
      _selectedChapterId = widget.initialChapterId!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final chapter = widget.curriculum.chapters
        .firstWhere((c) => c.id == _selectedChapterId);

    final filteredLessons = _searchQuery.trim().isEmpty
        ? chapter.lessons
        : widget.curriculum.allLessons.where((l) {
            final q = _searchQuery.trim().toLowerCase();
            return l.titleKu.toLowerCase().contains(q) ||
                l.titleEn.toLowerCase().contains(q) ||
                l.summaryKu.toLowerCase().contains(q) ||
                l.code.contains(q);
          }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1080),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Search Bar
                TextField(
                  onChanged: (v) => setState(() => _searchQuery = v),
                  decoration: InputDecoration(
                    hintText: 'گەڕان لە ناو هەموو ٢٤ وانەکەی بەشەکانی ١–٦ (نموونە: دەرکەنار، قۆپاو، لوپیتاڵ، هاوتا)...',
                    hintStyle: const TextStyle(fontFamily: 'NotoKufi', fontSize: 12.5),
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            onPressed: () => setState(() => _searchQuery = ''),
                            icon: const Icon(Icons.clear_rounded),
                          )
                        : null,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // Chapter Selector Chips
                if (_searchQuery.trim().isEmpty) ...[
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final ch in widget.curriculum.chapters)
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: ChoiceChip(
                              selected: ch.id == _selectedChapterId,
                              selectedColor: ch.accentColor.withValues(alpha: 0.24),
                              avatar: Icon(
                                ch.icon,
                                size: 17,
                                color: ch.id == _selectedChapterId
                                    ? ch.accentColor
                                    : cs.onSurface.withValues(alpha: 0.6),
                              ),
                              label: Text(
                                ch.numberKu,
                                style: TextStyle(
                                  fontFamily: 'NotoKufi',
                                  fontWeight: FontWeight.w700,
                                  color: ch.id == _selectedChapterId
                                      ? ch.accentColor
                                      : cs.onSurface,
                                ),
                              ),
                              onSelected: (_) =>
                                  setState(() => _selectedChapterId = ch.id),
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Selected Chapter Banner
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: chapter.accentColor.withValues(alpha: 0.11),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: chapter.accentColor.withValues(alpha: 0.42),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(chapter.icon, color: chapter.accentColor, size: 26),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${chapter.numberKu} — ${chapter.titleKu}',
                                    style: TextStyle(
                                      fontFamily: 'NotoKufi',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: chapter.accentColor,
                                    ),
                                  ),
                                  Text(
                                    '${chapter.titleEn} • قورسایی وزاری: ${chapter.typicalQuestionRange} (${chapter.wizariWeightPercent}%)',
                                    style: TextStyle(
                                      fontFamily: 'NotoKufi',
                                      fontSize: 11.5,
                                      color: cs.onSurface.withValues(alpha: 0.7),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: cs.surface.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.tips_and_updates_rounded,
                                  color: AppTheme.goldAccent, size: 18),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  chapter.examAdviceKu,
                                  style: const TextStyle(
                                    fontFamily: 'NotoKufi',
                                    fontSize: 12,
                                    height: 1.65,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 16),

                // Lessons List
                if (filteredLessons.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(
                      child: Text(
                        'هیچ وانەیەک بەو گەڕانە نەدۆزرایەوە.',
                        style: TextStyle(fontFamily: 'NotoKufi', fontSize: 14),
                      ),
                    ),
                  )
                else
                  for (final lesson in filteredLessons)
                    _LessonTileCard(
                      lesson: lesson,
                      accent: AppTheme.chapterColor(lesson.chapterId),
                      completed: widget.progress.isLessonCompleted(lesson.id),
                      onToggleDone: () =>
                          widget.progress.toggleLessonCompleted(lesson.id),
                      onOpen: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => LessonDetailView(
                              lesson: lesson,
                              curriculum: widget.curriculum,
                              progress: widget.progress,
                            ),
                          ),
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
}

class _LessonTileCard extends StatelessWidget {
  const _LessonTileCard({
    required this.lesson,
    required this.accent,
    required this.completed,
    required this.onToggleDone,
    required this.onOpen,
  });

  final MathLesson lesson;
  final Color accent;
  final bool completed;
  final VoidCallback onToggleDone;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: accent.withValues(alpha: 0.45)),
                ),
                child: Center(
                  child: Text(
                    lesson.code,
                    style: TextStyle(
                      fontFamily: 'NotoKufi',
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: accent,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            lesson.titleKu,
                            style: const TextStyle(
                              fontFamily: 'NotoKufi',
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: completed ? 'تەواوکراوە' : 'نیشانەکردن وەک تەواوبوو',
                          onPressed: onToggleDone,
                          icon: Icon(
                            completed
                                ? Icons.check_circle_rounded
                                : Icons.radio_button_unchecked_rounded,
                            color: completed
                                ? AppTheme.emeraldSuccess
                                : cs.onSurface.withValues(alpha: 0.4),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      lesson.summaryKu,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'NotoKufi',
                        fontSize: 12,
                        height: 1.6,
                        color: cs.onSurface.withValues(alpha: 0.72),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _MiniTag(
                          icon: Icons.functions_rounded,
                          text: '${lesson.formulas.length} یاسا',
                          color: accent,
                        ),
                        if (lesson.diagramIds.isNotEmpty)
                          _MiniTag(
                            icon: Icons.auto_graph_rounded,
                            text: '${lesson.diagramIds.length} وێنەی HD',
                            color: AppTheme.skyInfo,
                          ),
                        if (lesson.animationIds.isNotEmpty)
                          const _MiniTag(
                            icon: Icons.motion_photos_on_rounded,
                            text: 'مۆشنگرافیک',
                            color: AppTheme.goldAccent,
                          ),
                        if (lesson.commonTraps.isNotEmpty)
                          _MiniTag(
                            icon: Icons.warning_amber_rounded,
                            text: '${lesson.commonTraps.length} تەڵەی وزاری',
                            color: AppTheme.coralDanger,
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
    );
  }
}

class _MiniTag extends StatelessWidget {
  const _MiniTag({required this.icon, required this.text, required this.color});
  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontFamily: 'NotoKufi',
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
