import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/system_message.dart';
import 'package:control_center/features/messaging/presentation/widgets/feed/feed_items.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

final _t0 = DateTime.utc(2026, 11, 30, 12);

Message _turn(String id, {int sec = 0, String agentId = 'agent-1'}) => Message(
  id: id,
  spaceId: 'sp-1',
  conversationId: 'conv-1',
  senderId: agentId,
  senderType: SenderType.agent,
  content: 'Done.',
  messageType: MessageType.agentTurn,
  createdAt: _t0.add(Duration(seconds: sec)),
);

Message _wake(
  String id, {
  required int sec,
  String? runId,
  String agentId = 'agent-1',
}) => Message(
  id: id,
  spaceId: 'sp-1',
  conversationId: 'conv-1',
  senderId: 'system',
  senderType: SenderType.system,
  content: 'Woke agent',
  messageType: MessageType.system,
  metadata: {
    'kind': 'wake',
    'wakeIds': ['w1'],
    'wakeReason': 'schedule',
    'wakeAgentId': agentId,
    'wakeRunId': ?runId,
  },
  createdAt: _t0.add(Duration(seconds: sec)),
);

Message _finding(String id, {required int sec, String agentId = 'agent-1'}) =>
    Message(
      id: id,
      spaceId: 'sp-1',
      conversationId: 'conv-1',
      senderId: agentId,
      senderType: SenderType.agent,
      content: 'Bug title',
      messageType: MessageType.reviewNode,
      metadata: const {
        'nodeType': 'bug',
        'priority': 'p1',
        'confidence': 0.9,
        'status': 'open',
      },
      createdAt: _t0.add(Duration(seconds: sec)),
    );

Message _legacyTrace(String id, {required int sec, required String text}) =>
    Message(
      id: id,
      spaceId: 'sp-1',
      conversationId: 'conv-1',
      senderId: 'system',
      senderType: SenderType.system,
      content: text,
      messageType: MessageType.system,
      createdAt: _t0.add(Duration(seconds: sec)),
    );

void main() {
  group('buildFeedItems newest row', () {
    test('only the last row of a stretch reaching the newest message is '
        'marked', () {
      final messages = [_turn('t1', sec: 10), _turn('t2', sec: 20)];

      final live = buildFeedItems(
        messages,
        suppressOldestSeparator: true,
      ).whereType<MessageItem>().toList();
      expect(live.map((i) => i.isNewest), [false, true]);

      // History above a gap: its last row has newer messages after it.
      final history = buildFeedItems(
        messages,
        suppressOldestSeparator: true,
        allowRetry: false,
      ).whereType<MessageItem>();
      expect(history.any((i) => i.isNewest), isFalse);
    });
  });

  group('buildFeedItems turn annotations', () {
    test('pairs wake by wakeRunId whether posted before or after the turn', () {
      final items = buildFeedItems([
        _turn('t1', sec: 10),
        _turn('t2', sec: 20),
        // Posted after t2 started (real WakeQueueService timing).
        _wake('w2', sec: 21, runId: 't2'),
      ], suppressOldestSeparator: true);

      final msgItems = items.whereType<MessageItem>().toList();
      expect(msgItems.map((i) => i.message.id), ['t1', 't2']);
      expect(msgItems[0].wakeMessage, isNull);
      expect(msgItems[1].wakeMessage?.id, 'w2');
      // Paired wake forces the header to remain visible instead of collapsing.
      expect(msgItems[1].collapseHeader, isFalse);
    });

    test(
      'falls back to wakeAgentId for legacy wake rows and leaves unpaired wakes',
      () {
        final items = buildFeedItems([
          _wake('w-legacy', sec: 1, agentId: 'agent-1'),
          _turn('t1', sec: 5, agentId: 'agent-1'),
          _wake('w-orphan', sec: 10, runId: 'missing-run'),
        ], suppressOldestSeparator: true);

        final msgItems = items.whereType<MessageItem>().toList();
        expect(msgItems.map((i) => i.message.id), ['t1', 'w-orphan']);
        expect(msgItems[0].wakeMessage?.id, 'w-legacy');
      },
    );

    test('pairs reviewNodes to originating turn and folds legacy traces', () {
      final items = buildFeedItems([
        _turn('t1', sec: 1, agentId: 'agent-1'),
        _finding('f1', sec: 2, agentId: 'agent-1'),
        _legacyTrace(
          'tr1',
          sec: 3,
          text: '✅ 585f2ace marked this finding fixed: Patched it',
        ),
        _finding('f2', sec: 4, agentId: 'agent-1'),
      ], suppressOldestSeparator: true);

      final msgItems = items.whereType<MessageItem>().toList();
      expect(msgItems, hasLength(1));
      expect(msgItems.single.message.id, 't1');
      expect(msgItems.single.reviewFindings.map((f) => f.id), ['f1', 'f2']);
      expect(
        msgItems.single.legacyFindingTraces['f1'],
        '✅ 585f2ace marked this finding fixed: Patched it',
      );
    });
  });

  testWidgets('SystemMessage wraps long content without overflowing', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    const longText =
        '585f2ace-0ab6-4c2a-b30a-448692cace8f marked this finding fixed: '
        'Fixed in dda9351f7e2: errors are tolerated only when every path '
        'starts with brandCheckerGuidelineStatus.latestRun';

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: CcTheme(
          data: CcThemeData.light(),
          child: const Scaffold(
            body: SizedBox(width: 300, child: SystemMessage(content: longText)),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.text(longText), findsOneWidget);
  });
}
