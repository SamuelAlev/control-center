import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_commands.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The strip on top of the tool bar: history, and what can be done to the
/// selection. Undo and redo are always live; the rest waits for a selection.
class CanvasActionsBar extends StatefulWidget {
  /// Creates a [CanvasActionsBar].
  const CanvasActionsBar({
    super.key,
    required this.board,
    required this.compact,
    this.styleOpen,
    this.onToggleStyle,
  });

  /// The board these actions change.
  final CanvasBoard board;

  /// Whether to size the controls for touch.
  final bool compact;

  /// Whether the style panel is open, when this strip is what opens it.
  final bool? styleOpen;

  /// Opens or closes the style panel. Null where the panel opens on its own.
  final VoidCallback? onToggleStyle;

  @override
  State<CanvasActionsBar> createState() => _CanvasActionsBarState();
}

class _CanvasActionsBarState extends State<CanvasActionsBar> {
  late final CanvasOverlayFocus _menu = CanvasOverlayFocus(widget.board);

  CanvasBoard get _board => widget.board;

  @override
  void dispose() {
    _menu.dispose();
    super.dispose();
  }

  List<CcMenuItem> _menuItems(AppLocalizations l10n) {
    final board = _board;
    final count = board.selection.length;
    final nodes = board.selectedNodes.length;
    final locked = board.selectionLocked;
    return [
      if (nodes > 0)
        CcMenuItem.submenu(
          label: l10n.documentCanvasOrder,
          icon: AppIcons.layers,
          children: [
            CcMenuItem(
              label: l10n.documentCanvasBringToFront,
              icon: AppIcons.arrowLineUp,
              onSelected: () => board.reorder(CanvasReorder.toFront),
            ),
            CcMenuItem(
              label: l10n.documentCanvasBringForward,
              icon: AppIcons.arrowUp,
              onSelected: () => board.reorder(CanvasReorder.forward),
            ),
            CcMenuItem(
              label: l10n.documentCanvasSendBackward,
              icon: AppIcons.arrowDown,
              onSelected: () => board.reorder(CanvasReorder.backward),
            ),
            CcMenuItem(
              label: l10n.documentCanvasSendToBack,
              icon: AppIcons.arrowLineDown,
              onSelected: () => board.reorder(CanvasReorder.toBack),
            ),
          ],
        ),
      if (nodes >= 2)
        CcMenuItem.submenu(
          label: l10n.documentCanvasAlign,
          icon: AppIcons.alignLeft,
          children: [
            CcMenuItem(
              label: l10n.documentCanvasAlignLeft,
              icon: AppIcons.alignLeft,
              onSelected: () => board.align(CanvasAlign.left),
            ),
            CcMenuItem(
              label: l10n.documentCanvasAlignCenterHorizontal,
              icon: AppIcons.alignCenterHorizontal,
              onSelected: () => board.align(CanvasAlign.centerHorizontal),
            ),
            CcMenuItem(
              label: l10n.documentCanvasAlignRight,
              icon: AppIcons.alignRight,
              onSelected: () => board.align(CanvasAlign.right),
            ),
            CcMenuItem(
              label: l10n.documentCanvasAlignTop,
              icon: AppIcons.alignTop,
              onSelected: () => board.align(CanvasAlign.top),
            ),
            CcMenuItem(
              label: l10n.documentCanvasAlignCenterVertical,
              icon: AppIcons.alignCenterVertical,
              onSelected: () => board.align(CanvasAlign.centerVertical),
            ),
            CcMenuItem(
              label: l10n.documentCanvasAlignBottom,
              icon: AppIcons.alignBottom,
              onSelected: () => board.align(CanvasAlign.bottom),
            ),
            if (nodes >= 3) ...[
              const CcMenuItem.divider(),
              CcMenuItem(
                label: l10n.documentCanvasDistributeHorizontal,
                icon: AppIcons.distributeHorizontal,
                onSelected: () => board.distribute(horizontal: true),
              ),
              CcMenuItem(
                label: l10n.documentCanvasDistributeVertical,
                icon: AppIcons.distributeVertical,
                onSelected: () => board.distribute(horizontal: false),
              ),
            ],
          ],
        ),
      if (nodes > 0) const CcMenuItem.divider(),
      if (count >= 2)
        CcMenuItem(
          label: l10n.documentCanvasGroup,
          icon: AppIcons.selectionAll,
          onSelected: board.group,
        ),
      if (board.canUngroup)
        CcMenuItem(
          label: l10n.documentCanvasUngroup,
          icon: AppIcons.selectionSlash,
          onSelected: board.ungroup,
        ),
      if (board.selectedLink != null)
        CcMenuItem(
          label: l10n.documentCanvasLink,
          icon: AppIcons.link,
          onSelected: board.openLinkEditor,
        ),
      CcMenuItem(
        label: locked ? l10n.documentCanvasUnlock : l10n.documentCanvasLock,
        icon: locked ? AppIcons.lockOpen : AppIcons.lock,
        onSelected: board.toggleLock,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final board = _board;
    final hasSelection = board.hasSelection;
    final changeable = hasSelection && !board.selectionLocked;
    final size = canvasControlSize(compact: widget.compact);
    final onToggleStyle = widget.onToggleStyle;

    CanvasChip action(
      String label,
      IconData icon,
      VoidCallback? onPressed, {
      bool? selected,
    }) => CanvasChip(
      label: label,
      icon: icon,
      size: size,
      selected: selected,
      tooltipPlacement: CcTooltipPlacement.top,
      onPressed: onPressed,
    );

    void settled(VoidCallback then) {
      // Text still being typed is kept before the board changes under it.
      board.commitPending();
      then();
    }

    return CanvasChromeSurface(
      recessed: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.xxs,
        children: [
          action(
            l10n.keybindingUndo,
            AppIcons.undo2,
            board.canUndo || board.inGesture ? () => settled(board.undo) : null,
          ),
          action(
            l10n.keybindingRedo,
            AppIcons.redo2,
            board.canRedo ? () => settled(board.redo) : null,
          ),
          action(
            l10n.documentDelete,
            AppIcons.trash2,
            changeable ? () => settled(board.deleteSelection) : null,
          ),
          action(
            l10n.documentDuplicate,
            AppIcons.copy,
            changeable ? () => settled(board.duplicateSelection) : null,
          ),
          if (onToggleStyle != null)
            action(
              l10n.documentCanvasStyle,
              AppIcons.palette,
              onToggleStyle,
              selected: widget.styleOpen,
            ),
          if (hasSelection)
            CcMenu(
              controller: _menu.overlay,
              semanticLabel: l10n.documentCanvasMoreActions,
              washTarget: true,
              targetAnchor: AlignmentDirectional.topStart,
              followerAnchor: AlignmentDirectional.bottomStart,
              offset: const Offset(0, -AppSpacing.sm),
              items: _menuItems(l10n),
              target: SizedBox.square(
                dimension: size,
                child: Icon(
                  AppIcons.moreVertical,
                  size: 18,
                  color: t.textSecondary,
                ),
              ),
            )
          else
            action(l10n.documentCanvasMoreActions, AppIcons.moreVertical, null),
        ],
      ),
    );
  }
}
