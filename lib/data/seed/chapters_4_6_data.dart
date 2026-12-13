import 'package:flutter/material.dart';
import '../../ui/core/theme/app_theme.dart';
import '../models/curriculum_models.dart';

final List<MathChapter> kChapters4to6 = [
  // =========================================================================
  // CHAPTER 4
  // =========================================================================
  MathChapter(
    id: 4,
    numberKu: 'بەشی ٤',
    titleKu: 'جێبەجێکردنی داتاشراو',
    titleEn: 'Applications of Differentiation',
    subtitleKu: 'تاقیکردنەوەی داتاشراوی یەکەم و دووەم، قۆپاو و قۆقز، ئامانج لە بێپایان، وێنەکێشانی نەخشە و بەها کۆتاییەکان',
    wizariWeightPercent: 19,
    typicalQuestionRange: '٩ – ١٠ پرسیار',
    accentColor: AppTheme.chapterColors[3],
    icon: Icons.insights_rounded,
    keyInfographicId: 'info_ch34_derivative_guide',
    examAdviceKu:
        r"لە بەشی ٤ دا بە تەواوی دڵنیابە لە جیاوازی «قۆپاو» ($f''>0, \cup$) و «قۆقز» ($f''<0, \cap$)! هەروەها تەڵەی $\sqrt{x^2}=|x|=-x$ لە $x\to -\infty$ و خاڵی وەرگەڕان زۆرترین دووبارەبوونەوەی وزارییان هەیە.",
    lessons: [
      const MathLesson(
        id: '4-1',
        chapterId: 4,
        code: '٤-١',
        titleKu: 'جێبەجێکردنەکانی داتاشراوی یەکەم',
        titleEn: 'First Derivative Test',
        summaryKu:
            'دۆزینەوەی بەها شڵۆقەکان (Critical values)، ماوەکانی ڕوولەزیادبوون و ڕوولەکەمبوون، دروستکردنی خشتەی گۆڕانەکان، و دیاریکردنی بەها گەورەترین و بچووکترینە خۆجێییەکان.',
        objectivesKu: [
          r"دۆزینەوەی هەموو بەها شڵۆقەکان ($f'(c)=0$ یان $f'(c)$ پێناسەنەکراوە لە ناو بواردا).",
          r"دۆزینەوەی ماوەکانی ڕوولەزیادبوون ($f'>0$) و ڕوولەکەمبوون ($f'<0$).",
          'بەکارهێنانی تاقیکردنەوەی داتاشراوی یەکەم بۆ پۆلێنکردنی بەها کۆتاییە خۆجێییەکان.',
        ],
        keyConceptKu:
            r"تەنها ئەو خاڵانە دەبنە بەهای شڵۆق کە لە **بواری نەخشەکەدا** بن! لەسەر خشتەی نیشانەی $f'(x)$، گۆڕان لە $+$ بۆ $-$ گەورەترینی خۆجێییە و لە $-$ بۆ $+$ بچووکترینی خۆجێییە.",
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'بوار و بەها شڵۆقەکان بدۆزەوە',
            explanationKu:
                r"بوار دیاری بکە، داتاشراوی $f'(x)$ وەربگرە، و ئەو $x$انە بدۆزەوە کە $f'(x)=0$ یان $f'(x)$ پێناسەنەکراوە.",
            formulaLatex: r"f'(c) = 0 \quad\text{یان}\quad f'(c) \text{ پێناسەنەکراوە}",
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: r"خشتەی گۆڕانەکان (خشتەی نیشانەی $f'$) دروست بکە",
            explanationKu:
                r"بەها شڵۆقەکان و خاڵە پچڕاوەکان لەسەر هێڵی ژمارەکان دابنێ، نیشانەی $f'$ لە هەر ماوەیەکدا تاقی بکەرەوە، و تیری $\nearrow$ یان $\searrow$ بکێشە.",
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'سەلمێنراوی ٤-١ (زیادبوون و کەمبوون)',
            latex: r"f'(x) > 0 \Rightarrow \text{ڕوولەزیادبوون } \nearrow \quad|\quad f'(x) < 0 \Rightarrow \text{ڕوولەکەمبوون } \searrow",
            noteKu: r"ئەگەر $f'(x)=0$ لەسەر ماوەیەکدا، نەخشەکە لەسەر ئەو ماوەیە نەگۆڕە.",
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'سەلمێنراوی ٤-٢ (تاقیکردنەوەی داتاشراوی یەکەم)',
            latex: r"(+ \to -) \Rightarrow \text{گەورەترینی خۆجێیی} \quad|\quad (- \to +) \Rightarrow \text{بچووکترینی خۆجێیی}",
            noteKu: r"ئەگەر نیشانەی $f'$ نەگۆڕا، هیچ بەهایەکی کۆتایی خۆجێیی نییە (وەک $x^3$ لە $0$).",
            isWizariFavorite: true,
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: r'ژمارەی بەها کۆتاییەکانی سێجا $ax^3+bx^2+cx+d$',
            bodyKu:
                r'داتاشراوەکەی دووجایە ($3ax^2+2bx+c=0$). ئەگەر $\Delta > 0$ دوو بەهای کۆتایی هەیە؛ ئەگەر $\Delta \le 0$ هیچ بەهایەکی کۆتایی نییە!',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: r'تەڵەی بەهای ڕەها $f(x) = 5 - |x - 5|$',
            bodyKu:
                r'لە $x=5$ دا داتاشراو پێناسەنەکراوە بەڵام بەهای شڵۆقە! بۆ $x<5$ زیاد دەکات و بۆ $x>5$ کەم دەکات، کەواتە $(5,5)$ گەورەترینی خۆجێییە.',
          ),
        ],
        diagramIds: ['ch4_first_deriv_extrema'],
        animationIds: ['anim_ch4_curve'],
        infographicIds: ['info_ch34_derivative_guide'],
        checkpoints: [
          CheckpointItem(
            questionKu: r'بەها کۆتاییە خۆجێییەکانی $f(x) = x^3 - 6x + 5$ بدۆزەوە.',
            hintKu: r"$f'(x) = 3x^2 - 6 = 0 \implies x = \pm\sqrt{2}$.",
            answerLatex: r'\text{گەورەترین لە } x=-\sqrt{2},\quad \text{بچووکترین لە } x=\sqrt{2}',
            solutionStepsKu: [
              r"$f'(x) = 3(x^2 - 2) = 0 \implies x = -\sqrt{2}$ و $x = \sqrt{2}$.",
              r"نیشانەی $f'$: لە $]-\infty, -\sqrt{2}[$ موجەب، لە $]-\sqrt{2},\sqrt{2}[$ سالب، لە $]\sqrt{2},+\infty[$ موجەب.",
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '4-2',
        chapterId: 4,
        code: '٤-٢',
        titleKu: 'جێبەجێکردنەکانی داتاشراوی دووەم',
        titleEn: 'Second Derivative Test',
        summaryKu:
            r"قۆپاوی ($f''>0$) و قۆقزی ($f''<0$) بە زاراوەی فەرمی کتێب، مەرجە وردەکانی خاڵی وەرگەڕان (Inflection Point)، و تاقیکردنەوەی داتاشراوی دووەم بۆ بەها کۆتاییەکان.",
        objectivesKu: [
          r"دیاریکردنی ماوەکانی قۆپاو ($f''>0, \cup$) و قۆقز ($f''<0, \cap$).",
          r"دۆزینەوەی خاڵی وەرگەڕان و پشکنینی گۆڕانی نیشانەی $f''$.",
          'بەکارهێنانی تاقیکردنەوەی داتاشراوی دووەم بۆ پۆلێنکردنی خاڵە شڵۆقەکان.',
        ],
        keyConceptKu:
            r"بە یادت بێت بۆ هەمیشە: **قۆپاو** وەک قاپێکە ($\cup$، ئاو دەگرێت) و $f''(x) > 0$ موجەبە؛ **قۆقز** وەک گومەزێکە ($\cap$، ئاو دەڕێژێت) و $f''(x) < 0$ سالبە!",
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: r"دۆزینەوەی $f''(x)$ و ڕەگەکانی",
            explanationKu:
                r"داتاشراوی دووەم بدۆزەوە و ئەو خاڵانە دەربهێنە کە $f''(x)=0$ یان $f''(x)$ پێناسەنەکراوە.",
            formulaLatex: r"f''(x) = 0 \quad \text{ئینجا گۆڕانی نیشانە بپشکنە!}",
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'پشکنینی مەرجەکانی خاڵی وەرگەڕان',
            explanationKu:
                r"پێویستە نەخشە لە $c$ بەردەوام و خاوەن لێکەوت بێت و نیشانەی $f''$ لە دەوروبەری $c$ بگۆڕێت.",
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'یاسای فەرمی قۆپاو و قۆقز',
            latex: r"f''(x) > 0 \Rightarrow \text{قۆپاو }(\cup) \quad|\quad f''(x) < 0 \Rightarrow \text{قۆقز }(\cap)",
            noteKu: 'ئەم زاراوانە ڕاستەوخۆ لە کتێبی فەرمی پ١٢٦–١٢٧ پشتڕاست کراونەتەوە.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'تاقیکردنەوەی داتاشراوی دووەم (کاتێک f\'(c)=0)',
            latex: r"f''(c)>0 \Rightarrow \text{بچووکترین} \;\;|\;\; f''(c)<0 \Rightarrow \text{گەورەترین} \;\;|\;\; f''(c)=0 \Rightarrow \text{سەرکەوتوو نابێت}",
            noteKu: r"کاتێک $f''(c)=0$ بێت بگەڕێوە سەر تاقیکردنەوەی داتاشراوی یەکەم.",
            isWizariFavorite: true,
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: r"پەیوەندی نێوان وێنەی $f'$ و خاڵی وەرگەڕانی $f$",
            bodyKu:
                r"هەرکاتێک وێنەی داتاشراوی یەکەم $f'(x)$ بەهای کۆتایی خۆجێیی (لووتکە یان چاڵ)ی هەبێت لە $x=c$، ئەوا نەخشە ڕەسەنەکە $f(x)$ خاڵی وەرگەڕانی لە $x=c$ هەیە!",
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: r'تەڵەی دابەشکردن بەسەر نەزانراوی سالب ($a < 0$)',
            bodyKu:
                r'لە نایەکسانی $6ax + 6 > 0$ دا ئەگەر $a < 0$ بێت، لە کاتی دابەشکردن بەسەر $6a$ نیشانەی نایەکسانییەکە هەڵدەگەڕێتەوە بۆ $x < -\frac{1}{a}$!',
          ),
          TipItem(
            titleKu: r"تەڵەی توانی جووت لە $f''(x)$ دا",
            bodyKu:
                r"بۆ $f(x)=x^5-5x^4+3x+7$، $f''(x)=20x^2(x-3)$. لە $x=0$ توانی $x^2$ جووتە بۆیە نیشانە ناگۆڕێت $\leftarrow$ تەنها $x=3$ خاڵی وەرگەڕانە!",
          ),
        ],
        diagramIds: ['ch4_concavity_inflection'],
        animationIds: ['anim_ch4_curve'],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'بۆ $f(x) = x^4 - 6x^2 + 1$، ماوەکانی قۆپاو و قۆقز و خاڵەکانی وەرگەڕان بدۆزەوە.',
            hintKu: r"$f''(x) = 12x^2 - 12 = 12(x-1)(x+1)$.",
            answerLatex: r'\text{خاڵی وەرگەڕان: } (-1,-4),\; (1,-4)',
            solutionStepsKu: [
              r"$f'(x)=4x^3-12x \implies f''(x)=12x^2-12=12(x-1)(x+1)$.",
              r"قۆپاو ($f''>0$): $]-\infty,-1[ \cup ]1,+\infty[$؛ قۆقز ($f''<0$): $]-1, 1[$.",
              r'چونکە نیشانە لە $\pm 1$ دەگۆڕێت، خاڵەکانی وەرگەڕان $(-1,-4)$ و $(1,-4)$ن.',
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '4-3',
        chapterId: 4,
        code: '٤-٣',
        titleKu: 'ئامانجەکان لە بێپایان',
        titleEn: 'Limits at Infinity',
        summaryKu:
            r'دۆزینەوەی ئامانجی نەخشە کاتێک $x \to +\infty$ یان $x \to -\infty$، دەرکەناری ئاسۆیی بۆ نەخشەی ڕێژەیی و ڕەگی، و بەکارهێنانی لوپیتاڵ لە بێپایاندا.',
        objectivesKu: [
          'بەکارهێنانی یاسای پلەکانی سەرە و ژێرە بۆ دەرکەناری ئاسۆیی.',
          r'مامەڵەکردنی دروست لەگەڵ $\sqrt{x^2}=|x|$ کاتێک $x \to -\infty$ (دوو دەرکەناری ئاسۆیی!).',
          r'بەکارهێنانی ساندویچ و لوپیتاڵ بۆ $\frac{\sin x}{x}$ و $\frac{x^n}{e^x}$ لە بێپایاندا.',
        ],
        keyConceptKu:
            r'هێڵی $y=a$ دەرکەناری ئاسۆییە ئەگەر $\lim_{x\to +\infty} f(x)=a$ یان $\lim_{x\to -\infty} f(x)=a$. نەخشەیەک لەوپەڕی دوو دەرکەناری ئاسۆیی هەیە.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: r'بەراوردی گەورەترین پلەی سەرە ($n$) و ژێرە ($m$)',
            explanationKu:
                r'ئەگەر $n < m \implies y=0$؛ ئەگەر $n = m \implies y=\frac{a}{b}$ (ڕێژەی هاوکۆلکە سەرەکییەکان)؛ ئەگەر $n > m \implies$ دەرکەناری ئاسۆیی نییە.',
            formulaLatex: r'\lim_{x\to\pm\infty}\frac{ax^n+\dots}{bx^m+\dots} = \begin{cases} 0 & n<m \\ \frac{a}{b} & n=m \end{cases}',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: r'باری ڕەگی دووجا لە $-\infty$',
            explanationKu:
                r'کاتێک $x^2$ لە ژێر ڕەگ دەردەهێنیتە دەرەوە دەبێتە $|x|$: بۆ $+\infty$ دەبێتە $+x$ و بۆ $-\infty$ دەبێتە $-x$!',
            formulaLatex: r'\sqrt{x^2} = |x| = \begin{cases} +x & x\to +\infty \\ -x & x\to -\infty \end{cases}',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'یاسا بنەڕەتییەکانی بێپایان',
            latex: r'\lim_{x\to\pm\infty}\frac{c}{x^r}=0 \;\;|\;\; \lim_{x\to\pm\infty}\frac{\sin x}{x}=0 \;\;|\;\; \lim_{x\to+\infty}\frac{x^n}{e^x}=0',
            noteKu: r'نەخشەی توانی $e^x$ لە هەموو ڕادەدارێک خێراتر گەشە دەکات کاتێک $x \to +\infty$.',
            isWizariFavorite: true,
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'تاقیکردنەوەی نیشانە بە x = -1000',
            bodyKu:
                r'لە هەر پرسیارێکی $x\to -\infty$ دا کە ڕەگی تێدایە، بۆ دڵنیابوونەوە لە نیشانەی وەڵامەکە تەنها $x=-1000$ بە خەیاڵ دابنێ و بزانە سەرە و ژێرە موجەبن یان سالب!',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: 'تەڵەی ڕیزنەکردنی پلەکان',
            bodyKu:
                r'لە $\frac{2x^3-2x+1}{x-4x^3-5}$ دا سەیری یەکەم ڕادە مەکە! بەرزترین توان لە ژێرەدا $-4x^3$ـە، کەواتە دەرکەناری ئاسۆیی $y = \frac{2}{-4} = -\frac{1}{2}$ـە!',
          ),
        ],
        diagramIds: ['ch4_asymptotes'],
        animationIds: [],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'ئەنجامی $\lim_{x\to -\infty}\frac{-2x}{\sqrt{x^2-x}}$ بدۆزەوە.',
            hintKu: r'لە ژێرەدا $\sqrt{x^2} = -x$ دەربێنە.',
            answerLatex: r'2',
            solutionStepsKu: [
              r'چونکە $x \to -\infty$ ئەوا $\sqrt{x^2-x} = -x\sqrt{1-\frac{1}{x}}$.',
              r'$\lim_{x\to -\infty}\frac{-2x}{-x\sqrt{1-1/x}} = \frac{2}{\sqrt{1-0}} = 2$.',
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '4-4',
        chapterId: 4,
        code: '٤-٤',
        titleKu: 'وێنە ڕوونکردنەوەییەکانی نەخشە',
        titleEn: 'Curve Sketching',
        summaryKu:
            r"کۆکردنەوەی هەموو زانیارییەکانی بوار، یەکتربڕین، هاوچێبوون، دەرکەنارە ستوونی و ئاسۆیی و لارەکان (Slant Asymptote)، و خشتەی $f'$ و $f''$ بۆ کێشانی تەواوی وێنەی نەخشە.",
        objectivesKu: [
          'دۆزینەوەی هاوکێشەی دەرکەناری لار بە دابەشی درێژ.',
          'بەستنەوەی هەموو تایبەتمەندییەکانی نەخشە لە یەک خشتەی گۆڕانی گشتگیردا.',
          'ناسینەوەی گرافێک لە هاوکێشەکەیەوە (و بەپێچەوانەوە) لە پرسیارە هەڵبژاردنەکاندا.',
        ],
        keyConceptKu:
            r'دەرکەناری لار $y = mx + b$ بۆ نەخشەی ڕێژەیی تەنها کاتێک هەیە پلەی سەرە بە **١** زیاتر بێت لە پلەی ژێرە ($\deg P = \deg Q + 1$) و کۆلکەی هاوبەشیان نەبێت.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'دۆزینەوەی دەرکەناری لار بە دابەشی درێژ',
            explanationKu:
                r'سەرە دابەشی ژێرە بکە تا بگەیتە شێوەی $(mx+b) + \frac{R(x)}{Q(x)}$؛ بەشی تەواوی دابەشەکە $y=mx+b$ دەبێتە دەرکەناری لار.',
            formulaLatex: r'f(x) = (mx+b) + \frac{R(x)}{Q(x)} \implies y = mx+b',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'خوێندنەوەی گراف لە وزاری بە ٣ فلتەر',
            explanationKu:
                r"بۆ هەڵبژاردنی گراف لە نێوان ٤ وێنەدا: (١) دەرکەنارەکان بپشکنە، (٢) یەکتربڕینی $f(0)$ بپشکنە، (٣) هاوچێبوون یان نیشانەی $f'$ بپشکنە.",
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'مەرجی بوونی دەرکەناری لار (Slant Asymptote)',
            latex: r'\deg(P) = \deg(Q) + 1 \;\;(\text{بێ کۆلکەی هاوبەش})',
            noteKu: 'نەخشەیەک ئەگەر دەرکەناری لاری هەبێت، دەرکەناری ئاسۆیی نییە.',
            isWizariFavorite: true,
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'دەتوانیت لە وزاری بە دەرکەنارەکان ٣ بژاردە لاببەیت!',
            bodyKu:
                r"لە پرسیارەکانی وێنەدۆزینەوەدا زۆربەی کات تەنها زانینی دەرکەناری ستوونی و ئاسۆیی (یان لار) ڕاستەوخۆ وەڵامە ڕاستەکە دەدۆزێتەوە بێ هەژمارکردنی $f''$.",
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: 'تەڵەی کورتبوونەوەی ژێرە لە دەرکەناری لاردا',
            bodyKu:
                r'ئەگەر سەرە دابەش ببێت بەسەر ژێرەدا بێ ماوە (وەک $\frac{x^2-4}{x-2}=x+2$)، ئەوا هێڵێکی ڕاستە بە کەلێنێکەوە و دەرکەناری لاری نییە!',
          ),
        ],
        diagramIds: ['ch4_asymptotes'],
        animationIds: [],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'هاوکێشەی دەرکەناری لاری $f(x)=\frac{3x^2+13x+10}{x+5}$ بدۆزەوە.',
            hintKu: r'دابەشی درێژ ئەنجام بدە بۆ $(3x^2+13x+10) \div (x+5)$.',
            answerLatex: r'y = 3x - 2',
            solutionStepsKu: [
              r'$3x^2 \div x = 3x \implies (3x^2+13x+10) - (3x^2+15x) = -2x+10$.',
              r'$-2x \div x = -2 \implies (-2x+10) - (-2x-10) = 20$.',
              r'$f(x) = 3x - 2 + \frac{20}{x+5} \implies$ دەرکەناری لار: $y = 3x - 2$.',
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '4-5',
        chapterId: 4,
        code: '٤-٥',
        titleKu: 'گەڕان بەدوای بەها کۆتاییەکاندا',
        titleEn: 'Optimization',
        summaryKu:
            'جێبەجێکردنی داتاشراو بۆ دۆزینەوەی گەورەترین ڕووبەر و قەبارە یان بچووکترین دووری و تێچوو لە کێشە ئەندازەیی و ژیانییەکاندا.',
        objectivesKu: [
          'پێکهێنانی هاوکێشەی سەرەکی و پەیوەندی یارمەتیدەر بۆ کەمکردنەوە بۆ یەک گۆڕاو.',
          r"بەکارهێنانی داتاشراو بۆ دۆزینەوەی بەهای ئەوپەڕ و پشتڕاستکردنەوەی بە $f''$.",
          'لەبەرکردنی قاڵبە خێراکانی وزاری (سندووق، لاکێشە، لوولەکی ناو گۆ، نزیکترین خاڵ).',
        ],
        keyConceptKu:
            'لە هەموو پرسیارێکی بەها کۆتاییەکاندا دوو ڕستە هەیە: ڕستەی **«گەورەترین / بچووکترین»** هاوکێشەی سەرەکییە (ئەمە داتاشراو دەکرێت)، و ڕستەی **ژمارە دراوەکە** پەیوەندی یارمەتیدەرە.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'هاوکێشەی سەرەکی + پەیوەندی یارمەتیدەر',
            explanationKu:
                r'بڕە داواکراوەکە (وەک $A$ یان $V$) بنووسە، پاشان بە یارمەتی مەرجە دراوەکە بیکە بە نەخشەی تەنها یەک گۆڕاو.',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'داتاشراو = 0 و پشکنینی بوار',
            explanationKu:
                r'داتاشراوی هاوکێشە سەرەکییەکە یەکسان بکە بە سفر، ڕەگە سالب یان دەرەوەی بوار فەرامۆش بکە، و بزانە پرسیار داوای $x$ دەکات یان بەهای کۆتایی ($A_{\max}, V_{\max}$)!',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'قاڵبە زێڕینەکانی وزاری لە وانەی ٤-٥',
            latex: r'A_{\text{نیوەبازنە}}=r^2 \;\;|\;\; h_{\text{لوولەک لە گۆ}}=\frac{2R}{\sqrt{3}} \;\;|\;\; A_{\text{لاکێشە}}=\frac{P^2}{16}',
            noteKu: r'بۆ نزیکترین خاڵ لەسەر چەماوە: دووجای دووری $g(x)=(x-x_0)^2+(f(x)-y_0)^2$ بچووکترین بکەرەوە بێ ڕەگ!',
            isWizariFavorite: true,
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'فێڵی زێڕینی نزیکترین خاڵ (لابردنی ڕەگ)',
            bodyKu:
                r'لە بری داتاشراوکردنی $d = \sqrt{(x-x_0)^2+(y-y_0)^2}$، تەنها ناو ڕەگەکە $g(x)=d^2$ داتاشراو بکە — هەمان بەهای $x$ دەدات بە نیوەی کات!',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: 'تەڵەی خوێندنەوەی داواکاری پرسیار',
            bodyKu:
                r'ورد بە: ئایا پرسیارەکە داوای «دووری/بەرزی $h$» دەکات یان «خاڵی $(x,y)$» یان «گەورەترین ڕووبەر $A_{\max}$»؟ زۆر جار هەردووکیان لە بژاردەکاندا هەن!',
          ),
        ],
        diagramIds: ['ch4_optimization_box'],
        animationIds: [],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'بەرزی گەورەترین لوولەک کە لەناو گۆیەکی نیوەتیرە $\sqrt{3}\text{ cm}$ جێی ببێتەوە چەندە؟',
            hintKu: r'$r^2+(h/2)^2=R^2=3$، قەبارە $V=\pi r^2 h$؛ یان قاڵبی خێرا $h=\frac{2R}{\sqrt{3}}$.',
            answerLatex: r'h = 2\text{ cm}',
            solutionStepsKu: [
              r'$r^2 = 3 - \frac{h^2}{4} \implies V(h) = \pi\left(3h - \frac{h^3}{4}\right)$.',
              r"$V'(h) = \pi\left(3 - \frac{3}{4}h^2\right) = 0 \implies h^2 = 4 \implies h = 2\text{ cm}$.",
            ],
          ),
        ],
      ),
    ],
  ),

  // =========================================================================
  // CHAPTER 5
  // =========================================================================
  MathChapter(
    id: 5,
    numberKu: 'بەشی ٥',
    titleKu: 'تەواوکاری',
    titleEn: 'Integration',
    subtitleKu: 'تەواوکاری بێسنوور و سنووردار، تیۆرمی بنەڕەتی، بەشەشکردن، لەجیاتیدانان، ڕووبەر و قەبارەی تەنی خولاوە',
    wizariWeightPercent: 19,
    typicalQuestionRange: '٩ – ١٠ پرسیار',
    accentColor: AppTheme.chapterColors[4],
    icon: Icons.area_chart_rounded,
    keyInfographicId: 'info_ch5_deriv_integral_mirror',
    examAdviceKu:
        r'تەواوکاری ئاوێنەی داتاشراوە! لە وزاری ٢٠٢٤–٢٠٢٦ دا پرسیارەکانی: تەواوکاری بە بەشەشکردن ($\int x e^x$, $\int \ln x$)، بەهای ناوەند، بەهای ڕووت، ڕووبەری نێوان دوو چەماوە، و قەبارەی تەنی خولاوە بە ڕێکوپێکی دووبارە دەبنەوە.',
    lessons: [
      const MathLesson(
        id: '5-1',
        chapterId: 5,
        code: '٥-١',
        titleKu: 'تەواوکاری بێسنوور',
        titleEn: 'Indefinite Integral',
        summaryKu:
            r'نەخشەی بنەڕەت (Antiderivative)، نەگۆڕی تەواوکاری $+C$، هەموو یاسا بنەڕەتییەکانی تەواوکاری، و دۆزینەوەی نەخشەیەک لە داتاشراوەکەی و خاڵێکی سەرەتایی.',
        objectivesKu: [
          r'بەکارهێنانی هەموو یاساکانی تەواوکاری بێسنوور (توان، $\frac{1}{x}$، $e^x$، سێگۆشەیی).',
          r'پەیڕەوکردنی ڕێسای هێڵی $\frac{1}{a}$ بۆ نەخشەکانی شێوەی $f(ax+b)$.',
          r'دۆزینەوەی نەگۆڕی $C$ بە خاڵی سەرەتایی $(x_0, y_0)$ و پرسیارەکانی خێرایی و تاودان.',
        ],
        keyConceptKu:
            'تەواوکاری کرداری پێچەوانەی داتاشراوە: لە داتاشراودا توان یەک پلە کەم دەکات، بەڵام لە تەواوکاریدا توان یەک پلە زیاد دەکات و دابەشی توانە نوێیەکە دەکرێت.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'ئامادەکردنی نەخشە پێش تەواوکاری',
            explanationKu:
                r'ڕەگەکان بکە توان، $x^n$ لە ژێرەوە ببە سەرەوە بە توانی سالب (جگە لە $x^{-1}$ کە دەبێتە $\ln|x|$!)، و کەوانەی لێکدان بکەرەوە.',
            formulaLatex: r'\int \frac{1}{x}\,dx = \ln|x| + C \quad|\quad \int x^n\,dx = \frac{x^{n+1}}{n+1}+C \;(n\neq -1)',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: r'دۆزینەوەی نەگۆڕی $C$',
            explanationKu:
                r'دوای تەواوکاری، پۆتانی خاڵی دراوی $(x_0, y_0)$ لە $F(x)+C$ دابنێ بۆ دەستکەوتنی بەهای $C$.',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'خشتەی بنەڕەتی تەواوکاری بێسنوور (فەرمی کتێب)',
            latex: r'\int e^x\,dx = e^x+C \;\;|\;\; \int \cos x\,dx = \sin x+C \;\;|\;\; \int \sin x\,dx = -\cos x+C',
            noteKu: r'ئاگاداری $\int \frac{1}{\cos^2 x}\,dx = \int(\tan^2 x+1)\,dx = \tan x + C$ و $\int \frac{1}{\sin^2 x}\,dx = -\cot x + C$ بە!',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'ڕێسای قەدبڕی ناوەوەی هێڵی (ax+b)',
            latex: r'\int f(ax+b)\,dx = \frac{1}{a}F(ax+b) + C \quad (a \neq 0)',
            noteKu: r'بۆ نموونە $\int e^{3x}\,dx = \frac{1}{3}e^{3x}+C$ و $\int \cos(2x)\,dx = \frac{1}{2}\sin(2x)+C$.',
            isWizariFavorite: true,
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'پشکنینی ١٠٠٪ مسۆگەری وەڵامەکەت!',
            bodyKu:
                'لە هەر پرسیارێکی تەواوکاری بێسنووری وزاری، ئەگەر گومانت هەبوو، داتاشراوی بژاردەکان وەربگرە — هەرکامێکیان گەڕایەوە سەر ناو تەواوکارییەکە وەڵامی ڕاستە!',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: r'تەڵەی هێمای سالبی $\int \sin x$ و نەبوونی $\frac{1}{a}$',
            bodyKu:
                r'$\int \sin x\,dx = -\cos x + C$ سالبە! هەروەها لە $\int \frac{2}{\sqrt[3]{3x}}\,dx$ دا بیرت نەچێت دابەشی $3$ بکەیت!',
          ),
        ],
        diagramIds: [],
        animationIds: [],
        infographicIds: ['info_ch5_deriv_integral_mirror'],
        checkpoints: [
          CheckpointItem(
            questionKu: r"ئەگەر $f'(x)=2\sin x+3\cos x$ و چەماوەکە بە $(\pi,1)$ دا بڕوات، $f(0)$ چەندە؟",
            hintKu: r'تەواوکاری بکە، بە $(\pi,1)$ بەهای $C$ بدۆزەوە، ئینجا $x=0$ دابنێ.',
            answerLatex: r'f(0) = -3',
            solutionStepsKu: [
              r'$f(x) = -2\cos x + 3\sin x + C$.',
              r'$f(\pi) = -2(-1) + 0 + C = 1 \implies C = -1$.',
              r'$f(0) = -2(1) + 0 - 1 = -3$.',
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '5-2',
        chapterId: 5,
        code: '٥-٢',
        titleKu: 'تەواوکاری سنووردار',
        titleEn: 'Definite Integral',
        summaryKu:
            'سەرجەمی ڕیمان، هەردوو بەشەکەی تیۆرمی بنەڕەتی جیاکاری و تەواوکاری (FTC)، تایبەتمەندییەکانی سنوور و نەخشەی جووت/تاک، تەواوکاری بەهای ڕووت، و بەهای ناوەندی نەخشە.',
        objectivesKu: [
          r"جێبەجێکردنی تیۆرمی بنەڕەتی $\int_a^b f(x)\,dx = F(b)-F(a)$ و $\frac{d}{dx}\int_a^{g(x)} f(t)\,dt = f(g(x))g'(x)$.",
          r'بەکارهێنانی سیفەتەکانی سنوور، جووت و تاک لە $[-a,a]$، و دابەشکردنی بەهای ڕووت.',
          r'هەژمارکردنی بەهای ناوەندی نەخشە $\bar{f} = \frac{1}{b-a}\int_a^b f(x)\,dx$.',
        ],
        keyConceptKu:
            r'تەواوکاری سنووردار ژمارەیەکی دیاریکراوە (نەگۆڕی $C$ نامێنێت!). ئەگەر سنوورەکان هاوجێ بن $[-a, a]$، سەرەتا جووت و تاکی بپشکنە!',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'هەژمارکردن بە تیۆرمی بنەڕەتی',
            explanationKu:
                r'نەخشەی بنەڕەتی $F(x)$ بدۆزەوە، سنووری سەروو $b$ دابنێ کەم سنووری خواروو $a$.',
            formulaLatex: r'\int_a^b f(x)\,dx = F(b) - F(a)',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: r'دابەشکردنی بەهای ڕووت $|g(x)|$',
            explanationKu:
                r'ڕەگی ناو بەهای ڕووت بدۆزەوە؛ ئەگەر لە ناو $[a,b]$ بوو، ماوەکە لەو خاڵەدا بکە بە دوو تەواوکاری بە نیشانەی گونجاو.',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'تیۆرمی بنەڕەتی (بەشی یەکەم — داتاشراوی تەواوکاری)',
            latex: r"\frac{d}{dx}\int_a^{g(x)} f(t)\,dt = f(g(x))\cdot g'(x) \quad|\quad \lim_{h\to 0}\frac{1}{h}\int_x^{x+h} f(t)\,dt = f(x)",
            noteKu: r"شێوەی ئامانجەکە لە وزاری زۆر دووبارە بووەتەوە — ئەنجامەکەی $f(x)$ـە نەک $f'(x)$!",
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'سیفەتی هاوجێیی و بەهای ناوەند',
            latex: r'\int_{-a}^a f_{\text{تاک}}\,dx = 0 \;\;|\;\; \int_{-a}^a f_{\text{جووت}}\,dx = 2\int_0^a f\,dx \;\;|\;\; \bar{f} = \frac{1}{b-a}\int_a^b f(x)\,dx',
            noteKu: r'هەرگیز لە بەهای ناوەنددا دابەشکردن بەسەر $(b-a)$ لەبیر مەکە!',
            isWizariFavorite: true,
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'قەدبڕی پێچەوانەکردنەوەی سنوور',
            bodyKu:
                r'$\int_b^a f(x)\,dx = -\int_a^b f(x)\,dx$ و $\int_a^a f(x)\,dx = 0$.',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: r"تەڵەی لەبیرکردنی $g'(x)$ لە FTC دا",
            bodyKu:
                r'بۆ $\frac{d}{dx}\int_1^{x^2} \sin t\,dt$ ئەنجام $2x\sin(x^2)$ـە نەک تەنها $\sin(x^2)$!',
          ),
        ],
        diagramIds: [],
        animationIds: ['anim_ch5_riemann'],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'بەهای ناوەندی $f(x)=3-x^2$ لەسەر $[-2, 2]$ بدۆزەوە.',
            hintKu: r'نەخشەکە جووتە؛ بیرت نەچێت دابەشی $2-(-2)=4$ بکەیت.',
            answerLatex: r'\bar{f} = \frac{5}{3}',
            solutionStepsKu: [
              r'$\int_{-2}^2 (3-x^2)\,dx = 2\int_0^2 (3-x^2)\,dx = 2\left[3x-\frac{x^3}{3}\right]_0^2 = 2\left(6-\frac{8}{3}\right) = \frac{20}{3}$.',
              r'$\bar{f} = \frac{1}{4}\cdot\frac{20}{3} = \frac{5}{3}$.',
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '5-3',
        chapterId: 5,
        code: '٥-٣',
        titleKu: 'هەژمارکردنی تەواوکاری',
        titleEn: 'Integration Methods',
        summaryKu:
            'دوو ڕێگا سەرەکییەکەی پڕۆگرامی فەرمی: تەواوکاری بە بەشەشکردن (Integration by Parts) و تەواوکاری بە لەجیاتیدانانی گۆڕاو (u-Substitution)، لەگەڵ هاوسەنگییە سێگۆشەییەکان.',
        objectivesKu: [
          r'هەڵبژاردنی دروستی $u$ و $dv$ لە تەواوکاری بە بەشەشکردندا بە ڕیزبەندی LIATE.',
          r'بەکارهێنانی لەجیاتیدانانی گۆڕاو ($u$-sub) بۆ بێسنوور و سنووردار (گۆڕینی سنوورەکان!).',
          r'بەکارهێنانی هاوسەنگی نیوگۆشەی $\sin^2 x$ و $\cos^2 x$.',
        ],
        keyConceptKu:
            r'ئەگەر نەخشەکە و داتاشراوی ناوەوەی تێدابوو $\leftarrow$ **لەجیاتیدانان ($u$-sub)**. ئەگەر لێکدانی دوو جۆر نەخشەی جیاواز بوو (وەک $x e^x$, $x\sin x$, $\ln x$) $\leftarrow$ **بەشەشکردن (Parts)**.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'تەواوکاری بە بەشەشکردن (LIATE)',
            explanationKu:
                r'ئەو بەشە وەک $u$ هەڵبژێرە کە داتاشراوەکەی ئاسانتر دەبێت: یەکەم $\ln x$، دووەم ڕادەدار $x^n$، سێیەم سێگۆشەیی یان $e^x$.',
            formulaLatex: r'\int u\,dv = u v - \int v\,du',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'تەواوکاری بە لەجیاتیدانان (u-sub)',
            explanationKu:
                r"ناو کەوانە یان ڕەگ یان توان دابنێ بە $u$، پاشان $du = g'(x)\,dx$ بدۆزەوە و لە سنوورداردا سنوورەکانیش بگۆڕە بۆ $u(a)$ و $u(b)$.",
            formulaLatex: r"\int_a^b f(g(x))g'(x)\,dx = \int_{g(a)}^{g(b)} f(u)\,du",
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'سێ تەواوکارییە بەناوبانگەکەی بەشەشکردن',
            latex: r'\int x e^x\,dx = e^x(x-1)+C \;\;|\;\; \int \ln x\,dx = x(\ln x - 1)+C',
            noteKu: r'دەرەنجامی خێرا: $\int_1^e \ln x\,dx = 1$ و $\int_1^4 x e^x\,dx = 3e^4$.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'هاوسەنگییە سێگۆشەییە پێویستەکان',
            latex: r'\sin^2 x = \frac{1-\cos 2x}{2} \quad|\quad \cos^2 x = \frac{1+\cos 2x}{2}',
            noteKu: 'تێبینی پڕۆگرام: کەرتە بەشەکان (Partial Fractions) لە مەنهەجی فەرمی پۆلی ١٢دا نییە.',
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: r'بۆ $\int x^2 \ln x\,dx$ کامیان $u$ بێت؟',
            bodyKu:
                r'هەمیشە $u = \ln x$ دابنێ و $dv = x^2\,dx$ (چونکە داتاشراوی $\ln x$ دەبێتە $\frac{1}{x}$ و کەوانەکە لەناو دەبات)!',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: 'تەڵەی بەکارهێنانی u-sub بێ بوونی داتاشراوی ناوەوە!',
            bodyKu:
                r'لە $\int (x^2+1)^3\,dx$ دا هیچ $x$ێک لە دەرەوە نییە، بۆیە نابێت بڵێیت $\frac{(x^2+1)^4}{4}$! دەبێت کەوانەکە بکەیتەوە.',
          ),
        ],
        diagramIds: [],
        animationIds: [],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'ئەنجامی $\int_0^1 x(x^2+1)^3\,dx$ بدۆزەوە.',
            hintKu: r'$u = x^2+1 \implies du = 2x\,dx$؛ سنوورەکان دەبنە $1$ و $2$.',
            answerLatex: r'\frac{15}{8}',
            solutionStepsKu: [
              r'$u = x^2+1 \implies x\,dx = \frac{1}{2}\,du$. سنوورەکان: $x=0 \to u=1$، $x=1 \to u=2$.',
              r'$\frac{1}{2}\int_1^2 u^3\,du = \frac{1}{2}\left[\frac{u^4}{4}\right]_1^2 = \frac{16-1}{8} = \frac{15}{8}$.',
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '5-4',
        chapterId: 5,
        code: '٥-٤',
        titleKu: 'جێبەجێکردنەکانی تەواوکاری',
        titleEn: 'Applications of Integral',
        summaryKu:
            r'هەژمارکردنی ڕووبەری نێوان چەماوەیەک و تەوەرەی $x$، ڕووبەری نێوان دوو چەماوە (بەپێی $x$ یان $y$)، و قەبارەی تەنی خولاوە بە شێوازی پەپکەیی (Disk) و ئەڵقەیی (Washer).',
        objectivesKu: [
          'جیاکردنەوەی تەواوکاری سنووردار لە ڕووبەر (بە دابەشکردن لە ڕەگەکاندا).',
          'دۆزینەوەی ڕووبەری نێوان دوو چەماوە لە خاڵەکانی یەکتربڕیندا.',
          r'هەژمارکردنی قەبارەی تەنی خولاوە بەدەوری تەوەرەی $x$ بە یاسای پەپکەیی و ئەڵقەیی.',
        ],
        keyConceptKu:
            r'ڕووبەر هەمیشە موجەبە: لە تەوەرەی $x$ دا بڕی خوارەوە سالب دەکەینە موجەب، و لە نێوان دوو چەماوەدا هەردەم (سەروو $-$ خواروو) یان (ڕاست $-$ چەپ) تەواوکاری دەکەین.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'خاڵەکانی یەکتربڕین بدۆزەوە',
            explanationKu:
                r'بۆ ڕووبەر لەگەڵ تەوەرەی $x$: $f(x)=0$ شیکار بکە؛ بۆ دوو چەماوە: $f(x)=g(x)$ شیکار بکە بۆ دۆزینەوەی سنوورەکانی $a, b$.',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'یاسای ڕووبەر یان قەبارە جێبەجێ بکە',
            explanationKu:
                r'بۆ ڕووبەر $A=\int_a^b (y_{\text{سەروو}}-y_{\text{خواروو}})\,dx$؛ بۆ قەبارە هەرگیز $\pi$ و دووجاکردنی جیاجیای $[R(x)]^2 - [r(x)]^2$ لەبیر مەکە!',
            formulaLatex: r'V = \pi \int_a^b \left([R(x)]^2 - [r(x)]^2\right)dx',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'ڕووبەری نێوان دوو چەماوە (بەپێی x و بەپێی y)',
            latex: r'A = \int_a^b |f(x)-g(x)|\,dx \quad|\quad A = \int_{y_1}^{y_2} (x_{\text{ڕاست}}-x_{\text{چەپ}})\,dy',
            noteKu: r'نموونە بەناوبانگەکان: ڕووبەری $\sin x$ لە $[0,2\pi]$ دەکاتە $4$؛ ڕووبەری بڕگەی ناتەواو $= \pi ab$.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'قەبارەی تەنی خولاوە (پەپکەیی و ئەڵقەیی)',
            latex: r'V_{\text{Disk}} = \pi\int_a^b [f(x)]^2\,dx \quad|\quad V_{\text{Washer}} = \pi\int_a^b \left([R(x)]^2 - [r(x)]^2\right)dx',
            noteKu: r'لە شێوازی ئەڵقەییدا $R(x)$ دوورترە و $r(x)$ نزیکترە لە تەوەرەی خولانەوە.',
            isWizariFavorite: true,
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: r'ئاگاداری $\left(R^2 - r^2\right)$ بە نەک $(R - r)^2$!',
            bodyKu:
                r'لە قەبارەی ئەڵقەییدا سەرەتا هەریەکەیان بە جیا دووجا بکە، پاشان کەم بکە! هەڵەیەکی زۆر باوە قوتابی $(R-r)^2$ دەنووسێت.',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: r'تەڵەی جیاوازی تەواوکاری و ڕووبەر بۆ $\sin x$',
            bodyKu:
                r'$\int_0^{2\pi}\sin x\,dx = 0$ بەڵام ڕووبەرەکەی لە $[0,2\pi]$ دەکاتە $2 - (-2) = 4$!',
          ),
        ],
        diagramIds: ['ch5_area_between'],
        animationIds: [],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'ڕووبەری ناوچەی نێوان $f(x)=x+1$ و $g(x)=(x-1)^2$ بدۆزەوە.',
            hintKu: r'یەکتربڕین لە $x=0$ و $x=3$؛ لە نێوانیاندا $f(x) \ge g(x)$.',
            answerLatex: r'A = \frac{9}{2}',
            solutionStepsKu: [
              r'$(x-1)^2 = x+1 \implies x^2-3x=0 \implies x=0,\; x=3$.',
              r'$A = \int_0^3 (3x - x^2)\,dx = \left[\frac{3x^2}{2}-\frac{x^3}{3}\right]_0^3 = \frac{27}{2}-9 = \frac{9}{2}$.',
            ],
          ),
        ],
      ),
    ],
  ),

  // =========================================================================
  // CHAPTER 6
  // =========================================================================
  MathChapter(
    id: 6,
    numberKu: 'بەشی ٦',
    titleKu: 'بڕگە قوچەکییەکان',
    titleEn: 'Conic Sections',
    subtitleKu: 'بڕگەی هاوتا، بڕگەی ناتەواو، بڕگەی زیاد، جیاوازی چەقی، پۆلێنکردن بە جیاکەرەوە و سوڕاندنی تەوەرەکان',
    wizariWeightPercent: 9,
    typicalQuestionRange: '٤ – ٥ پرسیار',
    accentColor: AppTheme.chapterColors[5],
    icon: Icons.vignette_rounded,
    keyInfographicId: 'info_ch6_conics_master',
    examAdviceKu:
        r'ئاسانترین ٨ بۆ ١٠ نمرەی کۆتایی تاقیکردنەوەی وزاریین! تەنها ٣ خشتەکەی هاوتا، ناتەواو، و زیاد لەگەڵ یاسای جیاوازی چەقی $e=\frac{c}{a}$ و جیاکەرەوەی $B^2-4AC$ بزانە — نمرە تەواوەکە مسۆگەرە!',
    lessons: [
      const MathLesson(
        id: '6-1',
        chapterId: 6,
        code: '٦-١',
        titleKu: 'بڕگە قوچەکییەکان (هاوتا، ناتەواو، زیاد)',
        titleEn: 'Conic Sections',
        summaryKu:
            'هەموو پێکهاتە و هاوکێشە پێوانەییەکانی بڕگەی هاوتا، بڕگەی ناتەواو، و بڕگەی زیاد بۆ هەردوو باری ئاسۆیی و ستوونی، لەگەڵ تەواوکردنی دووجا.',
        objectivesKu: [
          'دۆزینەوەی سەر، تیشکۆ، دەلیل، و تەوەرەی بڕگەی هاوتا (ستوونی و ئاسۆیی).',
          'دۆزینەوەی چەق، سەرەکان، تیشکۆکان، و درێژی تەوەرەکانی بڕگەی ناتەواو.',
          'دۆزینەوەی پێکهاتە و هێڵە دەرکەنارەکانی بڕگەی زیاد و تەواوکردنی دووجا.',
        ],
        keyConceptKu:
            r'یاسای زێڕینی جیاکردنەوە: تەنها یەک دووجا = **هاوتا**؛ دوو دووجا بە (+) = **ناتەواو** ($c^2=a^2-b^2$)؛ دوو دووجا بە (−) = **زیاد** ($c^2=a^2+b^2$).',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'تەواوکردنی دووجا بۆ شێوەی پێوانەیی',
            explanationKu:
                r'ڕادەی سێیەم = $\left(\frac{\text{هاوکۆلکەی ناوەڕاست}}{2}\right)^2$ زیاد بکە بۆ هەردوو لا. ئەگەر هاوکۆلکەی هاوبەشت دەرهێنا، لە لای ڕاستیشدا جارانی ئەو هاوکۆلکەیە بکە!',
            formulaLatex: r'\text{ڕادەی سێیەم} = \left(\frac{b}{2}\right)^2',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'دیاریکردنی تەوەرەی تیشکۆ (ئاسۆیی یان ستوونی)',
            explanationKu:
                'هاوتا: لە لای توان یەکە! ناتەواو: لە ژێر ژێرە گەورەکەیە! زیاد: لە لای ڕادە موجەبەکەیە!',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'بڕگەی هاوتا (Parabola) — سەر (h, k)',
            latex: r'(x-h)^2=4p(y-k) \;\;[\text{ستوونی}] \quad|\quad (y-k)^2=4p(x-h) \;\;[\text{ئاسۆیی}]',
            noteKu: r'ستوونی: تیشکۆ $(h,k+p)$، دەلیل $y=k-p$؛ ئاسۆیی: تیشکۆ $(h+p,k)$، دەلیل $x=h-p$.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'بڕگەی ناتەواو (Ellipse) — هەردەم a > b',
            latex: r'\frac{(x-h)^2}{a^2}+\frac{(y-k)^2}{b^2}=1 \quad|\quad c^2 = a^2 - b^2',
            noteKu: r'سەرجەمی دووری لە دوو تیشکۆ $= 2a$؛ درێژی گەورە $= 2a$، بچووک $= 2b$، نێوان تیشکۆ $= 2c$.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'بڕگەی زیاد (Hyperbola) — هەردەم c > a, b',
            latex: r'\frac{(x-h)^2}{a^2}-\frac{(y-k)^2}{b^2}=1 \quad|\quad c^2 = a^2 + b^2 \quad|\quad y-k = \pm\frac{b}{a}(x-h)',
            noteKu: r'بۆ باری ستوونی $\frac{(y-k)^2}{a^2}-\frac{(x-h)^2}{b^2}=1$ دەرکەنارەکان دەبنە $y-k = \pm\frac{a}{b}(x-h)$.',
            isWizariFavorite: true,
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'قەدبڕی بێ-هەڵە بۆ دەرکەنارەکانی بڕگەی زیاد',
            bodyKu:
                r'بۆ ئەوەی هەرگیز $\frac{b}{a}$ و $\frac{a}{b}$ تێکەڵ نەکەیت، لە هاوکێشەی بڕگەی زیاددا تەنها ژمارە $1$ بکە بە $0$ و شیکاری بکە بۆ $(y-k)$!',
          ),
          TipItem(
            titleKu: 'ئاگاداربە لە هەڵەی چاپی کتێب (پ١٩١ و پ١٩٥)!',
            bodyKu:
                r'لە پەراوێزی کتێبەکەدا هێمای $c^2$ پێچەوانە چاپکراوە، بەڵام یاسای ڕاست هەردەم پێچەوانەی هێمای ناو هاوکێشەکەیە: ناتەواو ($+$) $\implies c^2=a^2-b^2$؛ زیاد ($-$) $\implies c^2=a^2+b^2$.',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: r'تەڵەی بڕگەی هاوتا وەک $y+3=\frac{1}{4}(x-1)^2$',
            bodyKu:
                r'سەرەتا هەردوولا جارانی $4$ بکە تا ببێتە $(x-1)^2=4(y+3)$ ئینجا $4p=4 \implies p=1$ (نەک $4p=\frac{1}{4}$!).',
          ),
          TipItem(
            titleKu: r'تەڵەی بڕگەی زیاد کاتێک $a < b$',
            bodyKu:
                r'لە $\frac{x^2}{4}-\frac{y^2}{9}=1$ دا هەرچەندە $9>4$، بەڵام تەوەرە **ئاسۆییە** چونکە $x^2$ موجەبە و $a^2=4$ـە!',
          ),
        ],
        diagramIds: ['ch6_parabola', 'ch6_ellipse_hyperbola'],
        animationIds: [],
        infographicIds: ['info_ch6_conics_master'],
        checkpoints: [
          CheckpointItem(
            questionKu: r'دوو هێڵە دەرکەنارەکەی بڕگەی زیادی $\frac{x^2}{4}-\frac{y^2}{9}=1$ کامانەن؟',
            hintKu: r'$a=2, b=3$، تەوەرە ئاسۆییە.',
            answerLatex: r'y = \pm \frac{3}{2}x',
            solutionStepsKu: [
              r'$\frac{x^2}{4}-\frac{y^2}{9}=0 \implies y^2 = \frac{9}{4}x^2 \implies y = \pm\frac{3}{2}x$.',
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '6-2',
        chapterId: 6,
        code: '٦-٢',
        titleKu: 'پۆلێنکردنی بڕگە قوچەکییەکان',
        titleEn: 'Classifying Conic Sections',
        summaryKu:
            r'چەمکی جیاوازی چەقی $e = \frac{c}{a}$، پێناسەی گشتی بڕگە قوچەکییەکان بە تیشکۆ و دەلیل ($PF = e\cdot PD$)، و هاوکێشەی دوو دەلیلەکە بۆ ناتەواو و زیاد.',
        objectivesKu: [
          r'هەژمارکردنی جیاوازی چەقی $e = \frac{c}{a}$ و پۆلێنکردنی بڕگە قوچەکی بەپێی $e$.',
          r'دۆزینەوەی دوو دەلیلەکەی بڕگەی ناتەواو و بڕگەی زیاد ($x = h \pm \frac{a}{e}$ یان $y = k \pm \frac{a}{e}$).',
          r'بەکارهێنانی یاسای گشتی $PF = e \cdot PD$.',
        ],
        keyConceptKu:
            r'هەموو بڕگە قوچەکییەکان تەنها بە یەک ژمارە $e = \frac{c}{a}$ لەیەکتر جیادەکرێنەوە: $e=0$ بازنە، $0<e<1$ ناتەواو، $e=1$ هاوتا، و $e>1$ زیاد.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: r'هەژمارکردنی $a, b, c$ پاشان $e$',
            explanationKu:
                r'هاوکێشەکە بکە شێوەی پێوانەیی، $a$ و $c$ بدۆزەوە، پاشان $e=\frac{c}{a}$ هەژمار بکە.',
            formulaLatex: r'e = \frac{c}{a}',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'نووسینی هاوکێشەی دوو دەلیلەکە',
            explanationKu:
                r'ئەگەر تەوەرەی تیشکۆ ئاسۆیی بوو: $x = h \pm \frac{a}{e} = h \pm \frac{a^2}{c}$؛ ئەگەر ستوونی بوو: $y = k \pm \frac{a^2}{c}$.',
            formulaLatex: r'x = h \pm \frac{a^2}{c} \quad|\quad y = k \pm \frac{a^2}{c}',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: r'پۆلێنکردن بەپێی جیاوازی چەقی $e$',
            latex: r'e=0:\text{بازنە} \;\;|\;\; 0<e<1:\text{ناتەواو} \;\;|\;\; e=1:\text{هاوتا} \;\;|\;\; e>1:\text{زیاد}',
            noteKu: r'پێناسەی گشتی: $PF = e \cdot PD$ بۆ هەر خاڵێکی $P$ لەسەر بڕگەکە.',
            isWizariFavorite: true,
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'تێبینی شوێنی دەلیلەکان',
            bodyKu:
                r'لە بڕگەی ناتەواودا دەلیلەکان لە دەرەوەی سەرەکانن ($\frac{a}{e} > a$)؛ بەڵام لە بڕگەی زیاددا لە نێوان چەق و سەرەکانن ($\frac{a}{e} < a$).',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: r'تەڵەی $x$ و $y$ لە دەلیلی بڕگەی ستوونیدا',
            bodyKu:
                r'لە $7y^2-9x^2=63 \implies \frac{y^2}{9}-\frac{x^2}{7}=1$ دا تەوەرە ستوونییە، بۆیە تیشکۆ $(0,\pm 4)$ و دەلیل $y=\pm\frac{9}{4}$ـە (نەک $x=\pm\frac{9}{4}$!).',
          ),
        ],
        diagramIds: ['ch6_ellipse_hyperbola'],
        animationIds: ['anim_ch6_conics'],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'جیاوازی چەقی و دوو دەلیلی $7y^2-9x^2=63$ بدۆزەوە.',
            hintKu: r'دابەشی $63$ بکە: $a^2=9, b^2=7 \implies c^2=16$.',
            answerLatex: r'e = \frac{4}{3},\quad y = \pm \frac{9}{4}',
            solutionStepsKu: [
              r'$\frac{y^2}{9}-\frac{x^2}{7}=1 \implies a=3,\; b=\sqrt{7},\; c=\sqrt{9+7}=4$.',
              r'$e = \frac{c}{a} = \frac{4}{3}$؛ دەلیلەکان: $y = \pm \frac{a^2}{c} = \pm \frac{9}{4}$.',
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '6-3',
        chapterId: 6,
        code: '٦-٣',
        titleKu: 'هاوکێشە دووجایەکان بە دوو گۆڕاو',
        titleEn: 'Quadratic Equations in 2 Variables',
        summaryKu:
            r'شێوەی گشتی $Ax^2+Bxy+Cy^2+Dx+Ey+F=0$، تاقیکردنەوەی جیاکەرەوەی $B^2-4AC$، و دۆزینەوەی گۆشەی سوڕانی تەوەرەکان $\alpha$ بۆ لابردنی ڕادەی $Bxy$.',
        objectivesKu: [
          r'پۆلێنکردنی خێرای هەر هاوکێشەیەکی دووجا بە جیاکەرەوەی $\Delta = B^2 - 4AC$.',
          r'دۆزینەوەی گۆشەی سوڕاندنی تەوەرەکان $\alpha$ بە یاسای $\tan 2\alpha = \frac{B}{A-C}$.',
          'بەکارهێنانی هاوکێشەکانی گۆڕینی پۆتانەکان لە سوڕاندندا.',
        ],
        keyConceptKu:
            r'بڕی جیاکەرەوەی $B^2 - 4AC$ لە ژێر سوڕاندنی تەوەرەکاندا ناگۆڕێت! بۆیە یەکسەر جۆری بڕگەکە دیاری دەکات تەنانەت کاتێک $Bxy$ لە هاوکێشەکەدا هەبێت.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: r'پۆلێنکردن بە جیاکەرەوە $\Delta = B^2 - 4AC$',
            explanationKu:
                r'هاوکۆلکەکانی $A$ (لای $x^2$)، $B$ (لای $xy$)، و $C$ (لای $y^2$) دەربهێنە و $B^2-4AC$ هەژمار بکە.',
            formulaLatex: r'\Delta = B^2 - 4AC \;\;:\;\; <0\text{ ناتەواو/بازنە} \;|\; =0\text{ هاوتا} \;|\; >0\text{ زیاد}',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: r'دۆزینەوەی گۆشەی سوڕان $\alpha$',
            explanationKu:
                r'ئەگەر $A = C$ یەکسەر $\alpha = \frac{\pi}{4}$ ($45^\circ$). ئەگەر $A \neq C$ ئەوا $\tan 2\alpha = \frac{B}{A-C}$ شیکار بکە و دابەشی ٢ی بکە!',
            formulaLatex: r'\tan 2\alpha = \frac{B}{A - C} \quad (A \neq C)',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'تاقیکردنەوەی جیاکەرەوە (Discriminant)',
            latex: r'B^2 - 4AC < 0 \;(\text{ناتەواو}) \;\;|\;\; B^2 - 4AC = 0 \;(\text{هاوتا}) \;\;|\;\; B^2 - 4AC > 0 \;(\text{زیاد})',
            noteKu: r'بازنە باری تایبەتی ناتەواوە کاتێک $B=0$ و $A=C \neq 0$.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: r'هاوکێشەکانی سوڕاندنی تەوەرەکان بە گۆشەی $\alpha$',
            latex: r'x = x^\prime\cos\alpha - y^\prime\sin\alpha \quad|\quad y = x^\prime\sin\alpha + y^\prime\cos\alpha',
            noteKu: r"بۆ لابردنی $B'x'y'$: ئەگەر $A=C$ ئەوا $\alpha = \frac{\pi}{4}$؛ ئەگەر نا $\tan 2\alpha = \frac{B}{A-C}$.",
            isWizariFavorite: true,
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: r'قەدبڕی کاتێک $A$ و $C$ هێمایان جیاواز بێت ($AC<0$)',
            bodyKu:
                r'ئەگەر $AC < 0$ بێت، ئەوا $-4AC > 0$ و $B^2 \ge 0$، بۆیە هەردەم $B^2-4AC > 0$ دەردەچێت $\implies$ هەردەم بڕگەی زیادە!',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: r'تەڵەی $xy + y^2 - 3x - 5 = 0$ (کاتێک $A=0$ و $B\neq 0$)',
            bodyKu:
                r'مەڵێ چونکە $x^2$ نییە بڕگەی هاوتایە! لێرەدا $B=1, A=0, C=1 \implies B^2-4AC = 1 > 0 \implies$ **بڕگەی زیادە**!',
          ),
          TipItem(
            titleKu: r'لەبیرکردنی دابەشکردن بەسەر ٢ لە $\tan 2\alpha$',
            bodyKu:
                r'ئەگەر $\tan 2\alpha = \sqrt{3} \implies 2\alpha = \frac{\pi}{3} \implies \alpha = \frac{\pi}{6}$ ($30^\circ$)، نەک $60^\circ$!',
          ),
        ],
        diagramIds: [],
        animationIds: ['anim_ch6_conics'],
        infographicIds: ['info_ch6_conics_master'],
        checkpoints: [
          CheckpointItem(
            questionKu: r'گۆشەی سوڕان $\alpha$ بۆ لابردنی ڕادەی $xy$ لە $2x^2 + \sqrt{3}xy + y^2 - 10 = 0$ بدۆزەوە.',
            hintKu: r'$A=2, B=\sqrt{3}, C=1 \implies \tan 2\alpha = \frac{\sqrt{3}}{2-1}$.',
            answerLatex: r'\alpha = \frac{\pi}{6} = 30^\circ',
            solutionStepsKu: [
              r'$\tan 2\alpha = \frac{\sqrt{3}}{2-1} = \sqrt{3} \implies 2\alpha = \frac{\pi}{3}$.',
              r'$\alpha = \frac{\pi}{6} = 30^\circ$.',
            ],
          ),
        ],
      ),
    ],
  ),
];
