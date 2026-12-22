import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/messaging_tab_kinds.dart';
import 'package:control_center/features/messaging/presentation/ide/ide_conversation_tabs.dart';
import 'package:control_center/features/messaging/presentation/ide/messaging_ide_tabs.dart';
import 'package:control_center/shared/editor/editor_layout_controller.dart';
import 'package:control_center/shared/editor/editor_tab.dart';
import 'package:flutter_test/flutter_test.dart';

Conversation _conversation(
  String id, {
  String? parent,
  bool archived = false,
}) => Conversation(
  id: id,
  workspaceId: 'ws-1',
  spaceId: 'sp-1',
  title: id,
  status: archived ? ConversationStatus.archived : ConversationStatus.active,
  parentConversationId: parent,
  spawnDepth: parent == null ? 0 : 1,
  subAgentState: parent == null ? null : SubAgentState.idle,
  task: parent == null ? null : 'Look around',
  createdAt: DateTime.utc(2026, 12, 1),
  updatedAt: DateTime.utc(2026, 12, 1),
);

IdeConversationView _view(List<Conversation> conversations) =>
    IdeConversationView(
      byId: {for (final c in conversations) c.id: c},
      standingId: 'root',
    );

EditorLayoutController _layout() =>
    EditorLayoutController.single(controller: EditorTabGroupController());

/// A child conversation's tab on desktop: opened only when asked for, closed
/// with its tree when the root is archived, and reachable by a deep link
/// while its tree is open.
void main() {
  test('opening a space never opens a child conversation by itself', () {
    final layout = _layout();
    final conversations = [
      _conversation('root'),
      _conversation('child', parent: 'root'),
    ];
    mirrorConversationTabs(
      layout,
      spaceId: 'sp-1',
      standingId: 'root',
      conversations: conversations,
      view: _view(conversations),
    );
    expect(
      layout.allTabs().map((t) => t.args['conversationId']),
      isNot(contains('child')),
    );
  });

  test('archiving the root closes the open tab of its child', () {
    final childTab = MessagingIdeTabs.chat(
      'sp-1',
      conversationId: 'child',
      title: 'child',
    );
    // Archiving a root archives its whole tree (`archiveTree`), so the child
    // arrives archived in the space's watch.
    final archived = _view([
      _conversation('root', archived: true),
      _conversation('child', parent: 'root', archived: true),
    ]);
    expect(archived.archivedTabs([childTab]), [childTab]);

    final open = _view([
      _conversation('root'),
      _conversation('child', parent: 'root'),
    ]);
    expect(open.archivedTabs([childTab]), isEmpty);
  });

  test('a deep link to a child opens its tab; to an archived child, '
      'nothing', () {
    final opened = <String>[];
    void open(String spaceId, String conversationId) =>
        opened.add(conversationId);

    focusIdeTabByKey(
      _layout(),
      MessagingTabKinds.chatTabKey('child'),
      spaceId: 'sp-1',
      view: _view([
        _conversation('root'),
        _conversation('child', parent: 'root'),
      ]),
      openConversation: open,
    );
    expect(opened, ['child']);

    focusIdeTabByKey(
      _layout(),
      MessagingTabKinds.chatTabKey('child'),
      spaceId: 'sp-1',
      view: _view([
        _conversation('root', archived: true),
        _conversation('child', parent: 'root', archived: true),
      ]),
      openConversation: open,
    );
    expect(opened, ['child'], reason: 'an archived tree stays closed');

    // A child of a space the member cannot open is not in the watch at all.
    focusIdeTabByKey(
      _layout(),
      MessagingTabKinds.chatTabKey('elsewhere'),
      spaceId: 'sp-1',
      view: _view([_conversation('root')]),
      openConversation: open,
    );
    expect(opened, ['child']);
  });

  test('a child tab is labelled with its own title and counts as no root', () {
    final view = _view([
      _conversation('root'),
      _conversation('child', parent: 'root'),
    ]);
    expect(view.activeCount, 1);
    final tab = MessagingIdeTabs.chat(
      'sp-1',
      conversationId: 'child',
      title: 'stale',
    );
    expect(view.conversationOf(tab)?.id, 'child');
  });
}
