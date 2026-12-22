@TestOn('browser')
library;

import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_remote/conversation_tree.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/widgets/messaging/conversation_directory_results.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'work_test_host.dart';

Conversation _c(
  String id,
  String title, {
  String? parent,
  int minute = 0,
  SubAgentState? state,
}) => Conversation(
  id: id,
  workspaceId: ws,
  spaceId: 's1',
  title: title,
  parentConversationId: parent,
  spawnDepth: parent == null ? 0 : 1,
  subAgentState: parent == null ? null : (state ?? SubAgentState.idle),
  task: parent == null ? null : 'A task',
  createdAt: DateTime.utc(2026, 12, 1, 0, minute),
  updatedAt: DateTime.utc(2026, 12),
);

final _all = [
  _c('r1', 'Release prep'),
  _c('k2', 'Write notes', parent: 'r1', minute: 2),
  _c('k1', 'Scout', parent: 'r1', minute: 1, state: SubAgentState.stopped),
  _c('r2', 'Billing'),
  _c('x1', 'Orphan', parent: 'gone'),
];

void main() {
  late AppLocalizations l;
  WorkRpcHost? host;
  WorkRpcHost rpc() => host ??= WorkRpcHost();

  setUpAll(() async => l = await english());
  setUp(() => host = null);
  tearDown(() => host?.close());

  test('nestConversations: roots in order, each followed by its children '
      'oldest first; a child without its parent is left out', () {
    expect(
      [for (final n in nestConversations(_all)) '${n.c.id}:${n.depth}'],
      ['r1:0', 'k1:1', 'k2:1', 'r2:0'],
    );
  });

  for (final direction in TextDirection.values) {
    testWidgets('children sit under their root, indented toward the '
        'reading start ($direction); a child offers no archive', (
      tester,
    ) async {
      await pumpWork(
        tester,
        ConversationDirectoryResults(
          matches: null,
          conversations: AsyncValue.data(_all),
          workspaceId: ws,
          spaceId: 's1',
          archived: false,
          canWrite: true,
          busy: false,
          onRename: (_) {},
          onToggleArchive: (_) {},
        ),
        overrides: workOverrides(rpc(), role: WorkspaceRole.member),
        direction: direction,
        scroll: false,
      );
      final root = tester.getRect(find.text('Release prep'));
      final child = tester.getRect(find.text('Scout'));
      expect(child.top, greaterThan(root.top));
      expect(
        tester.getTopLeft(find.text('Write notes')).dy,
        greaterThan(child.top),
      );
      expect(
        tester.getTopLeft(find.text('Billing')).dy,
        greaterThan(tester.getTopLeft(find.text('Write notes')).dy),
      );
      expect(find.text('Orphan'), findsNothing);
      if (direction == TextDirection.ltr) {
        expect(child.left, greaterThan(root.left));
      } else {
        expect(child.right, lessThan(root.right));
      }
      // Two roots archive; their two children do not. All four rename.
      expect(find.text(l.mobileArchive), findsNWidgets(2));
      expect(find.text(l.mobileRename), findsNWidgets(4));
      final stopped = tester.widget<Opacity>(
        find
            .ancestor(of: find.text('Scout'), matching: find.byType(Opacity))
            .first,
      );
      expect(stopped.opacity, lessThan(1));
    });
  }
}
