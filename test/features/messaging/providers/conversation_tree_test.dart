import 'dart:async';

import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:control_center/features/messaging/presentation/utils/conversation_display_name.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Conversation _c(
  String id, {
  String? parent,
  int depth = 0,
  int minute = 0,
  SubAgentState state = SubAgentState.idle,
  String? title,
}) => Conversation(
  id: id,
  workspaceId: 'ws-1',
  spaceId: 'sp-1',
  title: title ?? id,
  parentConversationId: parent,
  spawnDepth: parent == null ? 0 : depth,
  subAgentState: parent == null ? null : state,
  task: parent == null ? null : 'Do $id',
  createdAt: DateTime.utc(2026, 12, 1, 9, minute),
  updatedAt: DateTime.utc(2026, 12, 1, 9, minute),
);

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  // Two roots; `a` has two children (given newest first) and a grandchild.
  final all = [
    _c('a'),
    _c('a2', parent: 'a', depth: 1, minute: 5),
    _c('b'),
    _c('a1', parent: 'a', depth: 1, minute: 1, state: SubAgentState.running),
    _c('a1x', parent: 'a1', depth: 2, minute: 2, state: SubAgentState.running),
    _c('orphan', parent: 'gone', depth: 1),
  ];

  group('nestConversations', () {
    test('keeps the roots in order and puts each tree under its root, '
        'oldest child first', () {
      final nested = nestConversations(all);
      expect(
        [for (final n in nested) '${n.c.id}@${n.depth}'],
        ['a@0', 'a1@1', 'a1x@2', 'a2@1', 'b@0'],
      );
    });

    test('never promotes a child whose parent is missing', () {
      expect(
        nestConversations(all).map((n) => n.c.id),
        isNot(contains('orphan')),
      );
    });
  });

  test('childrenOf lists the direct children, oldest first', () {
    expect(childrenOf(all, 'a').map((c) => c.id), ['a1', 'a2']);
    expect(childrenOf(all, 'b'), isEmpty);
  });

  test('rootsOf keeps only the conversations a person starts', () {
    expect(rootsOf(all).map((c) => c.id), ['a', 'b']);
  });

  test('runningDescendants counts working children at any depth', () {
    expect(runningDescendants(all, 'a'), 2);
    expect(runningDescendants(all, 'b'), 0);
  });

  group('conversationPathName', () {
    test('names a child from its root down; a root by its own name', () {
      expect(conversationPathName(all[4], all, l10n), 'a › a1 › a1x');
      expect(conversationPathName(all[0], all, l10n), 'a');
    });

    test('leaves a missing parent out', () {
      expect(conversationPathName(all.last, all, l10n), 'orphan');
    });

    test('an untitled parent reads as the placeholder', () {
      final root = _c('r', title: '');
      final kid = _c('k', parent: 'r', depth: 1);
      expect(
        conversationPathName(kid, [root, kid], l10n),
        '${l10n.untitledConversation} › k',
      );
    });
  });

  group('spaceConversationPathsProvider', () {
    test('names every conversation of a space with its ancestors from one '
        'list, and follows a rename', () async {
      final lists = StreamController<List<Conversation>>();
      final container = ProviderContainer(
        overrides: [
          spaceConversationsProvider.overrideWith((ref, _) => lists.stream),
        ],
      );
      addTearDown(container.dispose);
      addTearDown(lists.close);
      final sub = container.listen(
        spaceConversationPathsProvider('sp-1'),
        (_, _) {},
      );
      addTearDown(sub.close);

      expect(sub.read(), isEmpty);
      lists.add([
        _c('a', title: 'Release prep'),
        _c('b', parent: 'a', depth: 1, title: 'Scout'),
        _c('c', parent: 'b', depth: 2, title: 'Read'),
      ]);
      await Future<void>.delayed(Duration.zero);
      expect(sub.read(), {
        'a': 'Release prep',
        'b': 'Release prep › Scout',
        'c': 'Release prep › Scout › Read',
      });

      lists.add([
        _c('a', title: 'Ship it'),
        _c('b', parent: 'a', depth: 1, title: 'Scout'),
        _c('c', parent: 'b', depth: 2, title: 'Read'),
      ]);
      await Future<void>.delayed(Duration.zero);
      expect(sub.read()['c'], 'Ship it › Scout › Read');
    });
  });
}
