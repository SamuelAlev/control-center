import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:cc_markdown/parser.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';

/// Clear space between a card's outline and its text.
const double canvasTextPadding = 12;

/// The widest a piece of bare text grows before it wraps.
const double canvasBareTextWrap = 480;

/// The longest text a node lays out. A longer one is shown cut.
const int _maxLaidOutLength = 20000;

/// The box the text of a node shaped [shape] is set in: inside the outline,
/// where the outline leaves room for it.
CanvasRect canvasTextBox(CanvasShape shape, CanvasRect rect) {
  CanvasRect centred(double width, double height) => CanvasRect(
    rect.center.x - width / 2,
    rect.center.y - height / 2,
    width,
    height,
  );
  switch (shape) {
    case CanvasShape.none:
      return rect;
    case CanvasShape.rectangle:
      final pad = math.min(
        canvasTextPadding,
        math.min(rect.width, rect.height) / 4,
      );
      return centred(
        math.max(rect.width - 2 * pad, 1),
        math.max(rect.height - 2 * pad, 1),
      );
    case CanvasShape.ellipse:
      return centred(
        math.max(rect.width / math.sqrt2, 1),
        math.max(rect.height / math.sqrt2, 1),
      );
    case CanvasShape.diamond:
      return centred(math.max(rect.width / 2, 1), math.max(rect.height / 2, 1));
  }
}

/// How tall a node shaped [shape] must be for its text box to be
/// [textHeight] tall: the reverse of [canvasTextBox].
double canvasHeightForText(CanvasShape shape, double textHeight) =>
    switch (shape) {
      CanvasShape.none => textHeight,
      CanvasShape.rectangle => textHeight + 2 * canvasTextPadding,
      CanvasShape.ellipse => textHeight * math.sqrt2,
      CanvasShape.diamond => textHeight * 2,
    };

/// Flutter's alignment for a board text alignment.
// RTL carve-out: a board's text sits where it was physically put.
TextAlign canvasTextAlign(CanvasTextAlign align) => switch (align) {
  CanvasTextAlign.left => TextAlign.left,
  CanvasTextAlign.center => TextAlign.center,
  CanvasTextAlign.right => TextAlign.right,
};

/// Laid-out board text, kept between frames: a board repaints on every
/// pointer move, and its text rarely changes.
class CanvasTextLayouts {
  final _cache =
      <
        (String, TextStyle, double?, double?, TextAlign, bool, int?),
        TextPainter
      >{};

  static const _capacity = 600;

  /// [text], read as Markdown when [markdown] is set, laid out in [style]
  /// between [minWidth] and [maxWidth]. With [maxLines], what does not fit
  /// ends in an ellipsis.
  TextPainter layout(
    String text,
    TextStyle style, {
    double? minWidth,
    double? maxWidth,
    TextAlign align = TextAlign.left,
    bool markdown = true,
    int? maxLines,
  }) {
    final key = (text, style, minWidth, maxWidth, align, markdown, maxLines);
    final hit = _cache.remove(key);
    if (hit != null) {
      // Back in at the young end.
      return _cache[key] = hit;
    }
    final shown = text.length > _maxLaidOutLength
        ? text.substring(0, _maxLaidOutLength)
        : text;
    final painter = TextPainter(
      text: markdown
          ? canvasMarkdownSpan(shown, style)
          : TextSpan(text: shown, style: style),
      textAlign: align,
      // RTL carve-out: see `canvasTextAlign`.
      textDirection: TextDirection.ltr,
      maxLines: maxLines,
      ellipsis: maxLines == null ? null : '…',
    )..layout(minWidth: minWidth ?? 0, maxWidth: maxWidth ?? double.infinity);
    if (_cache.length >= _capacity) {
      for (final old in _cache.keys.take(_capacity ~/ 4).toList()) {
        _cache.remove(old)?.dispose();
      }
    }
    return _cache[key] = painter;
  }

  /// The size [text] takes on one line in [style]: a label's size.
  Size measure(String text, TextStyle style) {
    final painter = layout(text, style, markdown: false);
    return Size(painter.width, painter.height);
  }

  /// Drops every layout.
  void dispose() {
    for (final painter in _cache.values) {
      painter.dispose();
    }
    _cache.clear();
  }
}

const _parser = CcParser();

/// [source] as one span: the Markdown a card's text is written in, set for
/// a painter. Pictures and HTML are shown as their text; nothing is fetched.
TextSpan canvasMarkdownSpan(String source, TextStyle base) {
  if (!_mayBeMarkdown.hasMatch(source)) {
    return TextSpan(text: source, style: base);
  }
  final List<CcBlockNode> blocks;
  try {
    blocks = _parser.parse(source);
  } on Object {
    return TextSpan(text: source, style: base);
  }
  final out = <InlineSpan>[];
  _blocks(blocks, base, out, indent: '');
  return TextSpan(style: base, children: out);
}

// Plain words, the usual case, skip the parser.
final _mayBeMarkdown = RegExp(
  r'[*_`~#>\[\]|<\\]|^\s*([-+]|\d+[.)])\s',
  multiLine: true,
);

void _blocks(
  List<CcBlockNode> blocks,
  TextStyle base,
  List<InlineSpan> out, {
  required String indent,
}) {
  for (final (i, block) in blocks.indexed) {
    if (i > 0) {
      out.add(const TextSpan(text: '\n'));
    }
    if (indent.isNotEmpty) {
      out.add(TextSpan(text: indent));
    }
    _block(block, base, out, indent: indent);
  }
}

void _block(
  CcBlockNode block,
  TextStyle base,
  List<InlineSpan> out, {
  required String indent,
}) {
  final size = base.fontSize ?? 16;
  final code = CcFonts.code(textStyle: base.copyWith(fontSize: size * 0.92));
  switch (block) {
    case CcParagraph(:final children):
      out.addAll(_inlines(children, base));
    case CcHeading(:final level, :final children):
      const scales = [1.6, 1.35, 1.2, 1.1, 1, 1];
      out.addAll(
        _inlines(
          children,
          base.copyWith(
            fontSize: size * scales[(level - 1).clamp(0, 5)],
            fontWeight: FontWeight.w700,
          ),
        ),
      );
    case CcCodeBlock(code: final text):
      out.add(TextSpan(text: text.trimRight(), style: code));
    case CcMermaid(:final source):
      out.add(TextSpan(text: source.trimRight(), style: code));
    case CcBlockquote(:final children):
      _blocks(
        children,
        base.copyWith(fontStyle: FontStyle.italic),
        out,
        indent: '$indent  ',
      );
    case CcList(:final ordered, :final start, :final items):
      for (final (i, item) in items.indexed) {
        if (i > 0) {
          out.add(TextSpan(text: '\n$indent'));
        }
        final mark = switch (item.checked) {
          true => '☑ ',
          false => '☐ ',
          null => ordered ? '${start + i}. ' : '• ',
        };
        out.add(TextSpan(text: mark));
        for (final (j, child) in item.children.indexed) {
          if (j > 0) {
            out.add(TextSpan(text: '\n$indent   '));
          }
          _block(child, base, out, indent: '$indent   ');
        }
      }
    case CcTable(:final header, :final rows):
      for (final (i, row) in [header, ...rows].indexed) {
        if (i > 0) {
          out.add(TextSpan(text: '\n$indent'));
        }
        for (final (j, cell) in row.indexed) {
          if (j > 0) {
            out.add(const TextSpan(text: '  |  '));
          }
          out.addAll(
            _inlines(
              cell.children,
              i == 0 ? base.copyWith(fontWeight: FontWeight.w700) : base,
            ),
          );
        }
      }
    case CcThematicBreak():
      out.add(const TextSpan(text: '———'));
    case CcHtmlBlock(:final raw):
      out.add(TextSpan(text: raw.trimRight(), style: code));
    case CcDetails(:final summary, :final children):
      out.addAll(_inlines(summary, base.copyWith(fontWeight: FontWeight.w700)));
      if (children.isNotEmpty) {
        out.add(TextSpan(text: '\n$indent'));
        _blocks(children, base, out, indent: indent);
      }
    case CcFootnoteDef(:final children):
      _blocks(children, base, out, indent: indent);
    case CcCustomBlock():
      break;
  }
}

List<InlineSpan> _inlines(List<CcInlineNode> nodes, TextStyle style) => [
  for (final node in nodes) _inline(node, style),
];

InlineSpan _inline(CcInlineNode node, TextStyle style) {
  TextSpan group(List<CcInlineNode> children, TextStyle next) =>
      TextSpan(style: next, children: _inlines(children, next));
  return switch (node) {
    CcText(:final text) => TextSpan(text: text, style: style),
    // A line break typed in a card is a line break on the board.
    CcSoftBreak() || CcHardBreak() => const TextSpan(text: '\n'),
    CcEmphasis(:final children) => group(
      children,
      style.copyWith(fontStyle: FontStyle.italic),
    ),
    CcStrong(:final children) => group(
      children,
      style.copyWith(fontWeight: FontWeight.w700),
    ),
    CcStrikethrough(:final children) => group(
      children,
      style.copyWith(decoration: TextDecoration.lineThrough),
    ),
    CcInlineCode(:final code) => TextSpan(
      text: code,
      style: CcFonts.code(
        textStyle: style.copyWith(fontSize: (style.fontSize ?? 16) * 0.92),
      ),
    ),
    CcLink(:final children) => group(
      children,
      style.copyWith(
        decoration: TextDecoration.underline,
        decorationColor: style.color,
      ),
    ),
    CcImage(:final alt) => TextSpan(text: alt, style: style),
    CcFootnoteRef(:final label) => TextSpan(text: '[$label]', style: style),
    CcInlineHtml(:final raw) => TextSpan(text: raw, style: style),
    CcCustomInline() => const TextSpan(),
  };
}
