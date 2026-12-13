import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'math_formula.dart';

/// Displays any redrawn high-DPI vector textbook diagram by [diagramId],
/// with an interactive fullscreen inspect button and Kurdish caption.
class MathDiagramCard extends StatelessWidget {
  const MathDiagramCard({
    super.key,
    required this.diagramId,
    this.titleKu,
    this.subtitleKu,
    this.formulaLatex,
    this.height = 240,
    this.showHeader = true,
    this.accentColor,
  });

  final String diagramId;
  final String? titleKu;
  final String? subtitleKu;
  final String? formulaLatex;
  final double height;
  final bool showHeader;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = accentColor ?? cs.primary;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: accent.withValues(alpha: 0.35),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showHeader && titleKu != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.auto_graph_rounded, size: 18, color: accent),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          titleKu!,
                          style: const TextStyle(
                            fontFamily: 'NotoKufi',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (subtitleKu != null)
                          Text(
                            subtitleKu!,
                            style: TextStyle(
                              fontFamily: 'NotoKufi',
                              fontSize: 11,
                              color: cs.onSurface.withValues(alpha: 0.65),
                            ),
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'گەورەکردنی وێنە',
                    onPressed: () => _openZoomDialog(context),
                    icon: Icon(Icons.zoom_in_rounded, color: accent, size: 22),
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Container(
                height: height,
                color: isDark ? const Color(0xFF0E172A) : const Color(0xFFF8FAFC),
                child: MathDiagramCanvas(diagramId: diagramId, isDark: isDark),
              ),
            ),
          ),
          if (formulaLatex != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
              child: Center(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: MathFormula(
                    formulaLatex!,
                    fontSize: 15.5,
                    color: accent,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _openZoomDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        insetPadding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760, maxHeight: 560),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        titleKu ?? 'وێنەی ڕوونکردنەوەیی',
                        style: const TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: InteractiveViewer(
                    minScale: 0.8,
                    maxScale: 4.0,
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF0E172A)
                            : const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: MathDiagramCanvas(
                        diagramId: diagramId,
                        isDark: isDark,
                      ),
                    ),
                  ),
                ),
                if (formulaLatex != null) ...[
                  const SizedBox(height: 10),
                  MathFormula(formulaLatex!, fontSize: 18),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MathDiagramCanvas extends StatelessWidget {
  const MathDiagramCanvas({
    super.key,
    required this.diagramId,
    required this.isDark,
  });

  final String diagramId;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _MathDiagramPainter(diagramId: diagramId, isDark: isDark),
      size: Size.infinite,
    );
  }
}

class _MathDiagramPainter extends CustomPainter {
  const _MathDiagramPainter({required this.diagramId, required this.isDark});

  final String diagramId;
  final bool isDark;

  Color get axisColor =>
      isDark ? const Color(0xFF94A3B8) : const Color(0xFF334155);
  Color get gridColor =>
      isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0);
  Color get textColor =>
      isDark ? const Color(0xFFE2E8F0) : const Color(0xFF0F172A);
  Color get mutedColor =>
      isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);

  @override
  void paint(Canvas canvas, Size size) {
    switch (diagramId) {
      case 'ch1_intercepts':
        _paintCh1Intercepts(canvas, size);
      case 'ch1_symmetry':
        _paintCh1Symmetry(canvas, size);
      case 'ch1_linear_slopes':
        _paintCh1LinearSlopes(canvas, size);
      case 'ch1_transformations':
        _paintCh1Transformations(canvas, size);
      case 'ch1_piecewise_domain':
        _paintCh1Piecewise(canvas, size);
      case 'ch2_limit_anatomy':
        _paintCh2LimitAnatomy(canvas, size);
      case 'ch2_squeeze':
        _paintCh2Squeeze(canvas, size);
      case 'ch2_ivt':
        _paintCh2IVT(canvas, size);
      case 'ch3_tangent_secant':
        _paintCh3TangentSecant(canvas, size);
      case 'ch3_non_diff':
        _paintCh3NonDiff(canvas, size);
      case 'ch3_related_rates':
        _paintCh3RelatedRates(canvas, size);
      case 'ch4_first_deriv_extrema':
        _paintCh4FirstDeriv(canvas, size);
      case 'ch4_concavity_inflection':
        _paintCh4Concavity(canvas, size);
      case 'ch4_asymptotes':
        _paintCh4Asymptotes(canvas, size);
      case 'ch4_optimization_box':
        _paintCh4Optimization(canvas, size);
      case 'ch5_area_between':
        _paintCh5AreaBetween(canvas, size);
      case 'ch6_parabola':
        _paintCh6Parabola(canvas, size);
      case 'ch6_ellipse_hyperbola':
        _paintCh6EllipseHyperbola(canvas, size);
      default:
        _paintCh1Intercepts(canvas, size);
    }
  }

  // -------------------- Coordinate Helper --------------------
  void _drawGridAndAxes(
    Canvas canvas,
    Rect r,
    double xMin,
    double xMax,
    double yMin,
    double yMax, {
    bool drawNumbers = true,
  }) {
    Offset toPx(double x, double y) => Offset(
          r.left + (x - xMin) / (xMax - xMin) * r.width,
          r.bottom - (y - yMin) / (yMax - yMin) * r.height,
        );

    final gPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;

    for (int xi = xMin.ceil(); xi <= xMax.floor(); xi++) {
      final p1 = toPx(xi.toDouble(), yMin);
      final p2 = toPx(xi.toDouble(), yMax);
      canvas.drawLine(p1, p2, gPaint);
    }
    for (int yi = yMin.ceil(); yi <= yMax.floor(); yi++) {
      final p1 = toPx(xMin, yi.toDouble());
      final p2 = toPx(xMax, yi.toDouble());
      canvas.drawLine(p1, p2, gPaint);
    }

    final aPaint = Paint()
      ..color = axisColor
      ..strokeWidth = 1.6;

    // X-axis
    if (yMin <= 0 && yMax >= 0) {
      final left = toPx(xMin, 0);
      final right = toPx(xMax, 0);
      canvas.drawLine(left, right, aPaint);
      _drawArrowHead(canvas, right, const Offset(1, 0), axisColor);
      _drawText(canvas, 'x', right + const Offset(-10, -16), textColor, 11, bold: true);
    }

    // Y-axis
    if (xMin <= 0 && xMax >= 0) {
      final bot = toPx(0, yMin);
      final top = toPx(0, yMax);
      canvas.drawLine(bot, top, aPaint);
      _drawArrowHead(canvas, top, const Offset(0, -1), axisColor);
      _drawText(canvas, 'y', top + const Offset(8, 2), textColor, 11, bold: true);
    }

    if (drawNumbers && yMin <= 0 && yMax >= 0 && xMin <= 0 && xMax >= 0) {
      final xStep = (xMax - xMin) > 10 ? 2 : 1;
      for (int xi = xMin.ceil(); xi <= xMax.floor(); xi += xStep) {
        if (xi == 0) continue;
        final p = toPx(xi.toDouble(), 0);
        _drawText(canvas, '$xi', p + const Offset(-4, 4), mutedColor, 9);
      }
      final yStep = (yMax - yMin) > 10 ? 2 : 1;
      for (int yi = yMin.ceil(); yi <= yMax.floor(); yi += yStep) {
        if (yi == 0) continue;
        final p = toPx(0, yi.toDouble());
        _drawText(canvas, '$yi', p + const Offset(5, -6), mutedColor, 9);
      }
    }
  }

  void _plotCurve(
    Canvas canvas,
    Rect r,
    double xMin,
    double xMax,
    double yMin,
    double yMax,
    double? Function(double x) fn,
    Color color, {
    double strokeWidth = 2.6,
    int steps = 240,
    bool dashed = false,
  }) {
    Offset toPx(double x, double y) => Offset(
          r.left + (x - xMin) / (xMax - xMin) * r.width,
          r.bottom - (y - yMin) / (yMax - yMin) * r.height,
        );

    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.save();
    canvas.clipRect(r);

    Path? path;
    double? prevY;
    for (int i = 0; i <= steps; i++) {
      final x = xMin + (xMax - xMin) * i / steps;
      final y = fn(x);
      if (y == null || y.isNaN || y.isInfinite || y < yMin - 6 || y > yMax + 6) {
        if (path != null) {
          if (dashed) {
            _drawDashedPath(canvas, path, paint);
          } else {
            canvas.drawPath(path, paint);
          }
          path = null;
        }
        prevY = null;
        continue;
      }
      if (prevY != null && (y - prevY).abs() > (yMax - yMin) * 0.65) {
        if (path != null) {
          if (dashed) {
            _drawDashedPath(canvas, path, paint);
          } else {
            canvas.drawPath(path, paint);
          }
          path = null;
        }
      }
      final pt = toPx(x, y);
      if (path == null) {
        path = Path()..moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
      prevY = y;
    }
    if (path != null) {
      if (dashed) {
        _drawDashedPath(canvas, path, paint);
      } else {
        canvas.drawPath(path, paint);
      }
    }
    canvas.restore();
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
    for (final metric in path.computeMetrics()) {
      double d = 0;
      while (d < metric.length) {
        final next = math.min(d + 6, metric.length);
        canvas.drawPath(metric.extractPath(d, next), paint);
        d += 11;
      }
    }
  }

  void _drawDashedLine(Canvas canvas, Offset a, Offset b, Color color,
      {double width = 1.5}) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = width;
    final total = (b - a).distance;
    if (total <= 0) return;
    final dir = (b - a) / total;
    double d = 0;
    while (d < total) {
      final end = math.min(d + 6, total);
      canvas.drawLine(a + dir * d, a + dir * end, paint);
      d += 11;
    }
  }

  void _drawPoint(Canvas canvas, Offset p, Color color,
      {bool hollow = false, double radius = 4.8}) {
    if (hollow) {
      canvas.drawCircle(
        p,
        radius,
        Paint()..color = isDark ? const Color(0xFF0E172A) : Colors.white,
      );
      canvas.drawCircle(
        p,
        radius,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2,
      );
    } else {
      canvas.drawCircle(p, radius, Paint()..color = color);
      canvas.drawCircle(
        p,
        radius + 1.5,
        Paint()
          ..color = color.withValues(alpha: 0.25)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }
  }

  void _drawArrowHead(Canvas canvas, Offset tip, Offset dir, Color color) {
    final norm = dir / dir.distance;
    final perp = Offset(-norm.dy, norm.dx);
    final p1 = tip - norm * 8 + perp * 4;
    final p2 = tip - norm * 8 - perp * 4;
    final path = Path()
      ..moveTo(tip.dx, tip.dy)
      ..lineTo(p1.dx, p1.dy)
      ..lineTo(p2.dx, p2.dy)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  void _drawText(
    Canvas canvas,
    String text,
    Offset pos,
    Color color,
    double size, {
    bool bold = false,
    bool kurdish = false,
    Color? pillBg,
  }) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: kurdish ? 'NotoKufi' : 'NotoSans',
          fontSize: size,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
          color: color,
        ),
      ),
      textDirection: kurdish ? TextDirection.rtl : TextDirection.ltr,
    )..layout();

    if (pillBg != null) {
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(pos.dx - 4, pos.dy - 2, tp.width + 8, tp.height + 4),
        const Radius.circular(6),
      );
      canvas.drawRRect(rect, Paint()..color = pillBg);
    }
    tp.paint(canvas, pos);
  }

  // -------------------- Individual Redrawn Diagrams --------------------

  void _paintCh1Intercepts(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(24, 18, size.width - 48, size.height - 36);
    _drawGridAndAxes(canvas, r, -3.5, 3.5, -5, 5);
    _plotCurve(canvas, r, -3.5, 3.5, -5, 5, (x) => x * x * x - 4 * x,
        AppTheme.chapterColors[0],
        strokeWidth: 2.8);

    Offset toPx(double x, double y) => Offset(
          r.left + (x + 3.5) / 7 * r.width,
          r.bottom - (y + 5) / 10 * r.height,
        );

    final pts = [(-2.0, 0.0, '(-2,0)'), (0.0, 0.0, '(0,0)'), (2.0, 0.0, '(2,0)')];
    for (final (x, y, lbl) in pts) {
      final px = toPx(x, y);
      _drawPoint(canvas, px, AppTheme.goldAccent, radius: 5.5);
      _drawText(canvas, lbl, px + const Offset(-18, -22), AppTheme.goldAccent, 10.5,
          bold: true, pillBg: isDark ? const Color(0xCC0F172A) : const Color(0xEEFFFFFF));
    }
    _drawText(canvas, 'f(x) = x³ − 4x', Offset(r.left + 10, r.top + 6),
        AppTheme.chapterColors[0], 11.5,
        bold: true);
    _drawText(canvas, '٣ خاڵی یەکتربڕینی ئاسۆیی', Offset(r.right - 140, r.bottom - 24),
        AppTheme.goldAccent, 10.5,
        kurdish: true, bold: true);
  }

  void _paintCh1Symmetry(Canvas canvas, Size size) {
    final w = (size.width - 36) / 3;
    final h = size.height - 42;
    final panels = [
      ('تەوەری y (جووت)', 'f(-x) = f(x)', AppTheme.chapterColors[0],
          (double x) => x * x - 1.5),
      ('خاڵی بنەڕەت (تاک)', 'f(-x) = -f(x)', AppTheme.chapterColors[1],
          (double x) => 0.45 * x * x * x),
      ('تەوەری x (نەخشە نییە)', 'x = y²', AppTheme.chapterColors[3], null),
    ];

    for (int i = 0; i < 3; i++) {
      final (title, rule, color, fn) = panels[i];
      final r = Rect.fromLTWH(12 + i * (w + 6), 28, w, h - 8);
      _drawGridAndAxes(canvas, r, -3, 3, -3, 3, drawNumbers: false);
      _drawText(canvas, title, Offset(r.left + 4, 6), color, 10.5,
          kurdish: true, bold: true);
      if (fn != null) {
        _plotCurve(canvas, r, -3, 3, -3, 3, fn, color, strokeWidth: 2.4);
      } else {
        // Horizontal parabola x = y^2 - 1.5
        _plotCurve(canvas, r, -3, 3, -3, 3,
            (x) => x >= -1.5 ? math.sqrt(x + 1.5) : null, color,
            strokeWidth: 2.4);
        _plotCurve(canvas, r, -3, 3, -3, 3,
            (x) => x >= -1.5 ? -math.sqrt(x + 1.5) : null, color,
            strokeWidth: 2.4);
      }
      _drawText(canvas, rule, Offset(r.left + 6, r.bottom - 18), mutedColor, 9.5,
          bold: true);
    }
  }

  void _paintCh1LinearSlopes(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(24, 18, size.width - 48, size.height - 36);
    _drawGridAndAxes(canvas, r, -5, 5, -4, 4);

    // Parallel lines m = 1
    _plotCurve(canvas, r, -5, 5, -4, 4, (x) => 0.8 * x + 1.2, AppTheme.emeraldSuccess);
    _plotCurve(canvas, r, -5, 5, -4, 4, (x) => 0.8 * x - 1.4, AppTheme.emeraldSuccess,
        dashed: true);
    // Perpendicular m = -1/0.8 = -1.25
    _plotCurve(canvas, r, -5, 5, -4, 4, (x) => -1.25 * x + 1.2, AppTheme.coralDanger);
    // Horizontal m = 0
    _plotCurve(canvas, r, -5, 5, -4, 4, (x) => -2.6, AppTheme.goldAccent);

    _drawText(canvas, 'تەریب: m₁ = m₂', Offset(r.left + 10, r.top + 8),
        AppTheme.emeraldSuccess, 10.5,
        kurdish: true, bold: true);
    _drawText(canvas, 'ئەستوون: m₁·m₂ = -1', Offset(r.left + 10, r.top + 28),
        AppTheme.coralDanger, 10.5,
        kurdish: true, bold: true);
    _drawText(canvas, 'ئاسۆیی: m = 0', Offset(r.right - 95, r.bottom - 38),
        AppTheme.goldAccent, 10,
        kurdish: true, bold: true);
  }

  void _paintCh1Transformations(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(24, 18, size.width - 48, size.height - 36);
    _drawGridAndAxes(canvas, r, -4.5, 5.5, -4, 5);

    // Parent x^2
    _plotCurve(canvas, r, -4.5, 5.5, -4, 5, (x) => x * x, mutedColor,
        strokeWidth: 2, dashed: true);
    // Shifted (x-2)^2 + 1
    _plotCurve(canvas, r, -4.5, 5.5, -4, 5, (x) => (x - 2) * (x - 2) + 1,
        AppTheme.primaryTeal,
        strokeWidth: 2.8);
    // Reflected -x^2
    _plotCurve(canvas, r, -4.5, 5.5, -4, 5, (x) => -x * x, AppTheme.coralDanger,
        strokeWidth: 2.3);

    Offset toPx(double x, double y) => Offset(
          r.left + (x + 4.5) / 10 * r.width,
          r.bottom - (y + 4) / 9 * r.height,
        );
    _drawPoint(canvas, toPx(0, 0), mutedColor);
    _drawPoint(canvas, toPx(2, 1), AppTheme.primaryTeal, radius: 5.5);
    _drawDashedLine(canvas, toPx(0, 0), toPx(2, 0), AppTheme.goldAccent);
    _drawDashedLine(canvas, toPx(2, 0), toPx(2, 1), AppTheme.goldAccent);

    _drawText(canvas, 'f(x) = x² (بنەڕەت)', Offset(r.left + 8, r.top + 6),
        mutedColor, 10,
        kurdish: true);
    _drawText(canvas, 'g(x) = (x−2)² + 1', Offset(r.right - 125, r.top + 8),
        AppTheme.primaryTeal, 10.5,
        bold: true);
    _drawText(canvas, 'h(x) = −x² (ڕەنگدانەوە)', Offset(r.left + 8, r.bottom - 22),
        AppTheme.coralDanger, 10,
        kurdish: true, bold: true);
  }

  void _paintCh1Piecewise(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(24, 18, size.width - 48, size.height - 36);
    _drawGridAndAxes(canvas, r, -4, 5, -3, 5);
    Offset toPx(double x, double y) => Offset(
          r.left + (x + 4) / 9 * r.width,
          r.bottom - (y + 3) / 8 * r.height,
        );

    // Branch 1: y = x + 2 for x < 1
    _plotCurve(canvas, r, -4, 1, -3, 5, (x) => x < 1 ? x + 2 : null,
        AppTheme.chapterColors[0],
        strokeWidth: 2.8);
    // Branch 2: y = (x-2)^2 for x >= 1
    _plotCurve(canvas, r, 1, 5, -3, 5, (x) => x >= 1 ? (x - 2) * (x - 2) : null,
        AppTheme.chapterColors[1],
        strokeWidth: 2.8);

    _drawPoint(canvas, toPx(1, 3), AppTheme.chapterColors[0], hollow: true, radius: 5.2);
    _drawPoint(canvas, toPx(1, 1), AppTheme.chapterColors[1], hollow: false, radius: 5.2);

    _drawText(canvas, 'بازنەی بەتاڵ: x < 1', Offset(r.left + 10, r.top + 8),
        AppTheme.chapterColors[0], 10,
        kurdish: true, bold: true);
    _drawText(canvas, 'بازنەی پڕ: x ≥ 1', Offset(r.right - 110, r.top + 8),
        AppTheme.chapterColors[1], 10,
        kurdish: true, bold: true);
  }

  void _paintCh2LimitAnatomy(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(24, 18, size.width - 48, size.height - 36);
    _drawGridAndAxes(canvas, r, -4, 5, -4, 5);
    Offset toPx(double x, double y) => Offset(
          r.left + (x + 4) / 9 * r.width,
          r.bottom - (y + 4) / 9 * r.height,
        );

    // Vertical asymptote at x = 3
    _drawDashedLine(canvas, toPx(3, -4), toPx(3, 5), AppTheme.coralDanger, width: 1.8);

    // Left segment x <= 1 with removable hole at x = -1 (y = 2)
    _plotCurve(canvas, r, -4, 1, -4, 5,
        (x) => (x - (-1)).abs() < 0.05 ? null : 0.6 * x + 2.6,
        AppTheme.chapterColors[1],
        strokeWidth: 2.8);

    // Right segment 1 < x < 3 rising to +inf
    _plotCurve(canvas, r, 1.02, 2.88, -4, 5,
        (x) => -1.5 + 1.2 / (3 - x), AppTheme.chapterColors[1],
        strokeWidth: 2.8);

    // Far right x > 3 from -inf
    _plotCurve(canvas, r, 3.12, 5, -4, 5,
        (x) => 1.5 - 1.2 / (x - 3), AppTheme.chapterColors[1],
        strokeWidth: 2.8);

    // Hole at (-1, 2) and isolated point (-1, 3.8)
    _drawPoint(canvas, toPx(-1, 2), AppTheme.chapterColors[1], hollow: true, radius: 5.5);
    _drawPoint(canvas, toPx(-1, 3.8), AppTheme.goldAccent, hollow: false, radius: 5.2);

    // Jump at x = 1: closed at (1, 3.2), open at (1, -0.9)
    _drawPoint(canvas, toPx(1, 3.2), AppTheme.chapterColors[1], hollow: false, radius: 5);
    _drawPoint(canvas, toPx(1, -0.9), AppTheme.chapterColors[1], hollow: true, radius: 5);

    _drawText(canvas, 'پچڕانی لابراو (x=-1)', Offset(r.left + 6, r.top + 6),
        AppTheme.goldAccent, 9.8,
        kurdish: true, bold: true);
    _drawText(canvas, 'بازدان (x=1)', toPx(1, -2.5), AppTheme.skyInfo, 9.8,
        kurdish: true, bold: true);
    _drawText(canvas, 'دەرکەناری ستوونی x=3', toPx(2.3, 4.3), AppTheme.coralDanger, 9.5,
        kurdish: true, bold: true);
  }

  void _paintCh2Squeeze(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(24, 18, size.width - 48, size.height - 36);
    _drawGridAndAxes(canvas, r, -3.5, 3.5, -0.5, 2.2, drawNumbers: false);
    Offset toPx(double x, double y) => Offset(
          r.left + (x + 3.5) / 7 * r.width,
          r.bottom - (y + 0.5) / 2.7 * r.height,
        );

    // Upper bound g(x) = 1 + 0.12 x^2
    _plotCurve(canvas, r, -3.5, 3.5, -0.5, 2.2, (x) => 1 + 0.12 * x * x,
        AppTheme.coralDanger,
        strokeWidth: 2, dashed: true);
    // Lower bound h(x) = 1 - 0.14 x^2
    _plotCurve(canvas, r, -3.5, 3.5, -0.5, 2.2, (x) => 1 - 0.14 * x * x,
        AppTheme.skyInfo,
        strokeWidth: 2, dashed: true);
    // Squeezed f(x) = sin(x)/x
    _plotCurve(canvas, r, -3.5, 3.5, -0.5, 2.2,
        (x) => x.abs() < 0.03 ? 1.0 : math.sin(x) / x, AppTheme.emeraldSuccess,
        strokeWidth: 2.8);

    _drawPoint(canvas, toPx(0, 1), AppTheme.goldAccent, hollow: true, radius: 5.5);
    _drawText(canvas, 'h(x) ≤ f(x) ≤ g(x)', Offset(r.left + 8, r.top + 6),
        textColor, 10.5,
        bold: true);
    _drawText(canvas, 'lim sin(x)/x = 1', toPx(0.3, 1.35), AppTheme.emeraldSuccess, 10.5,
        bold: true);
  }

  void _paintCh2IVT(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(28, 18, size.width - 52, size.height - 36);
    _drawGridAndAxes(canvas, r, -0.5, 5, -0.5, 5, drawNumbers: false);
    Offset toPx(double x, double y) => Offset(
          r.left + (x + 0.5) / 5.5 * r.width,
          r.bottom - (y + 0.5) / 5.5 * r.height,
        );

    double f(double x) => 0.25 * (x - 2.2) * (x - 2.2) * (x - 2.2) + 0.4 * x + 1.5;
    _plotCurve(canvas, r, 0.8, 4.2, -0.5, 5, f, AppTheme.chapterColors[1],
        strokeWidth: 2.8);

    final yA = f(0.8);
    final yB = f(4.2);
    const kVal = 2.55;
    const cVal = 2.58;

    // Horizontal line y = k
    _drawDashedLine(canvas, toPx(0, kVal), toPx(4.5, kVal), AppTheme.goldAccent, width: 1.6);
    _drawDashedLine(canvas, toPx(cVal, 0), toPx(cVal, kVal), AppTheme.emeraldSuccess, width: 1.6);

    _drawPoint(canvas, toPx(0.8, yA), AppTheme.chapterColors[1]);
    _drawPoint(canvas, toPx(4.2, yB), AppTheme.chapterColors[1]);
    _drawPoint(canvas, toPx(cVal, kVal), AppTheme.emeraldSuccess, radius: 5.5);

    _drawText(canvas, 'a', toPx(0.8, -0.35), textColor, 10.5, bold: true);
    _drawText(canvas, 'c', toPx(cVal, -0.35), AppTheme.emeraldSuccess, 11, bold: true);
    _drawText(canvas, 'b', toPx(4.2, -0.35), textColor, 10.5, bold: true);
    _drawText(canvas, 'k = f(c)', toPx(0.08, kVal + 0.15), AppTheme.goldAccent, 10,
        bold: true);
  }

  void _paintCh3TangentSecant(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(24, 18, size.width - 48, size.height - 36);
    _drawGridAndAxes(canvas, r, -1, 5, -1, 6, drawNumbers: false);
    Offset toPx(double x, double y) => Offset(
          r.left + (x + 1) / 6 * r.width,
          r.bottom - (y + 1) / 7 * r.height,
        );

    double f(double x) => 0.35 * x * x + 0.6;
    _plotCurve(canvas, r, -1, 4.5, -1, 6, f, AppTheme.chapterColors[2], strokeWidth: 2.8);

    // P(1.2, f(1.2)) and Q(3.4, f(3.4))
    const x1 = 1.2;
    final y1 = f(x1);
    const x2 = 3.4;
    final y2 = f(x2);

    // Secant line
    final mSec = (y2 - y1) / (x2 - x1);
    _plotCurve(canvas, r, 0, 4.5, -1, 6, (x) => y1 + mSec * (x - x1),
        AppTheme.skyInfo,
        strokeWidth: 2, dashed: true);

    // Tangent at x1: m = 0.7 * x1
    final mTan = 0.7 * x1;
    _plotCurve(canvas, r, -0.5, 4.5, -1, 6, (x) => y1 + mTan * (x - x1),
        AppTheme.emeraldSuccess,
        strokeWidth: 2.4);

    // Right triangle Δx, Δy
    _drawDashedLine(canvas, toPx(x1, y1), toPx(x2, y1), mutedColor);
    _drawDashedLine(canvas, toPx(x2, y1), toPx(x2, y2), mutedColor);

    _drawPoint(canvas, toPx(x1, y1), AppTheme.emeraldSuccess, radius: 5.5);
    _drawPoint(canvas, toPx(x2, y2), AppTheme.skyInfo, radius: 5.5);

    _drawText(canvas, 'Δx', toPx(2.2, y1 - 0.45), mutedColor, 10.5, bold: true);
    _drawText(canvas, 'Δy', toPx(x2 + 0.15, (y1 + y2) / 2), mutedColor, 10.5, bold: true);
    _drawText(canvas, 'هێڵی لێکەوت (Tangent)', Offset(r.left + 8, r.top + 6),
        AppTheme.emeraldSuccess, 10,
        kurdish: true, bold: true);
    _drawText(canvas, 'هێڵی بڕەر (Secant)', Offset(r.left + 8, r.top + 24),
        AppTheme.skyInfo, 10,
        kurdish: true, bold: true);
  }

  void _paintCh3NonDiff(Canvas canvas, Size size) {
    final w = (size.width - 36) / 3;
    final h = size.height - 42;
    final items = [
      ('گۆشەی تیژ', '|x|', AppTheme.coralDanger, (double x) => x.abs()),
      ('نووک (Cusp)', 'x^(2/3)', AppTheme.goldAccent,
          (double x) => math.pow(x.abs(), 2 / 3).toDouble()),
      ('لێکەوتی ستوونی', 'x^(1/3)', AppTheme.chapterColors[1],
          (double x) => x >= 0
              ? math.pow(x, 1 / 3).toDouble()
              : -math.pow(-x, 1 / 3).toDouble()),
    ];
    for (int i = 0; i < 3; i++) {
      final (title, lbl, color, fn) = items[i];
      final r = Rect.fromLTWH(12 + i * (w + 6), 28, w, h - 8);
      _drawGridAndAxes(canvas, r, -2.5, 2.5, -2, 2.5, drawNumbers: false);
      _plotCurve(canvas, r, -2.5, 2.5, -2, 2.5, fn, color, strokeWidth: 2.5);
      final origin = Offset(
        r.left + 2.5 / 5 * r.width,
        r.bottom - 2 / 4.5 * r.height,
      );
      _drawPoint(canvas, origin, color, radius: 4.5);
      _drawText(canvas, title, Offset(r.left + 4, 6), color, 10,
          kurdish: true, bold: true);
      _drawText(canvas, lbl, Offset(r.left + 8, r.bottom - 18), mutedColor, 9.5,
          bold: true);
    }
  }

  void _paintCh3RelatedRates(Canvas canvas, Size size) {
    // Sliding ladder right triangle on left, expanding circle/sphere on right
    final midX = size.width * 0.54;
    final wallX = 48.0;
    final floorY = size.height - 34.0;
    final topY = 36.0;
    final footX = midX - 24;

    final wallPaint = Paint()
      ..color = axisColor
      ..strokeWidth = 3;
    canvas.drawLine(Offset(wallX, topY - 12), Offset(wallX, floorY), wallPaint);
    canvas.drawLine(Offset(wallX, floorY), Offset(midX + 10, floorY), wallPaint);

    // Ladder
    canvas.drawLine(
      Offset(wallX, topY + 12),
      Offset(footX, floorY),
      Paint()
        ..color = AppTheme.goldAccent
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );
    _drawText(canvas, 'L (نەگۆڕ)', Offset((wallX + footX) / 2 + 8, (topY + floorY) / 2 - 18),
        AppTheme.goldAccent, 10.5,
        kurdish: true, bold: true);
    _drawText(canvas, 'y  (dy/dt < 0 ↓)', Offset(wallX + 8, topY + 26),
        AppTheme.coralDanger, 10,
        bold: true);
    _drawText(canvas, 'x  (dx/dt > 0 →)', Offset(wallX + 26, floorY + 6),
        AppTheme.emeraldSuccess, 10,
        bold: true);
    _drawText(canvas, 'x² + y² = L²', Offset(wallX + 18, floorY - 26), textColor, 11,
        bold: true);

    // Right side: Expanding concentric circles (ripple / sphere)
    final center = Offset(size.width * 0.78, size.height * 0.50);
    for (int i = 1; i <= 3; i++) {
      canvas.drawCircle(
        center,
        i * 22.0,
        Paint()
          ..color = AppTheme.skyInfo.withValues(alpha: 0.25 + (3 - i) * 0.25)
          ..style = PaintingStyle.stroke
          ..strokeWidth = i == 2 ? 2.4 : 1.4,
      );
    }
    canvas.drawLine(center, center + const Offset(44, 0),
        Paint()..color = AppTheme.primaryTeal..strokeWidth = 2);
    _drawArrowHead(canvas, center + const Offset(44, 0), const Offset(1, 0), AppTheme.primaryTeal);
    _drawText(canvas, 'r, dr/dt', center + const Offset(6, -18), AppTheme.primaryTeal, 10,
        bold: true);
    _drawText(canvas, 'dA/dt = 2πr·dr/dt', Offset(center.dx - 52, size.height - 26),
        AppTheme.skyInfo, 10,
        bold: true);
  }

  void _paintCh4FirstDeriv(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(24, 14, size.width - 48, size.height - 62);
    _drawGridAndAxes(canvas, r, -3, 3, -3.5, 3.5);
    Offset toPx(double x, double y) => Offset(
          r.left + (x + 3) / 6 * r.width,
          r.bottom - (y + 3.5) / 7 * r.height,
        );

    _plotCurve(canvas, r, -3, 3, -3.5, 3.5, (x) => x * x * x - 3 * x,
        AppTheme.chapterColors[3],
        strokeWidth: 2.8);

    // Horizontal tangent markers at (-1,2) and (1,-2)
    final maxPt = toPx(-1, 2);
    final minPt = toPx(1, -2);
    canvas.drawLine(maxPt - const Offset(24, 0), maxPt + const Offset(24, 0),
        Paint()..color = AppTheme.emeraldSuccess..strokeWidth = 2);
    canvas.drawLine(minPt - const Offset(24, 0), minPt + const Offset(24, 0),
        Paint()..color = AppTheme.coralDanger..strokeWidth = 2);

    _drawPoint(canvas, maxPt, AppTheme.emeraldSuccess, radius: 5.5);
    _drawPoint(canvas, minPt, AppTheme.coralDanger, radius: 5.5);
    _drawText(canvas, 'گەورەترینی خۆجێیی (-1,2)', maxPt + const Offset(-55, -24),
        AppTheme.emeraldSuccess, 9.5,
        kurdish: true, bold: true);
    _drawText(canvas, 'بچووکترینی خۆجێیی (1,-2)', minPt + const Offset(-45, 8),
        AppTheme.coralDanger, 9.5,
        kurdish: true, bold: true);

    // Synced sign line for f'(x) at bottom
    final lineY = size.height - 24.0;
    canvas.drawLine(Offset(r.left, lineY), Offset(r.right, lineY),
        Paint()..color = axisColor..strokeWidth = 1.8);
    final xM1 = toPx(-1, 0).dx;
    final xP1 = toPx(1, 0).dx;
    _drawPoint(canvas, Offset(xM1, lineY), AppTheme.goldAccent, radius: 4);
    _drawPoint(canvas, Offset(xP1, lineY), AppTheme.goldAccent, radius: 4);
    _drawText(canvas, "f'(x):", Offset(r.left, lineY - 18), textColor, 10, bold: true);
    _drawText(canvas, '+ ↗', Offset((r.left + xM1) / 2 - 8, lineY - 18),
        AppTheme.emeraldSuccess, 11,
        bold: true);
    _drawText(canvas, '− ↘', Offset((xM1 + xP1) / 2 - 8, lineY - 18),
        AppTheme.coralDanger, 11,
        bold: true);
    _drawText(canvas, '+ ↗', Offset((xP1 + r.right) / 2 - 8, lineY - 18),
        AppTheme.emeraldSuccess, 11,
        bold: true);
  }

  void _paintCh4Concavity(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(24, 16, size.width - 48, size.height - 34);
    _drawGridAndAxes(canvas, r, -1.5, 3.5, -3, 4);
    Offset toPx(double x, double y) => Offset(
          r.left + (x + 1.5) / 5 * r.width,
          r.bottom - (y + 3) / 7 * r.height,
        );

    // f(x) = x^3 - 3x^2 + 2 -> inflection at (1, 0)
    // Concave down (قۆقز) for x < 1
    _plotCurve(canvas, r, -1.5, 1, -3, 4,
        (x) => x <= 1 ? x * x * x - 3 * x * x + 2 : null, AppTheme.coralDanger,
        strokeWidth: 3);
    // Concave up (قۆپاو) for x >= 1
    _plotCurve(canvas, r, 1, 3.5, -3, 4,
        (x) => x >= 1 ? x * x * x - 3 * x * x + 2 : null, AppTheme.emeraldSuccess,
        strokeWidth: 3);

    final inf = toPx(1, 0);
    _drawDashedLine(canvas, toPx(1, -3), toPx(1, 4), AppTheme.goldAccent);
    _drawPoint(canvas, inf, AppTheme.goldAccent, radius: 6);

    _drawText(canvas, "قۆقز (f'' < 0) ∩", Offset(r.left + 8, r.top + 8),
        AppTheme.coralDanger, 10.5,
        kurdish: true, bold: true);
    _drawText(canvas, "قۆپاو (f'' > 0) ∪", Offset(r.right - 125, r.top + 8),
        AppTheme.emeraldSuccess, 10.5,
        kurdish: true, bold: true);
    _drawText(canvas, 'خاڵی وەرگەڕان (1,0)', inf + const Offset(8, -22),
        AppTheme.goldAccent, 10,
        kurdish: true, bold: true);
  }

  void _paintCh4Asymptotes(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(24, 16, size.width - 48, size.height - 34);
    _drawGridAndAxes(canvas, r, -5, 5, -4, 6);
    Offset toPx(double x, double y) => Offset(
          r.left + (x + 5) / 10 * r.width,
          r.bottom - (y + 4) / 10 * r.height,
        );

    // Horizontal asymptote y = 2
    _drawDashedLine(canvas, toPx(-5, 2), toPx(5, 2), AppTheme.goldAccent, width: 1.8);
    // Vertical asymptotes x = -1, x = 1
    _drawDashedLine(canvas, toPx(-1, -4), toPx(-1, 6), AppTheme.coralDanger, width: 1.6);
    _drawDashedLine(canvas, toPx(1, -4), toPx(1, 6), AppTheme.coralDanger, width: 1.6);

    _plotCurve(canvas, r, -5, 5, -4, 6,
        (x) => (x * x - 1).abs() < 0.08 ? null : (2 * x * x) / (x * x - 1),
        AppTheme.skyInfo,
        strokeWidth: 2.6);

    _drawText(canvas, 'دەرکەناری ئاسۆیی: y = 2', Offset(r.left + 8, r.top + 6),
        AppTheme.goldAccent, 10,
        kurdish: true, bold: true);
    _drawText(canvas, 'دەرکەناری ستوونی: x = ±1', Offset(r.left + 8, r.top + 24),
        AppTheme.coralDanger, 10,
        kurdish: true, bold: true);
  }

  void _paintCh4Optimization(Canvas canvas, Size size) {
    // Open-top box flat sheet with cut corners on left, 3D folded box on right
    final boxRect = Rect.fromLTWH(26, 36, size.width * 0.42, size.height - 72);
    final cut = math.min(boxRect.width, boxRect.height) * 0.22;

    canvas.drawRect(
      boxRect,
      Paint()..color = AppTheme.chapterColors[3].withValues(alpha: 0.14),
    );
    canvas.drawRect(
      boxRect,
      Paint()
        ..color = AppTheme.chapterColors[3]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // Cut corners
    final corners = [
      Rect.fromLTWH(boxRect.left, boxRect.top, cut, cut),
      Rect.fromLTWH(boxRect.right - cut, boxRect.top, cut, cut),
      Rect.fromLTWH(boxRect.left, boxRect.bottom - cut, cut, cut),
      Rect.fromLTWH(boxRect.right - cut, boxRect.bottom - cut, cut, cut),
    ];
    for (final c in corners) {
      canvas.drawRect(c, Paint()..color = AppTheme.coralDanger.withValues(alpha: 0.35));
      canvas.drawRect(
        c,
        Paint()
          ..color = AppTheme.coralDanger
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4,
      );
      _drawText(canvas, 'x', c.center + const Offset(-3, -6), AppTheme.coralDanger, 10,
          bold: true);
    }

    // Inner fold dashed rect
    final inner = Rect.fromLTRB(
        boxRect.left + cut, boxRect.top + cut, boxRect.right - cut, boxRect.bottom - cut);
    _drawDashedLine(canvas, inner.topLeft, inner.topRight, AppTheme.primaryTeal);
    _drawDashedLine(canvas, inner.bottomLeft, inner.bottomRight, AppTheme.primaryTeal);
    _drawDashedLine(canvas, inner.topLeft, inner.bottomLeft, AppTheme.primaryTeal);
    _drawDashedLine(canvas, inner.topRight, inner.bottomRight, AppTheme.primaryTeal);

    _drawText(canvas, 'L − 2x', Offset(inner.center.dx - 18, inner.top + 4),
        AppTheme.primaryTeal, 10,
        bold: true);
    _drawText(canvas, 'بڕینی گۆشەی x×x', Offset(boxRect.left, 12), textColor, 10.5,
        kurdish: true, bold: true);

    // Right: simple 3D open box sketch
    final bx = size.width * 0.60;
    final by = size.height * 0.44;
    final bw = size.width * 0.28;
    final bh = size.height * 0.32;
    const dx = 18.0;
    const dy = -16.0;

    final front = Rect.fromLTWH(bx, by, bw, bh);
    final back = front.shift(const Offset(dx, dy));
    final pBox = Paint()
      ..color = AppTheme.emeraldSuccess
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawRect(front, Paint()..color = AppTheme.emeraldSuccess.withValues(alpha: 0.12));
    canvas.drawRect(front, pBox);
    canvas.drawLine(front.topLeft, back.topLeft, pBox);
    canvas.drawLine(front.topRight, back.topRight, pBox);
    canvas.drawLine(front.bottomRight, back.bottomRight, pBox);
    canvas.drawLine(back.topLeft, back.topRight, pBox);
    canvas.drawLine(back.topRight, back.bottomRight, pBox);

    _drawText(canvas, 'V(x) = x(L−2x)(W−2x)', Offset(bx - 12, size.height - 26),
        AppTheme.emeraldSuccess, 10.5,
        bold: true);
    _drawText(canvas, "V'(x) = 0", Offset(bx + 12, 14), AppTheme.goldAccent, 11.5,
        bold: true);
  }

  void _paintCh5AreaBetween(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(24, 16, size.width - 48, size.height - 34);
    _drawGridAndAxes(canvas, r, -2.5, 3.5, -1, 5);
    Offset toPx(double x, double y) => Offset(
          r.left + (x + 2.5) / 6 * r.width,
          r.bottom - (y + 1) / 6 * r.height,
        );

    // Shaded region between y = x + 2 (top) and y = x^2 (bottom) from x=-1 to x=2
    final fillPath = Path();
    const n = 60;
    for (int i = 0; i <= n; i++) {
      final x = -1.0 + 3.0 * i / n;
      final pt = toPx(x, x + 2);
      if (i == 0) {
        fillPath.moveTo(pt.dx, pt.dy);
      } else {
        fillPath.lineTo(pt.dx, pt.dy);
      }
    }
    for (int i = n; i >= 0; i--) {
      final x = -1.0 + 3.0 * i / n;
      final pt = toPx(x, x * x);
      fillPath.lineTo(pt.dx, pt.dy);
    }
    fillPath.close();
    canvas.drawPath(
      fillPath,
      Paint()..color = AppTheme.emeraldSuccess.withValues(alpha: 0.28),
    );

    // Representative vertical strip dx at x = 0.6
    final sx1 = toPx(0.55, 0.55 * 0.55);
    final sx2 = toPx(0.75, 0.75 + 2);
    canvas.drawRect(
      Rect.fromLTRB(sx1.dx, sx2.dy, sx2.dx, sx1.dy),
      Paint()..color = AppTheme.goldAccent.withValues(alpha: 0.45),
    );

    _plotCurve(canvas, r, -2.5, 3.5, -1, 5, (x) => x + 2, AppTheme.skyInfo,
        strokeWidth: 2.6);
    _plotCurve(canvas, r, -2.5, 3.5, -1, 5, (x) => x * x, AppTheme.chapterColors[4],
        strokeWidth: 2.6);

    _drawPoint(canvas, toPx(-1, 1), AppTheme.goldAccent, radius: 5);
    _drawPoint(canvas, toPx(2, 4), AppTheme.goldAccent, radius: 5);

    _drawText(canvas, 'سەرەوە: y = x + 2', Offset(r.left + 8, r.top + 6),
        AppTheme.skyInfo, 10,
        kurdish: true, bold: true);
    _drawText(canvas, 'خوارەوە: y = x²', Offset(r.left + 8, r.top + 24),
        AppTheme.chapterColors[4], 10,
        kurdish: true, bold: true);
    _drawText(canvas, 'A = 9/2', toPx(0.15, 1.5), AppTheme.goldAccent, 11.5, bold: true);
  }

  void _paintCh6Parabola(Canvas canvas, Size size) {
    final halfW = (size.width - 30) / 2;
    final h = size.height - 32;

    // Left: Vertical parabola (x-h)^2 = 4p(y-k)
    final r1 = Rect.fromLTWH(10, 22, halfW, h);
    _drawGridAndAxes(canvas, r1, -4, 4, -3, 5, drawNumbers: false);
    Offset to1(double x, double y) => Offset(
          r1.left + (x + 4) / 8 * r1.width,
          r1.bottom - (y + 3) / 8 * r1.height,
        );
    _plotCurve(canvas, r1, -4, 4, -3, 5, (x) => 0.25 * x * x, AppTheme.chapterColors[5],
        strokeWidth: 2.6);
    _drawDashedLine(canvas, to1(-4, -1), to1(4, -1), AppTheme.coralDanger, width: 1.8);
    _drawPoint(canvas, to1(0, 0), AppTheme.primaryTeal, radius: 5);
    _drawPoint(canvas, to1(0, 1), AppTheme.goldAccent, radius: 5);
    _drawText(canvas, 'تەوەرەی تیشکۆ ستوونی (x²)', Offset(r1.left + 4, 4),
        AppTheme.chapterColors[5], 10,
        kurdish: true, bold: true);
    _drawText(canvas, 'تیشکۆ (h, k+p)', to1(0.3, 1.4), AppTheme.goldAccent, 9.5,
        kurdish: true, bold: true);
    _drawText(canvas, 'دەلیل y = k−p', to1(-3.6, -1.8), AppTheme.coralDanger, 9.5,
        kurdish: true, bold: true);

    // Right: Horizontal parabola (y-k)^2 = 4p(x-h)
    final r2 = Rect.fromLTWH(halfW + 20, 22, halfW, h);
    _drawGridAndAxes(canvas, r2, -3, 5, -4, 4, drawNumbers: false);
    Offset to2(double x, double y) => Offset(
          r2.left + (x + 3) / 8 * r2.width,
          r2.bottom - (y + 4) / 8 * r2.height,
        );
    _plotCurve(canvas, r2, -3, 5, -4, 4, (x) => x >= 0 ? 2 * math.sqrt(x) : null,
        AppTheme.chapterColors[1],
        strokeWidth: 2.6);
    _plotCurve(canvas, r2, -3, 5, -4, 4, (x) => x >= 0 ? -2 * math.sqrt(x) : null,
        AppTheme.chapterColors[1],
        strokeWidth: 2.6);
    _drawDashedLine(canvas, to2(-1, -4), to2(-1, 4), AppTheme.coralDanger, width: 1.8);
    _drawPoint(canvas, to2(0, 0), AppTheme.primaryTeal, radius: 5);
    _drawPoint(canvas, to2(1, 0), AppTheme.goldAccent, radius: 5);
    _drawText(canvas, 'تەوەرەی تیشکۆ ئاسۆیی (y²)', Offset(r2.left + 4, 4),
        AppTheme.chapterColors[1], 10,
        kurdish: true, bold: true);
    _drawText(canvas, 'تیشکۆ (h+p, k)', to2(1.1, 0.9), AppTheme.goldAccent, 9.5,
        kurdish: true, bold: true);
    _drawText(canvas, 'دەلیل x = h−p', to2(-2.9, -3.2), AppTheme.coralDanger, 9.5,
        kurdish: true, bold: true);
  }

  void _paintCh6EllipseHyperbola(Canvas canvas, Size size) {
    final halfW = (size.width - 30) / 2;
    final h = size.height - 32;

    // Left: Ellipse x^2/9 + y^2/4 = 1  (a=3, b=2, c=sqrt(5)≈2.24)
    final r1 = Rect.fromLTWH(10, 22, halfW, h);
    _drawGridAndAxes(canvas, r1, -4, 4, -3.2, 3.2, drawNumbers: false);
    Offset to1(double x, double y) => Offset(
          r1.left + (x + 4) / 8 * r1.width,
          r1.bottom - (y + 3.2) / 6.4 * r1.height,
        );
    final eRect = Rect.fromPoints(to1(-3, 2), to1(3, -2));
    canvas.drawOval(eRect, Paint()..color = AppTheme.chapterColors[5].withValues(alpha: 0.14));
    canvas.drawOval(
      eRect,
      Paint()
        ..color = AppTheme.chapterColors[5]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6,
    );
    _drawPoint(canvas, to1(-2.24, 0), AppTheme.goldAccent, radius: 4.5);
    _drawPoint(canvas, to1(2.24, 0), AppTheme.goldAccent, radius: 4.5);
    _drawPoint(canvas, to1(-3, 0), AppTheme.emeraldSuccess, radius: 4.2);
    _drawPoint(canvas, to1(3, 0), AppTheme.emeraldSuccess, radius: 4.2);
    _drawPoint(canvas, to1(0, 2), AppTheme.skyInfo, radius: 4.2);
    _drawText(canvas, 'بڕگەی ناتەواو (a²=b²+c²)', Offset(r1.left + 4, 4),
        AppTheme.chapterColors[5], 10,
        kurdish: true, bold: true);
    _drawText(canvas, 'F₁, F₂ (±c, 0)', to1(-2.2, -1.2), AppTheme.goldAccent, 9.5, bold: true);

    // Right: Hyperbola x^2/4 - y^2/2.25 = 1 (a=2, b=1.5, c=2.5)
    final r2 = Rect.fromLTWH(halfW + 20, 22, halfW, h);
    _drawGridAndAxes(canvas, r2, -4.5, 4.5, -3.5, 3.5, drawNumbers: false);
    Offset to2(double x, double y) => Offset(
          r2.left + (x + 4.5) / 9 * r2.width,
          r2.bottom - (y + 3.5) / 7 * r2.height,
        );

    // Asymptotes y = ±(3/4)x
    _drawDashedLine(canvas, to2(-4.5, -3.375), to2(4.5, 3.375), AppTheme.coralDanger, width: 1.4);
    _drawDashedLine(canvas, to2(-4.5, 3.375), to2(4.5, -3.375), AppTheme.coralDanger, width: 1.4);
    // Reference rectangle [-2,2] x [-1.5,1.5]
    canvas.drawRect(
      Rect.fromPoints(to2(-2, 1.5), to2(2, -1.5)),
      Paint()
        ..color = mutedColor.withValues(alpha: 0.45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1,
    );

    _plotCurve(canvas, r2, -4.5, 4.5, -3.5, 3.5,
        (x) => x.abs() >= 2 ? 1.5 * math.sqrt(x * x / 4 - 1) : null,
        AppTheme.chapterColors[3],
        strokeWidth: 2.6);
    _plotCurve(canvas, r2, -4.5, 4.5, -3.5, 3.5,
        (x) => x.abs() >= 2 ? -1.5 * math.sqrt(x * x / 4 - 1) : null,
        AppTheme.chapterColors[3],
        strokeWidth: 2.6);
    _drawPoint(canvas, to2(-2.5, 0), AppTheme.goldAccent, radius: 4.5);
    _drawPoint(canvas, to2(2.5, 0), AppTheme.goldAccent, radius: 4.5);
    _drawPoint(canvas, to2(-2, 0), AppTheme.emeraldSuccess, radius: 4);
    _drawPoint(canvas, to2(2, 0), AppTheme.emeraldSuccess, radius: 4);
    _drawText(canvas, 'بڕگەی زیاد (c²=a²+b²)', Offset(r2.left + 4, 4),
        AppTheme.chapterColors[3], 10,
        kurdish: true, bold: true);
    _drawText(canvas, 'دەرکەنار: y = ±(b/a)x', to2(-3.8, -3.1), AppTheme.coralDanger, 9,
        kurdish: true, bold: true);
  }

  @override
  bool shouldRepaint(covariant _MathDiagramPainter oldDelegate) =>
      oldDelegate.diagramId != diagramId || oldDelegate.isDark != isDark;
}
