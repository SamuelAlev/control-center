import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation_tree.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/conversation_tree_sheet.dart';
import 'package:control_center/features/messaging/providers/conversation_tree_providers.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/active_workspace.dart';
import '../../../../helpers/test_wrap.dart';

Conversation _conversation(String id, {String? parent}) => Conversation(
  id: id,
  workspaceId: kTestWorkspaceId,
  spaceId: 'sp-1',
  title: id,
  parentConversationId: parent,
  spawnDepth: parent == null ? 0 : 1,
  subAgentState: parent == null ? null : SubAgentState.idle,
  task: parent == null ? null : 'Look around',
  createdAt: DateTime.utc(2026, 12, 1),
  updatedAt: DateTime.utc(2026, 12, 1),
);

/// Refuses every branch move the way a busy server does.
class _BusyRepository implements MessagingRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.error(
    RemoteRpcException(-32000, 'SQLITE_BUSY raw words', {
      'kind': 'storage.busy',
    }),
  );
}

/// Records each branch move and accepts it.
class _RecordingRepository implements MessagingRepository {
  final moves = <Symbol>[];

  @override
  dynamic noSuchMethod(Invocation invocation) {
    moves.add(invocation.memberName);
    return Future<void>.value();
  }
}

void main() {
  Future<void> pumpSheet(
    WidgetTester tester,
    String conversationId, {
    TextDirection? textDirection,
    Size size = const Size(1400, 1000),
    Object? treeError,
    MessagingRepository? repository,
  }) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    return tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdOverride(kTestWorkspaceId),
          if (repository != null)
            messagingRepositoryProvider.overrideWithValue(repository),
          spaceConversationsProvider.overrideWith(
            (ref, _) => Stream.value([
              _conversation('root'),
              _conversation('child', parent: 'root'),
            ]),
          ),
          conversationTreeProvider.overrideWith(
            (ref, _) async => treeError != null
                ? throw treeError
                : ConversationTree(
                    nodes: [
                      ConversationTreeNode(
                        messageId: 'm-1',
                        parentMessageId: null,
                        senderType: 'user',
                        senderId: 'u-1',
                        preview: 'Start here',
                        createdAt: DateTime.utc(2026, 12, 1),
                        onCurrentBranch: true,
                      ),
                    ],
                    leafMessageId: 'm-1',
                    branchCount: 1,
                  ),
          ),
        ],
        child: testWrap(
          ConversationTreeSheet(
            spaceId: 'sp-1',
            conversationId: conversationId,
          ),
          textDirection: textDirection,
        ),
      ),
    );
  }

  testWidgets('a top-level conversation offers Fork', (tester) async {
    await pumpSheet(tester, 'root');
    await tester.pumpAndSettle();
    expect(find.text('Start here'), findsOneWidget);
    expect(find.text('Fork into a new conversation'), findsOneWidget);
  });

  testWidgets('a child conversation offers no Fork', (tester) async {
    await pumpSheet(tester, 'child');
    await tester.pumpAndSettle();
    expect(find.text('Start here'), findsOneWidget);
    expect(find.text('Fork into a new conversation'), findsNothing);
  });

  testWidgets('right to left: the actions run from the right', (tester) async {
    await pumpSheet(tester, 'root', textDirection: TextDirection.rtl);
    await tester.pumpAndSettle();
    final first = tester.getCenter(find.text('Continue from here'));
    final fork = tester.getCenter(find.text('Fork into a new conversation'));
    expect(fork.dx, lessThan(first.dx));
    expect(tester.takeException(), isNull);
  });

  testWidgets('a narrow window stacks the actions under the preview without '
      'overflowing', (tester) async {
    await pumpSheet(tester, 'root', size: const Size(360, 800));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    final preview = tester.getRect(find.text('Start here'));
    final fork = tester.getRect(find.text('Fork into a new conversation'));
    expect(fork.top, greaterThanOrEqualTo(preview.bottom));
  });

  testWidgets('a tree that fails to load says so in words, not the error', (
    tester,
  ) async {
    await pumpSheet(
      tester,
      'root',
      treeError: RemoteRpcException(-32000, 'SQLITE_BUSY raw words', {
        'kind': 'storage.busy',
      }),
    );
    await tester.pumpAndSettle();
    expect(
      find.text(
        "The server's database is busy right now. Try again in a moment.",
      ),
      findsOneWidget,
    );
    expect(find.textContaining('SQLITE_BUSY'), findsNothing);
    expect(find.textContaining('RemoteRpcException'), findsNothing);
  });

  testWidgets('no Fork while the conversation is still loading', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdOverride(kTestWorkspaceId),
          spaceConversationsProvider.overrideWith(
            (ref, _) => const Stream<List<Conversation>>.empty(),
          ),
          conversationTreeProvider.overrideWith(
            (ref, _) async => ConversationTree(
              nodes: [
                ConversationTreeNode(
                  messageId: 'm-1',
                  parentMessageId: null,
                  senderType: 'user',
                  senderId: 'u-1',
                  preview: 'Start here',
                  createdAt: DateTime.utc(2026, 12, 1),
                  onCurrentBranch: true,
                ),
              ],
              leafMessageId: 'm-1',
              branchCount: 1,
            ),
          ),
        ],
        child: testWrap(
          const ConversationTreeSheet(spaceId: 'sp-1', conversationId: 'root'),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('Start here'), findsOneWidget);
    expect(find.text('Fork into a new conversation'), findsNothing);
  });

  testWidgets('a wide window keeps the actions beside the preview', (
    tester,
  ) async {
    await pumpSheet(tester, 'root');
    await tester.pumpAndSettle();
    final preview = tester.getRect(find.text('Start here'));
    final fork = tester.getRect(find.text('Fork into a new conversation'));
    expect(fork.top, lessThan(preview.bottom));
    expect(fork.left, greaterThan(preview.left));
  });

  testWidgets('continuing from a message the server refuses says so in '
      'words and claims no switch', (tester) async {
    await pumpSheet(tester, 'root', repository: _BusyRepository());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue from here'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      find.text(
        "The server's database is busy right now. Try again in a moment.",
      ),
      findsOneWidget,
    );
    expect(find.textContaining('SQLITE_BUSY'), findsNothing);
    expect(find.textContaining('disposed'), findsNothing);
    expect(find.text('Now continuing from that message'), findsNothing);
    await tester.pump(const Duration(seconds: 6));
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('continuing from a message moves the branch and says so, the '
      'controller alive when the button is pressed', (tester) async {
    final repository = _RecordingRepository();
    await pumpSheet(tester, 'root', repository: repository);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue from here'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(repository.moves, [#branchConversationAt]);
    expect(find.text('Now continuing from that message'), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
    await tester.pump(const Duration(seconds: 1));
  });
}
