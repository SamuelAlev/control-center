import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart' hide Element;
import 'package:markdraw/markdraw.dart' hide TextAlign;

/// The strip above the tool bar: history, the two most common things to do
/// with a selection, and a menu holding the rest.
class CanvasActionsBar extends StatefulWidget {
  /// Creates a [CanvasActionsBar].
  const CanvasActionsBar({
    super.key,
    required this.controller,
    required this.compact,
    this.styleOpen,
    this.onToggleStyle,
  });

  /// The board's controller.
  final MarkdrawController controller;

  /// Touch layout: larger targets.
  final bool compact;

  /// Whether the style panel is showing, where a button toggles it.
  final bool? styleOpen;

  /// Toggles the style panel. Null where the panel shows on its own.
  final VoidCallback? onToggleStyle;

  @override
  State<CanvasActionsBar> createState() => _CanvasActionsBarState();
}

class _CanvasActionsBarState extends State<CanvasActionsBar> {
  late final CanvasOverlayFocus _menu = CanvasOverlayFocus(widget.controller);

  MarkdrawController get _canvas => widget.controller;

  @override
  void dispose() {
    _menu.dispose();
    super.dispose();
  }

  /// Applies [change] to the selection as one undo step.
  void _update(List<Element> Function(List<Element> selected) change) {
    final selected = _canvas.selectedElements;
    if (selected.isEmpty) {
      return;
    }
    _canvas.pushHistory();
    final updated = change(selected);
    if (updated.isEmpty) {
      return;
    }
    _canvas.applyResult(
      CompoundResult([for (final e in updated) UpdateElementResult(e)]),
    );
  }

  void _reorder(
    List<Element> Function(Scene scene, Set<ElementId> ids) change,
  ) {
    final state = _canvas.editorState;
    _update((_) => change(state.scene, state.selectedIds));
  }

  List<CcMenuItem> _menuItems(AppLocalizations l10n, List<Element> selected) {
    final single = selected.length == 1 ? selected.first : null;
    final locked = selected.every((e) => e.locked);
    final editablePoints =
        single is LineElement && !(single is ArrowElement && single.elbowed);
    return [
      CcMenuItem.submenu(
        label: l10n.documentCanvasOrder,
        icon: AppIcons.layers,
        children: [
          CcMenuItem(
            label: l10n.documentCanvasBringToFront,
            icon: AppIcons.arrowLineUp,
            onSelected: () => _reorder(LayerUtils.bringToFront),
          ),
          CcMenuItem(
            label: l10n.documentCanvasBringForward,
            icon: AppIcons.arrowUp,
            onSelected: () => _reorder(LayerUtils.bringForward),
          ),
          CcMenuItem(
            label: l10n.documentCanvasSendBackward,
            icon: AppIcons.arrowDown,
            onSelected: () => _reorder(LayerUtils.sendBackward),
          ),
          CcMenuItem(
            label: l10n.documentCanvasSendToBack,
            icon: AppIcons.arrowLineDown,
            onSelected: () => _reorder(LayerUtils.sendToBack),
          ),
        ],
      ),
      if (selected.length >= 2)
        CcMenuItem.submenu(
          label: l10n.documentCanvasAlign,
          icon: AppIcons.alignLeft,
          children: [
            CcMenuItem(
              label: l10n.documentCanvasAlignLeft,
              icon: AppIcons.alignLeft,
              onSelected: () => _update(AlignmentUtils.alignLeft),
            ),
            CcMenuItem(
              label: l10n.documentCanvasAlignCenterHorizontal,
              icon: AppIcons.alignCenterHorizontal,
              onSelected: () => _update(AlignmentUtils.alignCenterH),
            ),
            CcMenuItem(
              label: l10n.documentCanvasAlignRight,
              icon: AppIcons.alignRight,
              onSelected: () => _update(AlignmentUtils.alignRight),
            ),
            CcMenuItem(
              label: l10n.documentCanvasAlignTop,
              icon: AppIcons.alignTop,
              onSelected: () => _update(AlignmentUtils.alignTop),
            ),
            CcMenuItem(
              label: l10n.documentCanvasAlignCenterVertical,
              icon: AppIcons.alignCenterVertical,
              onSelected: () => _update(AlignmentUtils.alignCenterV),
            ),
            CcMenuItem(
              label: l10n.documentCanvasAlignBottom,
              icon: AppIcons.alignBottom,
              onSelected: () => _update(AlignmentUtils.alignBottom),
            ),
            if (selected.length >= 3) ...[
              const CcMenuItem.divider(),
              CcMenuItem(
                label: l10n.documentCanvasDistributeHorizontal,
                icon: AppIcons.distributeHorizontal,
                onSelected: () => _update(AlignmentUtils.distributeH),
              ),
              CcMenuItem(
                label: l10n.documentCanvasDistributeVertical,
                icon: AppIcons.distributeVertical,
                onSelected: () => _update(AlignmentUtils.distributeV),
              ),
            ],
          ],
        ),
      const CcMenuItem.divider(),
      if (selected.length >= 2)
        CcMenuItem(
          label: l10n.documentCanvasGroup,
          icon: AppIcons.selectionAll,
          onSelected: () => _canvas.dispatchKey('g', ctrl: true),
        ),
      if (selected.any((e) => e.groupIds.isNotEmpty))
        CcMenuItem(
          label: l10n.documentCanvasUngroup,
          icon: AppIcons.selectionSlash,
          onSelected: () => _canvas.dispatchKey('g', ctrl: true, shift: true),
        ),
      if (single != null)
        CcMenuItem(
          label: l10n.documentCanvasLink,
          icon: AppIcons.link,
          onSelected: _canvas.openLinkEditor,
        ),
      if (editablePoints)
        CcMenuItem(
          label: l10n.documentCanvasEditPoints,
          icon: AppIcons.lineSegments,
          selected: _canvas.isEditingLinear,
          onSelected: () => _canvas.isEditingLinear = !_canvas.isEditingLinear,
        ),
      CcMenuItem(
        label: locked ? l10n.documentCanvasUnlock : l10n.documentCanvasLock,
        icon: locked ? AppIcons.lockOpen : AppIcons.lock,
        onSelected: () => _update(
          (all) => [for (final e in all) e.copyWith(locked: !locked)],
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final selected = _canvas.selectedElements;
    final hasSelection = selected.isNotEmpty;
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

    return CanvasChromeSurface(
      recessed: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.xxs,
        children: [
          action(l10n.keybindingUndo, AppIcons.undo2, _canvas.undo),
          action(l10n.keybindingRedo, AppIcons.redo2, _canvas.redo),
          action(
            l10n.documentDelete,
            AppIcons.trash2,
            hasSelection ? () => _canvas.dispatchKey('Delete') : null,
          ),
          action(
            l10n.documentDuplicate,
            AppIcons.copy,
            hasSelection ? () => _canvas.dispatchKey('d', ctrl: true) : null,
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
              items: _menuItems(l10n, selected),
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
