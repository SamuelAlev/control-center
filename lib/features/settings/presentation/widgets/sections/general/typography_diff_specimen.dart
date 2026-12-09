import 'package:cc_domain/features/pr_review/domain/value_objects/diff_overflow_mode.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/app_fonts.dart';
import 'package:control_center/core/theme/diff_colors.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/typography_font_specimens.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/typography_preview_pane.dart';
import 'package:flutter/widgets.dart';

/// The file the diff specimen pretends to change.
const String kDiffSpecimenPath = 'src/session.ts';

enum _Kind { hunk, context, removed, added }

typedef _Line = ({_Kind kind, int? oldNo, int? newNo, String text});

/// A hunk shaped like a real one: context, a removed line, an added line and
/// one line long enough to show what the line display setting does.
const List<_Line> _lines = [
  (
    kind: _Kind.hunk,
    oldNo: null,
    newNo: null,
    text: '@@ -18,5 +18,5 @@ export async function connect(opts) {',
  ),
  (
    kind: _Kind.context,
    oldNo: 18,
    newNo: 18,
    text: '  const url = resolve(opts.host);',
  ),
  (
    kind: _Kind.removed,
    oldNo: 19,
    newNo: null,
    text: '  if (retries != 0 && url) {',
  ),
  (
    kind: _Kind.added,
    oldNo: null,
    newNo: 19,
    text: '  if (retries >= 1 && url !== null) {',
  ),
  (
    kind: _Kind.context,
    oldNo: 20,
    newNo: 20,
    text:
        '    return open(url).then((session) => session.ready({ timeoutMs: '
        '30_000, retry: true, backoff: exponential(250, 2), onRetry: '
        '(attempt) => log.debug(`retry \${attempt} of \${retries}`) }));',
  ),
  (kind: _Kind.context, oldNo: 21, newNo: 21, text: '  }'),
];

/// Font size and line height of the review diff's code lines.
const double _fontSize = 12;
const double _lineHeight = 1.5;
const double _rowHeight = _fontSize * _lineHeight;
const double _numberWidth = 30;
const double _markerWidth = 18;

/// A few diff lines painted with the review diff's own colours, code font
/// and ligature setting, showing how a long line behaves in [mode].
class DiffSpecimen extends StatelessWidget {
  /// Creates a [DiffSpecimen].
  const DiffSpecimen({
    super.key,
    required this.font,
    required this.ligatures,
    required this.mode,
  });

  /// The code font.
  final FontSelection font;

  /// Whether programming ligatures are on.
  final bool ligatures;

  /// How long lines render.
  final DiffOverflowMode mode;

  @override
  Widget build(BuildContext context) {
    final colors = DiffColors.of(context);
    final dark = diffBrightnessOf(context) == Brightness.dark;
    final t = context.designSystem ?? DesignSystemTokens.light();
    final base = typographySpecimenStyle(
      font,
      TextStyle(
        fontSize: _fontSize,
        height: _lineHeight,
        color: t.textPrimary,
        fontFeatures: AppFonts.codeFontFeatures(ligatures: ligatures),
      ),
      code: true,
    );
    final code = _lines.where((l) => l.kind != _Kind.hunk);
    final highlighted = typographySpecimenLines(
      code.map((l) => l.text).join('\n'),
      languageId: 'typescript',
      dark: dark,
    );
    // A tokenizer that returns fewer lines leaves the rest plain.
    final spans = <List<InlineSpan>>[];
    var next = 0;
    for (final line in _lines) {
      if (line.kind == _Kind.hunk) {
        spans.add([TextSpan(text: line.text)]);
      } else {
        final i = next++;
        spans.add(
          i < highlighted.length && highlighted[i].isNotEmpty
              ? highlighted[i]
              : [TextSpan(text: line.text)],
        );
      }
    }
    final paint = _RowPaint(colors: colors, base: base);
    // RTL carve-out: diffs, their gutters and code stay left to right.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: mode == DiffOverflowMode.wrap
          ? Column(
              key: const ValueKey('diff-specimen-wrap'),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < _lines.length; i++)
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ...paint.gutter(_lines[i]),
                        Expanded(
                          child: paint.code(_lines[i], spans[i], wrap: true),
                        ),
                      ],
                    ),
                  ),
              ],
            )
          // The gutter stays put while the code scrolls sideways as one
          // block, as in the review diff.
          : Row(
              key: const ValueKey('diff-specimen-scroll'),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final line in _lines)
                      SizedBox(
                        height: _rowHeight,
                        child: Row(children: paint.gutter(line)),
                      ),
                  ],
                ),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: IntrinsicWidth(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (var i = 0; i < _lines.length; i++)
                            SizedBox(
                              height: _rowHeight,
                              child: paint.code(
                                _lines[i],
                                spans[i],
                                wrap: false,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

/// Paints one diff row's gutter and code.
class _RowPaint {
  const _RowPaint({required this.colors, required this.base});

  final DiffColors colors;
  final TextStyle base;

  Color _rowBg(_Kind kind) => switch (kind) {
    _Kind.hunk => colors.hunkBg,
    _Kind.added => colors.additionBg,
    _Kind.removed => colors.deletionBg,
    _Kind.context => const Color(0x00000000),
  };

  /// The two line-number cells.
  List<Widget> gutter(_Line line) {
    final (bg, fg) = switch (line.kind) {
      _Kind.added => (colors.additionGutterBg, colors.additionGutterFg),
      _Kind.removed => (colors.deletionGutterBg, colors.deletionGutterFg),
      _Kind.hunk => (colors.hunkBg, colors.gutterFg),
      _Kind.context => (const Color(0x00000000), colors.gutterFg),
    };
    Widget cell(int? number) => Container(
      width: _numberWidth,
      color: bg,
      alignment: Alignment.topRight,
      padding: const EdgeInsets.only(right: 6),
      child: Text(number?.toString() ?? '', style: base.copyWith(color: fg)),
    );
    return [cell(line.oldNo), cell(line.newNo)];
  }

  /// The marker and the code.
  Widget code(_Line line, List<InlineSpan> spans, {required bool wrap}) {
    final (mark, markColor) = switch (line.kind) {
      _Kind.added => ('+', colors.additionAccent),
      _Kind.removed => ('-', colors.deletionAccent),
      _Kind.hunk || _Kind.context => ('', colors.gutterFg),
    };
    final hunk = line.kind == _Kind.hunk;
    return Container(
      color: _rowBg(line.kind),
      padding: const EdgeInsets.only(right: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: _markerWidth,
            child: Text(
              mark,
              textAlign: TextAlign.center,
              style: base.copyWith(color: markColor),
            ),
          ),
          Flexible(
            fit: wrap ? FlexFit.tight : FlexFit.loose,
            child: Text.rich(
              TextSpan(
                style: hunk ? base.copyWith(color: colors.gutterFg) : base,
                children: spans,
              ),
              softWrap: wrap,
            ),
          ),
        ],
      ),
    );
  }
}
