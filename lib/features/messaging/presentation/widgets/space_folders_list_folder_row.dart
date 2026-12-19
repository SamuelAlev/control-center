part of 'space_folders_list.dart';

class _FolderRow extends ConsumerStatefulWidget implements CcFluidHoverTarget {
  const _FolderRow({
    super.key,
    required this.view,
    required this.hasSpaces,
    required this.available,
    required this.expanded,
    required this.pinned,
    required this.drawnFolderIds,
    required this.onToggle,
    required this.workspaceId,
  });

  final SpaceFolderView view;
  final bool hasSpaces;
  final Map<String, Space> available;
  final bool expanded;
  final bool pinned;

  /// Every folder id, top to bottom, as the sidebar shows them.
  final List<String> drawnFolderIds;
  final VoidCallback onToggle;
  final String workspaceId;

  @override
  bool get fluidHoverEnabled => true;

  @override
  ConsumerState<_FolderRow> createState() => _FolderRowState();
}

class _FolderRowState extends ConsumerState<_FolderRow> {
  bool _hovered = false;
  bool _focused = false;
  bool _contextMenuOpen = false;

  SpaceFolderActions get _actions =>
      ref.read(spaceFolderActionsProvider(widget.workspaceId));

  void _run(Future<void> Function() action) =>
      unawaited(runSpaceFolderAction(context, action));

  /// Whether the folder can move one place in [delta]'s direction without
  /// leaving its pinned or unpinned part.
  bool _canMove(int delta) {
    final ids = widget.drawnFolderIds;
    final to = ids.indexOf(widget.view.folder.id) + delta;
    if (to < 0 || to >= ids.length) {
      return false;
    }
    final pinned = ref
        .read(spaceSidebarArrangementProvider(widget.workspaceId))
        .pinnedFolderIds;
    return pinned.contains(ids[to]) == widget.pinned;
  }

  Future<void> _rename() async {
    final l10n = AppLocalizations.of(context);
    final folder = widget.view.folder;
    final name = await showRenameDialog(
      context,
      title: l10n.renameSpaceFolder,
      initialValue: folder.name,
      hintText: l10n.folderName,
    );
    if (name != null && mounted) {
      await runSpaceFolderAction(
        context,
        () => _actions.restyle(
          folder,
          name: name,
          icon: folder.icon,
          color: folder.color,
        ),
      );
    }
  }

  Future<void> _customize() async {
    final folder = widget.view.folder;
    final style = await showSpaceFolderStyleDialog(context, folder: folder);
    if (style != null && mounted) {
      await runSpaceFolderAction(
        context,
        () => _actions.restyle(
          folder,
          name: style.name,
          icon: style.icon,
          color: style.color,
        ),
      );
    }
  }

  void _openContextMenu(Offset position, List<CcMenuItem> items) {
    setState(() => _contextMenuOpen = true);
    showCcMenuAt(
      context: context,
      position: position,
      items: items,
      onDismissed: () {
        if (mounted) {
          setState(() => _contextMenuOpen = false);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final view = widget.view;
    final folder = view.folder;
    final menuItems = _menuItems(l10n);
    return DragTarget<_SpaceDragData>(
      onWillAcceptWithDetails: (details) =>
          view.canEdit &&
          details.data.workspaceId == widget.workspaceId &&
          widget.available.containsKey(details.data.spaceId),
      onAcceptWithDetails: (details) {
        // Dropped where it already is: nothing to ask the server.
        if (!view.spaceIds.contains(details.data.spaceId)) {
          _run(() => _actions.move(details.data.spaceId, folder.id));
        }
      },
      builder: (context, candidates, _) => DecoratedBox(
        decoration: BoxDecoration(
          color: _contextMenuOpen ? t.hover : null,
          border: Border.all(
            color: candidates.isEmpty ? const Color(0x00000000) : t.accent,
          ),
          borderRadius: AppRadii.brSm,
        ),
        child: Focus(
          canRequestFocus: false,
          onFocusChange: (focused) => setState(() => _focused = focused),
          child: MouseRegion(
            onEnter: (_) => setState(() => _hovered = true),
            onExit: (_) => setState(() => _hovered = false),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              excludeFromSemantics: true,
              onSecondaryTapDown: (details) =>
                  _openContextMenu(details.globalPosition, menuItems),
              child: Stack(
                children: [
                  // The row is the disclosure: it says open or closed itself,
                  // and the caret is its painted half, never a second target.
                  CcSidebarItem(
                    semanticExpanded: widget.hasSpaces ? widget.expanded : null,
                    icon: widget.expanded
                        ? AppIcons.folderOpen
                        : AppIcons.folder,
                    // The folder's own mark in its hue; a folder with no
                    // hue takes the row's ink, so it follows hover like any
                    // row.
                    // A pinned folder says so in front of its name.
                    iconBuilder: (ink, size) {
                      final glyph = SpaceFolderGlyph(
                        icon: folder.icon,
                        color: folder.color,
                        open: widget.expanded,
                        size: size,
                        neutralInk: ink,
                      );
                      if (!widget.pinned) {
                        return glyph;
                      }
                      return Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          glyph,
                          const SizedBox(width: AppSpacing.xs + AppSpacing.xxs),
                          _FolderMark(
                            icon: AppIcons.pin,
                            label: l10n.spaceFolderPinnedTooltip,
                            endGap: 0,
                          ),
                        ],
                      );
                    },
                    label: folder.name,
                    // As tall as the space cards it holds.
                    extent: kCcSidebarItemExtent + 2 * kSpaceSidebarCardInset,
                    onPressed: widget.onToggle,
                    badge: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Room for the overflow trigger stacked above, so
                        // it never covers the shared mark or the caret, which
                        // come after it.
                        const SizedBox(width: kSpaceSidebarOverflowSlot),
                        if (view.shared)
                          _FolderMark(
                            icon: AppIcons.users,
                            label: l10n.spaceFolderSharedTooltip,
                          ),
                        // The caret takes the row's end column, the axis of
                        // a space row's overflow trigger. An empty folder has
                        // none, and its trigger takes that column instead.
                        if (widget.hasSpaces)
                          SizedBox(
                            width: kSpaceSidebarTrailingControl,
                            child: Center(
                              child: AnimatedRotation(
                                duration: CcMotion.resolveToggle(
                                  context,
                                  CcMotion.fast,
                                ),
                                turns: widget.expanded
                                    ? 0
                                    : Directionality.of(context) ==
                                          TextDirection.rtl
                                    ? 0.25
                                    : -0.25,
                                child: Icon(
                                  AppIcons.chevronDown,
                                  size: 14,
                                  color: t.textSecondary,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  PositionedDirectional(
                    top: 0,
                    bottom: 0,
                    // Before the shared mark and the caret, whichever the row
                    // has.
                    end:
                        kSpaceSidebarPad +
                        (widget.hasSpaces ? kSpaceSidebarTrailingControl : 0) +
                        (view.shared ? _kFolderMarkSlot : 0),
                    child: Center(
                      // The row reveals this action, but only the trigger's
                      // own pointer hover should paint its active wash.
                      child: CcFluidHover.consumeTappable(
                        SpaceRowOverflowMenu(
                          semanticLabel: l10n.spaceFolderActions,
                          color: t.textSecondary,
                          revealed:
                              _hovered ||
                              (_focused && FocusModality.instance.isKeyboard),
                          selected: false,
                          items: menuItems,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
