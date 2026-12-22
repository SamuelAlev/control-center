import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_conversation_activity_row.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The open space's conversations as a tree: each root in [roots] order,
/// its child conversations nested under it (oldest first, at any depth). A
/// root whose children are folded away shows how many of them are working.
class SpaceConversationTreeRows extends ConsumerWidget {
  /// Creates the rows of [roots] and [children] in [spaceId].
  const SpaceConversationTreeRows({
    super.key,
    required this.spaceId,
    required this.roots,
    required this.children,
  });

  /// The space.
  final String spaceId;

  /// The open roots, in the order the tab strip shows them.
  final List<Conversation> roots;

  /// The open child conversations of the space.
  final List<Conversation> children;

  /// How far each level of nesting moves a row in.
  static const double indentPerLevel = 12;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final collapsed = ref.watch(collapsedConversationTreesProvider);
    final all = [...roots, ...children];
    final rows = <Widget>[];
    String? foldedRoot;
    for (final (:c, :depth) in nestConversations(all)) {
      if (depth == 0) {
        foldedRoot = collapsed.contains(c.id) ? c.id : null;
      } else if (foldedRoot != null) {
        continue;
      }
      final hasChildren = children.any((o) => o.parentConversationId == c.id);
      rows.add(
        SpaceConversationActivityRow(
          key: ValueKey(c.id),
          conversation: c,
          spaceId: spaceId,
          indent: depth * indentPerLevel,
          tree: depth == 0 && hasChildren
              ? (
                  folded: collapsed.contains(c.id),
                  runningChildren: runningDescendants(all, c.id),
                )
              : null,
        ),
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: rows,
    );
  }
}
