import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'math_formula.dart';

/// Rich offline Infographic builder covering Wizari statistics, decision
/// flowcharts, derivative↔integral mirror tables, conics matrices, and sign tables.
class MathInfographicWidget extends StatelessWidget {
  const MathInfographicWidget({
    super.key,
    required this.infographicId,
  });

  final String infographicId;

  @override
  Widget build(BuildContext context) {
    return switch (infographicId) {
      'info_wizari_blueprint' => const _WizariBlueprintInfographic(),
      'info_ch1_domain_map' => const _DomainRangeInfographic(),
      'info_ch2_limit_flowchart' => const _LimitFlowchartInfographic(),
      'info_ch34_derivative_guide' => const _DerivativeSignTableInfographic(),
      'info_ch5_deriv_integral_mirror' => const _DerivIntegralMirrorInfographic(),
      'info_ch6_conics_master' => const _ConicsMasterInfographic(),
      _ => const _WizariBlueprintInfographic(),
    };
  }
}

class _InfographicShell extends StatelessWidget {
  const _InfographicShell({
    required this.titleKu,
    required this.subtitleKu,
    required this.accent,
    required this.icon,
    required this.child,
  });

  final String titleKu;
  final String subtitleKu;
  final Color accent;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: 0.38), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: accent, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      titleKu,
                      style: const TextStyle(
                        fontFamily: 'NotoKufi',
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      subtitleKu,
                      style: TextStyle(
                        fontFamily: 'NotoKufi',
                        fontSize: 11.5,
                        color: cs.onSurface.withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _WizariBlueprintInfographic extends StatelessWidget {
  const _WizariBlueprintInfographic();

  @override
  Widget build(BuildContext context) {
    const rows = [
      ('بەشی ١: وێنە و نموونە هێڵییەکان', '٧ – ٨ پرسیار', 15, 0),
      ('بەشی ٢: ئامانجەکان و بەردەوامی', '٨ – ٩ پرسیار', 17, 1),
      ('بەشی ٣: داتاشراو و تێکڕای گۆڕان', '١٠ – ١١ پرسیار', 21, 2),
      ('بەشی ٤: جێبەجێکردنی داتاشراو', '٩ – ١٠ پرسیار', 19, 3),
      ('بەشی ٥: تەواوکاری و ڕووبەر', '٩ – ١٠ پرسیار', 19, 4),
      ('بەشی ٦: بڕگە قوچەکییەکان', '٤ – ٥ پرسیار', 9, 5),
    ];

    return _InfographicShell(
      titleKu: 'ئێنفۆگرافیکی دابەشبوونی وزاری (٢٠١٤ – ٢٠٢٦)',
      subtitleKu: 'کۆی گشتی ٥٠ پرسیار (هەر پرسیارێک ٢ نمرە = ١٠٠ نمرە)',
      accent: AppTheme.primaryTeal,
      icon: Icons.bar_chart_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (label, count, pct, idx) in rows) ...[
            Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontFamily: 'NotoKufi',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  '$count ($pct%)',
                  style: TextStyle(
                    fontFamily: 'NotoKufi',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.chapterColors[idx],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: pct / 25,
                minHeight: 9,
                backgroundColor: AppTheme.chapterColors[idx].withValues(alpha: 0.14),
                valueColor: AlwaysStoppedAnimation(AppTheme.chapterColors[idx]),
              ),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.coralDanger.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.coralDanger.withValues(alpha: 0.45)),
            ),
            child: const Row(
              children: [
                Icon(Icons.block_rounded, color: AppTheme.coralDanger, size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'ئاگاداری فەرمی: بەشی ٧ (ژمارە ئاوێتەکان) و بەشی ٨ بە تەواوی تەرک کراون — ٠ پرسیار لە تاقیکردنەوەی وزاری ٢٠٢٦–٢٠٢٧!',
                    style: TextStyle(
                      fontFamily: 'NotoKufi',
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.coralDanger,
                    ),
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

class _DomainRangeInfographic extends StatelessWidget {
  const _DomainRangeInfographic();

  @override
  Widget build(BuildContext context) {
    final items = [
      ('نەخشەی ڕادەدار', r'P(x)', 'بوار = ℝ هەمیشە', AppTheme.chapterColors[0]),
      ('نەخشەی کەرتی', r'\frac{P(x)}{Q(x)}', 'بوار = ℝ − {ڕەگەکانی ژێرە}', AppTheme.chapterColors[1]),
      ('ڕەگی جووت', r'\sqrt[2n]{g(x)}', 'مەرج: g(x) ≥ 0', AppTheme.chapterColors[2]),
      ('ڕەگی جووت لە ژێرە', r'\frac{1}{\sqrt{g(x)}}', 'مەرج: g(x) > 0 (بێ یەکسان!)', AppTheme.coralDanger),
      ('ڕەگی تاک', r'\sqrt[2n+1]{g(x)}', 'بوار = بواری g(x)', AppTheme.emeraldSuccess),
      ('نەخشەی لۆگاریتمی', r'\ln(g(x))', 'مەرج: g(x) > 0', AppTheme.chapterColors[5]),
    ];

    return _InfographicShell(
      titleKu: 'نەخشەی زێڕینی بوار (Domain) لە چاوپێکەوتنێکدا',
      subtitleKu: 'یاسای خێرا بۆ ناسینەوەی بواری هەموو جۆرە نەخشەیەک لە وزاری',
      accent: AppTheme.chapterColors[0],
      icon: Icons.grid_view_rounded,
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          for (final (title, latex, rule, color) in items)
            Container(
              width: 210,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.09),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: color.withValues(alpha: 0.35)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: 'NotoKufi',
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 6),
                  MathFormula(latex, fontSize: 15),
                  const SizedBox(height: 6),
                  Text(
                    rule,
                    style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 11.5),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _LimitFlowchartInfographic extends StatelessWidget {
  const _LimitFlowchartInfographic();

  @override
  Widget build(BuildContext context) {
    return _InfographicShell(
      titleKu: 'نەخشەی بڕیاردانی ئامانج (Limit Flowchart)',
      subtitleKu: 'هەمیشە لە هەنگاوی ١ دەست پێ بکە — قەت هەڵە ناکەیت!',
      accent: AppTheme.chapterColors[1],
      icon: Icons.account_tree_rounded,
      child: Column(
        children: [
          _FlowBox(
            step: 'هەنگاوی ١',
            title: 'جێگیرکردنی ڕاستەوخۆ: x = c دابنێ',
            color: AppTheme.chapterColors[1],
          ),
          const Icon(Icons.arrow_downward_rounded, size: 22),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: [
              _FlowBranch(
                badge: 'ژمارە L',
                title: 'وەڵامی تەواوە!',
                desc: 'کاری تر پێویست نییە، ئامانجەکە دەکاتە L.',
                color: AppTheme.emeraldSuccess,
              ),
              _FlowBranch(
                badge: 'k / 0  (k ≠ 0)',
                title: 'دەرکەناری ستوونی',
                desc: 'نیشانەی لای ڕاست و چەپ بپشکنە: +∞، −∞ یان بوونی نییە.',
                color: AppTheme.coralDanger,
              ),
              _FlowBranch(
                badge: '0 / 0  (نادیار)',
                title: 'لابردنی فاکتەری سفر',
                desc: 'شیکردنەوە • ئاوەڵی ڕەگ • یەکخستنی ژێرە • یاسای سێگۆشەیی • لۆپیتاڵ',
                color: AppTheme.goldAccent,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FlowBox extends StatelessWidget {
  const _FlowBox({required this.step, required this.title, required this.color});
  final String step;
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Column(
        children: [
          Text(step, style: TextStyle(fontFamily: 'NotoKufi', fontSize: 11, color: color, fontWeight: FontWeight.w700)),
          Text(title, style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 13, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _FlowBranch extends StatelessWidget {
  const _FlowBranch({
    required this.badge,
    required this.title,
    required this.desc,
    required this.color,
  });

  final String badge;
  final String title;
  final String desc;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 205,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              badge,
              style: const TextStyle(
                fontFamily: 'NotoSans',
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(title, style: TextStyle(fontFamily: 'NotoKufi', fontSize: 12.5, fontWeight: FontWeight.w700, color: color)),
          const SizedBox(height: 4),
          Text(desc, style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 11, height: 1.5)),
        ],
      ),
    );
  }
}

class _DerivativeSignTableInfographic extends StatelessWidget {
  const _DerivativeSignTableInfographic();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return _InfographicShell(
      titleKu: 'خشتەی نیشانەی داتاشراوی یەکەم و دووەم',
      subtitleKu: 'ناسینەوەی ڕوولەزیادبوون، ڕوولەکەمبوون، قۆپاو و قۆقز بێ هەڵە',
      accent: AppTheme.chapterColors[3],
      icon: Icons.table_chart_rounded,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF0E172A) : const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Column(
              children: [
                _SignRow(
                  symbol: "f'(x) > 0",
                  meaning: 'نەخشە ڕوولەزیادبوونە (↗)',
                  detail: 'گۆڕان لە (+) بۆ (−) = گەورەترینی خۆجێیی',
                  color: AppTheme.emeraldSuccess,
                ),
                Divider(height: 16),
                _SignRow(
                  symbol: "f'(x) < 0",
                  meaning: 'نەخشە ڕوولەکەمبوونە (↘)',
                  detail: 'گۆڕان لە (−) بۆ (+) = بچووکترینی خۆجێیی',
                  color: AppTheme.coralDanger,
                ),
                Divider(height: 16),
                _SignRow(
                  symbol: "f''(x) > 0",
                  meaning: 'قۆپاو بەرەو سەرەوە (∪)',
                  detail: 'تاقیکردنەوەی داتاشراوی دووەم: بچووکترینی خۆجێیی!',
                  color: AppTheme.skyInfo,
                ),
                Divider(height: 16),
                _SignRow(
                  symbol: "f''(x) < 0",
                  meaning: 'قۆقز بەرەو خوارەوە (∩)',
                  detail: 'تاقیکردنەوەی داتاشراوی دووەم: گەورەترینی خۆجێیی!',
                  color: AppTheme.goldAccent,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SignRow extends StatelessWidget {
  const _SignRow({
    required this.symbol,
    required this.meaning,
    required this.detail,
    required this.color,
  });

  final String symbol;
  final String meaning;
  final String detail;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 86,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Text(
                symbol,
                style: TextStyle(
                  fontFamily: 'NotoSans',
                  fontWeight: FontWeight.w700,
                  fontSize: 12.5,
                  color: color,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(meaning, style: TextStyle(fontFamily: 'NotoKufi', fontSize: 12.5, fontWeight: FontWeight.w700, color: color)),
              Text(detail, style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 11)),
            ],
          ),
        ),
      ],
    );
  }
}

class _DerivIntegralMirrorInfographic extends StatelessWidget {
  const _DerivIntegralMirrorInfographic();

  @override
  Widget build(BuildContext context) {
    const pairs = [
      (r"(x^n)' = n x^{n-1}", r"\int x^n \,dx = \frac{x^{n+1}}{n+1} + C"),
      (r"(\sin x)' = \cos x", r"\int \cos x \,dx = \sin x + C"),
      (r"(\cos x)' = -\sin x", r"\int \sin x \,dx = -\cos x + C"),
      (r"(\tan x)' = \sec^2 x", r"\int \sec^2 x \,dx = \tan x + C"),
      (r"(e^x)' = e^x", r"\int e^x \,dx = e^x + C"),
      (r"(\ln x)' = \frac{1}{x}", r"\int \frac{1}{x} \,dx = \ln|x| + C"),
    ];

    final isDark = Theme.of(context).brightness == Brightness.dark;
    return _InfographicShell(
      titleKu: 'ئاوێنەی زێڕینی داتاشراو ↔ تەواوکاری',
      subtitleKu: 'داتاشراو توان یەک پلە کەم دەکات — تەواوکاری توان یەک پلە زیاد دەکات',
      accent: AppTheme.chapterColors[4],
      icon: Icons.compare_arrows_rounded,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.goldAccent.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text('ڕێسای داتاشراو', textAlign: TextAlign.center,
                      style: TextStyle(fontFamily: 'NotoKufi', fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.goldAccent)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.emeraldSuccess.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text('ڕێسای تەواوکاری', textAlign: TextAlign.center,
                      style: TextStyle(fontFamily: 'NotoKufi', fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.emeraldSuccess)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final (d, i) in pairs)
            Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF0E172A) : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: MathFormula(d, fontSize: 14),
                      ),
                    ),
                  ),
                  const Icon(Icons.swap_horiz_rounded, size: 18, color: AppTheme.primaryTeal),
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: MathFormula(i, fontSize: 14),
                      ),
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

class _ConicsMasterInfographic extends StatelessWidget {
  const _ConicsMasterInfographic();

  @override
  Widget build(BuildContext context) {
    final cards = [
      (
        'بڕگەی هاوتا (Parabola)',
        r'(x-h)^2 = 4p(y-k) \quad | \quad (y-k)^2 = 4p(x-h)',
        'تەنها یەک گۆڕاو دووجایە • جیاکەرەوە B²−4AC = 0 • تیشکۆ لە لای توان یەکە!',
        AppTheme.chapterColors[5],
      ),
      (
        'بڕگەی ناتەواو (Ellipse)',
        r'\frac{(x-h)^2}{a^2} + \frac{(y-k)^2}{b^2} = 1',
        'نیشانەی نێوان (+) • هەمیشە a > b و a² = b² + c² • ژێرەی گەورە تەوەرەی تیشکۆ دیاری دەکات!',
        AppTheme.chapterColors[0],
      ),
      (
        'بڕگەی زیاد (Hyperbola)',
        r'\frac{(x-h)^2}{a^2} - \frac{(y-k)^2}{b^2} = 1',
        'نیشانەی نێوان (−) • هەمیشە c > a,b و c² = a² + b² • گۆڕاوی موجەب تەوەرەی تیشکۆ دیاری دەکات!',
        AppTheme.chapterColors[3],
      ),
    ];

    return _InfographicShell(
      titleKu: 'خشتەی بەراوردکاری سێ بڕگە قوچەکییەکە (بەشی ٦)',
      subtitleKu: 'هەموو یاساکانی سەر، تیشکۆ، دەلیل، و دەرکەنار بە یەک نیگا',
      accent: AppTheme.chapterColors[5],
      icon: Icons.vignette_rounded,
      child: Column(
        children: [
          for (final (title, latex, note, color) in cards)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.09),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: color.withValues(alpha: 0.4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontFamily: 'NotoKufi', fontSize: 13, fontWeight: FontWeight.w700, color: color)),
                  const SizedBox(height: 6),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: MathFormula(latex, fontSize: 15),
                  ),
                  const SizedBox(height: 6),
                  Text(note, style: const TextStyle(fontFamily: 'NotoKufi', fontSize: 11.5, height: 1.5)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
