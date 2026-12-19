part of 'space_folders_list.dart';

/// Where a dragged space is dropped to take it out of its folder. Shown only
/// while a filed space is being dragged.
class _UnfileDropZone extends StatelessWidget {
  const _UnfileDropZone({required this.accepts, required this.onUnfile});

  /// Whether the dragged space is one this list can unfile.
  final bool Function(_SpaceDragData data) accepts;

  /// Unfiles the dropped space.
  final ValueChanged<String> onUnfile;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(top: AppSpacing.xs),
    child: DragTarget<_SpaceDragData>(
      onWillAcceptWithDetails: (details) => accepts(details.data),
      onAcceptWithDetails: (details) {
        if (accepts(details.data)) {
          onUnfile(details.data.spaceId);
        }
      },
      builder: (context, candidates, _) {
        final tokens = context.ds;
        final active = candidates.isNotEmpty;
        return AnimatedContainer(
          key: const ValueKey('unfile-space-drop-zone'),
          duration: CcMotion.resolve(context, CcMotion.fast),
          width: double.infinity,
          height: 48,
          decoration: BoxDecoration(
            color: active ? tokens.accentSoft : tokens.bgSecondary,
            border: Border.all(
              color: active ? tokens.accent : tokens.borderSecondary,
            ),
            borderRadius: AppRadii.brSm,
          ),
          padding: const EdgeInsetsDirectional.only(
            start: AppSpacing.md,
            end: AppSpacing.md,
          ),
          child: Row(
            children: [
              Icon(AppIcons.folder, size: 16, color: tokens.textSecondary),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: Text(
                  AppLocalizations.of(context).removeSpaceFromFolder,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CcTypography.bodySm.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

/// Side of a folder row's state mark.
const double _kFolderMarkSize = 12;

/// Width a state mark takes in its row, with the air after it.
const double _kFolderMarkSlot = _kFolderMarkSize + AppSpacing.xs;

/// A quiet state mark on a folder row: pinned before its name, shared at
/// its end.
class _FolderMark extends StatelessWidget {
  const _FolderMark({
    required this.icon,
    required this.label,
    this.endGap = AppSpacing.xs,
  });

  final IconData icon;
  final String label;

  /// Air after the mark. Zero where what follows brings its own.
  final double endGap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.only(end: endGap),
    child: CcTooltip(
      message: label,
      child: Semantics(
        label: label,
        child: Icon(
          icon,
          size: _kFolderMarkSize,
          color: context.ds.textTertiary,
        ),
      ),
    ),
  );
}
