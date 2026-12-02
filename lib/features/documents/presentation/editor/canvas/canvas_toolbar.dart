import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:markdraw/markdraw.dart'
    show MarkdrawController, ToolType, shortcutForToolType;

/// Tools always on the bar, in order.
const _primaryTools = [
  ToolType.select,
  ToolType.hand,
  ToolType.freedraw,
  ToolType.eraser,
  ToolType.arrow,
  ToolType.text,
];

/// Tools behind the "more" flyout. The last one used takes the bar's final
/// slot.
const _extraTools = [
  ToolType.rectangle,
  ToolType.ellipse,
  ToolType.diamond,
  ToolType.line,
  ToolType.laser,
];

IconData _toolIcon(ToolType type) => switch (type) {
  ToolType.select => AppIcons.mousePointer,
  ToolType.hand => AppIcons.hand,
  ToolType.freedraw => AppIcons.pencil,
  ToolType.eraser => AppIcons.eraser,
  ToolType.arrow => AppIcons.arrowUpRight,
  ToolType.text => AppIcons.type,
  ToolType.rectangle => AppIcons.rectangle,
  ToolType.ellipse => AppIcons.circle,
  ToolType.diamond => AppIcons.diamond,
  ToolType.line => AppIcons.lineSegment,
  ToolType.laser => AppIcons.flashlight,
  ToolType.frame => AppIcons.square,
};

String _toolLabel(AppLocalizations l10n, ToolType type) => switch (type) {
  ToolType.select => l10n.documentCanvasToolSelect,
  ToolType.hand => l10n.documentCanvasToolHand,
  ToolType.freedraw => l10n.documentCanvasToolDraw,
  ToolType.eraser => l10n.documentCanvasToolEraser,
  ToolType.arrow => l10n.documentCanvasToolArrow,
  ToolType.text => l10n.documentCanvasToolText,
  ToolType.rectangle => l10n.documentCanvasToolRectangle,
  ToolType.ellipse => l10n.documentCanvasToolEllipse,
  ToolType.diamond => l10n.documentCanvasToolDiamond,
  ToolType.line => l10n.documentCanvasToolLine,
  ToolType.laser => l10n.documentCanvasToolLaser,
  ToolType.frame => l10n.documentCanvasToolRectangle,
};

/// The tool bar at the bottom of the board: the everyday tools, the last
/// shape used, and a flyout with the rest.
class CanvasToolbar extends StatefulWidget {
  /// Creates a [CanvasToolbar].
  const CanvasToolbar({
    super.key,
    required this.controller,
    required this.compact,
    required this.onImportImage,
  });

  /// The board's controller.
  final MarkdrawController controller;

  /// Touch layout: larger targets.
  final bool compact;

  /// Opens the picker that places images on the board.
  final VoidCallback onImportImage;

  @override
  State<CanvasToolbar> createState() => _CanvasToolbarState();
}

class _CanvasToolbarState extends State<CanvasToolbar> {
  late final CanvasOverlayFocus _more = CanvasOverlayFocus(widget.controller);
  ToolType _slot = ToolType.rectangle;

  @override
  void dispose() {
    _more.dispose();
    super.dispose();
  }

  Widget _tool(AppLocalizations l10n, ToolType type, ToolType active) {
    return CanvasChip(
      label: _toolLabel(l10n, type),
      shortcut: shortcutForToolType(type),
      icon: _toolIcon(type),
      selected: active == type,
      emphasis: CanvasChipEmphasis.solid,
      size: canvasControlSize(compact: widget.compact),
      tooltipPlacement: CcTooltipPlacement.top,
      onPressed: () {
        _more.overlay.hide();
        widget.controller.switchTool(type);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final controller = widget.controller;
    final active = controller.editorState.activeToolType;
    if (_extraTools.contains(active)) {
      _slot = active;
    }
    final size = canvasControlSize(compact: widget.compact);

    return CanvasChromeSurface(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.xxs,
        children: [
          for (final type in _primaryTools) _tool(l10n, type, active),
          CanvasChip(
            label: l10n.documentImportImage,
            shortcut: '9',
            icon: AppIcons.image,
            size: size,
            tooltipPlacement: CcTooltipPlacement.top,
            onPressed: widget.onImportImage,
          ),
          _tool(l10n, _slot, active),
          CcPopover(
            controller: _more.overlay,
            semanticLabel: l10n.documentCanvasMoreTools,
            targetAnchor: AlignmentDirectional.topEnd,
            followerAnchor: AlignmentDirectional.bottomEnd,
            // Clears the actions strip that sits on top of this bar.
            offset: Offset(0, -(size + 2 * AppSpacing.xs + AppSpacing.sm)),
            target: SizedBox.square(
              dimension: size,
              child: Icon(AppIcons.chevronUp, size: 16, color: t.textSecondary),
            ),
            overlayBuilder: (context, _) => ListenableBuilder(
              listenable: controller,
              builder: (context, _) {
                final active = controller.editorState.activeToolType;
                return Padding(
                  padding: const EdgeInsets.all(AppSpacing.xs),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: AppSpacing.xxs,
                    children: [
                      for (final type in _extraTools) _tool(l10n, type, active),
                      const CanvasBarDivider(),
                      CanvasChip(
                        label: l10n.documentCanvasToolLock,
                        shortcut: 'Q',
                        icon: controller.toolLocked
                            ? AppIcons.lock
                            : AppIcons.lockOpen,
                        selected: controller.toolLocked,
                        size: size,
                        tooltipPlacement: CcTooltipPlacement.top,
                        onPressed: controller.toggleToolLocked,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
