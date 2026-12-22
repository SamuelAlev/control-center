import 'package:cc_domain/features/messaging/domain/entities/conversation_tree.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/features/messaging/providers/conversation_tree_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_scope.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/app_timestamp.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Navigates a conversation's branches.
///
/// What it is for. Once a conversation is a tree, the path you are reading
/// is one of several and nothing on screen says so. This is the only surface
/// that shows the others — where the conversation forked, which path it is
/// currently on, and how to get back to one you left.
///
/// It draws indentation, not a graph. A conversation branches at a handful
/// of points, in a list people already read top to bottom; a node-and-edge
/// canvas would be a second navigation model to learn for something an indent
/// already says. Depth is the fork depth, so a straight conversation renders as
/// a flat list and looks like nothing changed.
class ConversationTreeSheet extends ConsumerWidget {
  /// Creates a [ConversationTreeSheet].
  const ConversationTreeSheet({
    required this.spaceId,
    required this.conversationId,
    super.key,
  });

  /// The space the conversation lives in.
  final String spaceId;

  /// The conversation whose tree this is.
  final String conversationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.ds;
    final tree = ref.watch(
      conversationTreeProvider((
        workspaceId: ref.requireWorkspaceId(),
        conversationId: conversationId,
      )),
    );

    return CcDialog(
      title: l10n.conversationTreeTitle,
      maxWidth: 640,
      content: SizedBox(
        width: 600,
        child: tree.when(
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
            child: CcSpinner(),
          ),
          error: (error, _) => Text(
            failureMessage(l10n, error),
            style: CcTypography.caption.copyWith(color: tokens.textTertiary),
          ),
          data: (data) => data.nodes.isEmpty
              ? Text(
                  l10n.conversationTreeEmpty,
                  style: CcTypography.caption.copyWith(
                    color: tokens.textTertiary,
                  ),
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.conversationTreeBranches(data.branchCount),
                      style: CcTypography.caption.copyWith(
                        color: tokens.textTertiary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 420),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (final entry in _layout(data))
                              _TreeRow(
                                node: entry.node,
                                depth: entry.depth,
                                spaceId: spaceId,
                                conversationId: conversationId,
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  /// Orders the tree depth-first with a fork depth per node.
  ///
  /// Depth counts FORKS, not messages: a straight conversation is depth 0
  /// throughout and renders as the flat list it always was, so the navigator
  /// costs nothing to look at until there is actually something to navigate.
  static List<({ConversationTreeNode node, int depth})> _layout(
    ConversationTree tree,
  ) {
    final children = <String?, List<ConversationTreeNode>>{};
    for (final node in tree.nodes) {
      children.putIfAbsent(node.parentMessageId, () => []).add(node);
    }
    final out = <({ConversationTreeNode node, int depth})>[];
    void walk(String? parent, int depth) {
      final kids = children[parent] ?? const [];
      for (final kid in kids) {
        out.add((node: kid, depth: depth));
        // Only a real fork deepens the indent.
        walk(kid.messageId, kids.length > 1 ? depth + 1 : depth);
      }
    }

    walk(null, 0);
    return out;
  }
}

/// The narrowest row whose actions still trail its preview.
const double _wideRowWidth = 520;

class _TreeRow extends ConsumerWidget {
  const _TreeRow({
    required this.node,
    required this.depth,
    required this.spaceId,
    required this.conversationId,
  });

  final ConversationTreeNode node;
  final int depth;
  final String spaceId;
  final String conversationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.ds;
    // Watched, not read: the provider is auto-disposed, and a read leaves it
    // with no listener, so its Ref is gone by the time a button is pressed.
    final controller = ref.watch(conversationBranchControllerProvider);
    final toast = CcToastScope.maybeOf(context);
    // A fork is a root conversation: a child is not forked (a read-only
    // reviewer's work would land in a writable conversation), so its tree
    // offers no Fork, nor does one still loading.
    final conversation = ref.watch(
      spaceConversationProvider((
        spaceId: spaceId,
        conversationId: conversationId,
      )),
    );
    final canFork = conversation != null && !conversation.isChild;

    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppSpacing.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              node.senderType,
              style: CcTypography.caption.copyWith(color: tokens.textTertiary),
            ),
            AppTimestamp.relative(node.createdAt),
            if (node.onCurrentBranch) ...[
              // Named rather than coloured: status by colour alone
              // fails the accessibility bar, and "which path am I on"
              // is the one thing this sheet exists to answer.
              Text(
                l10n.conversationTreeCurrent,
                style: CcTypography.caption.copyWith(
                  color: tokens.textBrandPrimary,
                ),
              ),
            ],
          ],
        ),
        Text(
          node.preview,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: CcTypography.body,
        ),
      ],
    );
    final actions = Wrap(
      spacing: AppSpacing.xs,
      children: [
        CcButton(
          size: CcButtonSize.sm,
          variant: CcButtonVariant.ghost,
          onPressed: () async {
            try {
              await controller.continueFrom(
                conversationId: conversationId,
                messageId: node.messageId,
              );
            } on Object catch (error) {
              toast?.show(
                failureMessage(l10n, error),
                variant: CcToastVariant.danger,
              );
              return;
            }
            toast?.show(l10n.conversationTreeSwitched);
          },
          child: Text(l10n.conversationTreeSwitch),
        ),
        if (canFork)
          CcButton(
            size: CcButtonSize.sm,
            variant: CcButtonVariant.ghost,
            onPressed: () async {
              try {
                await controller.fork(
                  spaceId: spaceId,
                  conversationId: conversationId,
                  messageId: node.messageId,
                );
              } on Object catch (error) {
                toast?.show(
                  failureMessage(l10n, error),
                  variant: CcToastVariant.danger,
                );
                return;
              }
              toast?.show(
                l10n.conversationTreeForked,
                variant: CcToastVariant.success,
              );
            },
            child: Text(l10n.conversationTreeFork),
          ),
      ],
    );

    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: depth * AppSpacing.lg,
        bottom: AppSpacing.sm,
      ),
      // Wide, the actions trail the preview; narrow (a small window, a deep
      // branch), they wrap under it, so a long label never pushes them past
      // the dialog's edge.
      child: LayoutBuilder(
        builder: (context, constraints) => constraints.maxWidth < _wideRowWidth
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [info, actions],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: info),
                  const SizedBox(width: AppSpacing.sm),
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: constraints.maxWidth * 0.6,
                    ),
                    child: actions,
                  ),
                ],
              ),
      ),
    );
  }
}
