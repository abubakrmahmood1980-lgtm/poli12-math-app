import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../data/models/curriculum_models.dart';
import '../../data/repositories/curriculum_repository.dart';
import '../../data/repositories/progress_repository.dart';
import '../core/theme/app_theme.dart';
import 'tv_chapters_view.dart';
import 'tv_flashcards_view.dart';
import 'tv_focusable.dart';
import 'tv_home_view.dart';
import 'tv_quiz_view.dart';
import 'tv_visual_lab_view.dart';

/// Complete 10-foot Smart TV Shell (Android TV / Google TV / Fire TV / Big Screen)
/// with overscan safe margins, luminous D-pad Navigation Rail, Back-key handling,
/// and persistent remote legend.
class TvAppShell extends StatefulWidget {
  const TvAppShell({
    super.key,
    required this.curriculum,
    required this.progress,
    this.onExitTvMode,
  });

  final OfflineCurriculumRepository curriculum;
  final ProgressRepository progress;
  final VoidCallback? onExitTvMode;

  @override
  State<TvAppShell> createState() => _TvAppShellState();
}

class _TvAppShellState extends State<TvAppShell> {
  int _selectedIndex = 0;
  int? _focusedChapterId;
  late final List<FocusNode> _navNodes;

  static const _destinations = [
    (icon: Icons.home_rounded, label: 'شاشەی سەرەکی', color: AppTheme.primaryTeal),
    (icon: Icons.menu_book_rounded, label: 'وانەکانی پۆلی ١٢', color: AppTheme.skyInfo),
    (icon: Icons.auto_graph_rounded, label: 'مۆشن و وێنە HD', color: AppTheme.primaryIndigo),
    (icon: Icons.style_rounded, label: 'فلاش کارتی TV', color: Color(0xFFEC4899)),
    (icon: Icons.quiz_rounded, label: 'تاقیکردنەوەی وزاری', color: AppTheme.emeraldSuccess),
    (icon: Icons.auto_awesome_rounded, label: 'پێشبینی ٢٠٢٦–٢٧', color: AppTheme.goldAccent),
  ];

  @override
  void initState() {
    super.initState();
    _navNodes = List.generate(_destinations.length, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final n in _navNodes) {
      n.dispose();
    }
    super.dispose();
  }

  void _openChapter(MathChapter ch) {
    setState(() {
      _focusedChapterId = ch.id;
      _selectedIndex = 1;
    });
  }

  bool get _isNavFocused => _navNodes.any((n) => n.hasFocus);

  Future<void> _handleBackPressed() async {
    // First Back press returns focus cleanly to the TV sidebar (or Home)
    if (!_isNavFocused) {
      _navNodes[_selectedIndex].requestFocus();
      return;
    }
    if (_selectedIndex != 0) {
      setState(() => _selectedIndex = 0);
      _navNodes[0].requestFocus();
      return;
    }
    // Second Back press on Home asks before exiting TV app
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(
          'دەرچوون لە بەرنامەی تەلەفزیۆن',
          style: TextStyle(fontFamily: 'NotoKufi', fontWeight: FontWeight.w700),
        ),
        content: const Text(
          'دڵنیایت دەتەوێت لە بەرنامەی بیرکاری پۆلی ١٢ بچیتە دەرەوە؟',
          style: TextStyle(fontFamily: 'NotoKufi', fontSize: 15),
        ),
        actions: [
          TvActionPill(
            label: 'نەخێر، مانەوە',
            icon: Icons.close_rounded,
            accentColor: AppTheme.primaryTeal,
            autofocus: true,
            compact: true,
            onPressed: () => Navigator.of(ctx).pop(false),
          ),
          TvActionPill(
            label: 'بەڵێ، دەرچوون',
            icon: Icons.exit_to_app_rounded,
            accentColor: AppTheme.coralDanger,
            compact: true,
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
        ],
      ),
    );
    if (shouldExit == true) {
      if (widget.onExitTvMode != null) {
        widget.onExitTvMode!();
      } else {
        await SystemNavigator.pop();
      }
    }
  }

  String? get _tabExtraHint => switch (_selectedIndex) {
        2 => 'لە مۆشنگرافیک: دوگمەی وەستان/جوڵە و پێشوو/دواتر بەکاربهێنە',
        3 => 'OK لەسەر فلاش کارتەکە دابگرە بۆ بینینی وەڵام',
        4 || 5 => 'بە ▲▼ بڕۆ سەر بژاردەکانی A/B/C/D و OK دابگرە',
        _ => null,
      };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cs = Theme.of(context).colorScheme;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _handleBackPressed();
        }
      },
      child: ListenableBuilder(
        listenable: widget.progress,
        builder: (context, _) {
          return Scaffold(
            body: SafeArea(
              // Smart TV overscan safe margin so edges never clip on 1080p/720p TVs
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isDark ? AppTheme.darkBg : AppTheme.lightBg,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
                      ),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              // Permanent Smart TV D-Pad Navigation Sidebar
                              FocusTraversalGroup(
                                child: Container(
                                  width: 235,
                                  padding: const EdgeInsets.fromLTRB(12, 16, 12, 12),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? AppTheme.darkSurface
                                        : AppTheme.lightSurface,
                                    border: Border(
                                      left: BorderSide(
                                        color: isDark
                                            ? AppTheme.darkBorder
                                            : AppTheme.lightBorder,
                                      ),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      // Brand Header
                                      Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: AppTheme.primaryTeal
                                              .withValues(alpha: 0.14),
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                        child: const Row(
                                          children: [
                                            Icon(Icons.tv_rounded,
                                                color: AppTheme.primaryTeal, size: 26),
                                            SizedBox(width: 10),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'بیرکاری ١٢',
                                                    style: TextStyle(
                                                      fontFamily: 'NotoKufi',
                                                      fontSize: 16,
                                                      fontWeight: FontWeight.w700,
                                                    ),
                                                  ),
                                                  Text(
                                                    'تەلەفزیۆنی زیرەک',
                                                    style: TextStyle(
                                                      fontFamily: 'NotoKufi',
                                                      fontSize: 11.5,
                                                      fontWeight: FontWeight.w600,
                                                      color: AppTheme.primaryTeal,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 14),

                                      // 6 Main TV Destinations
                                      Expanded(
                                        child: ListView.separated(
                                          itemCount: _destinations.length,
                                          separatorBuilder: (_, __) =>
                                              const SizedBox(height: 8),
                                          itemBuilder: (context, i) {
                                            final d = _destinations[i];
                                            final sel = i == _selectedIndex;
                                            return TvFocusable(
                                              focusNode: _navNodes[i],
                                              autofocus: i == 0,
                                              selected: sel,
                                              focusColor: d.color,
                                              borderRadius: 14,
                                              scaleOnFocus: 1.03,
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 14, vertical: 13),
                                              onPressed: () =>
                                                  setState(() => _selectedIndex = i),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    d.icon,
                                                    size: 22,
                                                    color: sel
                                                        ? d.color
                                                        : cs.onSurface
                                                            .withValues(alpha: 0.8),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Expanded(
                                                    child: Text(
                                                      d.label,
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        fontFamily: 'NotoKufi',
                                                        fontSize: 13.5,
                                                        fontWeight: sel
                                                            ? FontWeight.w700
                                                            : FontWeight.w600,
                                                        color: sel
                                                            ? d.color
                                                            : cs.onSurface,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ),

                                      const Divider(height: 18),

                                      // TV Font Size + Theme controls
                                      TvFocusable(
                                        focusColor: AppTheme.skyInfo,
                                        borderRadius: 12,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 10),
                                        onPressed: () {
                                          final next = widget.progress.fontScale >= 1.2
                                              ? 1.0
                                              : (widget.progress.fontScale < 1.1
                                                  ? 1.1
                                                  : 1.22);
                                          widget.progress.setFontScale(next);
                                        },
                                        child: Row(
                                          children: [
                                            const Icon(Icons.format_size_rounded,
                                                size: 20, color: AppTheme.skyInfo),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: Text(
                                                'قەبارەی نووسین (${(widget.progress.fontScale * 100).round()}%)',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontFamily: 'NotoKufi',
                                                  fontSize: 12.5,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      TvFocusable(
                                        focusColor: AppTheme.goldAccent,
                                        borderRadius: 12,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 10),
                                        onPressed: widget.progress.toggleDarkMode,
                                        child: Row(
                                          children: [
                                            Icon(
                                              widget.progress.isDarkMode
                                                  ? Icons.light_mode_rounded
                                                  : Icons.dark_mode_rounded,
                                              size: 20,
                                              color: AppTheme.goldAccent,
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: Text(
                                                widget.progress.isDarkMode
                                                    ? 'دۆخی ڕووناک'
                                                    : 'دۆخی سینەمایی (تاریک)',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontFamily: 'NotoKufi',
                                                  fontSize: 12.5,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              // Active Smart TV Stage
                              Expanded(
                                child: FocusTraversalGroup(
                                  child: IndexedStack(
                                    index: _selectedIndex,
                                    children: [
                                      TvHomeView(
                                        curriculum: widget.curriculum,
                                        progress: widget.progress,
                                        onOpenChapter: _openChapter,
                                        onNavigateTab: (i) =>
                                            setState(() => _selectedIndex = i),
                                      ),
                                      TvChaptersView(
                                        curriculum: widget.curriculum,
                                        progress: widget.progress,
                                        initialChapterId: _focusedChapterId,
                                      ),
                                      TvVisualLabView(
                                        curriculum: widget.curriculum,
                                      ),
                                      TvFlashcardsView(
                                        curriculum: widget.curriculum,
                                        progress: widget.progress,
                                      ),
                                      TvQuizView(
                                        curriculum: widget.curriculum,
                                        progress: widget.progress,
                                        predictionsOnly: false,
                                      ),
                                      TvQuizView(
                                        curriculum: widget.curriculum,
                                        progress: widget.progress,
                                        predictionsOnly: true,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        TvRemoteHintBar(extraHint: _tabExtraHint),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
