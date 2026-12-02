import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/review_node_bubble.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/turn_findings_chip.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Message _bugMessage({
  String id = 'rn-1',
  String nodeType = 'bug',
  String status = 'open',
  String? statusUpdatedBy,
  String? statusReason,
}) => Message(
  id: id,
  spaceId: 'ch-1',
  conversationId: 'ch-1',
  senderId: 'agent-1',
  senderType: SenderType.agent,
  content: 'Null dereference when foo is missing.',
  messageType: MessageType.reviewNode,
  metadata: {
    'nodeType': nodeType,
    'priority': 'p1',
    'confidence': 0.87,
    'status': status,
    'filePath': 'lib/foo.dart',
    'lineNumber': 42,
    'statusUpdatedBy': ?statusUpdatedBy,
    'statusReason': ?statusReason,
  },
  createdAt: DateTime(2026),
);

Widget _host(Widget child, {TextDirection textDirection = TextDirection.ltr}) =>
    ProviderScope(
      overrides: [
        agentDetailProvider.overrideWith((ref, id) async => null),
        spaceMessagesProvider.overrideWith((ref, spaceId) => Stream.value([])),
      ],
      child: MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, inner) => Directionality(
          textDirection: textDirection,
          child: CcTheme(data: CcThemeData.light(), child: inner!),
        ),
        home: CcTheme(
          data: CcThemeData.light(),
          child: Scaffold(body: child),
        ),
      ),
    );

void main() {
  group('ReviewNodeBubble', () {
    testWidgets('collapsed row shows kind, priority, confidence and anchor', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_host(ReviewNodeBubble(message: _bugMessage())));
      await tester.pump();

      expect(find.text('Bug'), findsOneWidget);
      expect(find.text('Major'), findsOneWidget);
      expect(find.textContaining('87%'), findsOneWidget);
      // The row carries the BASENAME so the finding's own headline gets the
      // width; the full path travels with the body it describes.
      expect(find.text('foo.dart:42'), findsOneWidget);
      expect(find.textContaining('Null dereference'), findsOneWidget);
    });

    testWidgets('collapsed row shows a readable status pill', (tester) async {
      // Regression: the pill drew `borderSecondary` text over a 12%-alpha wash
      // of the same color, so "Open" was invisible on every finding.
      tester.view.physicalSize = const Size(800, 200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_host(ReviewNodeBubble(message: _bugMessage())));
      await tester.pump();

      final badge = tester.widget<CcBadge>(
        find.widgetWithText(CcBadge, 'Open'),
      );
      expect(badge.variant, CcBadgeVariant.neutral);
      expect(badge.icon, isNotNull);
    });

    testWidgets('expanding reveals the full anchor and the action bar', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_host(ReviewNodeBubble(message: _bugMessage())));
      await tester.pump();

      // Body is hidden initially.
      expect(find.text('lib/foo.dart:42'), findsNothing);
      expect(find.widgetWithText(CcButton, 'Fix'), findsNothing);

      await tester.tap(find.text('Bug'));
      await tester.pumpAndSettle();

      expect(find.text('lib/foo.dart:42'), findsOneWidget);
      // The same verbs the review tab offers, from the same shared bar.
      expect(find.widgetWithText(CcButton, 'Fix'), findsOneWidget);
      expect(find.widgetWithText(CcButton, 'Comment'), findsOneWidget);
      expect(find.widgetWithText(CcButton, 'Fixed'), findsOneWidget);
      expect(find.widgetWithText(CcButton, 'Dismiss'), findsOneWidget);
    });

    testWidgets('initiallyExpanded shows status attribution and legacy trace', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _host(
          ReviewNodeBubble(
            message: _bugMessage(
              status: 'resolved',
              statusUpdatedBy: 'Builder',
              statusReason: 'Fixed in dda9351f',
            ),
            initiallyExpanded: true,
          ),
        ),
      );
      await tester.pump();
      expect(find.text('Resolved by Builder'), findsOneWidget);
      expect(find.text('Fixed in dda9351f'), findsOneWidget);

      await tester.pumpWidget(
        _host(
          ReviewNodeBubble(
            message: _bugMessage(status: 'resolved'),
            initiallyExpanded: true,
            legacyTrace: '✅ Sam marked this finding fixed',
          ),
        ),
      );
      await tester.pump();
      expect(find.text('✅ Sam marked this finding fixed'), findsOneWidget);
    });

    testWidgets('TurnFindingsChip summarizes bugs vs mixed findings and opens popover', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(900, 700);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _host(
          Align(
            alignment: AlignmentDirectional.bottomStart,
            child: TurnFindingsChip(
              findings: [
                _bugMessage(
                  status: 'resolved',
                  statusUpdatedBy: 'Builder',
                  statusReason: 'Patched null check',
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('1 bug · Resolved'), findsOneWidget);
      await tester.tap(find.text('1 bug · Resolved'));
      await tester.pumpAndSettle();

      expect(find.text('Findings · 1 bug'), findsOneWidget);
      // Single finding in flyout opens expanded with attribution visible.
      expect(find.text('Resolved by Builder'), findsOneWidget);
      expect(find.text('Patched null check'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(
        _host(
          Align(
            alignment: AlignmentDirectional.bottomStart,
            child: TurnFindingsChip(
              findings: [
                _bugMessage(id: 'rn-1', nodeType: 'bug', status: 'open'),
                _bugMessage(
                  id: 'rn-2',
                  nodeType: 'suggestion',
                  status: 'dismissed',
                ),
              ],
            ),
          ),
          textDirection: TextDirection.rtl,
        ),
      );
      await tester.pump();
      expect(find.text('2 findings · 1 open'), findsOneWidget);

      await tester.tap(find.text('2 findings · 1 open'));
      await tester.pumpAndSettle();
      expect(find.text('Findings · 2 findings'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
