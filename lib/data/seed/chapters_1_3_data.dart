import 'package:flutter/material.dart';
import '../../ui/core/theme/app_theme.dart';
import '../models/curriculum_models.dart';

final List<MathChapter> kChapters1to3 = [
  // =========================================================================
  // CHAPTER 1
  // =========================================================================
  MathChapter(
    id: 1,
    numberKu: 'بەشی ١',
    titleKu: 'وێنە ڕوونکردنەوەییەکان و نموونە هێڵییەکان',
    titleEn: 'Graphs and Linear Models',
    subtitleKu: 'یەکتربڕین، هاوچێبوون، لاری ڕاستەهێڵ، بوار و مەودا و جێگۆڕکێی نەخشەکان',
    wizariWeightPercent: 15,
    typicalQuestionRange: '٧ – ٨ پرسیار',
    accentColor: AppTheme.chapterColors[0],
    icon: Icons.show_chart_rounded,
    keyInfographicId: 'info_ch1_domain_map',
    examAdviceKu:
        'پرسیارەکانی بەشی ١ مسۆگەرترین ١٤ بۆ ١٦ نمرەی تاقیکردنەوەی وزاریین! فۆکەسی تەواو بخەرە سەر جیاوازی نێوان بوار و مەودا، نیشانەی ] و [، هاوچێبوونی جووت/تاک، و ڕەگی زیادە لە خاڵی یەکتربڕیندا.',
    lessons: [
      const MathLesson(
        id: '1-1',
        chapterId: 1,
        code: '١-١',
        titleKu: 'وێنە ڕوونکردنەوەییەکان',
        titleEn: 'Graphs',
        summaryKu:
            'لەم وانەیەدا فێردەبین چۆن خاڵەکانی یەکتربڕین لەگەڵ تەوەرەکانی پۆتان بدۆزینەوە، هاوچێبوونی نەخشەکان (جووت و تاک) بناسینەوە، و خاڵەکانی یەکتربڕینی دوو نەخشە بە وردی شیکار بکەین.',
        objectivesKu: [
          'دۆزینەوەی یەکتربڕینی ئاسۆیی (x-intercept) و یەکتربڕینی ستوونی (y-intercept).',
          'تاقیکردنەوەی هاوچێبوون لەگەڵ تەوەری y (نەخشەی جووت) و خاڵی بنەڕەت (نەخشەی تاک).',
          'دۆزینەوەی خاڵەکانی یەکتربڕینی دوو نەخشە و پشکنینی ڕەگی زیادە.',
        ],
        keyConceptKu:
            r'هەموو خاڵێکی سەر تەوەری $x$ پۆتانی دووەمی سفرە $(a,0)$ و لە $f(x)=0$ دێت؛ هەموو خاڵێکی سەر تەوەری $y$ پۆتانی یەکەمی سفرە $(0,b)$ و لە $f(0)$ دێت.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'دۆزینەوەی یەکتربڕینەکان',
            explanationKu:
                r'بۆ یەکتربڕینی ئاسۆیی $y=0$ دابنێ و هاوکێشەی $f(x)=0$ شیکار بکە. بۆ یەکتربڕینی ستوونی $x=0$ دابنێ و $f(0)$ هەژمار بکە (بە مەرجێک $0$ لە بواردا بێت).',
            formulaLatex: r'x\text{-intercept}: f(x)=0 \quad|\quad y\text{-intercept}: (0, f(0))',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'پشکنینی هاوچێبوون (جێگرتنەوەی -x)',
            explanationKu:
                r'لە بری هەموو $x$ێک $(-x)$ دابنێ: ئەگەر هاوکێشەکە نەگۆڕا، نەخشەکە جووتە (هاوچێ لەگەڵ تەوەری $y$). ئەگەر هەموو نیشانەکان پێچەوانە بوونەوە، تاکە (هاوچێ لەگەڵ بنەڕەت).',
            formulaLatex: r'f(-x)=f(x) \;(\text{جووت}) \quad|\quad f(-x)=-f(x) \;(\text{تاک})',
          ),
          SolutionStepBox(
            stepNumber: 3,
            titleKu: 'دۆزینەوەی خاڵەکانی یەکتربڕینی دوو نەخشە',
            explanationKu:
                r'هەردوو نەخشەکە یەکسان بکە $f(x)=g(x)$، بەهای $x$ بدۆزەوە، لە هاوکێشە ڕەسەنەکەدا تاقیبکەرەوە (بۆ ڕەگ و بەهای ڕووت)، پاشان $y$ هەژمار بکە.',
            formulaLatex: r'f(x) = g(x) \implies (x_0, f(x_0))',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'هاوچێبوون لەگەڵ تەوەری y (نەخشەی جووت)',
            latex: r'f(-x) = f(x)',
            noteKu: r'هەموو پلەکانی ڕادەدار جووتن (نەگۆڕیش پلەی سفرە واتە جووتە!). وەک $x^2-3$ و $\cos x$.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'هاوچێبوون لەگەڵ خاڵی بنەڕەت (نەخشەی تاک)',
            latex: r'f(-x) = -f(x)',
            noteKu: r'هەموو پلەکانی ڕادەدار تاکن و ڕادەی نەگۆڕ سفرە. وەک $2x^3-x$ و $\sin x$.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'یاسای لێکدانی جووت و تاک',
            latex: r'\text{تاک} \times \text{تاک} = \text{جووت} \quad|\quad \text{تاک} \times \text{جووت} = \text{تاک}',
            noteKu: r'بۆ نموونە $x\sin x$ جووتە، بەڵام $x\cos x$ و $x^2\sin x$ تاکن.',
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'تێبینی زێڕین بۆ نەخشەی ئاوێتە',
            bodyKu:
                r'ئەگەر $g(x)$ نەخشەیەکی جووت بێت، ئەوا $(f \circ g)(x) = f(g(x))$ هەمیشە جووتە بێ گوێدان بە شێوەی $f$!',
            formulaLatex: r'g(-x)=g(x) \implies f(g(-x))=f(g(x))',
          ),
          TipItem(
            titleKu: 'تاقیکردنەوەی خێرا بۆ یەکتربڕینی ستوونی',
            bodyKu:
                'هەر نەخشەیەک لەوپەڕی تەنها یەک یەکتربڕینی ستوونی هەیە؛ بەڵام دەتوانێت زیاتر لە یەک یەکتربڕینی ئاسۆیی هەبێت.',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: 'تەڵەی توانی کەرتی لە هاوچێبووندا',
            bodyKu:
                r'نەخشەی $f(x)=x^{2/3}=\sqrt[3]{x^2}$ بواری $\mathbb{R}$ـە و جووتە؛ بەڵام $x^{1/2}$ و $x^{3/2}$ بواریان $[0,+\infty[$ـە بۆیە نە جووتن نە تاک!',
          ),
          TipItem(
            titleKu: 'تەڵەی ڕەگی زیادە لە خاڵی یەکتربڕیندا',
            bodyKu:
                r'لە کاتی دووجاکردنی هاوکێشەی وەک $x-1=\sqrt{x+5}$ دا، $x=-1$ ڕەگی زیادەیە چونکە $-2 \neq +2$! هەردەم تاقیبکەرەوە.',
          ),
        ],
        diagramIds: ['ch1_intercepts', 'ch1_symmetry'],
        animationIds: [],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'خاڵەکانی یەکتربڕینی ئاسۆیی و ستوونی بۆ نەخشەی $f(x) = x^4 - 1$ بدۆزەوە.',
            hintKu: r'بۆ ئاسۆیی $x^4-1=0$ بە جیاوازی دوو دووجا شیتەڵ بکە، بۆ ستوونی $x=0$ دابنێ.',
            answerLatex: r'(-1,0),\; (1,0) \quad \text{و} \quad (0,-1)',
            solutionStepsKu: [
              r'$x^4 - 1 = (x^2 - 1)(x^2 + 1) = (x-1)(x+1)(x^2+1) = 0$',
              r'چونکە $x^2+1 > 0$ ڕەگی ڕاستی نییە، تەنها $x = 1$ و $x = -1$ دەبنە یەکتربڕینی ئاسۆیی: $(1,0), (-1,0)$.',
              r'بۆ ستوونی: $f(0) = 0^4 - 1 = -1 \implies (0,-1)$.',
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '1-2',
        chapterId: 1,
        code: '١-٢',
        titleKu: 'نموونە هێڵییەکان و تێکڕای گۆڕانەکان',
        titleEn: 'Linear Models and Rates of Change',
        summaryKu:
            'هەموو شێوەکانی هاوکێشەی ڕاستەهێڵ، پێناسەی لاری و تێکڕای ناوەندی گۆڕان، مەرجی تەریببوون و ئەستوونبوون، و یاسای دووری خاڵ لە ڕاستەهێڵ.',
        objectivesKu: [
          'دۆزینەوەی لاری ڕاستەهێڵ و مەرجی کەوتنە سەر یەک ڕاستەهێڵ.',
          'نووسینی هاوکێشەی ڕاستەهێڵ بە پێنج شێوە جیاوازەکەی کتێب.',
          r'بەکارهێنانی مەرجی تەریب ($m_1=m_2$) و ئەستوون ($m_1 m_2=-1$) و یاسای دووری.',
        ],
        keyConceptKu:
            r'لاری ڕاستەهێڵ $m = \frac{y_2-y_1}{x_2-x_1}$ بڕی گۆڕانی $y$ـە بۆ هەر یەکەیەک لە گۆڕانی $x$. ئەگەر یەکەی پێوانە جیاواز بن، پێی دەوترێت تێکڕای ناوەندی گۆڕان.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'دەرهێنانی لاری لە هاوکێشە یان دوو خاڵ',
            explanationKu:
                r'ئەگەر دوو خاڵ درابوو یاسای $\frac{y_2-y_1}{x_2-x_1}$ بەکاربهێنە؛ ئەگەر شێوەی گشتی $Ax+By+C=0$ درابوو یەکسەر $m = -\frac{A}{B}$ دابنێ.',
            formulaLatex: r'm = \frac{y_2 - y_1}{x_2 - x_1} = -\frac{A}{B}',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'دیاریکردنی لاری داواکراو (تەریب یان ئەستوون)',
            explanationKu:
                'بۆ ڕاستەهێڵی تەریب هەمان لاری بهێڵەرەوە؛ بۆ ئەستوون لارییەکە هەڵبگێڕەوە و نیشانەکەی بگۆڕە.',
            formulaLatex: r'm_{\parallel} = m \quad|\quad m_{\perp} = -\frac{1}{m}',
          ),
          SolutionStepBox(
            stepNumber: 3,
            titleKu: 'نووسینی هاوکێشەکە بە شێوەی لاری–خاڵ',
            explanationKu:
                r'خاڵی $(x_1, y_1)$ و لاری $m$ لە هاوکێشەدا دابنێ و ڕێکی بخە بۆ شێوەی بژاردەکان.',
            formulaLatex: r'y - y_1 = m(x - x_1)',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'شێوەکانی هاوکێشەی ڕاستەهێڵ',
            latex: r'y - y_1 = m(x - x_1) \quad|\quad y = mx + b \quad|\quad Ax + By + C = 0',
            noteKu: r'شێوەی دوو یەکتربڕین: $\frac{x}{a} + \frac{y}{b} = 1$ (کاتێک $a,b \neq 0$).',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'تێکڕای ناوەندی گۆڕان لەسەر [a, b]',
            latex: r'\text{Rate} = \frac{f(b) - f(a)}{b - a}',
            noteKu: r'لاری هێڵی بڕەری نێوان دوو خاڵی $(a,f(a))$ و $(b,f(b))$ ـە.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'دووری خاڵێک لە ڕاستەهێڵێک',
            latex: r'd = \frac{|Ax_1 + By_1 + C|}{\sqrt{A^2 + B^2}}',
            noteKu: r'سەرەتا هاوکێشەکە سفر بکە ($Ax+By+C=0$) ئینجا پۆتانی خاڵەکەی تێدا دابنێ.',
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'مەرجی ٣ خاڵ لەسەر یەک ڕاستەهێڵ',
            bodyKu:
                r'ئەگەر پرسیار وتی خاڵەکانی $A, B, C$ لەسەر یەک ڕاستەهێڵن، یەکسەر $m_{AB} = m_{BC}$ دابنێ و نەزانراوەکە بدۆزەوە!',
          ),
          TipItem(
            titleKu: 'ڕاستەهێڵی ستوونی و ئاسۆیی',
            bodyKu:
                r'ڕاستەهێڵی تەریب بە تەوەری $x$ هاوکێشەکەی $y=y_1$ـە ($m=0$)؛ تەریب بە تەوەری $y$ هاوکێشەکەی $x=x_1$ـە ($m$ پێناسەنەکراوە).',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: 'تەڵەی هێمای سالب لە m = -A/B',
            bodyKu:
                r'دڵنیا بە هەردوو $x$ و $y$ لە هەمان لای یەکسانن پێش بەکارهێنانی $-\frac{A}{B}$! لە $3y = 2x + 5$ دا لاری $+\frac{2}{3}$ـە نەک $-\frac{2}{3}$.',
          ),
        ],
        diagramIds: ['ch1_linear_slopes'],
        animationIds: [],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'هاوکێشەی ئەو ڕاستەهێڵە بنووسە کە بە $(2,-1)$ دا دەڕوات و ئەستوونە لەسەر $2x - 3y = 5$.',
            hintKu: r'لاری دراو $m_1 = 2/3$، کەواتە لاری ئەستوون $m_2 = -3/2$.',
            answerLatex: r'3x + 2y - 4 = 0',
            solutionStepsKu: [
              r'$2x - 3y - 5 = 0 \implies m_1 = -\frac{2}{-3} = \frac{2}{3}$.',
              r'چونکە ئەستوونن: $m_2 = -\frac{3}{2}$.',
              r'$y - (-1) = -\frac{3}{2}(x - 2) \implies 2y + 2 = -3x + 6 \implies 3x + 2y - 4 = 0$.',
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '1-3',
        chapterId: 1,
        code: '١-٣',
        titleKu: 'نەخشەکان و ڕوونکردنەوەکانیان',
        titleEn: 'Functions and Their Graphs',
        summaryKu:
            'دڵی بەشی یەکەم: بوار و مەودای هەموو ١١ جۆرە نەخشە بنەڕەتییەکان، نەخشەی پەلدار، ئاوێتەکردنی نەخشەکان، جێگۆڕکێی گرافەکان، و تاقیکردنەوەی هێڵی ستوونی و ئاسۆیی.',
        objectivesKu: [
          'دۆزینەوەی وردی بوار (Domain) و مەودا (Range) بۆ ڕادەدار، کەرتی، ڕەگی، لۆگاریتمی، سێگۆشەیی و پەلدار.',
          r'ئەنجامدانی ئاوێتەکردنی نەخشەکان $(f \circ g)(x)$ و دۆزینەوەی بوارەکەی.',
          'تێگەیشتن لە ١١ نەخشە بنەڕەتییەکە و ٧ یاسای جێگۆڕکێ و وێنەدانەوە.',
        ],
        keyConceptKu:
            r'لە کتێبی فەرمی پۆلی ١٢ دا ماوەی کراوە بە $]a, b[$ دەنووسرێت و ماوەی داخراو بە $[a, b]$. کۆمەڵەی ژمارە تەواوەکان بە $I$ هێما دەکرێت.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'دیاریکردنی بوار بەپێی جۆری نەخشەکە',
            explanationKu:
                r'ژێرەی کەرت $\neq 0$، ناو ڕەگی جووت $\ge 0$، ناو ڕەگی جووت لە ژێرەدا $> 0$، ناو $\ln$ تەنها $> 0$، و بۆ $\tan(bx)$ ژێرەی $\cos(bx) \neq 0$.',
            formulaLatex: r'\sqrt{g(x)}: g\ge 0 \quad|\quad \ln(g(x)): g > 0',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'دۆزینەوەی مەودا بە یاسای خێرا یان گراف',
            explanationKu:
                r'بۆ $\pm\sqrt{ax+b}+c$ و $\pm|ax+b|+c$ مەودا لە $c$ دەست پێ دەکات؛ بۆ $\sqrt{a^2-x^2}$ مەودا $[0, a]$ـە؛ بۆ $\frac{ax+c}{bx+d}$ مەودا $\mathbb{R}-\{\frac{a}{b}\}$ـە.',
            formulaLatex: r'f(x)=\frac{ax+c}{bx+d} \implies \text{Range}=\mathbb{R}-\left\{\frac{a}{b}\right\}',
          ),
          SolutionStepBox(
            stepNumber: 3,
            titleKu: 'ئاوێتەکردنی دوو نەخشە',
            explanationKu:
                r'لە $(f \circ g)(x) = f(g(x))$ دا نەخشەی $g(x)$ لە شوێنی هەموو $x$ەکانی $f$ دابنێ.',
            formulaLatex: r'(f \circ g)(x) = f(g(x))',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'بوار و مەودای ڕەگی نیوەبازنە',
            latex: r'f(x)=\sqrt{a^2-x^2} \implies D=[-a,a],\; R=[0,a]',
            noteKu: r'ئەگەر سالب لە پێش ڕەگ بوو ($-\sqrt{a^2-x^2}$)، مەودا دەبێتە $[-a, 0]$.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'بوار و مەودای نەخشە سێگۆشەییەکان',
            latex: r'a\sin(bx): R=[-|a|,|a|] \quad|\quad \tan(bx): D=\mathbb{R}-\left\{\frac{\pi}{2|b|}+\frac{n\pi}{|b|}\right\}',
            noteKu: r'لە $\frac{a}{\sin(bx)}$ دا مەودا $\mathbb{R} - ]-|a|,|a|[$ ـە و بوار $\mathbb{R}-\{\frac{n\pi}{|b|}\}$.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'یاسای جێگۆڕکێی گرافەکان (c > 0)',
            latex: r'f(x-c):\text{ڕاست} \;\;|\;\; f(x+c):\text{چەپ} \;\;|\;\; f(x)\pm c:\text{سەر/خوار}',
            noteKu: r'$-f(x)$ وێنەدانەوە لە تەوەری $x$؛ $f(-x)$ وێنەدانەوە لە تەوەری $y$.',
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'مەودای نەخشەی دووجا بە چرکەیەک',
            bodyKu:
                r'سەری بڕگە هاوتا بدۆزەوە: $x_v = \frac{-b}{2a}$ پاشان $y_v = f(x_v)$. ئەگەر $a>0$ مەودا $[y_v,+\infty[$ و ئەگەر $a<0$ مەودا $]-\infty, y_v]$.',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: 'تێکەڵکردنی بوار و مەودا لە کەرتی سادەدا',
            bodyKu:
                r'بۆ $f(x)=\frac{5}{3-x}$، بوار $\mathbb{R}-\{3\}$ـە بەڵام مەودا $\mathbb{R}-\{0\}$ـە! وزاری هەردووکیان لە بژاردەکاندا دادەنێت!',
          ),
          TipItem(
            titleKu: r'تەڵەی مەودای $\sqrt{9-x^2}$',
            bodyKu:
                r'مەودای $\sqrt{9-x^2}$ بریتییە لە $[0, 3]$ نەک $[-3, 3]$ چونکە ڕەگی دووجا هەرگیز سالب نابێت!',
          ),
        ],
        diagramIds: ['ch1_transformations', 'ch1_piecewise_domain'],
        animationIds: ['anim_ch1_transform'],
        infographicIds: ['info_ch1_domain_map'],
        checkpoints: [
          CheckpointItem(
            questionKu: r'بوار و مەودای نەخشەی $f(x) = \frac{2}{\sin(3x)}$ دیاریبکە.',
            hintKu: r'$\sin(3x) \neq 0 \implies 3x \neq n\pi$؛ هەروەها $|\sin(3x)| \le 1$.',
            answerLatex: r'D = \mathbb{R}-\left\{\frac{n\pi}{3}\right\},\quad R = \mathbb{R}-\left]-2,2\right[',
            solutionStepsKu: [
              r'ژێرە ناکرێت سفر بێت: $\sin(3x) = 0 \implies 3x = n\pi \implies x = \frac{n\pi}{3},\; n \in I$.',
              r'چونکە $-1 \le \sin(3x) \le 1$، ئەوا $\left|\frac{2}{\sin(3x)}\right| \ge 2$، کەواتە مەودا $]-\infty,-2]\cup[2,+\infty[ = \mathbb{R}-]-2,2[$.',
            ],
          ),
        ],
      ),
    ],
  ),

  // =========================================================================
  // CHAPTER 2
  // =========================================================================
  MathChapter(
    id: 2,
    numberKu: 'بەشی ٢',
    titleKu: 'ئامانجەکان',
    titleEn: 'Limits',
    subtitleKu: 'دۆزینەوەی ئامانج بە ڕوونکردنەوەیی و جەبری، ئامانجی سێگۆشەیی، بەردەوامی و دەرکەناری ستوونی',
    wizariWeightPercent: 17,
    typicalQuestionRange: '٨ – ٩ پرسیار',
    accentColor: AppTheme.chapterColors[1],
    icon: Icons.all_inclusive_rounded,
    keyInfographicId: 'info_ch2_limit_flowchart',
    examAdviceKu:
        r'بەشی ٢ پایەی تەواوی جیاکاری و تەواوکارییە. پرسیارە هەرە دووبارەکانی وزاری: خوێندنەوەی ئامانج لە وێنەوە، دۆزینەوەی نەزانراوەکانی $(a, b, k)$ بۆ بەردەوامیی نەخشەی پەلدار، تەڵەی $0/0$ بەرامبەر $k/0$، و جیاکردنەوەی پچڕانی لابراو لە دەرکەناری ستوونی.',
    lessons: [
      const MathLesson(
        id: '2-1',
        chapterId: 2,
        code: '٢-١',
        titleKu: 'دەروازەیەک بۆ هەژمارکردنی جیاکاری و تەواوکاری',
        titleEn: 'Introduction to Calculus',
        summaryKu:
            'چۆن چەمکی «ئامانج» بیرکاری وەستاو (پێش-جیاکاری) دەگۆڕێت بۆ بیرکاری جووڵە لە ڕێگەی دوو بابەتە مێژووییەکە: بابەتی لێکەوت و بابەتی ڕووبەر.',
        objectivesKu: [
          'جیاکردنەوەی بابەتەکانی بیرکاری پێش-جیاکاری لە بابەتەکانی جیاکاری و تەواوکاری.',
          'تێگەیشتن لە چۆنیەتی گۆڕانی لاری بڕەر بۆ لاری لێکەوت بە ئامانج.',
          'تێگەیشتن لە دۆزینەوەی ڕووبەری ژێر چەماوە بە زیادکردنی ژمارەی لاکێشەکان.',
        ],
        keyConceptKu:
            r'جیاکاری و تەواوکاری لەسەر چەمکی ئامانج دامەزراوە: $\Delta x \to 0$ لاری بڕەر دەکاتە لێکەوت (داتاشراو)، و $n \to \infty$ سەرجەمی لاکێشەکان دەکاتە ڕووبەری تەواو (تەواوکاری).',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'لاری بڕەر (Secant) ← لاری لێکەوت (Tangent)',
            explanationKu:
                r'لاری هێڵی نێوان دوو خاڵ بە $\frac{f(c+\Delta x)-f(c)}{\Delta x}$ دەدۆزرێتەوە؛ بە بچووککردنەوەی $\Delta x \to 0$ دەگەینە لێکەوت.',
            formulaLatex: r'm_{\text{tan}} = \lim_{\Delta x \to 0}\frac{f(c+\Delta x)-f(c)}{\Delta x}',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'سەرجەمی لاکێشەکان ← ڕووبەری تەواو',
            explanationKu:
                r'بۆ چەماوەی ناڕێک، ڕووبەر بە دابەشکردن بۆ $n$ لاکێشە و وەرگرتنی ئامانج کاتێک $n \to \infty$ هەژمار دەکرێت.',
            formulaLatex: r'A = \lim_{n \to \infty} \sum_{i=1}^{n} f(x_i)\Delta x',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'پەیوەندی سێ ئاستەکەی بیرکاری',
            latex: r'\text{پێش-جیاکاری} \xrightarrow{\text{ئامانج}} \text{جیاکاری و تەواوکاری}',
            noteKu: 'هەر گۆڕانێکی کاتی (خێرایی ساتەوەختی، لاری چەماوە، ڕووبەری چەماوە) پێویستی بە جیاکاری و تەواوکارییە.',
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'نیشانەی پرسیاری بیردۆزی وانەی ٢-١',
            bodyKu:
                'لە پرسیاری ڕاست/هەڵەدا: خێرایی نەگۆڕ یان لاری ڕاستەهێڵ پێویستی بە جیاکاری نییە، بەڵام خێرایی گۆڕاو و لاری چەماوە پێویستی بە جیاکارییە.',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: 'جیاوازی نێوان هێڵی بڕەر و هێڵی لێکەوت',
            bodyKu:
                'هێڵی بڕەر دوو خاڵ دەبەستێتەوە (تێکڕای ناوەند)، بەڵام هێڵی لێکەوت تێکڕای ساتەوەختییە لە یەک خاڵدا.',
          ),
        ],
        diagramIds: ['ch3_tangent_secant'],
        animationIds: ['anim_ch3_derivative'],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'کامیان پێویستی بە هەژمارکردنی جیاکاری و تەواوکاری هەیە: (أ) لاری ڕاستەهێڵی $y=3x+1$ یان (ب) لاری چەماوەی $y=x^2$ لە خاڵی $(1,1)$؟',
            hintKu: 'ڕاستەهێڵ لاری نەگۆڕی هەیە، چەماوە لارییەکەی لە خاڵێکەوە بۆ خاڵێکی تر دەگۆڕێت.',
            answerLatex: r'\text{(ب) لاری چەماوەی } y=x^2',
            solutionStepsKu: [
              r'ڕاستەهێڵ لاری نەگۆڕی هەیە ($m=3$) کە بە بیرکاری پێش-جیاکاری دەدۆزرێتەوە.',
              r'چەماوەی $y=x^2$ لارییەکەی گۆڕاوە بۆیە پێویستی بە ئامانج و داتاشراوە.',
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '2-2',
        chapterId: 2,
        code: '٢-٢',
        titleKu: 'دۆزینەوەی ئامانجەکان بە ڕوونکردنەوەیی و ژمارەیی',
        titleEn: 'Finding Limits Graphically and Numerically',
        summaryKu:
            'فێربوونی چەمکی ئامانجی لای ڕاست و لای چەپ، خوێندنەوەی وردی ئامانج لەسەر گراف، و ناسینەوەی سێ بارە بەناوبانگەکەی نەبوونی ئامانج.',
        objectivesKu: [
          'پەیوەندی نێوان ئامانجی دوولایەنە و ئامانجی لای چەپ و لای ڕاست.',
          r'تێگەیشتن لەوەی بەهای $f(c)$ کاریگەری نییە لەسەر $\lim_{x\to c} f(x)$.',
          'ناسینەوەی سێ باری نەبوونی ئامانج: جیاوازی لای چەپ و ڕاست، بێسنووربوون، و لەرینەوە.',
        ],
        keyConceptKu:
            r'ئامانج واتە چەماوەکە «بەرەو کوێ دەچێت» کاتێک لە $c$ نزیک دەبینەوە، گرنگ نییە لە خودی $x=c$ خاڵەکە پڕە یان بەتاڵە یان لە شوێنێکی تر دانراوە!',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: r'پشکنینی لای چەپ ($c^-$) و لای ڕاست ($c^+$)',
            explanationKu:
                r'بە پەنجە لەسەر چەماوەکە لە لای چەپەوە وەرە بەرەو $x=c$ و بەرزی $y$ بخوێنەرەوە؛ هەمان کار لە لای ڕاستەوە بکە.',
            formulaLatex: r'\lim_{x\to c^-} f(x) = \lim_{x\to c^+} f(x) = L',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'بڕیاردان لەسەر بوون یان نەبوونی ئامانج',
            explanationKu:
                r'ئەگەر هەردوو لای چەپ و ڕاست هەمان ژمارەی دیاریکراوی $L$ بوون $\leftarrow$ ئامانج دەکاتە $L$. ئەگەر جیاواز بوون یان بێسنوور یان لەرینەوە بوون $\leftarrow$ بوونی نییە.',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'مەرجی بوونی ئامانج',
            latex: r'\lim_{x\to c} f(x) = L \iff \lim_{x\to c^-} f(x) = \lim_{x\to c^+} f(x) = L',
            noteKu: r'پێویستە $L$ ژمارەیەکی ڕاستی سنووردار بێت.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'سێ نموونە کلاسیکییەکەی نەبوونی ئامانج',
            latex: r'\lim_{x\to 0}\frac{|x|}{x} \;\;|\;\; \lim_{x\to 0}\frac{1}{x^2} \;\;|\;\; \lim_{x\to 0}\sin\!\left(\frac{1}{x}\right)',
            noteKu: r'بەڕێزەوە: بازدان ($\pm 1$)، بێسنوور ($+\infty$)، و لەرینەوە (نێوان $-1$ و $1$).',
            isWizariFavorite: true,
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'یاسای بەهای ڕووت لە ئامانجدا',
            bodyKu:
                r'بۆ $\lim_{x\to a^+}\frac{|x-a|}{x-a} = +1$ و بۆ $\lim_{x\to a^-}\frac{|x-a|}{x-a} = -1$؛ کەواتە ئامانجی دوولایەنە بوونی نییە!',
            formulaLatex: r'\lim_{x\to a^\pm}\frac{|x-a|}{x-a} = \pm 1',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: 'تەڵەی بازنەی پڕ لەسەر گراف (خاڵی دابڕاو)',
            bodyKu:
                r'ئەگەر لە $x=-1$ بازنەی بەتاڵ لە $y=2$ و خاڵی پڕ لە $y=4$ هەبێت، ئەوا $f(-1)=4$ بەڵام $\lim_{x\to -1} f(x) = 2$!',
          ),
        ],
        diagramIds: ['ch2_limit_anatomy'],
        animationIds: ['anim_ch2_limit'],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'بەهای $\lim_{x\to 3^-}\frac{|x-3|}{x-3}$ چەندە؟',
            hintKu: r'کاتێک $x < 3$ ئەوا $x-3 < 0$ بۆیە $|x-3| = -(x-3)$.',
            answerLatex: r'-1',
            solutionStepsKu: [
              r'چونکە $x \to 3^-$ واتە $x < 3 \implies x-3 < 0$.',
              r'کەواتە $|x-3| = -(x-3)$ و $\frac{-(x-3)}{x-3} = -1$.',
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '2-3',
        chapterId: 2,
        code: '٢-٣',
        titleKu: 'هەژمارکردنی ئامانجەکان',
        titleEn: 'Evaluating Limits Analytically',
        summaryKu:
            r'تەکنیکە جەبرییەکانی لادانی باری نادیاری $\frac{0}{0}$ (شیتەڵکردن، ئاوەڵی ڕەگ، هاوبەشکردنی ژێرە)، سەلمێنراوی هەردوولەت (ساندویچ)، و ئامانجە سێگۆشەییە بنەڕەتییەکان.',
        objectivesKu: [
          'بەکارهێنانی جێگرتنەوەی ڕاستەوخۆ و تایبەتمەندییەکانی ئامانج.',
          r'لابردنی باری نادیاری $0/0$ بە شیتەڵکردن، لێکدان لە ئاوەڵ، و یەکخستنی کەرت.',
          r'جێبەجێکردنی سەلمێنراوی ساندویچ و ئامانجە سێگۆشەییەکانی $\frac{\sin x}{x}$ و $\frac{1-\cos x}{x}$.',
        ],
        keyConceptKu:
            r'یەکەم هەنگاو هەردەم جێگرتنەوەی ڕاستەوخۆیە! تەنها کاتێک باری $\frac{0}{0}$ دەرچوو پەنا بۆ شیتەڵکردن یان ئاوەڵ یان یاسای سێگۆشەیی دەبەین.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: r'جێگرتنەوەی ڕاستەوخۆ ($x = c$)',
            explanationKu:
                r'بەهای $c$ دابنێ: ئەگەر ژمارەیەک دەرچوو تەواو! ئەگەر $\frac{k}{0}$ ($k\neq 0$) دەرچوو بێپایانە یان بوونی نییە. ئەگەر $\frac{0}{0}$ دەرچوو بچۆ هەنگاوی ٢.',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'هەڵبژاردنی ئامرازی گونجاو بۆ لادانی 0/0',
            explanationKu:
                r'ڕادەدار $\leftarrow$ شیتەڵکردن؛ ڕەگی دووجا $\leftarrow$ لێکدان لە ئاوەڵ؛ کەرتی ناو کەرت $\leftarrow$ ژێرەی هاوبەش؛ سێگۆشەیی $\leftarrow$ یاسای $\frac{\sin u}{u} \to 1$.',
            formulaLatex: r'\lim_{x\to 0}\frac{\sin(ax)}{bx} = \frac{a}{b}',
          ),
          SolutionStepBox(
            stepNumber: 3,
            titleKu: r'بڕینی کۆلکەی سفر $(x-c)$ و دووبارە جێگرتنەوە',
            explanationKu:
                r'دوای لابردنی $(x-c)$ لە سەرە و ژێرە، دیسان $x=c$ دابنێ بۆ دەستکەوتنی ئەنجامی کۆتایی.',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'ئامانجە سێگۆشەییە بنەڕەتییەکان (تەنها بۆ x → 0)',
            latex: r'\lim_{x\to 0}\frac{\sin x}{x} = 1 \quad|\quad \lim_{x\to 0}\frac{1-\cos x}{x} = 0 \quad|\quad \lim_{x\to 0}\frac{\tan x}{x} = 1',
            noteKu: r'دەرەنجامی زۆر گرنگ: $\lim_{x\to 0}\frac{1-\cos(ax)}{x^2} = \frac{a^2}{2}$.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'سەلمێنراوی هەردوولەت (ساندویچ)',
            latex: r'h(x) \le f(x) \le g(x) \;\text{ و }\; \lim h = \lim g = L \implies \lim f(x) = L',
            noteKu: r'بەکاردێت بۆ $\lim_{x\to 0} x\cos\frac{1}{x} = 0$ و $\lim_{x\to 0} x^2\sin\frac{1}{x} = 0$.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'یاساکانی شیتەڵکردنی خێرا',
            latex: r'a^2-b^2=(a-b)(a+b) \quad|\quad a^3 \mp b^3 = (a\mp b)(a^2 \pm ab + b^2)',
            noteKu: r'هەردەم کۆلکەی $(x-c)$ دەدۆزینەوە و دەیقرتێنین.',
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'یاسای خێرای سەرجەمی دوو کەرت (∞ − ∞)',
            bodyKu:
                r'لە پرسیاری وەک $\lim_{x\to 2}\left(\frac{-12}{x^2-4}+\frac{3}{x-2}\right)$ دا یەکسەر مەڵێ بوونی نییە! ژێرەی هاوبەش وەربگرە تا ببێتە $\frac{3}{x+2} \to \frac{3}{4}$.',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: 'تەڵەی بەناوبانگی وزاری: x → π نەک x → 0!',
            bodyKu:
                r'لە $\lim_{x\to\pi}\frac{\sin 5x}{3x}$ دا وەڵام $\frac{\sin 5\pi}{3\pi} = \frac{0}{3\pi} = 0$ـە نەک $\frac{5}{3}$! هەردەم پشکنین بکە $x$ بەرەو چی دەچێت!',
          ),
          TipItem(
            titleKu: 'تەڵەی جیاوازی دوو نیشانە لە ئاوەڵدا',
            bodyKu:
                r'لە $\frac{2-x}{x-2}$ دا ئەنجامی کورتکردنەوە $-1$ـە نەک $+1$!',
          ),
        ],
        diagramIds: ['ch2_squeeze'],
        animationIds: [],
        infographicIds: ['info_ch2_limit_flowchart'],
        checkpoints: [
          CheckpointItem(
            questionKu: r'ئەنجامی $\lim_{x\to 0}\frac{1-\cos 4x}{x^2}$ بدۆزەوە.',
            hintKu: r'بە یاسای خێرای $\frac{a^2}{2}$ یان لێکدان لە ئاوەڵی $(1+\cos 4x)$.',
            answerLatex: r'8',
            solutionStepsKu: [
              r'لێکدان لە ئاوەڵ: $\frac{(1-\cos 4x)(1+\cos 4x)}{x^2(1+\cos 4x)} = \frac{\sin^2 4x}{x^2(1+\cos 4x)}$.',
              r'$\left(\frac{\sin 4x}{x}\right)^2 \cdot \frac{1}{1+\cos 4x} \to 4^2 \cdot \frac{1}{1+1} = \frac{16}{2} = 8$.',
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '2-4',
        chapterId: 2,
        code: '٢-٤',
        titleKu: 'نەخشە بەردەوامەکان',
        titleEn: 'Continuous Functions',
        summaryKu:
            'سێ مەرجەکەی بەردەوامی لە خاڵێکدا، جیاوازی نێوان پچڕانی لابراو و نالابراو، دۆزینەوەی نەزانراوەکان لە نەخشەی پەلداردا، و سەلمێنراوی نێوانە بەهایەکان (IVT).',
        objectivesKu: [
          r'سەلماندنی بەردەوامی نەخشە لە خاڵێک و لەسەر ماوەی داخراو $[a,b]$.',
          'پۆلێنکردنی خاڵەکانی پچڕان بۆ لابراو (Removable) و نالابراو (Non-removable).',
          r'دۆزینەوەی بەهای نەزانراوەکان $(a, b, k)$ تا نەخشەی پەلدار بەردەوام بێت.',
          'بەکارهێنانی تیۆرمی بەهای نێوان (IVT) بۆ سەلماندنی بوونی ڕەگی هاوکێشە.',
        ],
        keyConceptKu:
            r'بەردەوامی لە $x=c$ واتە بتوانیت چەماوەکە بەسەر خاڵی $c$ دا بکێشیت بێ ئەوەی قەڵەمەکەت لەسەر کاغەزەکە بەرز بکەیتەوە: $\lim_{x\to c^-} f = \lim_{x\to c^+} f = f(c)$.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: r'سێ مەرجی بەردەوامی لە $x=c$',
            explanationKu:
                r'(١) $f(c)$ پێناسەکراو بێت، (٢) $\lim_{x\to c} f(x)$ بوونی هەبێت، (٣) ئامانجەکە یەکسان بێت بە $f(c)$.',
            formulaLatex: r'\lim_{x\to c^-} f(x) = \lim_{x\to c^+} f(x) = f(c)',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'جیاکردنەوەی پچڕانی لابراو لە نالابراو',
            explanationKu:
                r'ئەگەر کۆلکەی $(x-c)$ لە سەرە و ژێرە ببڕدرێت (ئامانج بوونی هەبێت) $\leftarrow$ پچڕانی لابراوە. ئەگەر نەبڕدرێت (بازدان یان دەرکەنار) $\leftarrow$ نالابراوە.',
          ),
          SolutionStepBox(
            stepNumber: 3,
            titleKu: 'تاقیکردنەوەی تیۆرمی بەهای نێوان (IVT)',
            explanationKu:
                r'بەردەوامی لەسەر $[a,b]$ بپشکنە، پاشان $f(a)$ و $f(b)$ بدۆزەوە: ئەگەر نیشانەیان جیاواز بوو ($f(a)\cdot f(b) < 0$) لانیکەم ڕەگێک هەیە.',
            formulaLatex: r'f(a) \cdot f(b) < 0 \implies \exists\, c \in ]a,b[ : f(c) = 0',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'مەرجی بەردەوامیی نەخشەی پەلدار',
            latex: r'\lim_{x\to c^-} f_1(x) = \lim_{x\to c^+} f_2(x) = f(c)',
            noteKu: r'بۆ دۆزینەوەی دوو نەزانراو وەک $a, b$ لە دوو خاڵی جیاکەرەوەدا دوو هاوکێشەی هێڵی پێکدێنین.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'سەلمێنراوی نێوانە بەهایەکان (IVT)',
            latex: r'f \text{ بەردەوام لە } [a,b] \;\text{ و }\; k \text{ لە نێوان } f(a), f(b) \implies \exists\, c \in [a,b],\; f(c)=k',
            noteKu: 'تەنها بوونی ڕەگ دەسەلمێنێت، بەهای تەواوی ڕەگەکە نادات.',
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'خاڵی پچڕانی نەخشەی گەورەترین ژمارەی تەواو [x]',
            bodyKu:
                r'نەخشەی $f(x)=[x]$ لە هەموو ژمارە تەواوەکان $x \in I$ پچڕانی نالابراوی بازدانی هەیە، بەڵام لە نێوانیاندا بەردەوامە.',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: 'تەڵەی مەرجی بەهای ڕووت لە پەلداردا |2x-1| ≥ 5',
            bodyKu:
                r'مەرجی $|2x-1|\ge 5$ دەبێتە دوو خاڵی جیاکەرەوە ($x=-2$ و $x=3$)! هەردووکیان بەکاربهێنە بۆ دۆزینەوەی $b$ و $c$.',
          ),
          TipItem(
            titleKu: r'تەڵەی ماوەی پچڕانی $\sqrt{\frac{x+2}{x}}$',
            bodyKu:
                r'بوار $= ]-\infty,-2]\cup]0,+\infty[$؛ کەواتە خاڵەکانی پچڕان تەواوکەری بوارەکەن واتە $]-2, 0]$ (تێبینی: $-2$ کراوەیە و $0$ داخراوە!).',
          ),
        ],
        diagramIds: ['ch2_ivt'],
        animationIds: [],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'بەهای $k$ بدۆزەوە تا نەخشەی $f(x)=\begin{cases} 3x+k & x < 2 \ x^2+1 & x \ge 2 \end{cases}$ لە $x=2$ بەردەوام بێت.',
            hintKu: r'ئامانجی چەپ و ڕاست لە $x=2$ یەکسان بکە.',
            answerLatex: r'k = -1',
            solutionStepsKu: [
              r'$\lim_{x\to 2^-} (3x+k) = 6 + k$.',
              r'$\lim_{x\to 2^+} (x^2+1) = 4 + 1 = 5 = f(2)$.',
              r'$6 + k = 5 \implies k = -1$.',
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '2-5',
        chapterId: 2,
        code: '٢-٥',
        titleKu: 'ئامانجە بێپایانەکان',
        titleEn: 'Infinite Limits',
        summaryKu:
            r'مامەڵەکردن لەگەڵ باری $\frac{k}{0}$ ($k \neq 0$)، دیاریکردنی نیشانەی $+\infty$ یان $-\infty$ لە لای چەپ و ڕاستەوە، و دۆزینەوەی دەرکەنارە ستوونییەکان.',
        objectivesKu: [
          r'جیاکردنەوەی ئامانجی $+\infty$ و $-\infty$ بە تاقیکردنەوەی نیشانەی ژێرە.',
          r'دۆزینەوەی هاوکێشەی دەرکەناری ستوونی $x=c$ بۆ نەخشەی ڕێژەیی و سێگۆشەیی.',
          'تێگەیشتن لەوەی ڕەگی کورتکراوەی سەرە و ژێرە دەرکەناری ستوونی نییە.',
        ],
        keyConceptKu:
            r'هێڵی $x=c$ دەرکەناری ستوونییە ئەگەر لانیکەم یەکێک لە ئامانجی لای چەپ یان ڕاست ببێتە $\pm\infty$. لە نەخشەی ڕێژەییدا دوای کورتکردنەوە، ڕەگەکانی ژێرە دەبنە دەرکەناری ستوونی.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'شیتەڵکردن و لابردنی کۆلکەی هاوبەش',
            explanationKu:
                'هەرگیز پێش کورتکردنەوە بڕیار مەدە! سەرە و ژێرە شیتەڵ بکە و هەر کۆلکەیەک ببڕدرێت تەنها کەلێنە (دەرکەنار نییە).',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: r'تاقیکردنەوەی نیشانە بۆ $\frac{k}{0^\pm}$',
            explanationKu:
                r'ژمارەیەکی زۆر نزیک لە $c$ (بۆ نموونە $c+0.01$ بۆ ڕاست و $c-0.01$ بۆ چەپ) دابنێ و نیشانەی سەرە دابەشی نیشانەی ژێرە بکە.',
            formulaLatex: r'\frac{+}{0^+}=+\infty \;\;|\;\; \frac{+}{0^-}=-\infty \;\;|\;\; \frac{-}{0^-}=+\infty',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'مەرجی دەرکەناری ستوونی بۆ نەخشەی ڕێژەیی',
            latex: r'f(x)=\frac{p(x)}{q(x)}:\; q(c)=0 \;\text{ و }\; p(c)\neq 0 \implies x=c \text{ دەرکەناری ستوونییە}',
            noteKu: 'ئەگەر هەردووکیان سفر بن، دەبێت کورت بکرێتەوە پاشان بپشکنرێت.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'دەرکەناری ستوونی نەخشە سێگۆشەییەکان',
            latex: r'\tan(ax): x=\frac{\pi}{2a}+\frac{n\pi}{a} \quad|\quad \frac{1}{\sin(ax)}: x=\frac{n\pi}{a}',
            noteKu: r'ژێرەی $\tan$ دەکاتە $\cos$ و ژێرەی $\cot$ دەکاتە $\sin$.',
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'کورتبڕی توانی جووت لە ژێرەدا',
            bodyKu:
                r'لە $\frac{k}{(x-c)^2}$ دا ژێرە هەردەم موجەبە ($0^+$)، بۆیە ئەگەر $k>0$ هەردوولا $+\infty$ـن و ئەگەر $k<0$ هەردوولا $-\infty$ـن.',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: 'تەڵەی ڕاست/هەڵە: هەموو ڕێژەییەک دەرکەناری هەیە؟',
            bodyKu:
                r'نەخێر! نەخشەی $\frac{1}{x^2+1}$ ژێرەکەی قەت سفر نابێت، و نەخشەی $\frac{x^2-9}{x-3}$ کۆلکەکەی کورت دەبێتەوە، هیچ کامیان دەرکەناری ستوونییان نییە!',
          ),
        ],
        diagramIds: ['ch2_limit_anatomy'],
        animationIds: [],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'دەرکەناری ستوونی بۆ نەخشەی $f(x)=\frac{x^2-4}{x^2-5x+6}$ بدۆزەوە.',
            hintKu: 'سەرە و ژێرە شیتەڵ بکە و کۆلکە هاوبەشەکە لاببە.',
            answerLatex: r'x = 3',
            solutionStepsKu: [
              r'$f(x) = \frac{(x-2)(x+2)}{(x-2)(x-3)} = \frac{x+2}{x-3}$ کاتێک $x \neq 2$.',
              r'لە $x=2$ تەنها کەلێن (پچڕانی لابراو) هەیە. تەنها $x=3$ دەرکەناری ستوونییە.',
            ],
          ),
        ],
      ),
    ],
  ),

  // =========================================================================
  // CHAPTER 3
  // =========================================================================
  MathChapter(
    id: 3,
    numberKu: 'بەشی ٣',
    titleKu: 'داتاشراو',
    titleEn: 'Derivative',
    subtitleKu: 'پێناسەی داتاشراو، ڕێساکانی داتاشراو، زنجیرەیی، خۆبەخۆ، داتاشراوە بەرزەکان، لوپیتاڵ و تێکڕای گۆڕان',
    wizariWeightPercent: 21,
    typicalQuestionRange: '١٠ – ١١ پرسیار',
    accentColor: AppTheme.chapterColors[2],
    icon: Icons.trending_up_rounded,
    keyInfographicId: 'info_ch34_derivative_guide',
    examAdviceKu:
        'گەورەترین بەشە لە تاقیکردنەوەی وزاری (زیاتر لە ٢٠ نمرە)! پێش داتاشراوکردن هەردەم سادەکردنەوەی جەبری یان لۆگاریتمی بکە، ڕێسای زنجیرەیی تەواو مەشق بکە، و سەلمێنراوی لوپیتاڵ لە بیر مەکە!',
    lessons: [
      const MathLesson(
        id: '3-1',
        chapterId: 3,
        code: '٣-١',
        titleKu: 'داتاشراوە و بابەتی لێکەوت',
        titleEn: 'Derivative and the Tangent Problem',
        summaryKu:
            'پێناسەی داتاشراو بە ئامانج، هاوکێشەی هێڵی لێکەوت و هێڵی ستوون لەسەر لێکەوت، لێکەوتی ئاسۆیی و ستوونی، و پەیوەندی نێوان توانای داتاشراو و بەردەوامی.',
        objectivesKu: [
          'ناسینەوە و بەکارهێنانی هەردوو شێوەکەی پێناسەی داتاشراو بە ئامانج.',
          'نووسینی هاوکێشەی لێکەوت (Tangent) و ستوون لەسەر لێکەوت (Normal).',
          'دیاریکردنی خاڵەکانی نەبوونی توانای داتاشراو (گۆشە، نووک، لێکەوتی ستوونی، پچڕان).',
        ],
        keyConceptKu:
            r"ئەگەر نەخشەیەک لە $x=c$ توانای داتاشراوی هەبێت ئەوا بێگومان لەوێ بەردەوامە؛ بەڵام پێچەوانەکەی هەڵەیە! نەخشەی پەلدار لە $c$ توانای داتاشراوی هەیە تەنها کاتێک بەردەوام بێت و $f'_-(c) = f'_+(c)$.",
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: r'دۆزینەوەی لاری لێکەوت لە خاڵی $(x_1, y_1)$',
            explanationKu:
                r"داتاشراوی نەخشەکە $f'(x)$ بدۆزەوە و بەهای $x_1$ دابنێ بۆ دەستکەوتنی لاری $m = f'(x_1)$.",
            formulaLatex: r'm_{\text{tan}} = f^\prime(x_1) \quad|\quad m_{\text{normal}} = -\frac{1}{f^\prime(x_1)}',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'دۆزینەوەی خاڵی لێکەوتی ئاسۆیی',
            explanationKu:
                r"داتاشراوی یەکەم یەکسان بکە بە سفر $f'(x)=0$ و دڵنیابە هەر ڕەگێک لە بواری نەخشەکەدایە.",
            formulaLatex: r'f^\prime(x) = 0 \implies \text{لێکەوتی ئاسۆیی}',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'دوو شێوەکەی پێناسەی داتاشراو بە ئامانج',
            latex: r"f'(x)=\lim_{\Delta x\to 0}\frac{f(x+\Delta x)-f(x)}{\Delta x} \quad|\quad f'(c)=\lim_{x\to c}\frac{f(x)-f(c)}{x-c}",
            noteKu: r"لە وزاری ئەم ئامانجانە دەدرێن و باشترین ڕێگا ناسینەوەی $f(x)$ و وەرگرتنی $f'(c)$ـە بە خێرایی!",
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'هاوکێشەی لێکەوت و ستوون لەسەر لێکەوت',
            latex: r"y - y_1 = f'(x_1)(x - x_1) \quad|\quad y - y_1 = -\frac{1}{f'(x_1)}(x - x_1)",
            noteKu: r"بۆ لێکەوتی ستوونی $f'(x_1)$ پێناسەنەکراوە و هاوکێشەکە $x = x_1$ ـە.",
            isWizariFavorite: true,
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'قەدبڕی توانی کەرتی لە x = 0',
            bodyKu:
                r"بۆ $f(x)=x^p$ ($p>0$): ئەگەر $p < 1$ (وەک $x^{1/3}$ و $x^{2/3}$) لە $x=0$ داتاشراوی نییە؛ بەڵام ئەگەر $p \ge 1$ (وەک $x^{4/3}$) لە $x=0$ توانای داتاشراوی هەیە و $f'(0)=0$!",
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: r"تەڵەی تەنها پشکنینی $f'_-(c)=f'_+(c)$ بێ بەردەوامی!",
            bodyKu:
                'لە نەخشەی پەلداردا سەرەتا مەرجی **بەردەوامی** بپشکنە! ئەگەر بەردەوام نەبێت هەرگیز توانای داتاشراوی نییە تەنانەت ئەگەر داتاشراوی هەردوو لقەکەش یەکسان بن!',
          ),
        ],
        diagramIds: ['ch3_tangent_secant', 'ch3_non_diff'],
        animationIds: ['anim_ch3_derivative'],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'بەهای $\lim_{\Delta x\to 0}\frac{(3+\Delta x)^2 - 9}{\Delta x}$ بدۆزەوە بەبێ کردنەوەی کەوانە.',
            hintKu: r'ئەمە پێناسەی داتاشراوی $f(x)=x^2$ـە لە $x=3$.',
            answerLatex: r"f'(3) = 6",
            solutionStepsKu: [
              r'نەخشەکە $f(x) = x^2$ و خاڵەکە $c = 3$ـە (چونکە $3^2 = 9$).',
              r"$f'(x) = 2x \implies f'(3) = 2(3) = 6$.",
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '3-2',
        chapterId: 3,
        code: '٣-٢',
        titleKu: 'ڕێساکانی داتاشراو',
        titleEn: 'Differentiation Rules',
        summaryKu:
            r'تەواوی خشتەی داتاشراوە بنەڕەتییەکان (ڕادەدار، سێگۆشەیی، $e^x$، $\ln x$، $a^x$)، ڕێساکانی لێکدان و دابەشکردن، و ڕێسای زنجیرەیی بۆ نەخشەی ئاوێتە.',
        objectivesKu: [
          r'داتاشراوکردنی هەموو نەخشە بنەڕەتییەکان بە پڕۆگرامی فەرمی ($\frac{1}{\cos^2 x}$ بۆ $\tan x$).',
          'بەکارهێنانی ڕێسای لێکدان (Product)، دابەشکردن (Quotient)، و زنجیرەیی (Chain Rule).',
          'سادەکردنەوەی جەبری و لۆگاریتمی پێش داتاشراوکردن بۆ خێراکردنی شیکار.',
        ],
        keyConceptKu:
            r'لە کتێبی فەرمی پۆلی ١٢ دا هێمای $\sec^2 x$ بەکار نایەت، بەڵکو داتاشراوی $\tan x$ بە شێوەی $\frac{1}{\cos^2 x} = 1 + \tan^2 x$ دەنووسرێت.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'پێش داتاشراوکردن: سادە بکەرەوە!',
            explanationKu:
                r'ژێرەی یەکڕادەیی دابەش بکە، ڕەگەکان بکە توان، و بۆ لۆگاریتمی لێکدان/کەرت تایبەتمەندی $\ln(ab)=\ln a+\ln b$ بەکاربهێنە.',
            formulaLatex: r'\ln(x^2\sqrt{x+1}) = 2\ln x + \frac{1}{2}\ln(x+1)',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'ڕێسای زنجیرەیی (لە دەرەوە بەرەو ناوەوە)',
            explanationKu:
                r'داتاشراوی نەخشەی دەرەوە وەربگرە و جارانی داتاشراوی ناوەوەی بکە. بۆ $\cos^2(x^3+x^2)$ سێ چین هەیە: توان ← سێگۆشەیی ← ناو گۆشە!',
            formulaLatex: r"[f(g(x))]' = f'(g(x)) \cdot g'(x)",
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'ڕێسای توان، ڕەگ، لێکدان و دابەشکردن',
            latex: r"(x^n)'=nx^{n-1} \;\;|\;\; (\sqrt{u})'=\frac{u'}{2\sqrt{u}} \;\;|\;\; (fg)'=f'g+fg' \;\;|\;\; \left(\frac{f}{g}\right)'=\frac{gf'-fg'}{g^2}",
            noteKu: 'هەمیشە لە ڕێسای دابەشکردندا لە ژێرە (g) دەست پێ بکە تا هێمای ناوەڕاست تێک نەچێت.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'داتاشراوی سێگۆشەیی (بە شێوەی فەرمی کتێب)',
            latex: r"(\sin u)'=u'\cos u \;\;|\;\; (\cos u)'=-u'\sin u \;\;|\;\; (\tan u)'=\frac{u'}{\cos^2 u}=u'(1+\tan^2 u)",
            noteKu: r'ئاگاداری نیشانەی سالبی داتاشراوی $\cos u$ بە!',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'داتاشراوی توانی و لۆگاریتمی سروشتی',
            latex: r"(e^u)'=u'e^u \;\;|\;\; (\ln u)'=\frac{u'}{u} \;\;|\;\; (a^u)'=a^u(\ln a)\,u'",
            noteKu: r'یاسای $a^u$ لە ئامادەکاری کتێب (پ٢٠ ل١١٥: $y=2^{1-x}$) هاتووەتەوە!',
            isWizariFavorite: true,
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: r'هاوسەنگی خێرا لەگەڵ $e$ و $\ln$',
            bodyKu:
                r'هەرکات $e^{\ln u}$ت بینی یەکسەر بیکە بە $u$ پێش داتاشراوکردن! بۆ نموونە $e^{\ln x^2} = x^2$.',
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: 'تەڵەی کەوانە لە کەرتی تواندا',
            bodyKu:
                r'$\frac{5}{2x^3} = \frac{5}{2}x^{-3}$ بەڵام $\frac{5}{(2x)^3} = \frac{5}{8}x^{-3}$! سەرەتا کەوانە بکەرەوە ئینجا داتاشراو وەربگرە.',
          ),
          TipItem(
            titleKu: r'لەبیرکردنی $\ln a$ لە داتاشراوی $2^{1-x}$',
            bodyKu:
                r'داتاشراوی $2^{1-x}$ بریتییە لە $-2^{1-x}\ln 2$، نەک $-2^{1-x}$!',
          ),
        ],
        diagramIds: [],
        animationIds: [],
        infographicIds: ['info_ch5_deriv_integral_mirror'],
        checkpoints: [
          CheckpointItem(
            questionKu: r'داتاشراوی نەخشەی $y = 2^{1-x}$ لە $x=2$ بدۆزەوە.',
            hintKu: r"ڕێسای $(a^u)' = a^u (\ln a) u'$ بەکاربهێنە.",
            answerLatex: r'-\frac{\ln 2}{2}',
            solutionStepsKu: [
              r"$y' = 2^{1-x}(\ln 2)(1-x)' = -2^{1-x}\ln 2$.",
              r"$y'(2) = -2^{1-2}\ln 2 = -2^{-1}\ln 2 = -\frac{\ln 2}{2}$.",
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '3-3',
        chapterId: 3,
        code: '٣-٣',
        titleKu: 'داتاشراوی خۆبەخۆ، داتاشراوە بەرزەکان و لوپیتاڵ',
        titleEn: "Implicit Differentiation, Higher Derivatives & L'Hôpital",
        summaryKu:
            r'داتاشراوکردنی هاوکێشەی خۆبەخۆ (بە چوار هەنگاو)، دۆزینەوەی داتاشراوی دووەم و سێیەم و پلە بەرزەکان، و بەکارهێنانی سەلمێنراوی لوپیتاڵ بۆ باری نادیاری $\frac{0}{0}$ و $\frac{\infty}{\infty}$.',
        objectivesKu: [
          r'دۆزینەوەی $\frac{dy}{dx}$ بۆ هاوکێشە خۆبەخۆکانی وەک $x^2-xy+y^2=1$.',
          r'هەژمارکردنی داتاشراوی دووەم، سێیەم و $n$ـەم.',
          'بەکارهێنانی سەلمێنراوی لوپیتاڵ بە دروستی لە باری نادیاردا.',
        ],
        keyConceptKu:
            r"لە داتاشراوی خۆبەخۆدا هەرکات داتاشراوی ڕادەیەکی $y$ وەردەگریت، پێویستە بەپێی ڕێسای زنجیرەیی جارانی $y'$ (واتە $\frac{dy}{dx}$)ی بکەیت.",
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'چوار هەنگاوەکەی داتاشراوی خۆبەخۆ',
            explanationKu:
                r"(١) هەردوولا بەپێی $x$ داتاشراو بکە، (٢) ڕادەکانی $y'$ لە لایەک کۆبکەرەوە، (٣) $y'$ وەک هۆکاری هاوبەش دەربهێنە، (٤) دابەشی ناو کەوانەکە بکە.",
            formulaLatex: r"\frac{d}{dx}[g(y)] = g'(y)\cdot y'",
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: 'بەکارهێنانی سەلمێنراوی لوپیتاڵ',
            explanationKu:
                r'سەرەتا پشتڕاستی بکەرەوە کە جێگرتنەوە دەبێتە $\frac{0}{0}$ یان $\frac{\infty}{\infty}$؛ پاشان داتاشراوی سەرە و ژێرە **بە جیا** وەربگرە (بە ڕێسای دابەشکردن نا!).',
            formulaLatex: r"\lim_{x\to c}\frac{f(x)}{g(x)} = \lim_{x\to c}\frac{f'(x)}{g'(x)}",
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'سەلمێنراوی لوپیتاڵ (وانەی ٣-٣)',
            latex: r"\lim_{x\to c}\frac{f(x)}{g(x)} \stackrel{\frac{0}{0}\text{ یان }\frac{\infty}{\infty}}{=} \lim_{x\to c}\frac{f'(x)}{g'(x)}",
            noteKu: r'بۆ $0\cdot\infty$ (وەک $x e^{-x^2}$) سەرەتا بیکە کەرت $\frac{x}{e^{x^2}}$ ئینجا لوپیتاڵ بەکاربهێنە.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'داتاشراوی دووەمی لێکدانی دوو نەخشە',
            latex: r"(fg)'' = f g'' + 2f'g' + f''g",
            noteKu: r"پرسیارێکی بەناوبانگی وزارییە بۆ هەژمارکردنی خێرای $(fg)''(c)$.",
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'خێراترین ڕێگا بۆ لاری خۆبەخۆ لە خاڵێکدا',
            bodyKu:
                r"ئەگەر پرسیار تەنها لاری ژمارەیی لە خاڵی $(x_1, y_1)$ ویست، ڕاستەوخۆ دوای هەنگاوی یەکەم ژمارەکان دابنێ و بۆ $y'$ شیکاری بکە — کاتێکی زۆر دەگەڕێنیتەوە!",
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: 'تەڵەی هێمای سالبی -(xy)\'',
            bodyKu:
                r"لە $x^2 - xy + y^2 = 1$ دا داتاشراوی $-xy$ بریتییە لە $-(xy' + y) = -xy' - y$! زۆربەی قوتابیان هێمای سالبەکە بۆ $y$ لەبیر دەکەن.",
          ),
          TipItem(
            titleKu: 'تەڵەی لوپیتاڵ کاتێک باری نادیار نییە',
            bodyKu:
                r'هەرگیز لوپیتاڵ لەسەر کەرتێک بەکارمەهێنە کە جێگرتنەوەکەی $\frac{0}{0}$ یان $\frac{\infty}{\infty}$ نەبێت، وە هەرگیز ڕێسای دابەشکردن بەکارمەهێنە!',
          ),
        ],
        diagramIds: [],
        animationIds: [],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'بە سەلمێنراوی لوپیتاڵ ئەنجامی $\lim_{x\to +\infty}\frac{\ln(x^4)}{x^3}$ بدۆزەوە.',
            hintKu: r'$\ln(x^4) = 4\ln x$، باری $\frac{\infty}{\infty}$ـە.',
            answerLatex: r'0',
            solutionStepsKu: [
              r'$\lim_{x\to +\infty}\frac{4\ln x}{x^3} \stackrel{\text{L.H}}{=} \lim_{x\to +\infty}\frac{4/x}{3x^2} = \lim_{x\to +\infty}\frac{4}{3x^3} = 0$.',
            ],
          ),
        ],
      ),
      const MathLesson(
        id: '3-4',
        chapterId: 3,
        code: '٣-٤',
        titleKu: 'تێکڕای گۆڕانەکان',
        titleEn: 'Rates of Change',
        summaryKu:
            'خێرایی ناوەند و ساتەوەختی، بڕی خێرایی، تاودان، جووڵەی ستوونی لە ژێر کێشکردنی زەوی (بە مەتر و بە پێ)، و تێکڕا گۆڕانە پەیوەستدارەکان (Related Rates).',
        objectivesKu: [
          r"دۆزینەوەی خێرایی $v(t)=s'(t)$ و تاودان $a(t)=v'(t)=s''(t)$ و ئەوپەڕی بەرزی.",
          r'بەکارهێنانی یاسای جووڵەی ستوونی بە مەتر ($-4.9t^2$) و بە پێ ($-16t^2$).',
          'شیکارکردنی پرسیارەکانی تێکڕای گۆڕانی پەیوەندیدار (سێگۆشە، شەشپاڵوو، بازنە، چەماوە).',
        ],
        keyConceptKu:
            r'هەر بڕێک زیاد بکات تێکڕای گۆڕانەکەی موجەبە ($>0$) و هەر بڕێک کەم بکات تێکڕای گۆڕانەکەی سالبە ($<0$). لە بەرزترین خاڵدا هەمیشە خێرایی $v(t)=0$ـە.',
        steps: [
          SolutionStepBox(
            stepNumber: 1,
            titleKu: 'نووسینی پەیوەندی نێوان گۆڕاوەکان',
            explanationKu:
                r'وێنەکە بکێشە و هاوکێشە ئەندازەییەکە بنووسە ($x^2+y^2=L^2$ یان $V=x^3$ یان $A=LW$). ژمارە گۆڕاوەکان پێش داتاشراو دامەنێ!',
          ),
          SolutionStepBox(
            stepNumber: 2,
            titleKu: r'داتاشراوی خۆبەخۆ بەپێی کات $t$',
            explanationKu:
                r'هەموو گۆڕاوێک بەپێی کات $t$ داتاشراو بکە، پاشان بەها ساتەوەختییەکان دابنێ.',
            formulaLatex: r'V=x^3 \implies \frac{dV}{dt}=3x^2\frac{dx}{dt}',
          ),
        ],
        formulas: [
          FormulaItem(
            titleKu: 'لادان، خێرایی، بڕی خێرایی، و تاودان',
            latex: r"v(t)=s'(t) \;\;|\;\; \text{Speed}=|v(t)| \;\;|\;\; a(t)=v'(t)=s''(t)",
            noteKu: r'$v>0$: بەرەو ڕاست/سەرەوە؛ $v<0$: بەرەو چەپ/خوارەوە؛ $v=0$: وەستان یان بەرزترین خاڵ.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'جووڵەی ستوونی لە ژێر کێشکردنی زەوی',
            latex: r's(t) = -\frac{1}{2}gt^2 + v_0 t + s_0 \quad (g=9.8\,\text{m/s}^2 \text{ یان } 32\,\text{ft/s}^2)',
            noteKu: r'بە مەتر: $-4.9t^2+v_0 t+s_0$؛ بە پێ: $-16t^2+v_0 t+s_0$.',
            isWizariFavorite: true,
          ),
          FormulaItem(
            titleKu: 'پەیوەندییە سەرەکییەکانی تێکڕا پەیوەستدارەکان',
            latex: r'x^2+h^2=s^2 \;\;|\;\; V_{\text{شەشپاڵوو}}=x^3,\; S=6x^2 \;\;|\;\; V_{\text{گۆ}}=\frac{4}{3}\pi r^3',
            noteKu: r'قەدبڕی شەشپاڵوو: $\frac{dV/dt}{dS/dt} = \frac{x}{4}$ یەکسەر درێژی لای $x$ دەدۆزێتەوە!',
          ),
        ],
        goldenTips: [
          TipItem(
            titleKu: 'دۆزینەوەی ئەوپەڕی بەرزی بە دوو هەنگاو',
            bodyKu:
                r"(١) $v(t)=s'(t)=0$ شیکار بکە بۆ کاتی $t$، (٢) کاتەکە بخەرەوە ناو $s(t)$! هەرگیز $t$ وەک وەڵامی کۆتایی هەڵمەبژێرە کاتێک پرسیار داوای بەرزی دەکات.",
          ),
        ],
        commonTraps: [
          TipItem(
            titleKu: 'تەڵەی دانانی ژمارە گۆڕاوەکان پێش داتاشراو',
            bodyKu:
                r'ئەگەر دووری فڕۆکە لە ڕادار لە ساتێکدا $s=10\text{ km}$ بێت، هەرگیز پێش داتاشراو دامەنێ! تەنها بڕە نەگۆڕەکان (وەک بەرزی $h=6\text{ km}$) پێش داتاشراو دادەنرێن.',
          ),
        ],
        diagramIds: ['ch3_related_rates'],
        animationIds: [],
        infographicIds: [],
        checkpoints: [
          CheckpointItem(
            questionKu: r'قەبارەی شەشپاڵوویەک بە $36\text{ cm}^3/\text{min}$ و ڕووبەری ڕووەکەی بە $18\text{ cm}^2/\text{min}$ زیاد دەکات. درێژی لای شەشپاڵوویەکە چەندە؟',
            hintKu: r'هاوکێشەی $\frac{dV}{dt}=3x^2\frac{dx}{dt}$ دابەشی $\frac{dS}{dt}=12x\frac{dx}{dt}$ بکە.',
            answerLatex: r'x = 8\text{ cm}',
            solutionStepsKu: [
              r'$\frac{dV/dt}{dS/dt} = \frac{3x^2\,dx/dt}{12x\,dx/dt} = \frac{x}{4}$.',
              r'$\frac{36}{18} = \frac{x}{4} \implies 2 = \frac{x}{4} \implies x = 8\text{ cm}$.',
            ],
          ),
        ],
      ),
    ],
  ),
];
