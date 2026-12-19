import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/cap_centered.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_pr_card_list.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_row_prs.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Space between a glyph and the number beside it.
const double _kGlyphGap = 3;

/// Space either side of the middle dot between entries.
const double _kEntryGap = 6;

/// The second line of a space row: each pull request's state glyph and
/// number, with its checks glyph while it is still open. A stack folds into
/// one entry: the layers glyph, its bottom and top numbers, and the worst
/// checks among its open layers. Entries are separated by a middle dot.
///
/// Inherits the caption style and colour from the row's subtitle slot.
class SpacePrSubtitle extends StatelessWidget {
  /// Creates a [SpacePrSubtitle].
  const SpacePrSubtitle({
    super.key,
    required this.prs,
    required this.selected,
    this.tooltip = true,
  });

  /// The space's pull requests. Never empty: the row drops the line instead.
  final SpaceRowPrs prs;

  /// On the solid brand fill the status hues lose contrast, so every glyph
  /// takes the fill's foreground, as the old leading badge did.
  final bool selected;

  /// Whether hovering the line lists its pull requests. False on a row whose
  /// own hover card already does.
  final bool tooltip;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final style = DefaultTextStyle.of(context).style;
    final glyphSize = style.fontSize ?? CcTypography.caption.fontSize!;

    // Centred on the digits' cap height, not on the line box: the box's
    // middle depends on the font's ascent and descent and sits below the
    // numbers, so a middle-aligned glyph reads low beside them.
    final fontSize = style.fontSize ?? glyphSize;
    WidgetSpan glyph(IconData icon, Color color) => WidgetSpan(
      alignment: PlaceholderAlignment.baseline,
      baseline: TextBaseline.alphabetic,
      child: CapCentered(
        baseline: (glyphSize + fontSize * kCapHeight) / 2,
        child: Icon(
          icon,
          size: glyphSize,
          color: selected ? t.accentOn : color,
        ),
      ),
    );
    WidgetSpan gap(double width) => WidgetSpan(
      alignment: PlaceholderAlignment.middle,
      child: SizedBox(width: width),
    );

    final spans = <InlineSpan>[];
    for (final group in prs.groups) {
      if (spans.isNotEmpty) {
        spans
          ..add(gap(_kEntryGap))
          ..add(const TextSpan(text: '·'))
          ..add(gap(_kEntryGap));
      }
      final status = spaceRowGroupStatus(group);
      final checks = spaceRowChecks(group, t, l10n);
      spans
        ..add(
          glyph(group.isStack ? AppIcons.layers : status.icon, status.color),
        )
        ..add(gap(_kGlyphGap))
        // The range is digits around a dash: isolated left to right, or an
        // RTL paragraph would print it top first.
        ..add(
          TextSpan(
            text: group.isStack
                ? '\u2066${group.prs.first.number}–${group.prs.last.number}'
                      '\u2069'
                : '${group.prs.first.number}',
          ),
        );
      if (checks != null) {
        spans
          ..add(gap(_kGlyphGap))
          ..add(glyph(checks.icon, checks.color));
      }
    }
    final description = describeSpaceRowPrs(prs, t, l10n);
    final line = Semantics(
      label: description,
      excludeSemantics: true,
      child: Text.rich(
        TextSpan(children: spans),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
    if (!tooltip) {
      return line;
    }
    return CcTooltip(
      tip: SpacePrCardList(prs: prs),
      showDelay: const Duration(milliseconds: 700),
      placement: CcTooltipPlacement.end,
      // Narrower than a space's card: the tray's window is the card's width.
      maxWidth: 300,
      child: line,
    );
  }
}
