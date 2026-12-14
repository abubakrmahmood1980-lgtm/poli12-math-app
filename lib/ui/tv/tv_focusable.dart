import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_theme.dart';

/// High-visibility 10-foot Smart TV focusable container designed for D-pad
/// remote controls (Android TV, Google TV, Fire TV, Air Mouse, Keyboard).
///
/// Features:
/// - Distinct glowing focus border + subtle scale-up visible from 3–4 meters.
/// - Handles OK / Select / Enter / Space / Gamepad-A activation keys.
/// - Auto-scrolls into view on focus gain so TV lists never lose the cursor.
/// - Also supports pointer/tap for LG Magic Remote / Air Mouse / touch testing.
class TvFocusable extends StatefulWidget {
  const TvFocusable({
    super.key,
    required this.child,
    this.onPressed,
    this.onFocusChange,
    this.focusNode,
    this.autofocus = false,
    this.focusColor,
    this.borderRadius = 18,
    this.scaleOnFocus = 1.035,
    this.padding,
    this.backgroundColor,
    this.selected = false,
    this.borderWidth = 1.2,
    this.ensureVisible = true,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final ValueChanged<bool>? onFocusChange;
  final FocusNode? focusNode;
  final bool autofocus;
  final Color? focusColor;
  final double borderRadius;
  final double scaleOnFocus;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final bool selected;
  final double borderWidth;
  final bool ensureVisible;

  @override
  State<TvFocusable> createState() => _TvFocusableState();
}

class _TvFocusableState extends State<TvFocusable> {
  bool _isFocused = false;
  bool _isHovered = false;

  void _handleFocusChange(bool focused) {
    if (_isFocused != focused) {
      setState(() => _isFocused = focused);
    }
    widget.onFocusChange?.call(focused);
    if (focused && widget.ensureVisible) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        try {
          Scrollable.ensureVisible(
            context,
            alignment: 0.45,
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
          );
        } catch (_) {
          // Safe fallback if widget is not inside a Scrollable.
        }
      });
    }
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.select ||
        key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter ||
        key == LogicalKeyboardKey.space ||
        key == LogicalKeyboardKey.gameButtonA) {
      if (widget.onPressed != null) {
        widget.onPressed!();
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = widget.focusColor ?? AppTheme.primaryTeal;
    final active = _isFocused || _isHovered;

    final baseBg = widget.backgroundColor ??
        (isDark ? AppTheme.darkCard : AppTheme.lightCard);
    final effectiveBg = _isFocused
        ? Color.alphaBlend(accent.withValues(alpha: isDark ? 0.16 : 0.10), baseBg)
        : (widget.selected
            ? Color.alphaBlend(
                accent.withValues(alpha: isDark ? 0.12 : 0.08), baseBg)
            : baseBg);

    final borderColor = _isFocused
        ? accent
        : (widget.selected
            ? accent.withValues(alpha: 0.72)
            : (isDark ? AppTheme.darkBorder : AppTheme.lightBorder));

    return Focus(
      focusNode: widget.focusNode,
      autofocus: widget.autofocus,
      onFocusChange: _handleFocusChange,
      onKeyEvent: _handleKeyEvent,
      child: MouseRegion(
        cursor: widget.onPressed != null
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: GestureDetector(
          onTap: () {
            widget.focusNode?.requestFocus();
            widget.onPressed?.call();
          },
          behavior: HitTestBehavior.opaque,
          child: AnimatedScale(
            scale: _isFocused ? widget.scaleOnFocus : 1.0,
            duration: const Duration(milliseconds: 140),
            curve: Curves.easeOutCubic,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 140),
              curve: Curves.easeOutCubic,
              padding: widget.padding,
              decoration: BoxDecoration(
                color: effectiveBg,
                borderRadius: BorderRadius.circular(widget.borderRadius),
                border: Border.all(
                  color: borderColor,
                  width: _isFocused
                      ? 3.0
                      : (widget.selected ? 2.0 : widget.borderWidth),
                ),
                boxShadow: _isFocused
                    ? [
                        BoxShadow(
                          color: accent.withValues(alpha: 0.42),
                          blurRadius: 20,
                          spreadRadius: 1,
                        ),
                      ]
                    : (active
                        ? [
                            BoxShadow(
                              color: accent.withValues(alpha: 0.18),
                              blurRadius: 10,
                            ),
                          ]
                        : null),
              ),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}

/// Compact Smart TV action button with clear icon + Kurdish label and luminous focus ring.
class TvActionPill extends StatelessWidget {
  const TvActionPill({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.accentColor,
    this.selected = false,
    this.autofocus = false,
    this.focusNode,
    this.compact = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final Color? accentColor;
  final bool selected;
  final bool autofocus;
  final FocusNode? focusNode;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final accent = accentColor ?? AppTheme.primaryTeal;
    final cs = Theme.of(context).colorScheme;
    return TvFocusable(
      focusNode: focusNode,
      autofocus: autofocus,
      onPressed: onPressed,
      focusColor: accent,
      selected: selected,
      borderRadius: 14,
      scaleOnFocus: 1.04,
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 14 : 18,
        vertical: compact ? 10 : 12,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: compact ? 19 : 22,
            color: selected ? accent : cs.onSurface.withValues(alpha: 0.9),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'NotoKufi',
                fontSize: compact ? 13 : 14.5,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                color: selected ? accent : cs.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Persistent slim bottom legend reminding Smart TV users how to navigate with their remote.
class TvRemoteHintBar extends StatelessWidget {
  const TvRemoteHintBar({
    super.key,
    this.extraHint,
  });

  final String? extraHint;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F172A) : const Color(0xFFE2E8F0),
        border: Border(
          top: BorderSide(
            color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
          ),
        ),
      ),
      child: Row(
        children: [
          const _HintChip(keyText: '▲▼◀▶', label: 'گەڕان'),
          const SizedBox(width: 12),
          const _HintChip(keyText: 'OK', label: 'هەڵبژاردن'),
          const SizedBox(width: 12),
          const _HintChip(keyText: 'BACK', label: 'گەڕانەوە'),
          const SizedBox(width: 14),
          Expanded(
            child: extraHint != null
                ? Text(
                    extraHint!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'NotoKufi',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.goldAccent,
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          const SizedBox(width: 12),
          Flexible(
            flex: 0,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.offline_pin_rounded,
                    size: 16, color: AppTheme.emeraldSuccess),
                const SizedBox(width: 6),
                Text(
                  'تەلەفزیۆنی زیرەک • ١٠٠٪ ئۆفلاین • بەندی ٧ و ٨ تەرک کراون',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'NotoKufi',
                    fontSize: 11.5,
                    color: cs.onSurface.withValues(alpha: 0.72),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HintChip extends StatelessWidget {
  const _HintChip({required this.keyText, required this.label});

  final String keyText;
  final String label;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: AppTheme.primaryTeal.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: AppTheme.primaryTeal.withValues(alpha: 0.55),
            ),
          ),
          child: Text(
            keyText,
            style: const TextStyle(
              fontFamily: 'NotoSans',
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: AppTheme.primaryTeal,
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontFamily: 'NotoKufi',
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: cs.onSurface.withValues(alpha: 0.85),
          ),
        ),
      ],
    );
  }
}
