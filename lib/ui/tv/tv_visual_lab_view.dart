import 'package:flutter/material.dart';
import '../../data/repositories/curriculum_repository.dart';
import '../core/theme/app_theme.dart';
import '../core/widgets/infographics.dart';
import '../core/widgets/math_formula.dart';
import '../core/widgets/motion_graphics.dart';
import '../core/widgets/vector_diagrams.dart';
import 'tv_focusable.dart';

/// 10-foot Smart TV Cinema Stage for all 6 live 60fps Motion Graphics,
/// 18 HD Redrawn Textbook Diagrams, and 6 Wizari Infographics.
class TvVisualLabView extends StatefulWidget {
  const TvVisualLabView({super.key, required this.curriculum});

  final OfflineCurriculumRepository curriculum;

  @override
  State<TvVisualLabView> createState() => _TvVisualLabViewState();
}

class _TvVisualLabViewState extends State<TvVisualLabView> {
  int _mode = 0; // 0: Motion Graphics, 1: HD Diagrams, 2: Infographics
  int _animIndex = 0;
  int _diagramIndex = 0;
  int _infoIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top Mode Selector
        Container(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
              ),
            ),
          ),
          child: Row(
            children: [
              TvActionPill(
                label: 'مۆشنگرافیکی زیندوو (${widget.curriculum.animations.length})',
                icon: Icons.motion_photos_on_rounded,
                accentColor: AppTheme.primaryTeal,
                selected: _mode == 0,
                onPressed: () => setState(() => _mode = 0),
              ),
              const SizedBox(width: 12),
              TvActionPill(
                label: 'وێنە دووبارەکێشراوەکان HD (${widget.curriculum.diagrams.length})',
                icon: Icons.auto_graph_rounded,
                accentColor: AppTheme.skyInfo,
                selected: _mode == 1,
                onPressed: () => setState(() => _mode = 1),
              ),
              const SizedBox(width: 12),
              TvActionPill(
                label: 'ئێنفۆگرافیکەکان (${widget.curriculum.infographics.length})',
                icon: Icons.dashboard_customize_rounded,
                accentColor: AppTheme.goldAccent,
                selected: _mode == 2,
                onPressed: () => setState(() => _mode = 2),
              ),
            ],
          ),
        ),

        Expanded(
          child: switch (_mode) {
            0 => _buildMotionStage(),
            1 => _buildDiagramsStage(),
            _ => _buildInfographicsStage(),
          },
        ),
      ],
    );
  }

  Widget _buildMotionStage() {
    final animations = widget.curriculum.animations;
    final current = animations[_animIndex.clamp(0, animations.length - 1)];
    final accent = AppTheme.chapterColor(current.chapterId);
    final cs = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Selector list
        SizedBox(
          width: 310,
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: animations.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, i) {
              final a = animations[i];
              final c = AppTheme.chapterColor(a.chapterId);
              return TvFocusable(
                selected: i == _animIndex,
                focusColor: c,
                borderRadius: 16,
                padding: const EdgeInsets.all(14),
                onPressed: () => setState(() => _animIndex = i),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'بەندی ${a.chapterId} • وانەی ${a.lessonCode}',
                      style: TextStyle(
                        fontFamily: 'NotoKufi',
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: c,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      a.titleKu,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'NotoKufi',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        // Cinema Motion Stage
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MotionGraphicPlayer(
                  key: ValueKey(current.id),
                  animationId: current.id,
                  titleKu: current.titleKu,
                  subtitleKu: current.subtitleKu,
                  formulaLatex: current.formulaLatex,
                  accentColor: accent,
                  height: 350,
                  tvMode: true,
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: accent.withValues(alpha: 0.35)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichMathText(
                        current.descriptionKu,
                        style: const TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: 15,
                          height: 1.8,
                        ),
                        mathFontSize: 17,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '💡 ${current.interactiveHintKu}',
                        style: TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: cs.onSurface.withValues(alpha: 0.8),
                        ),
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

  Widget _buildDiagramsStage() {
    final diagrams = widget.curriculum.diagrams;
    final current = diagrams[_diagramIndex.clamp(0, diagrams.length - 1)];
    final accent = AppTheme.chapterColor(current.chapterId);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: 320,
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: diagrams.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, i) {
              final d = diagrams[i];
              final c = AppTheme.chapterColor(d.chapterId);
              return TvFocusable(
                selected: i == _diagramIndex,
                focusColor: c,
                borderRadius: 16,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                onPressed: () => setState(() => _diagramIndex = i),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'بەندی ${d.chapterId} • وانەی ${d.lessonCode}',
                      style: TextStyle(
                        fontFamily: 'NotoKufi',
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: c,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      d.titleKu,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'NotoKufi',
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MathDiagramCard(
                  key: ValueKey(current.id),
                  diagramId: current.id,
                  titleKu: current.titleKu,
                  subtitleKu: current.subtitleKu,
                  formulaLatex: current.formulaLatex,
                  accentColor: accent,
                  height: 360,
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'پوختەی وێنەکە',
                              style: TextStyle(
                                fontFamily: 'NotoKufi',
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: accent,
                              ),
                            ),
                            const SizedBox(height: 6),
                            RichMathText(
                              current.keyTakeawayKu,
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
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.goldAccent.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'تێبینی وزاری لەسەر ئەم وێنەیە',
                              style: TextStyle(
                                fontFamily: 'NotoKufi',
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.goldAccent,
                              ),
                            ),
                            const SizedBox(height: 6),
                            RichMathText(
                              current.examNoteKu,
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

  Widget _buildInfographicsStage() {
    final infos = widget.curriculum.infographics;
    final current = infos[_infoIndex.clamp(0, infos.length - 1)];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (int i = 0; i < infos.length; i++) ...[
                  TvActionPill(
                    label: infos[i].titleKu,
                    icon: Icons.auto_awesome_mosaic_rounded,
                    accentColor: AppTheme.chapterColor(
                      infos[i].chapterId == 0 ? 1 : infos[i].chapterId,
                    ),
                    selected: i == _infoIndex,
                    compact: true,
                    onPressed: () => setState(() => _infoIndex = i),
                  ),
                  const SizedBox(width: 10),
                ],
              ],
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: MathInfographicWidget(infographicId: current.id),
          ),
        ),
      ],
    );
  }
}
