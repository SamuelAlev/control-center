import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One conversation of a nested list and how deep it sits: 0 for a root,
/// then one level per parent.
typedef NestedConversation = ({Conversation c, int depth});

/// Orders [conversations] as a tree: each root in the order given, directly
/// followed by its children (oldest first, at any depth).
///
/// A child whose parent is not in the list is left out, never promoted to the
/// top level: a child exists only under its parent (archiving a root archives
/// its whole tree, so a list of open conversations holds both or neither).
List<NestedConversation> nestConversations(List<Conversation> conversations) {
  final byParent = <String, List<Conversation>>{};
  for (final c in conversations) {
    final parent = c.parentConversationId;
    if (parent != null) {
      byParent.putIfAbsent(parent, () => []).add(c);
    }
  }
  for (final children in byParent.values) {
    children.sort(_oldestFirst);
  }
  final out = <NestedConversation>[];
  void add(Conversation c, int depth) {
    out.add((c: c, depth: depth));
    for (final child in byParent[c.id] ?? const <Conversation>[]) {
      add(child, depth + 1);
    }
  }

  for (final c in conversations) {
    if (!c.isChild) {
      add(c, 0);
    }
  }
  return out;
}

/// The direct children of [parentId] in [conversations], oldest first.
List<Conversation> childrenOf(
  List<Conversation> conversations,
  String parentId,
) => [
  for (final c in conversations)
    if (c.parentConversationId == parentId) c,
]..sort(_oldestFirst);

/// The roots of [conversations] (the ones a person starts), in order.
List<Conversation> rootsOf(List<Conversation> conversations) => [
  for (final c in conversations)
    if (!c.isChild) c,
];

/// How many of [rootId]'s descendants in [conversations] are working right
/// now: the count a collapsed root shows.
int runningDescendants(List<Conversation> conversations, String rootId) {
  var count = 0;
  final pending = [rootId];
  while (pending.isNotEmpty) {
    final id = pending.removeLast();
    for (final c in conversations) {
      if (c.parentConversationId == id) {
        if (c.subAgentState == SubAgentState.running) {
          count++;
        }
        pending.add(c.id);
      }
    }
  }
  return count;
}

int _oldestFirst(Conversation a, Conversation b) {
  final byTime = a.createdAt.compareTo(b.createdAt);
  return byTime != 0 ? byTime : a.id.compareTo(b.id);
}

/// One conversation of a space, from the space's live list; null until the
/// list loads and for an id it does not hold.
final spaceConversationProvider = Provider.autoDispose
    .family<Conversation?, ConversationRef>(
      (ref, key) => ref
          .watch(spaceConversationsProvider(key.spaceId))
          .asData
          ?.value
          .where((c) => c.id == key.conversationId)
          .firstOrNull,
    );

/// The direct children of a conversation, live, oldest first.
final childConversationsProvider = Provider.autoDispose
    .family<List<Conversation>, ConversationRef>(
      (ref, key) => childrenOf(
        ref.watch(spaceConversationsProvider(key.spaceId)).asData?.value ??
            const <Conversation>[],
        key.conversationId,
      ),
    );

/// One conversation of a workspace read by id (`conversation.getById`), for
/// a surface that names a conversation outside the space on screen (an
/// agent author, a run's conversation). Null for an id the server does not
/// hold or the person may not read.
final conversationByIdProvider = FutureProvider.autoDispose
    .family<Conversation?, ({String workspaceId, String conversationId})>(
      (ref, key) => ref
          .watch(conversationRepositoryProvider)
          .getById(
            workspaceId: key.workspaceId,
            conversationId: key.conversationId,
          ),
    );

/// Every conversation of a space named with its ancestors, root first
/// (`Release prep › Audit the auth module`), keyed by conversation id.
///
/// Read from the space's live list ([spaceConversationsProvider]): one
/// subscription per space however many runs a page shows, no
/// `conversation.getById` per row, and a rename shows at once. Empty until
/// the list loads.
final spaceConversationPathsProvider = Provider.autoDispose
    .family<Map<String, String>, String>((ref, spaceId) {
      final list =
          ref.watch(spaceConversationsProvider(spaceId)).asData?.value ??
          const <Conversation>[];
      final byId = {for (final c in list) c.id: c};
      String pathOf(Conversation c) {
        final titles = <String>[c.title];
        var parent = c.parentConversationId;
        for (
          var hop = 0;
          parent != null && hop < Conversation.maxSpawnDepth;
          hop++
        ) {
          final p = byId[parent];
          if (p == null) {
            break;
          }
          titles.insert(0, p.title);
          parent = p.parentConversationId;
        }
        return titles.join(' › ');
      }

      return {for (final c in list) c.id: pathOf(c)};
    });

/// The roots whose child conversations the person folded away in the
/// sidebar, for this app session. A folded root shows how many of its
/// children are working instead.
final collapsedConversationTreesProvider =
    NotifierProvider<CollapsedConversationTrees, Set<String>>(
      CollapsedConversationTrees.new,
    );

/// The set behind [collapsedConversationTreesProvider].
class CollapsedConversationTrees extends Notifier<Set<String>> {
  @override
  Set<String> build() => const {};

  /// Folds [rootId]'s children away, or unfolds them.
  void toggle(String rootId) => state = state.contains(rootId)
      ? ({...state}..remove(rootId))
      : {...state, rootId};
}
