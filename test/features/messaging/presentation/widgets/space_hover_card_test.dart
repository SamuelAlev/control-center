import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/pr_sidebar_status.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_hover_card.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_pr_card_list.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_row_prs.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

SpaceRowPr _pr(
  int number, {
  String repo = 'acme/shop-ui',
  PrSidebarStatus status = PrSidebarStatus.open,
  PrChecksStatus checks = PrChecksStatus.passing,
}) => (
  repoFullName: repo,
  number: number,
  status: status,
  checks: checks,
  title: 'Change $number',
);

void main() {
  Future<AppLocalizations> pump(
    WidgetTester tester,
    SpaceRowPrs prs, {
    TextDirection textDirection = TextDirection.ltr,
  }) async {
    await tester.pumpWidget(
      testWrap(
        textDirection: textDirection,
        Center(
          child: SizedBox(
            width: kSpaceHoverCardWidth,
            child: SpaceHoverCard(
              name: 'Workflows page',
              updatedAt: DateTime.now().subtract(const Duration(hours: 2)),
              prs: prs,
            ),
          ),
        ),
      ),
    );
    return AppLocalizations.of(tester.element(find.byType(SpaceHoverCard)));
  }

  testWidgets('a space with no pull request shows its name and last update', (
    tester,
  ) async {
    await pump(tester, const SpaceRowPrs([]));

    expect(find.text('Workflows page'), findsOneWidget);
    expect(find.byIcon(AppIcons.clock3), findsOneWidget);
    expect(find.byType(SpacePrCardList), findsNothing);
  });

  testWidgets('pull requests list under their repository, named once', (
    tester,
  ) async {
    final l10n = await pump(
      tester,
      SpaceRowPrs([
        SpaceRowPrGroup([
          _pr(12, repo: 'acme/api-server', status: PrSidebarStatus.merged),
        ]),
        SpaceRowPrGroup([_pr(761, checks: PrChecksStatus.failing)]),
        SpaceRowPrGroup([_pr(770, status: PrSidebarStatus.draft)]),
      ]),
    );

    expect(find.textContaining('acme/api-server'), findsOneWidget);
    expect(find.textContaining('acme/shop-ui'), findsOneWidget);
    expect(find.text('Change 761'), findsOneWidget);
    // State is a word beside its glyph, never the hue alone.
    expect(find.text(l10n.merged), findsOneWidget);
    expect(find.text(l10n.openStatus), findsOneWidget);
    expect(find.text(l10n.draft), findsOneWidget);
    expect(find.byIcon(AppIcons.xCircle), findsOneWidget);
    // A merged pull request has no checks left to report.
    expect(find.byIcon(AppIcons.checkCircle), findsOneWidget);
    expect(find.byIcon(AppIcons.layers), findsNothing);
  });

  testWidgets('a tall stack folds its alike layers into one range', (
    tester,
  ) async {
    final l10n = await pump(
      tester,
      SpaceRowPrs([
        SpaceRowPrGroup([
          _pr(100, status: PrSidebarStatus.merged),
          _pr(101, checks: PrChecksStatus.pending),
          for (var n = 102; n <= 111; n++)
            _pr(n, status: PrSidebarStatus.draft),
        ]),
      ]),
    );

    expect(find.byIcon(AppIcons.layers), findsOneWidget);
    expect(find.textContaining(l10n.stackedPullRequests), findsOneWidget);
    expect(find.text('Change 100'), findsOneWidget);
    expect(find.text('Change 101'), findsOneWidget);
    expect(find.text('Change 105'), findsNothing);
    expect(find.textContaining('#102–111'), findsOneWidget);
    expect(find.text(l10n.prFilterMatchCount(10)), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final direction in TextDirection.values) {
    testWidgets('thirty pull requests stay a bounded card in '
        '${direction.name}', (tester) async {
      final l10n = await pump(
        tester,
        textDirection: direction,
        SpaceRowPrs([
          for (var n = 1; n <= 30; n++) SpaceRowPrGroup([_pr(n)]),
        ]),
      );

      // One repository line, eleven pull requests, the rest counted.
      expect(find.text('Change 11'), findsOneWidget);
      expect(find.text('Change 12'), findsNothing);
      expect(find.text(l10n.andNMore(19)), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  test('state hues clear 3:1 on the panel in both themes', () {
    double luminance(Color c) => c.computeLuminance();
    for (final panel in [
      DesignSystemTokens.light().bgOverlay,
      DesignSystemTokens.dark().bgOverlay,
    ]) {
      for (final status in PrSidebarStatus.values) {
        final ink = spaceCardStatusInk(status);
        final ratio = (luminance(ink) + 0.05) / (luminance(panel) + 0.05);
        expect(ratio, greaterThan(3), reason: '$status on $panel');
      }
    }
  });
}
