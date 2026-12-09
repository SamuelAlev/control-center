part of 'space_folders_list.dart';

typedef _FolderDragData = ({String workspaceId, String folderId});

/// Makes a folder row a drag source and a place to drop another folder:
/// the dropped folder takes this one's place in the person's own order.
class _FolderReorder extends ConsumerWidget {
  const _FolderReorder({
    required this.workspaceId,
    required this.folderId,
    required this.name,
    required this.pinned,
    required this.drawn,
    required this.child,
  });

  final String workspaceId;
  final String folderId;
  final String name;

  /// The folders this person pinned: a drop never crosses that line.
  final Set<String> pinned;

  /// The folder ids as the sidebar shows them.
  final List<String> drawn;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.ds;
    return DragTarget<_FolderDragData>(
      onWillAcceptWithDetails: (details) =>
          details.data.workspaceId == workspaceId &&
          details.data.folderId != folderId &&
          pinned.contains(details.data.folderId) == pinned.contains(folderId),
      onAcceptWithDetails: (details) => unawaited(
        runSpaceFolderAction(
          context,
          () => ref
              .read(spaceFolderActionsProvider(workspaceId))
              .placeFolder(details.data.folderId, onto: folderId, drawn: drawn),
        ),
      ),
      builder: (context, candidates, _) => DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          border: Border.all(
            color: candidates.isEmpty ? const Color(0x00000000) : t.accent,
          ),
        ),
        child: Draggable<_FolderDragData>(
          data: (workspaceId: workspaceId, folderId: folderId),
          dragAnchorStrategy: pointerDragAnchorStrategy,
          feedback: DefaultTextStyle(
            style: CcTypography.body.copyWith(
              color: t.textPrimary,
              decoration: TextDecoration.none,
            ),
            child: SizedBox(
              width: 220,
              child: DecoratedBox(
                decoration: BoxDecoration(color: t.bgSecondary),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
          ),
          childWhenDragging: Opacity(opacity: 0.4, child: child),
          child: child,
        ),
      ),
    );
  }
}
