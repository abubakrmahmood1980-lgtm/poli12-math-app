import 'package:flutter/material.dart';
import '../../../data/models/curriculum_models.dart';
import '../../../data/repositories/curriculum_repository.dart';
import '../../../data/repositories/progress_repository.dart';
import '../../core/theme/app_theme.dart';
import '../chapters/chapters_view.dart';
import '../flashcards/flashcards_view.dart';
import '../home/home_view.dart';
import '../predictions/predictions_view.dart';
import '../visual_lab/visual_lab_view.dart';
import '../wizari_bank/wizari_bank_view.dart';
import '../../tv/tv_app_shell.dart';

class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.curriculum,
    required this.progress,
  });

  final OfflineCurriculumRepository curriculum;
  final ProgressRepository progress;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;
  int? _focusedChapterId;

  static const _destinations = [
    (icon: Icons.home_rounded, label: 'سەرەکی'),
    (icon: Icons.menu_book_rounded, label: 'وانەکان'),
    (icon: Icons.auto_graph_rounded, label: 'وێنە و مۆشن'),
    (icon: Icons.style_rounded, label: 'فلاش کارت'),
    (icon: Icons.quiz_rounded, label: 'وزاری و تاقیکردنەوە'),
    (icon: Icons.auto_awesome_rounded, label: 'پێشبینی ٢٦-٢٧'),
  ];

  void _openChapter(MathChapter ch) {
    setState(() {
      _focusedChapterId = ch.id;
      _selectedIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: widget.progress,
      builder: (context, _) {
        final body = IndexedStack(
          index: _selectedIndex,
          children: [
            HomeView(
              curriculum: widget.curriculum,
              progress: widget.progress,
              onOpenChapter: _openChapter,
              onNavigateTab: (i) => setState(() => _selectedIndex = i),
            ),
            ChaptersView(
              curriculum: widget.curriculum,
              progress: widget.progress,
              initialChapterId: _focusedChapterId,
            ),
            VisualLabView(curriculum: widget.curriculum),
            FlashcardsView(
              curriculum: widget.curriculum,
              progress: widget.progress,
            ),
            WizariBankView(
              curriculum: widget.curriculum,
              progress: widget.progress,
            ),
            PredictionsView(
              curriculum: widget.curriculum,
              progress: widget.progress,
            ),
          ],
        );

        return LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 820;

            return Scaffold(
              appBar: AppBar(
                title: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryTeal.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.functions_rounded,
                          color: AppTheme.primaryTeal, size: 20),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'بیرکاری پۆلی ١٢ زانستی',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                actions: [
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppTheme.emeraldSuccess.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.offline_pin_rounded,
                            size: 14, color: AppTheme.emeraldSuccess),
                        SizedBox(width: 4),
                        Text(
                          'ئۆفلاین',
                          style: TextStyle(
                            fontFamily: 'NotoKufi',
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.emeraldSuccess,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'دۆخی تەلەفزیۆنی زیرەک (Smart TV)',
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (ctx) => TvAppShell(
                            curriculum: widget.curriculum,
                            progress: widget.progress,
                            onExitTvMode: () => Navigator.of(ctx).pop(),
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.tv_rounded),
                  ),
                  IconButton(
                    tooltip: 'گەورەکردن یان بچووککردنی فۆنت',
                    onPressed: () {
                      final next = widget.progress.fontScale >= 1.15
                          ? 0.92
                          : (widget.progress.fontScale < 1.0 ? 1.0 : 1.15);
                      widget.progress.setFontScale(next);
                    },
                    icon: const Icon(Icons.format_size_rounded),
                  ),
                  IconButton(
                    tooltip: widget.progress.isDarkMode ? 'دۆخی ڕووناک' : 'دۆخی تاریک',
                    onPressed: widget.progress.toggleDarkMode,
                    icon: Icon(widget.progress.isDarkMode
                        ? Icons.light_mode_rounded
                        : Icons.dark_mode_rounded),
                  ),
                  const SizedBox(width: 6),
                ],
              ),
              body: isDesktop
                  ? Row(
                      children: [
                        NavigationRail(
                          selectedIndex: _selectedIndex,
                          extended: constraints.maxWidth >= 1140,
                          labelType: constraints.maxWidth >= 1140
                              ? NavigationRailLabelType.none
                              : NavigationRailLabelType.all,
                          onDestinationSelected: (i) =>
                              setState(() => _selectedIndex = i),
                          destinations: [
                            for (final d in _destinations)
                              NavigationRailDestination(
                                icon: Icon(d.icon),
                                label: Text(
                                  d.label,
                                  style: const TextStyle(
                                      fontFamily: 'NotoKufi', fontSize: 12),
                                ),
                              ),
                          ],
                        ),
                        VerticalDivider(width: 1, color: cs.outlineVariant),
                        Expanded(child: body),
                      ],
                    )
                  : body,
              bottomNavigationBar: isDesktop
                  ? null
                  : NavigationBar(
                      selectedIndex: _selectedIndex,
                      onDestinationSelected: (i) =>
                          setState(() => _selectedIndex = i),
                      destinations: [
                        for (final d in _destinations)
                          NavigationDestination(
                            icon: Icon(d.icon, size: 22),
                            label: d.label,
                          ),
                      ],
                    ),
            );
          },
        );
      },
    );
  }
}
