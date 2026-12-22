import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/messaging_tab_kinds.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/agent_message_row.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/editor/editor_tab.dart';
import 'package:control_center/shared/editor/editor_tab_opener.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/test_wrap.dart';

final _t0 = DateTime.utc(2026, 12, 1);

final _root = Conversation(
  id: 'root',
  workspaceId: 'ws-1',
  spaceId: 'sp-1',
  title: 'Release prep',
  createdAt: _t0,
  updatedAt: _t0,
);

final _kid = Conversation(
  id: 'kid',
  workspaceId: 'ws-1',
  spaceId: 'sp-1',
  title: 'Scout the API',
  parentConversationId: 'root',
  spawnDepth: 1,
  subAgentState: SubAgentState.idle,
  task: 'Read the notes',
  createdAt: _t0,
  updatedAt: _t0,
);

/// A bus row in the root's feed.
Message _row({
  String from = 'kid',
  String to = 'root',
  String kind = 'report',
  String content = 'Found 12 endpoints.',
}) => Message(
  id: 'm-1',
  spaceId: 'sp-1',
  conversationId: 'root',
  senderId: from,
  senderType: SenderType.agent,
  content: content,
  messageType: MessageType.agentMessage,
  metadata: {'from': from, 'to': to, 'kind': kind},
  createdAt: _t0,
);

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  Future<List<EditorTab>> pump(
    WidgetTester tester,
    Message message, {
    TextDirection textDirection = TextDirection.ltr,
  }) async {
    final opened = <EditorTab>[];
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          spaceConversationProvider.overrideWith(
            (ref, key) => switch (key.conversationId) {
              'root' => _root,
              'kid' => _kid,
              _ => null,
            },
          ),
        ],
        child: testWrap(
          EditorTabOpenerScope(
            opener: EditorTabOpener(opened.add),
            child: SizedBox(
              width: 520,
              child: AgentMessageRow(message: message),
            ),
          ),
          textDirection: textDirection,
        ),
      ),
    );
    await tester.pump();
    return opened;
  }

  testWidgets('names both ends by conversation title, with its kind', (
    tester,
  ) async {
    await pump(tester, _row());

    expect(find.text('Scout the API'), findsOneWidget);
    expect(find.text('Release prep'), findsOneWidget);
    expect(find.text(l10n.agentMessageKindReport), findsOneWidget);
    expect(find.text('Found 12 endpoints.'), findsOneWidget);
  });

  testWidgets("the other end opens its conversation's tab; this one does "
      'not', (tester) async {
    final opened = await pump(tester, _row());

    await tester.tap(find.text('Release prep'));
    await tester.pump();
    expect(opened, isEmpty);

    await tester.tap(find.text('Scout the API'));
    await tester.pump();
    expect(opened.single.kind, MessagingTabKinds.chat);
    expect(opened.single.args['conversationId'], 'kid');
  });

  testWidgets('an end the space does not hold reads as an agent', (
    tester,
  ) async {
    await pump(tester, _row(from: 'gone', kind: 'message'));

    expect(find.text(l10n.agent), findsOneWidget);
    expect(find.text(l10n.agentMessageKindReport), findsNothing);
  });

  testWidgets('a long report folds until opened', (tester) async {
    await pump(tester, _row(content: List.filled(8, 'A line.').join('\n')));

    await tester.tap(find.text(l10n.showMore));
    await tester.pump();
    expect(find.text(l10n.showLess), findsOneWidget);
  });

  testWidgets('lays out right to left: the sender leads from the right', (
    tester,
  ) async {
    await pump(tester, _row(), textDirection: TextDirection.rtl);

    expect(tester.takeException(), isNull);
    final from = tester.getCenter(find.text('Scout the API')).dx;
    final to = tester.getCenter(find.text('Release prep')).dx;
    expect(from, greaterThan(to));
  });
}
