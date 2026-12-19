import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/pr_sidebar_status.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_hover_card.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_row_prs.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// A run of stack layers this long with one state and one checks result
/// folds into a single range line.
const int _kFoldFrom = 3;

/// Most lines the pull request list draws. The panel cannot scroll, so the
/// rest is counted in one closing line.
const int _kMaxLines = 12;

/// Secondary ink on the tooltip panel, which is dark in both themes: 7:1 on
/// its lighter (dark theme) fill.
Color spaceCardQuietInk(DesignSystemTokens t) =>
    t.textWhite.withValues(alpha: 0.68);

/// A pull request state's hue on the tooltip panel. The row hues are tuned
/// for light surfaces and merged purple falls to 2:1 on the ink, so the
/// panel takes the lighter step of each.
Color spaceCardStatusInk(PrSidebarStatus status) => switch (status) {
  PrSidebarStatus.draft => DesignSystemPalette.gray400,
  PrSidebarStatus.open => DesignSystemPalette.green400,
  PrSidebarStatus.closed => DesignSystemPalette.red400,
  PrSidebarStatus.merged => DesignSystemPalette.purple400,
};

/// One drawn line of the list.
sealed class _Line {
  const _Line();
}

class _RepoLine extends _Line {
  const _RepoLine(this.name, {required this.first});
  final String name;
  final bool first;
}

class _StackLine extends _Line {
  const _StackLine(this.count);
  final int count;
}

/// One pull request, or a folded run of stack layers when [prs] holds more
/// than one.
class _PrLine extends _Line {
  const _PrLine(this.prs, {required this.inStack});
  final List<SpaceRowPr> prs;
  final bool inStack;
}

/// A space's pull requests under their repositories. A stack sits on a rail
/// under its own heading, bottom layer first, and a run of layers in one
/// state folds into a range, so a tall stack stays a few lines.
class SpacePrCardList extends StatelessWidget {
  /// Creates a [SpacePrCardList].
  const SpacePrCardList({super.key, required this.prs});

  /// The pull requests to list. Not empty.
  final SpaceRowPrs prs;

  List<_Line> _lines() {
    final lines = <_Line>[];
    String? repo;
    for (final group in prs.groups) {
      final name = group.prs.first.repoFullName;
      if (name != repo) {
        lines.add(_RepoLine(name, first: repo == null));
        repo = name;
      }
      if (!group.isStack) {
        lines.add(_PrLine(group.prs, inStack: false));
        continue;
      }
      lines.add(_StackLine(group.prs.length));
      var run = <SpaceRowPr>[];
      void flush() {
        if (run.length >= _kFoldFrom) {
          lines.add(_PrLine(run, inStack: true));
        } else {
          lines.addAll([
            for (final pr in run) _PrLine([pr], inStack: true),
          ]);
        }
        run = [];
      }

      for (final pr in group.prs) {
        if (run.isNotEmpty &&
            (run.last.status != pr.status || run.last.checks != pr.checks)) {
          flush();
        }
        run.add(pr);
      }
      flush();
    }
    return lines;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final quiet = spaceCardQuietInk(t);
    final all = _lines();
    final shown = all.take(_kMaxLines).toList();
    // A heading with nothing under it says nothing.
    while (shown.isNotEmpty && shown.last is! _PrLine) {
      shown.removeLast();
    }
    final hidden = [
      for (final line in all.skip(shown.length))
        if (line is _PrLine) line.prs.length,
    ].fold(0, (a, b) => a + b);

    Widget pr(_PrLine line) {
      final first = line.prs.first;
      final checks = spaceRowChecks(SpaceRowPrGroup(line.prs), t, l10n);
      final folded = line.prs.length > 1;
      final row = Padding(
        padding: const EdgeInsets.symmetric(vertical: 1),
        child: Row(
          children: [
            Icon(
              first.status.icon,
              size: kSpaceCardGlyph,
              color: spaceCardStatusInk(first.status),
            ),
            const SizedBox(width: AppSpacing.xs + AppSpacing.xxs),
            // RTL carve-out: a number, or a range of them around a dash,
            // reads left to right in every language.
            Text(
              folded
                  ? '\u2066#${first.number}–${line.prs.last.number}\u2069'
                  : '\u2066#${first.number}\u2069',
              style: TextStyle(
                color: t.textWhite,
                letterSpacing: 0,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                folded ? l10n.prFilterMatchCount(line.prs.length) : first.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: folded ? quiet : t.textWhite),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Text(first.status.label(l10n), style: TextStyle(color: quiet)),
            // The slot stays when checks do not apply, so the state words
            // of every line end on one edge.
            SizedBox(
              width: kSpaceCardGlyph + AppSpacing.xs + AppSpacing.xxs,
              child: checks == null
                  ? null
                  : Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Icon(
                        checks.icon,
                        size: kSpaceCardGlyph,
                        color: checks.color,
                      ),
                    ),
            ),
          ],
        ),
      );
      if (!line.inStack) {
        return row;
      }
      // The rail runs under the stack heading's glyph, through its layers.
      return Padding(
        padding: const EdgeInsetsDirectional.only(
          start: kSpaceCardGlyph / 2 - 0.5,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: BorderDirectional(
              start: BorderSide(color: t.textWhite.withValues(alpha: 0.24)),
            ),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: AppSpacing.sm + 1),
            child: row,
          ),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final line in shown)
          switch (line) {
            _RepoLine(:final name, :final first) => Padding(
              padding: EdgeInsets.only(
                top: first ? 0 : AppSpacing.sm,
                bottom: AppSpacing.xxs,
              ),
              // RTL carve-out: `owner/repository` is a path.
              child: Text(
                '\u2066$name\u2069',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: quiet,
                  fontWeight: CcTypography.semiboldWeight,
                ),
              ),
            ),
            _StackLine(:final count) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 1),
              child: Row(
                children: [
                  Icon(AppIcons.layers, size: kSpaceCardGlyph, color: quiet),
                  const SizedBox(width: AppSpacing.xs + AppSpacing.xxs),
                  Expanded(
                    child: Text(
                      '${l10n.stackedPullRequests} · $count',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: quiet),
                    ),
                  ),
                ],
              ),
            ),
            _PrLine() => pr(line),
          },
        if (hidden > 0)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.xs),
            child: Text(l10n.andNMore(hidden), style: TextStyle(color: quiet)),
          ),
      ],
    );
  }
}
