import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_keys.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_option_icons.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tool.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Tools that are always on the bar: picking, moving, and the three ways of
/// putting something down that a board gets used for most.
const _primaryTools = [
  CanvasToolKind.select,
  CanvasToolKind.hand,
  CanvasToolKind.pen,
  CanvasToolKind.eraser,
  CanvasToolKind.arrow,
  CanvasToolKind.text,
];

/// Tools behind the flyout. Whichever was used last takes the bar's shape
/// slot, so the bar stays seven tools wide.
const _extraTools = [
  CanvasToolKind.rectangle,
  CanvasToolKind.ellipse,
  CanvasToolKind.diamond,
  CanvasToolKind.line,
  CanvasToolKind.frame,
  CanvasToolKind.fill,
  CanvasToolKind.embed,
  CanvasToolKind.laser,
];

IconData _toolIcon(CanvasToolKind kind) => switch (kind) {
  CanvasToolKind.select => AppIcons.mousePointer,
  CanvasToolKind.hand => AppIcons.hand,
  CanvasToolKind.pen => AppIcons.pencil,
  CanvasToolKind.eraser => AppIcons.eraser,
  CanvasToolKind.arrow => AppIcons.arrowUpRight,
  CanvasToolKind.text => AppIcons.type,
  CanvasToolKind.rectangle => AppIcons.rectangle,
  CanvasToolKind.ellipse => AppIcons.circle,
  CanvasToolKind.diamond => AppIcons.diamond,
  CanvasToolKind.line => AppIcons.lineSegment,
  CanvasToolKind.frame => AppIcons.selectionAll,
  CanvasToolKind.laser => AppIcons.flashlight,
  // Drawn: the icon set has no bucket.
  CanvasToolKind.fill => AppIcons.palette,
  CanvasToolKind.embed => AppIcons.browser,
};

String _toolLabel(AppLocalizations l10n, CanvasToolKind kind) => switch (kind) {
  CanvasToolKind.select => l10n.documentCanvasToolSelect,
  CanvasToolKind.hand => l10n.documentCanvasToolHand,
  CanvasToolKind.pen => l10n.documentCanvasToolDraw,
  CanvasToolKind.eraser => l10n.documentCanvasToolEraser,
  CanvasToolKind.arrow => l10n.documentCanvasToolArrow,
  CanvasToolKind.text => l10n.documentCanvasToolText,
  CanvasToolKind.rectangle => l10n.documentCanvasToolRectangle,
  CanvasToolKind.ellipse => l10n.documentCanvasToolEllipse,
  CanvasToolKind.diamond => l10n.documentCanvasToolDiamond,
  CanvasToolKind.line => l10n.documentCanvasToolLine,
  CanvasToolKind.frame => l10n.documentCanvasGroup,
  CanvasToolKind.laser => l10n.documentCanvasToolLaser,
  CanvasToolKind.fill => l10n.documentCanvasToolFill,
  CanvasToolKind.embed => l10n.documentCanvasToolEmbed,
};

/// The canvas tool bar: the tools in daily use, the image picker, and one
/// slot for the rest of the tools.
class CanvasToolbar extends StatefulWidget {
  /// Creates a [CanvasToolbar].
  const CanvasToolbar({
    super.key,
    required this.board,
    required this.compact,
    required this.onImportImage,
  });

  /// The board whose tool this bar switches.
  final CanvasBoard board;

  /// Whether to size the controls for touch.
  final bool compact;

  /// Opens the image picker.
  final VoidCallback onImportImage;

  @override
  State<CanvasToolbar> createState() => _CanvasToolbarState();
}

class _CanvasToolbarState extends State<CanvasToolbar> {
  late final CanvasOverlayFocus _more = CanvasOverlayFocus(widget.board);
  CanvasToolKind _slot = CanvasToolKind.rectangle;

  @override
  void dispose() {
    _more.dispose();
    super.dispose();
  }

  Widget _tool(
    AppLocalizations l10n,
    CanvasToolKind kind,
    CanvasToolKind active,
  ) {
    return CanvasChip(
      label: _toolLabel(l10n, kind),
      shortcut: canvasToolShortcuts[kind],
      icon: _toolIcon(kind),
      glyph: kind == CanvasToolKind.fill
          ? (color) => CustomPaint(
              size: const Size.square(18),
              painter: CanvasBucketIcon(color: color),
            )
          : null,
      selected: active == kind,
      emphasis: CanvasChipEmphasis.solid,
      size: canvasControlSize(compact: widget.compact),
      tooltipPlacement: CcTooltipPlacement.top,
      onPressed: () {
        _more.overlay.hide();
        widget.board.switchTool(kind);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final board = widget.board;
    final active = board.tool;
    if (_extraTools.contains(active)) {
      _slot = active;
    }
    final size = canvasControlSize(compact: widget.compact);

    return CanvasChromeSurface(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.xxs,
        children: [
          for (final kind in _primaryTools) _tool(l10n, kind, active),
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
              listenable: board,
              builder: (context, _) {
                final active = board.tool;
                return Padding(
                  padding: const EdgeInsets.all(AppSpacing.xs),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: AppSpacing.xxs,
                    children: [
                      for (final kind in _extraTools) _tool(l10n, kind, active),
                      const CanvasBarDivider(),
                      CanvasChip(
                        label: l10n.documentCanvasToolLock,
                        shortcut: 'Q',
                        icon: board.toolLocked
                            ? AppIcons.lock
                            : AppIcons.lockOpen,
                        selected: board.toolLocked,
                        size: size,
                        tooltipPlacement: CcTooltipPlacement.top,
                        onPressed: board.toggleToolLocked,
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
