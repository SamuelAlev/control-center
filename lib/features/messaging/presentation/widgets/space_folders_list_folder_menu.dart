part of 'space_folders_list.dart';

/// The folder row's menu, shared by its "…" button and its right-click.
extension _FolderRowMenu on _FolderRowState {
  List<CcMenuItem> _menuItems(AppLocalizations l10n) {
    final view = widget.view;
    final folder = view.folder;
    return [
      CcMenuItem(
        label: widget.pinned ? l10n.spaceFolderUnpin : l10n.spaceFolderPin,
        icon: widget.pinned ? AppIcons.pinOff : AppIcons.pin,
        onSelected: () =>
            _run(() => _actions.setPinned(folder.id, pinned: !widget.pinned)),
      ),
      if (view.canEdit) ...[
        CcMenuItem(
          label: l10n.newSpace,
          icon: AppIcons.plus,
          onSelected: () =>
              unawaited(showNewSpaceDialog(context, ref, folderId: folder.id)),
        ),
        const CcMenuItem.divider(),
        CcMenuItem(
          label: l10n.renameSpaceFolder,
          icon: AppIcons.pencil,
          onSelected: () => unawaited(_rename()),
        ),
        CcMenuItem(
          label: l10n.spaceFolderCustomize,
          icon: AppIcons.palette,
          onSelected: () => unawaited(_customize()),
        ),
      ],
      CcMenuItem(
        label: l10n.documentShareMenu,
        icon: AppIcons.users,
        onSelected: () =>
            unawaited(showSpaceFolderShareDialog(context, view: view)),
      ),
      const CcMenuItem.divider(),
      for (final (delta, label, icon) in [
        (-1, l10n.sidebarMoveUp, AppIcons.arrowUp),
        (1, l10n.sidebarMoveDown, AppIcons.arrowDown),
      ])
        CcMenuItem(
          label: label,
          icon: icon,
          enabled: _canMove(delta),
          onSelected: () => _run(
            () => _actions.moveFolder(
              folder.id,
              delta: delta,
              drawn: widget.drawnFolderIds,
            ),
          ),
        ),
      if (view.canDelete) ...[
        const CcMenuItem.divider(),
        CcMenuItem(
          label: l10n.deleteSpaceFolder,
          icon: AppIcons.trash2,
          destructive: true,
          onSelected: () => _run(
            () => showDeleteSpaceFolderDialog(
              context,
              ref,
              workspaceId: widget.workspaceId,
              view: view,
            ),
          ),
        ),
      ],
    ];
  }
}
