import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';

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
    if (parent != null) byParent.putIfAbsent(parent, () => []).add(c);
  }
  for (final children in byParent.values) {
    children.sort((a, b) {
      final byTime = a.createdAt.compareTo(b.createdAt);
      return byTime != 0 ? byTime : a.id.compareTo(b.id);
    });
  }
  final out = <NestedConversation>[];
  void add(Conversation c, int depth) {
    out.add((c: c, depth: depth));
    for (final child in byParent[c.id] ?? const <Conversation>[]) {
      add(child, depth + 1);
    }
  }

  for (final c in conversations) {
    if (!c.isChild) add(c, 0);
  }
  return out;
}
