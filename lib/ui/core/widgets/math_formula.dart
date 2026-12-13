import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Renders Kurdish Sorani RTL text seamlessly mixed with inline `$...$`
/// and block `$$...$$` mathematical formulas rendered left-to-right.
class RichMathText extends StatelessWidget {
  const RichMathText(
    this.text, {
    super.key,
    this.style,
    this.mathFontSize,
    this.mathColor,
    this.textAlign = TextAlign.start,
    this.maxLines,
    this.overflow,
  });

  final String text;
  final TextStyle? style;
  final double? mathFontSize;
  final Color? mathColor;
  final TextAlign textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final baseStyle = style ??
        Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontFamily: 'NotoKufi',
              height: 1.75,
            ) ??
        const TextStyle(fontFamily: 'NotoKufi', fontSize: 15, height: 1.75);
    final effectiveMathSize = mathFontSize ?? ((baseStyle.fontSize ?? 15) + 1.5);
    final effectiveMathColor = mathColor ?? baseStyle.color;

    // Check if there are display math blocks $$...$$
    if (text.contains(r'$$')) {
      final segments = _splitDisplayMath(text);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final seg in segments)
            if (seg.isDisplay)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Center(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: MathFormula(
                      seg.content,
                      fontSize: effectiveMathSize + 3,
                      color: effectiveMathColor,
                    ),
                  ),
                ),
              )
            else if (seg.content.trim().isNotEmpty)
              _buildInlineText(
                seg.content.trim(),
                baseStyle,
                effectiveMathSize,
                effectiveMathColor,
              ),
        ],
      );
    }

    return _buildInlineText(
      text,
      baseStyle,
      effectiveMathSize,
      effectiveMathColor,
    );
  }

  Widget _buildInlineText(
    String input,
    TextStyle baseStyle,
    double mSize,
    Color? mColor,
  ) {
    final spans = <InlineSpan>[];
    final reg = RegExp(r'\$([^\$]+)\$');
    int lastEnd = 0;

    for (final match in reg.allMatches(input)) {
      if (match.start > lastEnd) {
        spans.add(TextSpan(text: input.substring(lastEnd, match.start)));
      }
      final latex = match.group(1) ?? '';
      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: MathFormula(
              latex,
              fontSize: mSize,
              color: mColor,
              inline: true,
            ),
          ),
        ),
      );
      lastEnd = match.end;
    }

    if (lastEnd < input.length) {
      spans.add(TextSpan(text: input.substring(lastEnd)));
    }

    return Text.rich(
      TextSpan(style: baseStyle, children: spans),
      textDirection: TextDirection.rtl,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow ?? TextOverflow.clip,
    );
  }

  List<_Segment> _splitDisplayMath(String input) {
    final result = <_Segment>[];
    final reg = RegExp(r'\$\$([\s\S]*?)\$\$');
    int last = 0;
    for (final m in reg.allMatches(input)) {
      if (m.start > last) {
        result.add(_Segment(input.substring(last, m.start), false));
      }
      result.add(_Segment((m.group(1) ?? '').trim(), true));
      last = m.end;
    }
    if (last < input.length) {
      result.add(_Segment(input.substring(last), false));
    }
    return result;
  }
}

class _Segment {
  const _Segment(this.content, this.isDisplay);
  final String content;
  final bool isDisplay;
}

/// Pure-Flutter offline LaTeX / mathematical formula renderer.
/// Always forces LTR directionality so expressions render identically in RTL Kurdish UI.
class MathFormula extends StatelessWidget {
  const MathFormula(
    this.latex, {
    super.key,
    this.fontSize = 18,
    this.color,
    this.inline = false,
  });

  final String latex;
  final double fontSize;
  final Color? color;
  final bool inline;

  @override
  Widget build(BuildContext context) {
    final resolvedColor =
        color ?? Theme.of(context).colorScheme.onSurface;
    final nodes = _MathParser(latex.trim()).parseAll();
    return Directionality(
      textDirection: TextDirection.ltr,
      child: _buildRow(nodes, fontSize, resolvedColor, inline),
    );
  }
}

/// Framed display card for prominent textbook equations.
class FormulaDisplayBox extends StatelessWidget {
  const FormulaDisplayBox({
    super.key,
    required this.latex,
    this.titleKu,
    this.accentColor,
    this.fontSize = 20,
  });

  final String latex;
  final String? titleKu;
  final Color? accentColor;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final accent = accentColor ?? cs.primary;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isDark
            ? accent.withValues(alpha: 0.10)
            : accent.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accent.withValues(alpha: 0.35), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (titleKu != null) ...[
            Text(
              titleKu!,
              style: TextStyle(
                fontFamily: 'NotoKufi',
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: accent,
              ),
            ),
            const SizedBox(height: 8),
          ],
          Center(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
                child: MathFormula(
                  latex,
                  fontSize: fontSize,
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

// =============================================================================
// AST Nodes & Recursive Descent LaTeX Parser
// =============================================================================

sealed class _MathNode {
  const _MathNode();
}

class _TextNode extends _MathNode {
  const _TextNode(this.text, {this.isVariable = false, this.isOperator = false, this.isKurdish = false, this.isBold = false});
  final String text;
  final bool isVariable;
  final bool isOperator;
  final bool isKurdish;
  final bool isBold;
}

class _GroupNode extends _MathNode {
  const _GroupNode(this.children);
  final List<_MathNode> children;
}

class _FracNode extends _MathNode {
  const _FracNode(this.numNodes, this.denNodes);
  final List<_MathNode> numNodes;
  final List<_MathNode> denNodes;
}

class _SqrtNode extends _MathNode {
  const _SqrtNode(this.body, {this.index});
  final List<_MathNode> body;
  final List<_MathNode>? index;
}

class _ScriptNode extends _MathNode {
  const _ScriptNode(this.base, {this.sup, this.sub});
  final _MathNode base;
  final List<_MathNode>? sup;
  final List<_MathNode>? sub;
}

class _BigOpNode extends _MathNode {
  const _BigOpNode(this.op, {this.lower, this.upper});
  final String op; // 'lim', 'int', 'sum'
  final List<_MathNode>? lower;
  final List<_MathNode>? upper;
}

class _DelimNode extends _MathNode {
  const _DelimNode(this.left, this.right, this.body);
  final String left;
  final String right;
  final List<_MathNode> body;
}

class _CasesNode extends _MathNode {
  const _CasesNode(this.rows);
  final List<List<List<_MathNode>>> rows;
}

class _OverlineNode extends _MathNode {
  const _OverlineNode(this.body, {this.isVector = false});
  final List<_MathNode> body;
  final bool isVector;
}

class _MathParser {
  _MathParser(this.src);
  final String src;
  int _pos = 0;

  bool get _eof => _pos >= src.length;
  String get _peek => _eof ? '' : src[_pos];

  void _skipSpaces() {
    while (!_eof && src[_pos] == ' ') {
      _pos++;
    }
  }

  List<_MathNode> parseAll({String? stopToken, String? stopEndEnv}) {
    final nodes = <_MathNode>[];
    while (!_eof) {
      _skipSpaces();
      if (_eof) break;
      if (stopToken != null && src.startsWith(stopToken, _pos)) {
        break;
      }
      if (stopEndEnv != null && src.startsWith(stopEndEnv, _pos)) {
        break;
      }
      if (_peek == '}' || _peek == '&') {
        break;
      }
      if (src.startsWith(r'\\', _pos)) {
        break;
      }
      final node = _parseAtomWithScripts();
      if (node != null) {
        nodes.add(node);
      }
    }
    return nodes;
  }

  _MathNode? _parseAtomWithScripts() {
    final atom = _parseAtom();
    if (atom == null) return null;

    // Special handling for \lim, \int, \sum attached scripts
    if (atom is _BigOpNode) {
      List<_MathNode>? lower = atom.lower;
      List<_MathNode>? upper = atom.upper;
      while (true) {
        _skipSpaces();
        if (!_eof && _peek == '_') {
          _pos++;
          lower = _parseScriptArg();
        } else if (!_eof && _peek == '^') {
          _pos++;
          upper = _parseScriptArg();
        } else {
          break;
        }
      }
      return _BigOpNode(atom.op, lower: lower, upper: upper);
    }

    List<_MathNode>? sup;
    List<_MathNode>? sub;
    int primes = 0;

    while (true) {
      _skipSpaces();
      if (!_eof && _peek == "'") {
        primes++;
        _pos++;
      } else if (!_eof && _peek == '^') {
        _pos++;
        sup = _parseScriptArg();
      } else if (!_eof && _peek == '_') {
        _pos++;
        sub = _parseScriptArg();
      } else {
        break;
      }
    }

    if (primes > 0) {
      final primeStr = '′' * primes;
      final primeNode = _TextNode(primeStr);
      sup = sup == null ? [primeNode] : [primeNode, ...sup];
    }

    if (sup != null || sub != null) {
      return _ScriptNode(atom, sup: sup, sub: sub);
    }
    return atom;
  }

  List<_MathNode> _parseScriptArg() {
    _skipSpaces();
    if (_eof) return const [];
    if (_peek == '{') {
      return _parseBraceGroup();
    }
    final single = _parseAtom();
    return single == null ? const [] : [single];
  }

  List<_MathNode> _parseBraceGroup() {
    _skipSpaces();
    if (!_eof && _peek == '{') {
      _pos++;
      final inner = parseAll();
      if (!_eof && _peek == '}') _pos++;
      return inner;
    }
    final single = _parseAtom();
    return single == null ? const [] : [single];
  }

  List<_MathNode>? _parseBracketGroup() {
    _skipSpaces();
    if (!_eof && _peek == '[') {
      _pos++;
      final start = _pos;
      int depth = 1;
      while (!_eof && depth > 0) {
        if (src[_pos] == '[') depth++;
        if (src[_pos] == ']') depth--;
        if (depth > 0) _pos++;
      }
      final sub = src.substring(start, _pos);
      if (!_eof && _peek == ']') _pos++;
      return _MathParser(sub).parseAll();
    }
    return null;
  }

  _MathNode? _parseAtom() {
    _skipSpaces();
    if (_eof) return null;

    final ch = _peek;

    // Brace group
    if (ch == '{') {
      return _GroupNode(_parseBraceGroup());
    }

    // Backslash command
    if (ch == r'\') {
      return _parseCommand();
    }

    // Operators with nice spacing
    if (ch == '+' || ch == '-' || ch == '=' || ch == '<' || ch == '>' || ch == ',') {
      _pos++;
      final sym = ch == '-' ? '−' : ch;
      return _TextNode(sym, isOperator: ch != ',');
    }

    // Numbers
    if (_isDigit(ch) || ch == '.') {
      final start = _pos;
      while (!_eof && (_isDigit(src[_pos]) || src[_pos] == '.')) {
        _pos++;
      }
      return _TextNode(src.substring(start, _pos));
    }

    // Single Latin letter -> italic variable
    if (_isAsciiLetter(ch)) {
      _pos++;
      return _TextNode(ch, isVariable: true);
    }

    // Delimiters / punctuation
    _pos++;
    return _TextNode(ch);
  }

  _MathNode? _parseCommand() {
    _pos++; // skip '\'
    if (_eof) return null;

    // Escaped single symbol commands: \{, \}, \|, \,, \;, \:, \!
    final next = _peek;
    if (!_isAsciiLetter(next)) {
      _pos++;
      return switch (next) {
        '{' => const _TextNode('{'),
        '}' => const _TextNode('}'),
        '|' => const _TextNode('‖'),
        ',' || ';' || ':' || ' ' => const _TextNode(' '),
        '!' => const _TextNode(''),
        _ => _TextNode(next),
      };
    }

    final start = _pos;
    while (!_eof && _isAsciiLetter(src[_pos])) {
      _pos++;
    }
    final cmd = src.substring(start, _pos);

    switch (cmd) {
      case 'frac' || 'dfrac' || 'tfrac':
        final numNodes = _parseBraceGroup();
        final denNodes = _parseBraceGroup();
        return _FracNode(numNodes, denNodes);
      case 'sqrt':
        final idx = _parseBracketGroup();
        final body = _parseBraceGroup();
        return _SqrtNode(body, index: idx);
      case 'lim':
        return const _BigOpNode('lim');
      case 'int':
        return const _BigOpNode('int');
      case 'sum':
        return const _BigOpNode('sum');
      case 'left':
        return _parseLeftRight();
      case 'right':
        // Orphan \right -> skip delimiter
        _readDelimiter();
        return const _TextNode('');
      case 'begin':
        return _parseEnvironment();
      case 'text' || 'mathrm' || 'operatorname':
        final raw = _readRawBraceContent();
        final isKu = _containsArabicKurdish(raw);
        return _TextNode(raw, isKurdish: isKu);
      case 'mathbf' || 'textbf':
        final raw = _readRawBraceContent();
        return _TextNode(raw, isBold: true, isKurdish: _containsArabicKurdish(raw));
      case 'mathbb':
        final raw = _readRawBraceContent();
        return _TextNode(_blackboard(raw), isBold: true);
      case 'overline' || 'bar':
        return _OverlineNode(_parseBraceGroup());
      case 'vec':
        return _OverlineNode(_parseBraceGroup(), isVector: true);
      case 'quad':
        return const _TextNode('   ');
      case 'qquad':
        return const _TextNode('     ');
      case 'sin' || 'cos' || 'tan' || 'cot' || 'sec' || 'csc' || 'ln' || 'log' || 'exp' || 'arcsin' || 'arccos' || 'arctan' || 'max' || 'min':
        return _TextNode(cmd);
      default:
        final sym = _symbols[cmd];
        if (sym != null) {
          final isOp = _spacedOps.contains(cmd);
          return _TextNode(sym, isOperator: isOp);
        }
        return _TextNode(cmd);
    }
  }

  _MathNode _parseLeftRight() {
    final left = _readDelimiter();
    final body = parseAll(stopToken: r'\right');
    String right = '';
    if (src.startsWith(r'\right', _pos)) {
      _pos += 6;
      right = _readDelimiter();
    }
    return _DelimNode(left == '.' ? '' : left, right == '.' ? '' : right, body);
  }

  String _readDelimiter() {
    _skipSpaces();
    if (_eof) return '';
    if (_peek == r'\') {
      _pos++;
      if (_eof) return '';
      if (_peek == '{' || _peek == '}' || _peek == '|') {
        final c = _peek;
        _pos++;
        return c == '|' ? '‖' : c;
      }
      final s = _pos;
      while (!_eof && _isAsciiLetter(src[_pos])) {
        _pos++;
      }
      final name = src.substring(s, _pos);
      return switch (name) {
        'langle' => '⟨',
        'rangle' => '⟩',
        'lfloor' => '⌊',
        'rfloor' => '⌋',
        'lceil' => '⌈',
        'rceil' => '⌉',
        _ => '',
      };
    }
    final c = _peek;
    _pos++;
    return c;
  }

  _MathNode _parseEnvironment() {
    final envName = _readRawBraceContent().trim();
    final endToken = '\\end{$envName}';
    final rows = <List<List<_MathNode>>>[];
    var currentRow = <List<_MathNode>>[];

    while (!_eof && !src.startsWith(endToken, _pos)) {
      final cell = parseAll(stopEndEnv: endToken);
      currentRow.add(cell);
      _skipSpaces();
      if (src.startsWith('&', _pos)) {
        _pos++;
      } else if (src.startsWith(r'\\', _pos)) {
        _pos += 2;
        rows.add(currentRow);
        currentRow = [];
      } else {
        break;
      }
    }
    if (currentRow.isNotEmpty) {
      rows.add(currentRow);
    }
    if (src.startsWith(endToken, _pos)) {
      _pos += endToken.length;
    }
    return _CasesNode(rows);
  }

  String _readRawBraceContent() {
    _skipSpaces();
    if (_eof || _peek != '{') return '';
    _pos++;
    int depth = 1;
    final start = _pos;
    while (!_eof && depth > 0) {
      if (src[_pos] == '{') depth++;
      if (src[_pos] == '}') depth--;
      if (depth > 0) _pos++;
    }
    final content = src.substring(start, _pos);
    if (!_eof && _peek == '}') _pos++;
    return content;
  }

  static String _blackboard(String s) => switch (s) {
        'R' => 'ℝ',
        'Z' => 'ℤ',
        'N' => 'ℕ',
        'Q' => 'ℚ',
        'C' => 'ℂ',
        _ => s,
      };

  static bool _isDigit(String c) {
    final code = c.codeUnitAt(0);
    return code >= 48 && code <= 57;
  }

  static bool _isAsciiLetter(String c) {
    final code = c.codeUnitAt(0);
    return (code >= 65 && code <= 90) || (code >= 97 && code <= 122);
  }

  static bool _containsArabicKurdish(String s) {
    for (final rune in s.runes) {
      if ((rune >= 0x0600 && rune <= 0x06FF) ||
          (rune >= 0x0750 && rune <= 0x077F)) {
        return true;
      }
    }
    return false;
  }

  static const Set<String> _spacedOps = {
    'pm', 'mp', 'times', 'div', 'cdot', 'le', 'leq', 'ge', 'geq',
    'ne', 'neq', 'approx', 'equiv', 'to', 'rightarrow', 'leftarrow',
    'Rightarrow', 'Leftarrow', 'Leftrightarrow', 'iff', 'implies',
    'in', 'notin', 'subset', 'cup', 'cap', 'circ',
  };

  static const Map<String, String> _symbols = {
    'pi': 'π',
    'theta': 'θ',
    'alpha': 'α',
    'beta': 'β',
    'gamma': 'γ',
    'delta': 'δ',
    'Delta': 'Δ',
    'epsilon': 'ε',
    'lambda': 'λ',
    'mu': 'μ',
    'sigma': 'σ',
    'omega': 'ω',
    'phi': 'φ',
    'infty': '∞',
    'pm': '±',
    'mp': '∓',
    'times': '×',
    'div': '÷',
    'cdot': '·',
    'le': '≤',
    'leq': '≤',
    'ge': '≥',
    'geq': '≥',
    'ne': '≠',
    'neq': '≠',
    'approx': '≈',
    'equiv': '≡',
    'to': '→',
    'rightarrow': '→',
    'leftarrow': '←',
    'Rightarrow': '⇒',
    'Leftarrow': '⇐',
    'Leftrightarrow': '⇔',
    'iff': '⇔',
    'implies': '⇒',
    'in': '∈',
    'notin': '∉',
    'subset': '⊂',
    'cup': '∪',
    'cap': '∩',
    'emptyset': '∅',
    'circ': '∘',
    'degree': '°',
    'angle': '∠',
    'perp': '⊥',
    'parallel': '∥',
    'therefore': '∴',
    'because': '∵',
    'dots': '…',
    'cdots': '⋯',
    'ldots': '…',
    'forall': '∀',
    'exists': '∃',
    'partial': '∂',
  };
}

// =============================================================================
// Widget Builder for Parsed Math AST
// =============================================================================

Widget _buildRow(
  List<_MathNode> nodes,
  double fontSize,
  Color color,
  bool inline,
) {
  if (nodes.isEmpty) return const SizedBox.shrink();
  return Row(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      for (final n in nodes) _buildNode(n, fontSize, color, inline),
    ],
  );
}

Widget _buildNode(_MathNode node, double fontSize, Color color, bool inline) {
  switch (node) {
    case _TextNode():
      if (node.text.isEmpty) return const SizedBox.shrink();
      final textWidget = Text(
        node.text,
        textDirection: node.isKurdish ? TextDirection.rtl : TextDirection.ltr,
        style: TextStyle(
          fontFamily: node.isKurdish
              ? 'NotoKufi'
              : (node.isVariable ? 'MathSerif' : 'NotoSans'),
          fontStyle: node.isVariable ? FontStyle.italic : FontStyle.normal,
          fontWeight: node.isBold ? FontWeight.w700 : FontWeight.w500,
          fontSize: node.isKurdish ? fontSize * 0.78 : fontSize,
          color: color,
          height: 1.15,
        ),
      );
      if (node.isOperator) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: fontSize * 0.16),
          child: textWidget,
        );
      }
      return textWidget;

    case _GroupNode():
      return _buildRow(node.children, fontSize, color, inline);

    case _FracNode():
      final childSize = math.max(10.0, fontSize * (inline ? 0.78 : 0.86));
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2.5),
        child: IntrinsicWidth(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 2, left: 3, right: 3),
                child: _buildRow(node.numNodes, childSize, color, true),
              ),
              Container(
                height: math.max(1.2, fontSize * 0.075),
                color: color,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 2, left: 3, right: 3),
                child: _buildRow(node.denNodes, childSize, color, true),
              ),
            ],
          ),
        ),
      );

    case _SqrtNode():
      final indexWidget = node.index != null
          ? Transform.translate(
              offset: Offset(fontSize * 0.18, -fontSize * 0.28),
              child: _buildRow(node.index!, math.max(9.0, fontSize * 0.56), color, true),
            )
          : null;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 1.5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (indexWidget != null) indexWidget,
            CustomPaint(
              painter: _RadicalPainter(color: color, strokeWidth: math.max(1.2, fontSize * 0.075)),
              child: Padding(
                padding: EdgeInsets.only(
                  left: fontSize * 0.62,
                  top: fontSize * 0.16,
                  right: 3,
                  bottom: 1,
                ),
                child: _buildRow(node.body, fontSize * 0.94, color, true),
              ),
            ),
          ],
        ),
      );

    case _ScriptNode():
      final scriptSize = math.max(9.5, fontSize * 0.64);
      final baseWidget = _buildNode(node.base, fontSize, color, inline);
      if (node.sup != null && node.sub != null) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            baseWidget,
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Transform.translate(
                  offset: Offset(0, -fontSize * 0.12),
                  child: _buildRow(node.sup!, scriptSize, color, true),
                ),
                Transform.translate(
                  offset: Offset(0, fontSize * 0.12),
                  child: _buildRow(node.sub!, scriptSize, color, true),
                ),
              ],
            ),
          ],
        );
      }
      if (node.sup != null) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            baseWidget,
            Transform.translate(
              offset: Offset(0.5, -fontSize * 0.24),
              child: _buildRow(node.sup!, scriptSize, color, true),
            ),
          ],
        );
      }
      return Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          baseWidget,
          Transform.translate(
            offset: Offset(0.5, fontSize * 0.18),
            child: _buildRow(node.sub!, scriptSize, color, true),
          ),
        ],
      );

    case _BigOpNode():
      final limitSize = math.max(9.5, fontSize * 0.62);
      if (node.op == 'lim') {
        return Padding(
          padding: const EdgeInsets.only(right: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'lim',
                style: TextStyle(
                  fontFamily: 'NotoSans',
                  fontWeight: FontWeight.w600,
                  fontSize: fontSize,
                  color: color,
                  height: 1.0,
                ),
              ),
              if (node.lower != null)
                Padding(
                  padding: const EdgeInsets.only(top: 1.5),
                  child: _buildRow(node.lower!, limitSize, color, true),
                ),
            ],
          ),
        );
      }
      if (node.op == 'int') {
        final intHeight = fontSize * (inline ? 1.55 : 2.1);
        return Padding(
          padding: const EdgeInsets.only(right: 3),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: fontSize * 0.62,
                height: intHeight,
                child: CustomPaint(
                  painter: _IntegralPainter(color: color),
                ),
              ),
              if (node.upper != null || node.lower != null)
                SizedBox(
                  height: intHeight,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (node.upper != null)
                        _buildRow(node.upper!, limitSize, color, true)
                      else
                        const SizedBox.shrink(),
                      if (node.lower != null)
                        _buildRow(node.lower!, limitSize, color, true)
                      else
                        const SizedBox.shrink(),
                    ],
                  ),
                ),
            ],
          ),
        );
      }
      // sum
      return Padding(
        padding: const EdgeInsets.only(right: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (node.upper != null)
              _buildRow(node.upper!, limitSize, color, true),
            Text(
              '∑',
              style: TextStyle(
                fontFamily: 'NotoSans',
                fontSize: fontSize * 1.35,
                color: color,
                height: 1.0,
              ),
            ),
            if (node.lower != null)
              _buildRow(node.lower!, limitSize, color, true),
          ],
        ),
      );

    case _DelimNode():
      return IntrinsicHeight(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (node.left.isNotEmpty)
              _StretchDelimiter(symbol: node.left, color: color, fontSize: fontSize),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 1.5),
                child: _buildRow(node.body, fontSize, color, inline),
              ),
            ),
            if (node.right.isNotEmpty)
              _StretchDelimiter(symbol: node.right, color: color, fontSize: fontSize),
          ],
        ),
      );

    case _CasesNode():
      return IntrinsicHeight(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: fontSize * 0.65,
              child: CustomPaint(painter: _LeftBracePainter(color: color)),
            ),
            const SizedBox(width: 4),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int r = 0; r < node.rows.length; r++) ...[
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (int c = 0; c < node.rows[r].length; c++) ...[
                        if (c > 0) SizedBox(width: fontSize * 0.7),
                        _buildRow(node.rows[r][c], fontSize * 0.9, color, true),
                      ],
                    ],
                  ),
                  if (r < node.rows.length - 1) const SizedBox(height: 6),
                ],
              ],
            ),
          ],
        ),
      );

    case _OverlineNode():
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (node.isVector)
            Text(
              '→',
              style: TextStyle(fontSize: fontSize * 0.65, color: color, height: 0.7),
            )
          else
            Container(
              height: 1.3,
              width: fontSize * 0.75,
              color: color,
              margin: const EdgeInsets.only(bottom: 1),
            ),
          _buildRow(node.body, fontSize, color, inline),
        ],
      );
  }
}

class _StretchDelimiter extends StatelessWidget {
  const _StretchDelimiter({
    required this.symbol,
    required this.color,
    required this.fontSize,
  });

  final String symbol;
  final Color color;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    if (symbol == '|') {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2.5),
        child: Container(width: math.max(1.3, fontSize * 0.08), color: color),
      );
    }
    if (symbol == '[' || symbol == ']') {
      return SizedBox(
        width: fontSize * 0.36,
        child: CustomPaint(
          painter: _BracketPainter(isLeft: symbol == '[', color: color),
        ),
      );
    }
    if (symbol == '(' || symbol == ')') {
      return SizedBox(
        width: fontSize * 0.38,
        child: CustomPaint(
          painter: _ParenPainter(isLeft: symbol == '(', color: color),
        ),
      );
    }
    if (symbol == '{') {
      return SizedBox(
        width: fontSize * 0.55,
        child: CustomPaint(painter: _LeftBracePainter(color: color)),
      );
    }
    return Center(
      child: Text(
        symbol,
        style: TextStyle(fontFamily: 'NotoSans', fontSize: fontSize * 1.05, color: color),
      ),
    );
  }
}

class _RadicalPainter extends CustomPainter {
  const _RadicalPainter({required this.color, required this.strokeWidth});
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;
    final hookX = math.min(w * 0.22, 11.0);
    final path = Path()
      ..moveTo(0, h * 0.58)
      ..lineTo(hookX * 0.35, h * 0.52)
      ..lineTo(hookX * 0.62, h * 0.94)
      ..lineTo(hookX, 1.5)
      ..lineTo(w, 1.5);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _RadicalPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth;
}

class _IntegralPainter extends CustomPainter {
  const _IntegralPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = math.max(1.6, size.width * 0.14)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(w * 0.85, h * 0.08)
      ..cubicTo(w * 0.55, h * 0.02, w * 0.52, h * 0.22, w * 0.50, h * 0.50)
      ..cubicTo(w * 0.48, h * 0.78, w * 0.45, h * 0.98, w * 0.15, h * 0.92);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _IntegralPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _ParenPainter extends CustomPainter {
  const _ParenPainter({required this.isLeft, required this.color});
  final bool isLeft;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final w = size.width;
    final h = size.height;
    final path = Path();
    if (isLeft) {
      path
        ..moveTo(w * 0.82, 1)
        ..quadraticBezierTo(w * 0.1, h * 0.5, w * 0.82, h - 1);
    } else {
      path
        ..moveTo(w * 0.18, 1)
        ..quadraticBezierTo(w * 0.9, h * 0.5, w * 0.18, h - 1);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ParenPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.isLeft != isLeft;
}

class _BracketPainter extends CustomPainter {
  const _BracketPainter({required this.isLeft, required this.color});
  final bool isLeft;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    final w = size.width;
    final h = size.height;
    final path = Path();
    if (isLeft) {
      path
        ..moveTo(w * 0.85, 1)
        ..lineTo(w * 0.25, 1)
        ..lineTo(w * 0.25, h - 1)
        ..lineTo(w * 0.85, h - 1);
    } else {
      path
        ..moveTo(w * 0.15, 1)
        ..lineTo(w * 0.75, 1)
        ..lineTo(w * 0.75, h - 1)
        ..lineTo(w * 0.15, h - 1);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _BracketPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.isLeft != isLeft;
}

class _LeftBracePainter extends CustomPainter {
  const _LeftBracePainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.45
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(w * 0.85, 2)
      ..cubicTo(w * 0.35, 2, w * 0.55, h * 0.45, w * 0.12, h * 0.5)
      ..cubicTo(w * 0.55, h * 0.55, w * 0.35, h - 2, w * 0.85, h - 2);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _LeftBracePainter oldDelegate) =>
      oldDelegate.color != color;
}
