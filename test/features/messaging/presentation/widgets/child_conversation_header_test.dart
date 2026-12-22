import 'package:cc_data/cc_data.dart' show RpcChildConversationActions;
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/messaging_tab_kinds.dart';
import 'package:control_center/features/messaging/presentation/widgets/child_conversation_header.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/editor/editor_tab.dart';
import 'package:control_center/shared/editor/editor_tab_opener.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/active_workspace.dart';
import '../../../../helpers/test_wrap.dart';

final _t0 = DateTime.utc(2026, 12, 1);

final _parent = Conversation(
  id: 'root',
  workspaceId: kTestWorkspaceId,
  spaceId: 'sp-1',
  title: 'Release prep',
  createdAt: _t0,
  updatedAt: _t0,
);

Conversation _child({
  SubAgentState state = SubAgentState.idle,
  String task = 'Read the API notes and list the endpoints.',
}) => Conversation(
  id: 'kid',
  workspaceId: kTestWorkspaceId,
  spaceId: 'sp-1',
  title: 'Scout the API',
  parentConversationId: 'root',
  spawnDepth: 1,
  subAgentState: state,
  task: task,
  createdAt: _t0,
  updatedAt: _t0,
);

/// Records closes; [refuse] is thrown by the next one.
class _Actions extends RpcChildConversationActions {
  _Actions() : super(RemoteRpcClient(InProcessRpcChannel.pair().$2));

  final closed = <String>[];
  Object? refuse;

  @override
  Future<void> close({
    required String workspaceId,
    required String conversationId,
  }) async {
    if (refuse case final e?) {
      refuse = null;
      throw e;
    }
    closed.add('$workspaceId:$conversationId');
  }
}

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  Future<({_Actions actions, List<EditorTab> opened})> pump(
    WidgetTester tester,
    Conversation? conversation, {
    TextDirection textDirection = TextDirection.ltr,
  }) async {
    final actions = _Actions();
    final opened = <EditorTab>[];
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => TestActiveWorkspaceId(kTestWorkspaceId),
          ),
          childConversationActionsProvider.overrideWithValue(actions),
          spaceConversationProvider.overrideWith(
            (ref, key) => key.conversationId == _parent.id ? _parent : null,
          ),
        ],
        child: testWrap(
          EditorTabOpenerScope(
            opener: EditorTabOpener(opened.add),
            child: SizedBox(
              width: 520,
              child: ChildConversationHeader(conversation: conversation),
            ),
          ),
          textDirection: textDirection,
        ),
      ),
    );
    await tester.pump();
    return (actions: actions, opened: opened);
  }

  testWidgets('a root conversation has no child header', (tester) async {
    await pump(tester, _parent);

    expect(find.text(l10n.childConversationClose), findsNothing);
    expect(find.text(l10n.childConversationTask), findsNothing);
  });

  testWidgets('a child shows where it sits, its state and its task', (
    tester,
  ) async {
    await pump(tester, _child());

    expect(
      find.text('Release prep'),
      findsOneWidget,
    );
    expect(find.text(l10n.childConversationTask), findsOneWidget);
    expect(
      find.text('Read the API notes and list the endpoints.'),
      findsOneWidget,
    );
    expect(find.text(l10n.childConversationClose), findsOneWidget);
  });

  testWidgets('the breadcrumb opens the parent in its own tab', (tester) async {
    final pumped = await pump(tester, _child());

    await tester.tap(
      find.text('Release prep'),
    );
    await tester.pump();

    final tab = pumped.opened.single;
    expect(tab.kind, MessagingTabKinds.chat);
    expect(tab.args['conversationId'], 'root');
  });

  testWidgets('Close calls conversation.closeChild for this child', (
    tester,
  ) async {
    final pumped = await pump(tester, _child());

    await tester.tap(find.text(l10n.childConversationClose));
    await tester.pump();

    expect(pumped.actions.closed, ['$kTestWorkspaceId:kid']);
  });

  testWidgets('a refused close says why', (tester) async {
    final pumped = await pump(tester, _child());
    pumped.actions.refuse = RemoteRpcException(-32009, 'not a child', {
      'kind': 'conversation_not_child',
    });

    await tester.tap(find.text(l10n.childConversationClose));
    await tester.pump();

    expect(find.text(l10n.refusalConversationNotChild), findsOneWidget);
    await tester.pump(const Duration(seconds: 10));
  });

  testWidgets('a stopped child offers no Close', (tester) async {
    await pump(tester, _child(state: SubAgentState.stopped));

    expect(find.text(l10n.childConversationClose), findsNothing);
    expect(find.text(l10n.stopped), findsOneWidget);
  });

  testWidgets('a long task folds until opened', (tester) async {
    await pump(tester, _child(task: List.filled(6, 'A step.').join('\n')));

    await tester.tap(find.text(l10n.showMore));
    await tester.pump();

    expect(find.text(l10n.showLess), findsOneWidget);
  });

  testWidgets('lays out right to left', (tester) async {
    await pump(tester, _child(), textDirection: TextDirection.rtl);

    expect(tester.takeException(), isNull);
    final crumb = tester.getCenter(
      find.text('Release prep'),
    );
    final close = tester.getCenter(find.text(l10n.childConversationClose));
    expect(close.dx, lessThan(crumb.dx));
  });
}
