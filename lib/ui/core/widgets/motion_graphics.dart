import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'math_formula.dart';

/// Interactive 60fps Motion Graphic Lab widget supporting 6 signature
/// mathematical animations (one per Chapter 1–6) with Play/Pause + Scrubber.
class MotionGraphicPlayer extends StatefulWidget {
  const MotionGraphicPlayer({
    super.key,
    required this.animationId,
    required this.titleKu,
    required this.subtitleKu,
    required this.formulaLatex,
    this.accentColor,
    this.height = 250,
    this.tvMode = false,
  });

  final String animationId;
  final String titleKu;
  final String subtitleKu;
  final String formulaLatex;
  final Color? accentColor;
  final double height;
  final bool tvMode;

  @override
  State<MotionGraphicPlayer> createState() => _MotionGraphicPlayerState();
}

class _MotionGraphicPlayerState extends State<MotionGraphicPlayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _isPlaying = true;
  double _manualValue = 0.35;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat(reverse: true);
    _controller.addListener(() {
      if (_isPlaying) {
        _manualValue = _controller.value;
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      _isPlaying = !_isPlaying;
      if (_isPlaying) {
        _controller.value = _manualValue;
        _controller.repeat(reverse: true);
      } else {
        _controller.stop();
      }
    });
  }

  void _onScrub(double v) {
    setState(() {
      _isPlaying = false;
      _controller.stop();
      _manualValue = v.clamp(0.0, 1.0);
      _controller.value = _manualValue;
    });
  }

  void _step(double delta) {
    final base = _isPlaying ? _controller.value : _manualValue;
    _onScrub((base + delta).clamp(0.0, 1.0));
  }

  String _liveReadout(double t) {
    switch (widget.animationId) {
      case 'anim_ch1_transform':
        final h = -2.0 + 4.0 * t;
        final k = -1.5 + 3.0 * math.sin(t * math.pi);
        return 'سەر (h, k) = (${h.toStringAsFixed(1)}, ${k.toStringAsFixed(1)})';
      case 'anim_ch2_limit':
        final eps = 1.6 * (1 - t) + 0.02;
        final xl = 2.0 - eps;
        final xr = 2.0 + eps;
        return 'چەپ: x=${xl.toStringAsFixed(2)} → f=${(xl + 2).toStringAsFixed(2)}  |  ڕاست: x=${xr.toStringAsFixed(2)} → f=${(xr + 2).toStringAsFixed(2)}';
      case 'anim_ch3_derivative':
        final dx = 2.2 * (1 - t) + 0.01;
        final mSec = ((1 + dx) * (1 + dx) - 1) / dx;
        return 'Δx = ${dx.toStringAsFixed(2)}  |  لاری بڕەر = ${mSec.toStringAsFixed(2)}  →  لاری لێکەوت = 2.00';
      case 'anim_ch4_curve':
        final x = -2.0 + 4.0 * t;
        final fp = 3 * x * x - 3;
        final fpp = 6 * x;
        final dir = fp > 0.15 ? 'ڕوولەزیادبوون ↗' : (fp < -0.15 ? 'ڕوولەکەمبوون ↘' : 'لێکەوتی ئاسۆیی');
        final conc = fpp > 0.15 ? 'قۆپاو ∪' : (fpp < -0.15 ? 'قۆقز ∩' : 'خاڵی وەرگەڕان');
        return 'x=${x.toStringAsFixed(1)}  |  $dir  |  $conc';
      case 'anim_ch5_riemann':
        final n = (4 + (t * 46).round()).clamp(4, 50);
        double sum = 0;
        final dx = 3.0 / n;
        for (int i = 0; i < n; i++) {
          final xm = (i + 0.5) * dx;
          sum += xm * xm * dx;
        }
        return 'ژمارەی لاکێشە n = $n  |  ڕووبەری نزیکەیی = ${sum.toStringAsFixed(3)}  (تەواو = 9.000)';
      case 'anim_ch6_conics':
        final e = t * 1.65;
        final label = e < 0.08
            ? 'بازنە (e = 0)'
            : (e < 0.96
                ? 'بڕگەی ناتەواو (0 < e < 1)'
                : (e <= 1.06
                    ? 'بڕگەی هاوتا (e = 1)'
                    : 'بڕگەی زیاد (e > 1)'));
        return 'جیاوازی چەقی e = ${e.toStringAsFixed(2)}  →  $label';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = widget.accentColor ?? cs.primary;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: 0.42), width: 1.3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.motion_photos_on_rounded, size: 19, color: accent),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.titleKu,
                        style: TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: widget.tvMode ? 17.5 : 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        widget.subtitleKu,
                        style: TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: widget.tvMode ? 13 : 11,
                          color: cs.onSurface.withValues(alpha: 0.65),
                        ),
                      ),
                    ],
                  ),
                ),
                if (widget.tvMode) ...[
                  OutlinedButton.icon(
                    onPressed: () => _step(-0.08),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: accent,
                      side: BorderSide(color: accent.withValues(alpha: 0.5)),
                    ),
                    icon: const Icon(Icons.fast_rewind_rounded, size: 18),
                    label: const Text(
                      'پێشوو',
                      style: TextStyle(fontFamily: 'NotoKufi', fontSize: 12.5),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                FilledButton.tonalIcon(
                  onPressed: _togglePlay,
                  style: FilledButton.styleFrom(
                    backgroundColor: accent.withValues(alpha: 0.18),
                    foregroundColor: accent,
                    padding: EdgeInsets.symmetric(
                      horizontal: widget.tvMode ? 14 : 10,
                      vertical: widget.tvMode ? 10 : 6,
                    ),
                    visualDensity: widget.tvMode
                        ? VisualDensity.standard
                        : VisualDensity.compact,
                  ),
                  icon: Icon(_isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                      size: widget.tvMode ? 22 : 18),
                  label: Text(
                    _isPlaying ? 'وەستان' : 'جوڵە',
                    style: TextStyle(
                      fontFamily: 'NotoKufi',
                      fontSize: widget.tvMode ? 13.5 : 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (widget.tvMode) ...[
                  const SizedBox(width: 8),
                  OutlinedButton.icon(
                    onPressed: () => _step(0.08),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: accent,
                      side: BorderSide(color: accent.withValues(alpha: 0.5)),
                    ),
                    icon: const Icon(Icons.fast_forward_rounded, size: 18),
                    label: const Text(
                      'دواتر',
                      style: TextStyle(fontFamily: 'NotoKufi', fontSize: 12.5),
                    ),
                  ),
                ],
              ],
            ),
          ),
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final t = _isPlaying ? _controller.value : _manualValue;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        height: widget.height,
                        color: isDark ? const Color(0xFF0A1224) : const Color(0xFFF8FAFC),
                        child: CustomPaint(
                          painter: _MotionGraphicPainter(
                            animationId: widget.animationId,
                            t: t,
                            isDark: isDark,
                            accent: accent,
                          ),
                          size: Size.infinite,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 8, 14, 2),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        _liveReadout(t),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'NotoKufi',
                          fontSize: widget.tvMode ? 14 : 11.5,
                          fontWeight: FontWeight.w600,
                          color: accent,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Directionality(
                      textDirection: TextDirection.ltr,
                      child: SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          activeTrackColor: accent,
                          thumbColor: accent,
                          inactiveTrackColor: accent.withValues(alpha: 0.2),
                          trackHeight: 4,
                        ),
                        child: Slider(
                          value: t.clamp(0.0, 1.0),
                          onChanged: _onScrub,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Center(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: MathFormula(
                  widget.formulaLatex,
                  fontSize: widget.tvMode ? 20 : 15,
                  color: cs.onSurface,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MotionGraphicPainter extends CustomPainter {
  const _MotionGraphicPainter({
    required this.animationId,
    required this.t,
    required this.isDark,
    required this.accent,
  });

  final String animationId;
  final double t;
  final bool isDark;
  final Color accent;

  Color get axisColor => isDark ? const Color(0xFF64748B) : const Color(0xFF475569);
  Color get gridColor => isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0);
  Color get textColor => isDark ? const Color(0xFFE2E8F0) : const Color(0xFF0F172A);

  @override
  void paint(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(22, 16, size.width - 44, size.height - 32);
    switch (animationId) {
      case 'anim_ch1_transform':
        _paintCh1Transform(canvas, r);
      case 'anim_ch2_limit':
        _paintCh2Limit(canvas, r);
      case 'anim_ch3_derivative':
        _paintCh3Derivative(canvas, r);
      case 'anim_ch4_curve':
        _paintCh4Curve(canvas, r);
      case 'anim_ch5_riemann':
        _paintCh5Riemann(canvas, r);
      case 'anim_ch6_conics':
        _paintCh6Conics(canvas, r);
      default:
        _paintCh3Derivative(canvas, r);
    }
  }

  Offset _map(Rect r, double x, double y, double xMin, double xMax, double yMin, double yMax) {
    return Offset(
      r.left + (x - xMin) / (xMax - xMin) * r.width,
      r.bottom - (y - yMin) / (yMax - yMin) * r.height,
    );
  }

  void _axes(Canvas canvas, Rect r, double xMin, double xMax, double yMin, double yMax) {
    final gp = Paint()..color = gridColor..strokeWidth = 1;
    for (int i = xMin.ceil(); i <= xMax.floor(); i++) {
      canvas.drawLine(_map(r, i.toDouble(), yMin, xMin, xMax, yMin, yMax),
          _map(r, i.toDouble(), yMax, xMin, xMax, yMin, yMax), gp);
    }
    for (int j = yMin.ceil(); j <= yMax.floor(); j++) {
      canvas.drawLine(_map(r, xMin, j.toDouble(), xMin, xMax, yMin, yMax),
          _map(r, xMax, j.toDouble(), xMin, xMax, yMin, yMax), gp);
    }
    final ap = Paint()..color = axisColor..strokeWidth = 1.5;
    if (yMin <= 0 && yMax >= 0) {
      canvas.drawLine(_map(r, xMin, 0, xMin, xMax, yMin, yMax),
          _map(r, xMax, 0, xMin, xMax, yMin, yMax), ap);
    }
    if (xMin <= 0 && xMax >= 0) {
      canvas.drawLine(_map(r, 0, yMin, xMin, xMax, yMin, yMax),
          _map(r, 0, yMax, xMin, xMax, yMin, yMax), ap);
    }
  }

  void _curve(Canvas canvas, Rect r, double xMin, double xMax, double yMin, double yMax,
      double Function(double x) fn, Color c,
      {double width = 2.6}) {
    final p = Path();
    canvas.save();
    canvas.clipRect(r);
    bool started = false;
    for (int i = 0; i <= 180; i++) {
      final x = xMin + (xMax - xMin) * i / 180;
      final y = fn(x);
      if (y.isNaN || y.isInfinite || y < yMin - 4 || y > yMax + 4) {
        started = false;
        continue;
      }
      final pt = _map(r, x, y, xMin, xMax, yMin, yMax);
      if (!started) {
        p.moveTo(pt.dx, pt.dy);
        started = true;
      } else {
        p.lineTo(pt.dx, pt.dy);
      }
    }
    canvas.drawPath(
      p,
      Paint()
        ..color = c
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round,
    );
    canvas.restore();
  }

  void _glowDot(Canvas canvas, Offset p, Color c, {double r = 6}) {
    canvas.drawCircle(p, r + 5, Paint()..color = c.withValues(alpha: 0.25));
    canvas.drawCircle(p, r, Paint()..color = c);
    canvas.drawCircle(p, r * 0.4, Paint()..color = Colors.white);
  }

  void _label(Canvas canvas, String text, Offset pos, Color c, {double size = 10.5, bool ku = false}) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: ku ? 'NotoKufi' : 'NotoSans',
          fontSize: size,
          fontWeight: FontWeight.w700,
          color: c,
        ),
      ),
      textDirection: ku ? TextDirection.rtl : TextDirection.ltr,
    )..layout();
    tp.paint(canvas, pos);
  }

  void _paintCh1Transform(Canvas canvas, Rect r) {
    _axes(canvas, r, -5, 5, -3, 6);
    _curve(canvas, r, -5, 5, -3, 6, (x) => 0.45 * x * x, axisColor.withValues(alpha: 0.45), width: 1.6);
    final h = -2.0 + 4.0 * t;
    final k = -1.5 + 3.0 * math.sin(t * math.pi);
    _curve(canvas, r, -5, 5, -3, 6, (x) => 0.45 * (x - h) * (x - h) + k, accent, width: 3);
    final v = _map(r, h, k, -5, 5, -3, 6);
    final o = _map(r, 0, 0, -5, 5, -3, 6);
    canvas.drawLine(o, v, Paint()..color = AppTheme.goldAccent..strokeWidth = 1.6);
    _glowDot(canvas, v, AppTheme.goldAccent);
    _label(canvas, '(h,k)', v + const Offset(8, -14), AppTheme.goldAccent);
  }

  void _paintCh2Limit(Canvas canvas, Rect r) {
    _axes(canvas, r, -1, 5, -1, 7);
    _curve(canvas, r, -1, 5, -1, 7, (x) => x + 2, accent, width: 2.8);
    // Hole at (2, 4)
    final hole = _map(r, 2, 4, -1, 5, -1, 7);
    canvas.drawCircle(hole, 6, Paint()..color = isDark ? const Color(0xFF0A1224) : Colors.white);
    canvas.drawCircle(hole, 6, Paint()..color = AppTheme.goldAccent..style = PaintingStyle.stroke..strokeWidth = 2.4);

    final eps = 1.6 * (1 - t) + 0.04;
    final leftPt = _map(r, 2 - eps, 4 - eps, -1, 5, -1, 7);
    final rightPt = _map(r, 2 + eps, 4 + eps, -1, 5, -1, 7);
    final leftX = _map(r, 2 - eps, 0, -1, 5, -1, 7);
    final rightX = _map(r, 2 + eps, 0, -1, 5, -1, 7);

    canvas.drawLine(leftX, leftPt, Paint()..color = AppTheme.skyInfo.withValues(alpha: 0.45)..strokeWidth = 1.5);
    canvas.drawLine(rightX, rightPt, Paint()..color = AppTheme.emeraldSuccess.withValues(alpha: 0.45)..strokeWidth = 1.5);

    _glowDot(canvas, leftPt, AppTheme.skyInfo, r: 5.5);
    _glowDot(canvas, rightPt, AppTheme.emeraldSuccess, r: 5.5);
    _label(canvas, 'x → 2⁻', leftX + const Offset(-26, 4), AppTheme.skyInfo, size: 10);
    _label(canvas, 'x → 2⁺', rightX + const Offset(4, 4), AppTheme.emeraldSuccess, size: 10);
    _label(canvas, 'L = 4 (بۆشایی لە x=2)', hole + const Offset(-78, -26), AppTheme.goldAccent, ku: true);
  }

  void _paintCh3Derivative(Canvas canvas, Rect r) {
    _axes(canvas, r, -0.5, 4, -0.5, 11);
    _curve(canvas, r, -0.5, 4, -0.5, 11, (x) => x * x, accent, width: 2.8);

    const x1 = 1.0;
    const y1 = 1.0;
    final dx = 2.2 * (1 - t) + 0.02;
    final x2 = x1 + dx;
    final y2 = x2 * x2;
    final mSec = (y2 - y1) / dx;

    // True tangent line at x=1: y = 2x - 1
    _curve(canvas, r, -0.5, 4, -0.5, 11, (x) => 2 * x - 1, AppTheme.emeraldSuccess.withValues(alpha: 0.55), width: 1.8);
    // Moving secant line
    _curve(canvas, r, -0.5, 4, -0.5, 11, (x) => y1 + mSec * (x - x1), AppTheme.skyInfo, width: 2.4);

    final p1 = _map(r, x1, y1, -0.5, 4, -0.5, 11);
    final p2 = _map(r, x2, y2, -0.5, 4, -0.5, 11);
    final corner = _map(r, x2, y1, -0.5, 4, -0.5, 11);

    canvas.drawLine(p1, corner, Paint()..color = AppTheme.goldAccent.withValues(alpha: 0.6)..strokeWidth = 1.5);
    canvas.drawLine(corner, p2, Paint()..color = AppTheme.goldAccent.withValues(alpha: 0.6)..strokeWidth = 1.5);

    _glowDot(canvas, p1, AppTheme.emeraldSuccess, r: 5.5);
    _glowDot(canvas, p2, AppTheme.skyInfo, r: 5.5);
    _label(canvas, 'P(1,1)', p1 + const Offset(-34, -18), AppTheme.emeraldSuccess);
    _label(canvas, 'Q', p2 + const Offset(8, -14), AppTheme.skyInfo);
  }

  void _paintCh4Curve(Canvas canvas, Rect r) {
    _axes(canvas, r, -2.5, 2.5, -3.5, 3.5);
    // Left half concave down, right half concave up
    _curve(canvas, r, -2.5, 0, -3.5, 3.5, (x) => x * x * x - 3 * x, AppTheme.coralDanger, width: 2.6);
    _curve(canvas, r, 0, 2.5, -3.5, 3.5, (x) => x * x * x - 3 * x, AppTheme.emeraldSuccess, width: 2.6);

    final x = -2.0 + 4.0 * t;
    final y = x * x * x - 3 * x;
    final slope = 3 * x * x - 3;
    final ptColor = slope > 0.2
        ? AppTheme.emeraldSuccess
        : (slope < -0.2 ? AppTheme.coralDanger : AppTheme.goldAccent);

    // Local moving tangent segment of length ±0.65
    final a = _map(r, x - 0.65, y - slope * 0.65, -2.5, 2.5, -3.5, 3.5);
    final b = _map(r, x + 0.65, y + slope * 0.65, -2.5, 2.5, -3.5, 3.5);
    canvas.drawLine(a, b, Paint()..color = ptColor..strokeWidth = 2.8..strokeCap = StrokeCap.round);

    final pt = _map(r, x, y, -2.5, 2.5, -3.5, 3.5);
    _glowDot(canvas, pt, ptColor, r: 6);
    _label(canvas, 'خاڵی وەرگەڕان (0,0)', _map(r, 0.1, 0.4, -2.5, 2.5, -3.5, 3.5), AppTheme.goldAccent, ku: true, size: 9.5);
  }

  void _paintCh5Riemann(Canvas canvas, Rect r) {
    _axes(canvas, r, -0.3, 3.4, -0.5, 10);
    final n = (4 + (t * 46).round()).clamp(4, 50);
    final dx = 3.0 / n;

    for (int i = 0; i < n; i++) {
      final xl = i * dx;
      final xr = (i + 1) * dx;
      final xm = (xl + xr) * 0.5;
      final ym = xm * xm;
      final p1 = _map(r, xl, ym, -0.3, 3.4, -0.5, 10);
      final p2 = _map(r, xr, 0, -0.3, 3.4, -0.5, 10);
      final rect = Rect.fromLTRB(p1.dx, p1.dy, p2.dx, p2.dy);
      canvas.drawRect(rect, Paint()..color = accent.withValues(alpha: 0.28));
      canvas.drawRect(
        rect,
        Paint()
          ..color = accent.withValues(alpha: 0.85)
          ..style = PaintingStyle.stroke
          ..strokeWidth = n > 25 ? 0.6 : 1.2,
      );
    }
    _curve(canvas, r, -0.2, 3.2, -0.5, 10, (x) => x * x, AppTheme.goldAccent, width: 2.8);
    _label(canvas, 'y = x²  لە [0, 3]', Offset(r.left + 10, r.top + 6), AppTheme.goldAccent, ku: true);
  }

  void _paintCh6Conics(Canvas canvas, Rect r) {
    _axes(canvas, r, -5, 5, -3.5, 3.5);
    final e = t * 1.65;
    // Polar conic with focus at origin and directrix x = -p (p = 1.6):
    // r(theta) = p*e / (1 - e cos(theta)) -> unified smooth morph across e!
    // To keep circle finite at e -> 0, use latus rectum l = 1.6: r = l / (1 + e*cos(theta))
    const l = 1.6;
    final paint = Paint()
      ..color = accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.8;

    canvas.save();
    canvas.clipRect(r);
    Path? path;
    for (int i = 0; i <= 360; i++) {
      final th = i * math.pi / 180;
      final denom = 1.0 + e * math.cos(th);
      if (denom.abs() < 0.09) {
        if (path != null) {
          canvas.drawPath(path, paint);
          path = null;
        }
        continue;
      }
      final rad = l / denom;
      if (rad.abs() > 14) {
        if (path != null) {
          canvas.drawPath(path, paint);
          path = null;
        }
        continue;
      }
      final x = rad * math.cos(th);
      final y = rad * math.sin(th);
      final pt = _map(r, x, y, -5, 5, -3.5, 3.5);
      if (path == null) {
        path = Path()..moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    if (path != null) canvas.drawPath(path, paint);
    canvas.restore();

    // Draw focus at origin
    final fPt = _map(r, 0, 0, -5, 5, -3.5, 3.5);
    _glowDot(canvas, fPt, AppTheme.goldAccent, r: 5.5);
    _label(canvas, 'تیشکۆ F', fPt + const Offset(8, -16), AppTheme.goldAccent, ku: true);
  }

  @override
  bool shouldRepaint(covariant _MotionGraphicPainter oldDelegate) =>
      oldDelegate.t != t ||
      oldDelegate.animationId != animationId ||
      oldDelegate.isDark != isDark;
}
